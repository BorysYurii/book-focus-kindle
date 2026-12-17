#!/bin/sh
# Name: Book Focus Start
if [ ! -e /mnt/us/extensions/bookfocus ]; then
  exec mkdir /mnt/us/bookfocus-ready-v1
fi
cd /mnt/us/extensions/bookfocus || exit 1
[ -s device.json ] && [ -x ./bookfocus ] || exit 1
./bookfocus </dev/null >/dev/null 2>&1 &
