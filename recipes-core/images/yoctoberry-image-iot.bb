SUMMARY = "Yoctoberry-Pi headless IoT & connected image for Raspberry Pi"
DESCRIPTION = "Includes Wi-Fi/BT firmware, Dropbear SSH server, I2C/GPIO tools, and yb-status health monitor"
LICENSE = "MIT"

require recipes-core/images/core-image-base.bb
inherit yoctoberry-rootfs-slim yoctoberry-buildinfo

IMAGE_FEATURES:append = " ssh-server-dropbear"

IMAGE_INSTALL:append = " \
    yb-status \
    i2c-tools \
    libgpiod-tools \
    wpa-supplicant \
"
