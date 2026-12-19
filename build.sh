#!/bin/bash

# Run with
# docker compose exec zmk bash -c "cd /zmk-workspace && bash zmk-splitkb-halcyon-ferris/build.sh"


set -e


OUT_DIR="zmk-splitkb-halcyon-ferris/firmware"
mkdir -p "$OUT_DIR"


# Dongle
west build \
    -p always \
    -s zmk/app \
    -d build/dongle \
    -b halcyon_dongle//zmk -- \
    -DSHIELD=halcyon_ferris_dongle \
    -DZMK_CONFIG=/zmk-workspace/zmk-splitkb-halcyon-ferris \
    -DKEYMAP_FILE=/zmk-workspace/zmk-splitkb-halcyon-ferris/splitkb_halcyon_ferris.keymap

# Left as peripheral
west build \
    -p always \
    -s zmk/app \
    -d build/left \
    -b halcyon_wireless//zmk -- \
    -DSHIELD=halcyon_ferris_left \
    -DCONFIG_ZMK_SPLIT_ROLE_CENTRAL=n \
    -DZMK_CONFIG=/zmk-workspace/zmk-splitkb-halcyon-ferris \
    -DKEYMAP_FILE=/zmk-workspace/zmk-splitkb-halcyon-ferris/splitkb_halcyon_ferris.keymap


# Right as peripheral
west build \
    -p always \
    -s zmk/app \
    -d build/right \
    -b halcyon_wireless//zmk -- \
    -DSHIELD=halcyon_ferris_right \
    -DCONFIG_ZMK_SPLIT_ROLE_CENTRAL=n \
    -DZMK_CONFIG=/zmk-workspace/zmk-splitkb-halcyon-ferris \
    -DKEYMAP_FILE=/zmk-workspace/zmk-splitkb-halcyon-ferris/splitkb_halcyon_ferris.keymap


# Settings reset for dongle
west build \
    -p always \
    -s zmk/app \
    -d build/reset_dongle \
    -b halcyon_dongle//zmk -- \
    -DSHIELD=settings_reset \
    -DZMK_EXTRA_MODULES="/zmk-workspace/zmk-halcyon-module"


# Settings reset for wireless halves
west build \
    -p always \
    -s zmk/app \
    -d build/reset_wireless \
    -b halcyon_wireless//zmk -- \
    -DSHIELD=settings_reset \
    -DZMK_EXTRA_MODULES="/zmk-workspace/zmk-halcyon-module"


cp build/dongle/zephyr/zmk.uf2 "$OUT_DIR/firmware_dongle.uf2"
cp build/left/zephyr/zmk.uf2 "$OUT_DIR/firmware_unit_left.uf2"
cp build/right/zephyr/zmk.uf2 "$OUT_DIR/firmware_unit_right.uf2"
cp build/reset_wireless/zephyr/zmk.uf2 "$OUT_DIR/firmware_reset_units.uf2"
cp build/reset_dongle/zephyr/zmk.uf2 "$OUT_DIR/firmware_reset_dongle.uf2"