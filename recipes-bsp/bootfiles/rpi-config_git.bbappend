# Fast-boot optimizations for Raspberry Pi config.txt
YOCTOBERRY_FAST_BOOT ?= "1"

do_deploy:append() {
    if [ "${YOCTOBERRY_FAST_BOOT}" = "1" ]; then
        echo "" >> ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/config.txt
        echo "# Yoctoberry-Pi Fast Boot Settings" >> ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/config.txt
        echo "disable_splash=1" >> ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/config.txt
        echo "boot_delay=0" >> ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/config.txt
    fi
}
