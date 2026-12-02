# meta-yoctoberry — Custom Yocto 6.0 LTS (Wrynose) Layer for Raspberry Pi

`meta-yoctoberry` provides custom distros, rootfs size-reduction classes, fast-boot configuration, custom images, and the default build configuration (`conf/*` and `setup-env.sh`) for the **Yoctoberry-Pi** project (`https://github.com/PREMjITHT/yoctoberry-pi`).

## Layer Contents

- **`conf/`**
  - `layer.conf` — Layer definition (`priority = 10`, compatible with `wrynose`)
  - `bblayers.conf` & `local.conf` — Default portable build configuration copied into `build/conf/`
  - `distro/yoctoberry-tiny.conf` — Minimal footprint embedded distribution
  - `distro/yoctoberry-prod.conf` — Hardened systemd production distribution
- **`classes/`**
  - `yoctoberry-rootfs-slim.bbclass` — Strips docs, manpages, locales, static archives, and package cache from rootfs
  - `yoctoberry-buildinfo.bbclass` — Stamps release metadata into `/etc/yoctoberry-release`
- **`recipes-core/images/`**
  - `yoctoberry-image-minimal.bb` — Ultra-slim console image
  - `yoctoberry-image-iot.bb` — Headless IoT image with Wi-Fi/BT, Dropbear SSH, I2C/GPIO tools, and `yb-status`
- **`recipes-support/yb-status/`**
  - `yb-status_1.0.bb` — Installs `/usr/bin/yb-status` to inspect Raspberry Pi SoC temperature, CPU frequency, memory, and rootfs usage
- **`recipes-support/sysledctl/`**
  - `sysledctl_0.1.0.bb` — Builds and packages `libsysled` and the `sysledctl` LED colour/pattern control CLI from [`PREMjITHT/sysledctl`](https://github.com/PREMjITHT/sysledctl)
- **`recipes-bsp/bootfiles/`**
  - `rpi-config_git.bbappend` — Enables fast-boot (`disable_splash=1`, `boot_delay=0`) in `config.txt`
- **`setup-env.sh`** — Multi-board build environment setup script linked to workspace root by `repo sync`
