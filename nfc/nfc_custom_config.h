/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * What the libnfc-nxp writes to the PN544 at every start, as the stock
 * firmware of the EF56 left it: the 19.2 MHz of the PMIC, asked for on the
 * CLKREQ pin, and no crystal.
 */
#ifndef NFC_CUSTOM_CONFIG_H
#define NFC_CUSTOM_CONFIG_H

#define NXP_DEFAULT_CLK_REQUEST 0x01U
#define NXP_DEFAULT_INPUT_CLK 0x02U
#define NFC_DEV_HWCONF_DEFAULT 0x3CU

#endif /* NFC_CUSTOM_CONFIG_H */
