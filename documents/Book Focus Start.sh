#!/bin/sh
# Name: Book Focus Start
cd /mnt/us/extensions/bookfocus || exit 1
[ -s device.json ] && [ -x ./bookfocus ] || exit 1
./bookfocus </dev/null >/dev/null 2>&1 &
