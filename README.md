# Device configuration for Galaxy S4 (International)

## Android 16 development status

Experimental LineageOS 23.2 port for GT-I9505. The source builds and reaches
the boot animation, but a completed Android boot has not been verified yet.
This branch is for development and debugging, not a confirmed working release.

The build also needs the Samsung `jf-common` and `qcom-common` device trees,
the `jf` kernel tree, and the matching proprietary files extracted from a
supported device or firmware. Proprietary binaries are not included here.
SELinux is permissive in the current diagnostic build.

Source dependencies for this port:

- [`jf-common`](https://github.com/Dizose/android_device_samsung_jf-common), branch `main`
- [`qcom-common`](https://github.com/Dizose/android_device_samsung_qcom-common), branch `main`
- [`jf` kernel](https://github.com/Dizose/android_kernel_samsung_jf/tree/android-16-wip), branch `android-16-wip`

The current diagnostic ROM also contains local Android platform changes in
ART, Bionic, graphics, init and netd. These repositories alone do not
reproduce the current ROM ZIP. A successful `sys.boot_completed=1` has not
been observed on the phone.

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
