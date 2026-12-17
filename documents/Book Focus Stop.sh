#!/bin/sh
# Name: Book Focus Stop
cd /mnt/us/extensions/bookfocus || exit 1
[ -s device.json ] && [ ! -L stop.request ] || exit 1
: > stop.request
