# ==============================================================================
# yoctoberry-buildinfo.bbclass
# Writes Yoctoberry-Pi build metadata to /etc/yoctoberry-release in the rootfs
# ==============================================================================

ROOTFS_POSTPROCESS_COMMAND:append = " yoctoberry_write_buildinfo;"

yoctoberry_write_buildinfo() {
    cat > ${IMAGE_ROOTFS}${sysconfdir}/yoctoberry-release <<EOF
YOCTOBERRY_RELEASE="6.0-wrynose"
YOCTOBERRY_MACHINE="${MACHINE}"
YOCTOBERRY_DISTRO="${DISTRO}"
YOCTOBERRY_IMAGE="${IMAGE_BASENAME}"
YOCTOBERRY_DATETIME="${DATETIME}"
EOF
}
