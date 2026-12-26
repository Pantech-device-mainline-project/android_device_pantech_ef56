Copyright 2019, SKY VEGA Dev Team

Device Tree For PANTECH SKY VEGA LTE-A
=======================================

Basic   | Spec Sheet
-------:|:-------------------------
CPU     | Quad-core 2265 MHz Krait 400
CHIPSET | Qualcomm Snapdragon 800
GPU     | Adreno 330
Display | 5.6" Natural IPS Pro Full HD Display (1920 x 1080)
Memory  | 2GB RAM
Storage | 16GB
MicroSD | Up to 256 GB
Battery | 3,150mAh
Dimensions | 153.4 x 78.3 x 10.5mm 178.5 (BLACK), 181.7 (WHITE)
Camera  | 13M / 2.1M FULL HD


![SKY VEGA LTE-A](https://github.com/rlawoehd187/device_images/blob/main/LTE-A.jpeg?raw=true "SKY VEGA LTE-A")

Mainline kernel (lineage-19.1)
------------------------------

This branch boots LineageOS 19.1 on the mainline Linux 7.4 kernel of
`kernel/pantech/msm8974`, with DRM/KMS (drm_hwcomposer), minigbm and Mesa
freedreno instead of the downstream display and GPU blobs. The common
setup of the mainline devices is in `device/pantech/msm8974-common`
(`TARGET_PANTECH_MAINLINE` keeps its downstream HALs out of the build).

Kernel build requirements:

- The clang 18 (`clang-r510928`) of the AOSP kernel prebuilts in
  `prebuilts/clang/kernel/aosp/linux-x86`.
- A host Rust toolchain (rustup stable) and bindgen: ashmem is the Rust
  driver. Override the paths with `MSM8974_RUST_TOOLCHAIN` and `MSM8974_BINDGEN`.
- Where the prebuilt clang 12 finds no host GCC, pass the host compilers with
  absolute paths, for example
  `export MSM8974_KERNEL_HOST_FLAGS="HOSTCC=$(command -v gcc) HOSTCXX=$(command -v g++)"`.

The stock aboot reads a QCDT `dt.img`; `dtbtool_ef56` packs the DTB of the
EF56S, for every msm-id and board-id pair it lists.
