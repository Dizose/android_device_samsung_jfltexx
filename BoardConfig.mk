# Copyright (C) 2013-2016 The CyanogenMod Project
# Copyright (C) 2017-2019 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Inherit from jf-common
-include device/samsung/jf-common/BoardConfigCommon.mk

# Inherit from proprietary vendor
include vendor/samsung/jfltexx/BoardConfigVendor.mk

# Assert
TARGET_OTA_ASSERT_DEVICE := jflte,jfltecan,jfltetmo,jfltexx,jgedlte

# Kernel
ifneq ($(JF_MAINLINE_KERNEL),true)
# kernel/samsung/jf implements ARM syscall 385 even on Linux 3.4.
BOARD_KERNEL_CMDLINE += androidboot.jf_memfd_backport=1
endif
ifneq ($(filter eng userdebug,$(TARGET_BUILD_VARIANT)),)
BOARD_KERNEL_CMDLINE += androidboot.s4_bootdiag=1
else
BOARD_KERNEL_CMDLINE += androidboot.s4_bootdiag=0
endif
# LineageOS 23.2 merges variant settings through kernel config fragments.
# The fragment is for the 3.4 kernel (MACH_JF_EUR, ES325 firmware); the
# mainline kernel describes the board in its device tree instead.
ifneq ($(JF_MAINLINE_KERNEL),true)
TARGET_KERNEL_CONFIG_EXT += device/samsung/jfltexx/configs/kernel/jfltexx.config
endif

# This device has no standalone vendor partition; keep kernel modules in system.
# The mainline kernel installs them to /vendor/lib/modules (in system too),
# where ueventd loads them by modalias.
ifneq ($(JF_MAINLINE_KERNEL),true)
NEED_KERNEL_MODULE_SYSTEM := true
endif
