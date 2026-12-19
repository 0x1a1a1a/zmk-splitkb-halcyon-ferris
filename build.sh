# Run with docker compose exec zmk bash -c "cd /zmk-workspace && bash zmk-kyria-rev4/build.sh"

#!/bin/bash
set -e

# Dongle
west build \
    -p always \
    -s zmk/app \
    -d build/dongle \
    -b halcyon_dongle//zmk -- \
    -DSHIELD="halcyon_kyria_dongle mod_cirque_central" \
    -DZMK_CONFIG=/zmk-workspace/zmk-kyria-rev4
cp build/dongle/zephyr/zmk.uf2 zmk-kyria-rev4/firmware_kyria_rev_4_dongle.uf2

# Left as peripheral
west build \
    -p always \
    -s zmk/app \
    -d build/left \
    -b halcyon_wireless//zmk -- \
    -DSHIELD=halcyon_kyria_left \
    -DCONFIG_ZMK_SPLIT_ROLE_CENTRAL=n \
    -DZMK_CONFIG=/zmk-workspace/zmk-kyria-rev4
cp build/left/zephyr/zmk.uf2 zmk-kyria-rev4/firmware_kyria_rev_4_left.uf2

# Right as peripheral (default)
west build \
    -p always \
    -s zmk/app \
    -d build/right \
    -b halcyon_wireless//zmk -- \
    -DSHIELD="halcyon_kyria_right mod_cirque_hw_right" \
    -DZMK_CONFIG=/zmk-workspace/zmk-kyria-rev4
cp build/right/zephyr/zmk.uf2 zmk-kyria-rev4/firmware_kyria_rev_4_right.uf2