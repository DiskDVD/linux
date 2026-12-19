# X01AD mainline port plan

## Current state

- [x] Add an initial SDM632/PM8953/PMI632 DTS baseline.
- [x] Add the X01AD DTB to the Qualcomm DTB Makefile.
- [x] Add a manual GitHub Actions build for ARM64 Image + DTBs.
- [x] Preserve initial vendor DTSI reference material.
- [x] Document the live DTB identifiers and board wiring recovered from the owner's boot image.
- [ ] Validate the generated DTB with dtc/fdtget and schema checks.
- [ ] Port regulators and PMIC settings to upstream bindings.
- [ ] Port display/panel and backlight using upstream DRM/DSI bindings.
- [ ] Port touchscreen and fingerprint GPIO/reset/interrupt wiring.
- [ ] Port storage, USB, WLAN/BT and modem-related board resources.
- [ ] Port audio codec and sound card.
- [ ] Port camera sensors/CCI only after matching upstream camera drivers are identified.
- [ ] Reconcile reserved memory, QSEECom, SCM and remoteproc with the live firmware map.
- [ ] Validate thermal zones, battery gauge and charger with upstream drivers.
- [ ] Build modules and Android boot packaging only after the DTB is credible.
- [ ] Test by temporary boot, if bootloader supports it; otherwise use a fully recoverable flash plan.

## Why vendor DTSI is not included directly

The downstream tree uses Qualcomm MDSS, camera, audio, charger, thermal and regulator properties/drivers that are not equivalent to upstream Linux 6.19 bindings. Including the whole downstream DTSI stack may compile syntactically but would produce a tree whose devices have no matching upstream drivers, or fail schema validation. This port therefore keeps the first DTB conservative and tracks each subsystem explicitly.

## Bring-up order

1. UART/earlycon and memory/reserved-memory correctness.
2. CPU/interrupt controller/timers, clocks, RPM/PMIC and thermal.
3. eMMC/UFS (confirm actual storage controller) and root filesystem.
4. Display + touch.
5. USB, Wi-Fi/BT, audio, sensors, cameras.
6. Android-specific interfaces, modules and boot image integration.

A successful `Image` compilation is not evidence that the phone can boot it.
