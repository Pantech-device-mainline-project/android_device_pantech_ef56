/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#define LOG_TAG "lights-ef56"

#include "Lights.h"

#include <dirent.h>

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/parseint.h>
#include <android-base/strings.h>

using ::android::base::ParseInt;
using ::android::base::ReadFileToString;
using ::android::base::Trim;
using ::android::base::WriteStringToFile;

namespace aidl {
namespace android {
namespace hardware {
namespace light {

namespace {

constexpr const char* kBacklightClass = "/sys/class/backlight";

// The backlight of the touch keys
constexpr const char* kButtons[] = {"button-backlight1", "button-backlight2",
                                    "button-backlight3", "button-backlight4"};
// 10% of the 511 of the LEDs, whose light bleeds into the LCD at full brightness
constexpr int kButtonMax = 51;

bool writeStr(const std::string& path, const std::string& value) {
    if (!WriteStringToFile(value, path)) {
        PLOG(ERROR) << "Failed to write " << value << " to " << path;
        return false;
    }
    return true;
}

bool writeInt(const std::string& path, int value) {
    return writeStr(path, std::to_string(value));
}

std::string ledPath(const char* led, const char* attr) {
    return std::string("/sys/class/leds/") + led + "/" + attr;
}

// Brightness of an ARGB color, the alpha scaling the color as the framework intends
uint32_t argbToBrightness(uint32_t color) {
    uint32_t alpha = (color >> 24) & 0xff;
    uint32_t red = (color >> 16) & 0xff;
    uint32_t green = (color >> 8) & 0xff;
    uint32_t blue = color & 0xff;

    if (alpha != 0xff) {
        red = red * alpha / 0xff;
        green = green * alpha / 0xff;
        blue = blue * alpha / 0xff;
    }
    return (77 * red + 150 * green + 29 * blue) >> 8;
}

// The first backlight device, as the panel driver registers it, if any
std::string findBacklight() {
    std::unique_ptr<DIR, decltype(&closedir)> dir(opendir(kBacklightClass), closedir);

    if (!dir) return "";

    while (struct dirent* entry = readdir(dir.get())) {
        if (entry->d_name[0] == '.') continue;
        return std::string(kBacklightClass) + "/" + entry->d_name;
    }
    return "";
}

#define LIGHT(t) {.id = static_cast<int>(t), .ordinal = 0, .type = t}

const std::vector<HwLight> kLights = {
        LIGHT(LightType::BACKLIGHT),
        LIGHT(LightType::BUTTONS),
};

}  // namespace

Lights::Lights() : mBacklightMax(255) {
    std::string value;
    int max;

    mBacklight = findBacklight();
    if (mBacklight.empty()) {
        LOG(WARNING) << "No backlight device";
    } else if (ReadFileToString(mBacklight + "/max_brightness", &value) &&
               ParseInt(Trim(value), &max) && max > 0) {
        mBacklightMax = max;
    }
    LOG(INFO) << "Backlight " << mBacklight << ", max brightness " << mBacklightMax;
}

ndk::ScopedAStatus Lights::setLightState(int id, const HwLightState& state) {
    switch (static_cast<LightType>(id)) {
        case LightType::BACKLIGHT:
            setBacklight(state);
            break;
        case LightType::BUTTONS:
            setButtons(state);
            break;
        default:
            return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }
    return ndk::ScopedAStatus::ok();
}

ndk::ScopedAStatus Lights::getLights(std::vector<HwLight>* lights) {
    *lights = kLights;
    return ndk::ScopedAStatus::ok();
}

void Lights::setBacklight(const HwLightState& state) {
    if (mBacklight.empty()) return;

    writeInt(mBacklight + "/brightness",
             argbToBrightness(state.color) * mBacklightMax / 0xff);
}

void Lights::setButtons(const HwLightState& state) {
    int value = argbToBrightness(state.color) * kButtonMax / 0xff;

    for (const char* button : kButtons) {
        writeInt(ledPath(button, "brightness"), value);
    }
}

}  // namespace light
}  // namespace hardware
}  // namespace android
}  // namespace aidl
