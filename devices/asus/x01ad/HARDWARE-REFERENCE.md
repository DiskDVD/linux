# ASUS X01AD hardware reference for Linux 6.19

## Platform

- Device: ASUS ZenFone Max M2, codename X01AD / ASUS_X01A_1.
- SoC family: Qualcomm SDM632 (downstream DT root compatible: `qcom,sdm450`).
- Mainline SoC description: `arch/arm64/boot/dts/qcom/sdm632.dtsi` plus `msm8953.dtsi`.
- PMIC family: PM8953 + PMI632.
- RAM/storage reported by owner: 4 GiB / 64 GiB.
- Legacy single-slot partition layout; no `vendor_boot` or `init_boot` observed.

## Live DTB identifiers

- `model`: Qualcomm Technologies, Inc. SDM632 + PMI632 SOC.
- `compatible`: `qcom,sdm450`.
- `qcom,pmic-id`: `0x010016 0x25 0x0 0x0`.
- Battery profile observed: `qcom,3684136_Asus_ZB632KLcos_4000mAh`.

## Board-specific details found in vendor source

- Display: DSI 720p panel alternatives ILI9881H and INX6301.
- DSI control GPIOs in vendor DTSI: TE GPIO24, panel reset GPIO61, touch reset GPIO64, backlight enable GPIO59.
- Camera board data: CCI/actuator/EEPROM/sensor descriptions in `X01AD-msm8953-camera-sensor-qrd.dtsi`.
- Pinctrl board data: camera and other GPIO states in `X01AD-msm8953-pinctrl.dtsi`.
- Power: PM8953/PMI632 regulator, ADC, charger and battery profiles.
- Thermal: PM8953 VADC channels and case-temperature ADC configuration.
- Reserved memory/QSEECom: downstream definitions in `X01AD-msm8953.dtsi`; these must be reconciled with upstream reserved-memory and Qualcomm SCM/firmware requirements before use.

## Important caveats

These are observations from the supplied image and downstream source, not a verified mainline bring-up. Panel variant must be identified from the actual handset/live DT. GPIO numbers and polarities must be checked against the live DT and schematics. Do not use the vendor reserved-memory map unchanged: its ramoops node label/address comment and `reg` address differ, and memory ownership must be validated.
