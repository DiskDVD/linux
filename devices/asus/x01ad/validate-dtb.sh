#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail

dtb="${1:-arch/arm64/boot/dts/qcom/sdm632-asus-x01ad.dtb}"
test -s "$dtb"

model="$(fdtget -t s "$dtb" / model)"
compat="$(fdtget -t s "$dtb" / compatible)"

echo "DTB: $dtb"
echo "model: $model"
echo "compatible: $compat"

grep -Fq "ASUS ZenFone Max M2 (X01AD)" <<<"$model"
grep -Fq "asus,x01ad" <<<"$compat"
grep -Fq "qcom,sdm450" <<<"$compat"

echo "X01AD DTB root checks passed."
