# Device configuration for Galaxy S4 (International)

## Android 16 development status

Experimental LineageOS 23.2 (Android 16) port for GT-I9505.
**Boot is confirmed**: the phone reaches `sys.boot_completed=1` and the home
screen in about 2–2.5 minutes, and stays up. It is a work in progress, not a
stable release. SELinux is permissive.

Status as tested on a GT-I9505 (December 2026):

| Area | Status | Notes |
| :--- | :--- | :--- |
| Boot / UI | ✅ Confirmed | Home screen, launcher, settings, adb |
| Wi-Fi | ✅ Confirmed | 2.4/5 GHz, DHCP; 4 min of 1080p streaming without a drop (SDIO capped at SDR50 96 MHz) |
| Bluetooth | ✅ Turns on | Adapter on, HIDL 1.1 service; pairing/audio not tested, the Bluetooth app crashed once at boot |
| Audio | ✅ Confirmed | Speaker playback, UI and touch sounds |
| Camera | ⚠️ Partial | Both cameras (back + front) detected and open, preview frames arrive via the HAL3on1 adapter; photo/video capture not verified |
| Sensors | ✅ Detected | Accelerometer, gyroscope, magnetometer, barometer, proximity, RGB light, humidity, temperature, step counter |
| NFC | ✅ Turns on | Reading tags not tested |
| Mobile radio | ⚠️ Partial | Modem starts, AIDL radio HAL registers, emergency-only service without a SIM. Calls, SMS and mobile data with a SIM are **not tested** |
| GPS | ❔ Not tested | GNSS HAL 1.0 loads, provider enabled; no fix verified |
| Video playback | ⚠️ Slow | Hardware decoder is H.264 only; YouTube in the browser uses VP9 in software (~10 fps at 1080p) |
| GApps / Magisk | ✅ Confirmed | MindTheGapps 16.0 arm and Magisk 31.1 install and run; 2 GB RAM is tight |

Extra features: S4 Kernel app (CPU/GPU/IO tuning with a boot guard),
optional 1998/2106 MHz CPU steps (off by default), 1 GiB zram.

Source dependencies for this port:

- [`jf-common`](https://github.com/Dizose/android_device_samsung_jf-common), branch `main`
- [`qcom-common`](https://github.com/Dizose/android_device_samsung_qcom-common), branch `main`
- [`jf` kernel](https://github.com/Dizose/android_kernel_samsung_jf/tree/android-16-wip), branch `android-16-wip`
- Platform patches (ART, Bionic, init, netd, frameworks, libmeminfo, ...):
  `jf-common/patches/`, one `git diff` per source project

Proprietary binaries are not included; extract them from a supported device
or firmware.

## Spec Sheet

| Feature                 | Specification                     |
| :---------------------- | :-------------------------------- |
| CPU                     | Quad-core 1.9 GHz Krait 300       |
| Chipset                 | Qualcomm APQ8064T Snapdragon 600  |
| GPU                     | Adreno 320                        |
| Memory                  | 2 GB                              |
| Shipped Android Version | 4.2.2                             |
| Storage                 | 16 GB                             |
| MicroSD                 | Up to 64GB                        |
| Battery                 | 2600 mAh                          |
| Dimensions              | 136.6 x 69.8 x 7.9 mm             |
| Display                 | 1080 x 1920 pixels, Super AMOLED  |
| Rear Camera             | 13 MP, LED flash                  |
| Front Camera            | 2 MP                              |
| Release Date            | March 2013                        |

## Device Picture

![Galaxy S4](http://cdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s-4-i9500-black-mist.jpg "Galaxy S4")

## Copyright

```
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
