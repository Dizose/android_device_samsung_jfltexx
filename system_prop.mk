PRODUCT_SYSTEM_PROPERTIES += ro.apexd.legacy_verity_args=true

# Keep bounded logs across reboots on debug port builds so boot failures can be diagnosed.
ifneq ($(filter eng userdebug,$(TARGET_BUILD_VARIANT)),)
PRODUCT_SYSTEM_PROPERTIES += persist.logd.logpersistd=logcatd
endif

# The installed EGL and GLES libraries use the _adreno suffix.
# The mainline kernel build uses Mesa instead (jf-common/mainline/mainline.mk).
ifneq ($(JF_MAINLINE_KERNEL),true)
PRODUCT_VENDOR_PROPERTIES += ro.hardware.egl=adreno
endif

# Vendor security patch level
PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.build.vendor_security_patch=2017-08-01

# RIL
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.default_network=9
