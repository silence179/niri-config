#!/usr/bin/env bash

swayidle -w \
    timeout 300 'swaylock -f' \
    timeout 600 'niri msg action power-off-monitors' \
    resume      'niri msg action power-off-monitors'\
    timeout 1200 'systemctl suspend'
