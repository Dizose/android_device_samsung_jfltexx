#!/usr/bin/env python3
from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.main import ExtractUtils, ExtractUtilsModule

blob_fixups: blob_fixups_user_type = {
    # libandroid.so is not visible to vendor (sphal) on Android 16; the
    # ASensor*/ALooper* symbols libvdis needs are provided by the vendor
    # libsensorndkbridge. Without this camera.vendor.msm8960.so fails to load.
    'vendor/lib/libvdis.so': blob_fixup()
        .replace_needed('libandroid.so', 'libsensorndkbridge.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    "jfltexx",
    "samsung",
    blob_fixups=blob_fixups,
    namespace_imports=["device/samsung/jf-common"],
)

if __name__ == "__main__":
    ExtractUtils.device_with_common(module, "jf-common").run()
