# ==============================================================================
# yoctoberry-rootfs-slim.bbclass
# Rootfs size-reduction post-processing class for Raspberry Pi images.
#
# Inherit in an image recipe or via IMAGE_CLASSES += "yoctoberry-rootfs-slim"
# ==============================================================================

# Avoid installing locale translations by default
IMAGE_LINGUAS ?= ""

# Drop package-management metadata when not explicitly requested
ROOTFS_POSTPROCESS_COMMAND:append = " yoctoberry_slim_rootfs;"

yoctoberry_slim_rootfs() {
    bbnote "yoctoberry-rootfs-slim: Pruning documentation, manpages, locales, and static archives..."

    # Remove documentation, manpages, info pages, and gtk-doc
    rm -rf ${IMAGE_ROOTFS}${datadir}/doc \
           ${IMAGE_ROOTFS}${datadir}/man \
           ${IMAGE_ROOTFS}${datadir}/info \
           ${IMAGE_ROOTFS}${datadir}/gtk-doc \
           ${IMAGE_ROOTFS}${datadir}/locale

    # Remove leftover static libraries (.a) and libtool archives (.la) if present
    find ${IMAGE_ROOTFS}${libdir} ${IMAGE_ROOTFS}${base_libdir} \
         \( -name "*.a" -o -name "*.la" \) -delete 2>/dev/null || true

    # Clear package cache / temporary directories in rootfs
    rm -rf ${IMAGE_ROOTFS}${localstatedir}/cache/* \
           ${IMAGE_ROOTFS}${localstatedir}/lib/opkg/lists/*
}
