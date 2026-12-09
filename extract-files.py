#!/usr/bin/env python3
from extract_utils.main import ExtractUtils, ExtractUtilsModule

module = ExtractUtilsModule(
    "jfltexx",
    "samsung",
    namespace_imports=["device/samsung/jf-common"],
)

if __name__ == "__main__":
    ExtractUtils.device_with_common(module, "jf-common").run()
