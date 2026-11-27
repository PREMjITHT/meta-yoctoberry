#!/bin/sh
# ==============================================================================
# Yoctoberry-Pi (meta-yoctoberry): Yocto 6.0 LTS (Wrynose) Environment Setup
# Supports all Raspberry Pi targets provided by meta-raspberrypi.
#
# Usage:
#   source setup-env.sh [machine] [build-dir]
#   source setup-env.sh -m <machine> [-d <distro>] [-b <build-dir>]
#   source setup-env.sh --list-machines
# ==============================================================================

RPI_MACHINE_DIR="sources/meta-raspberrypi/conf/machine"
META_YOCTOBERRY_CONF="sources/meta-yoctoberry/conf"
DEFAULT_MACHINE="raspberrypi3-64"
BUILD_DIR="build"
REQUESTED_MACHINE="${MACHINE:-}"
REQUESTED_DISTRO="${DISTRO:-}"

list_rpi_machines() {
    echo "================================================================================"
    echo " Available Raspberry Pi Machines (${RPI_MACHINE_DIR}):"
    echo "--------------------------------------------------------------------------------"
    if [ -d "${RPI_MACHINE_DIR}" ]; then
        for f in "${RPI_MACHINE_DIR}"/*.conf; do
            m=$(basename "$f" .conf)
            desc=$(grep "^#@DESCRIPTION:" "$f" 2>/dev/null | sed 's/^#@DESCRIPTION:[[:space:]]*//')
            printf "   * %-26s %s\n" "${m}" "${desc}"
        done
    else
        echo "   (Run 'repo sync' first to populate ${RPI_MACHINE_DIR})"
    fi
    echo "================================================================================"
}

# Parse arguments
while [ $# -gt 0 ]; do
    case "$1" in
        -l|--list|--list-machines)
            list_rpi_machines
            return 0 2>/dev/null || exit 0
            ;;
        -h|--help)
            echo "Usage: source setup-env.sh [machine] [build-dir]"
            echo "       source setup-env.sh -m <machine> [-d <distro>] [-b <build-dir>]"
            echo "       source setup-env.sh --list-machines"
            return 0 2>/dev/null || exit 0
            ;;
        -m|--machine)
            shift
            REQUESTED_MACHINE="$1"
            ;;
        -d|--distro)
            shift
            REQUESTED_DISTRO="$1"
            ;;
        -b|--build-dir)
            shift
            BUILD_DIR="$1"
            ;;
        *)
            if [ -f "${RPI_MACHINE_DIR}/$1.conf" ]; then
                REQUESTED_MACHINE="$1"
            else
                BUILD_DIR="$1"
            fi
            ;;
    esac
    shift
done

if [ ! -f "sources/openembedded-core/oe-init-build-env" ]; then
    echo " [ERROR] sources/openembedded-core/oe-init-build-env not found!"
    echo " [INFO]  Run 'repo sync' first to fetch all required layers."
    return 1 2>/dev/null || exit 1
fi

# Validate requested machine if specified
if [ -n "${REQUESTED_MACHINE}" ] && [ ! -f "${RPI_MACHINE_DIR}/${REQUESTED_MACHINE}.conf" ]; then
    echo " [ERROR] Unknown Raspberry Pi machine '${REQUESTED_MACHINE}'."
    list_rpi_machines
    return 1 2>/dev/null || exit 1
fi

# Populate ${BUILD_DIR}/conf from sources/meta-yoctoberry/conf if not present
if [ -d "${META_YOCTOBERRY_CONF}" ]; then
    mkdir -p "${BUILD_DIR}/conf"
    if [ ! -f "${BUILD_DIR}/conf/local.conf" ]; then
        cp -f "${META_YOCTOBERRY_CONF}/local.conf" "${BUILD_DIR}/conf/local.conf"
        echo " [INFO] Copied default local.conf from ${META_YOCTOBERRY_CONF}/"
    fi
    cp -f "${META_YOCTOBERRY_CONF}/bblayers.conf" \
          "${META_YOCTOBERRY_CONF}/conf-notes.txt" \
          "${META_YOCTOBERRY_CONF}/conf-summary.txt" \
          "${BUILD_DIR}/conf/"
fi

# Update MACHINE in ${BUILD_DIR}/conf/local.conf if requested
if [ -n "${REQUESTED_MACHINE}" ] && [ -f "${BUILD_DIR}/conf/local.conf" ]; then
    if grep -q '^MACHINE[[:space:]]*??\?=' "${BUILD_DIR}/conf/local.conf"; then
        sed -i "s|^MACHINE[[:space:]]*??\?=.*|MACHINE ??= \"${REQUESTED_MACHINE}\"|" "${BUILD_DIR}/conf/local.conf"
    else
        echo "MACHINE ??= \"${REQUESTED_MACHINE}\"" >> "${BUILD_DIR}/conf/local.conf"
    fi
fi

# Update DISTRO in ${BUILD_DIR}/conf/local.conf if requested
if [ -n "${REQUESTED_DISTRO}" ] && [ -f "${BUILD_DIR}/conf/local.conf" ]; then
    if grep -q '^DISTRO[[:space:]]*??\?=' "${BUILD_DIR}/conf/local.conf"; then
        sed -i "s|^DISTRO[[:space:]]*??\?=.*|DISTRO ?= \"${REQUESTED_DISTRO}\"|" "${BUILD_DIR}/conf/local.conf"
    else
        echo "DISTRO ?= \"${REQUESTED_DISTRO}\"" >> "${BUILD_DIR}/conf/local.conf"
    fi
fi

# Read active MACHINE from local.conf
ACTIVE_MACHINE="${REQUESTED_MACHINE}"
if [ -z "${ACTIVE_MACHINE}" ] && [ -f "${BUILD_DIR}/conf/local.conf" ]; then
    ACTIVE_MACHINE=$(sed -n 's/^MACHINE[[:space:]]*??\?=[[:space:]]*"\([^"]*\)".*/\1/p' "${BUILD_DIR}/conf/local.conf" | tail -n 1)
fi
ACTIVE_MACHINE="${ACTIVE_MACHINE:-${DEFAULT_MACHINE}}"

echo "================================================================================"
echo " [INFO] Yoctoberry-Pi: Yocto 6.0 LTS (Wrynose) Build Environment"
echo " [INFO] Build Directory : ${BUILD_DIR}"
echo " [INFO] Target Machine  : ${ACTIVE_MACHINE}"
echo " [INFO] Custom Layer    : sources/meta-yoctoberry"
echo " [INFO] Tip             : Run 'source setup-env.sh <machine>' to switch boards"
echo "                          or 'source setup-env.sh --list-machines' to view all."
echo "================================================================================"

# Unset positional parameters before sourcing oe-init-build-env
set -- "${BUILD_DIR}"
. sources/openembedded-core/oe-init-build-env "${BUILD_DIR}"
