SUMMARY = "Yoctoberry-Pi ultra-slim minimal console image for Raspberry Pi"
LICENSE = "MIT"

inherit core-image yoctoberry-rootfs-slim yoctoberry-buildinfo

IMAGE_INSTALL = "packagegroup-core-boot ${CORE_IMAGE_EXTRA_INSTALL} yb-status"
IMAGE_LINGUAS = ""

# Keep rootfs overhead minimal
IMAGE_OVERHEAD_FACTOR = "1.1"
IMAGE_ROOTFS_EXTRA_SPACE = "4096"
