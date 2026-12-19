# X01AD vendor Device Tree reference

Reference snapshot from [DiskDVD/android_kernel_asus_X01AD](https://github.com/DiskDVD/android_kernel_asus_X01AD), branch `lineage-23.2-ksu`.

**Reference only:** these downstream DTSI fragments are not included by the mainline build. They use downstream Qualcomm bindings and must not be blindly included in the active DTB.

The vendor `X01AD-base.dtsi` includes board fragments for MSM8953 reserved memory/QSEECom, audio, camera/CCI, pinctrl, regulators, thermal, PM8953, PMI632, battery and SDM632. The full vendor tree also has ILI9881H and INX6301 720p DSI panel command tables and multiple battery fuel-gauge profiles.

The reference snapshot now preserves the complete X01AD board DTSI set, including the SDM632 board fragment, pinctrl, camera, audio, thermal, PM8953/PMI632 and regulator fragments, both 720p panel command tables, and all four vendor battery profiles. Original GPL-2.0 notices are retained. The source branch is `lineage-23.2-ksu`.

## Verified live-device evidence

The supplied boot image contains an X01AD board DTB with:
- root compatible `qcom,sdm450`
- PMIC identity `0x010016:0x25`
- battery profile compatible/name `qcom,3684136_Asus_ZB632KLcos_4000mAh`
- 720p display configuration and board-specific peripheral nodes.

The DTBO image contains 17 Qualcomm reference-platform entries and no explicitly named X01AD entry. Preserve the stock DTBO partition until bootloader selection IDs are understood.

## Porting rules

1. Keep upstream `msm8953.dtsi`, `sdm632.dtsi`, `pm8953.dtsi` and `pmi632.dtsi` as the active SoC/PMIC base.
2. Port one subsystem at a time to upstream bindings and drivers.
3. Do not copy downstream properties such as `qcom,platform-reset-gpio`, legacy camera graph properties or vendor charger properties into the active DTS without an upstream binding and driver.
4. Verify GPIO polarity, regulator constraints, panel identity, battery profile and reserved-memory ranges against the live DTB and device before enabling.
5. The initial mainline DTS is a SoC-level build baseline, not a bootable device tree yet.
