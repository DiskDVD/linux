# ASUS X01AD mainline port (Linux 6.19)

This branch is the initial upstream-kernel port workspace for the ASUS
ZenFone Max M2 (X01AD / SDM632).

## Source of hardware data

- Mainline base: `DiskDVD/linux`, Linux 6.19.0, branch `master`.
- Vendor reference: `DiskDVD/android_kernel_asus_X01AD`, branch
  `lineage-23.2-ksu` (Linux 4.9.337).
- Device dumps: `DiskDVD/edk2-msm`, branch `zb633kl-dump`.

The vendor DTS selects `sdm632-X01AD.dtb`, includes the SDM632/SDM450
family description and the X01AD board overlays. The captured boot command
line selects the Inx6301 720p DSI panel and DTBO index 11. The extracted
base DT reports `qcom,sdm450`; Qualcomm's SDM632 is represented by the
SDM450/8953 family in this device tree.

## Current state

- [x] Add an initial mainline DTS using the existing 6.19 MSM8953,
      PM8953, PMI632 and SDM632 descriptions.
- [x] Add an initial Android/ZRAM/NTSYNC config fragment.
- [ ] Port and validate X01AD-specific regulators, GPIOs, pinctrl and
      PMIC wiring against the live DT/DTBO.
- [ ] Port the ILI9881H / INX6301 display and backlight using upstream
      DRM panel bindings (vendor MDSS nodes cannot be copied as-is).
- [ ] Port touchscreen, fingerprint, keys, audio, WLAN and sensors.
- [ ] Validate memory reservations and ramoops against the captured DT.
- [ ] Build and inspect Image/DTB; test boot only via a recoverable
      temporary boot method before writing any partition.
- [ ] Add KernelSU Next only after the mainline kernel boots reliably.

## Important limitations

The first DTS is deliberately a conservative baseline, not a boot-ready
device tree. It does not enable board-specific peripherals or claim that
Android boots. Vendor 4.9 DTS properties and drivers are not automatically
compatible with mainline Linux. The legacy device uses separate boot,
recovery, dtbo and vbmeta partitions; image packaging and verified-boot
handling must be handled separately. Do not flash this build.

## Build fragment

Merge `arch/arm64/configs/x01ad.fragment` into an ARM64/QCOM defconfig.
The fragment is not a complete device defconfig and is not yet a promise
that every option is available or enabled in the resulting .config.
