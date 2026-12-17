#!/bin/sh
# Exercise only a fixture on the host. Never access a real Kindle.
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for action in Start Stop; do
  src="documents/Book Focus $action.sh"
  sh -n "$src"
  grep -qx 'cd /mnt/us/extensions/bookfocus || exit 1' "$src"
  sed 's@/mnt/us@$READER@g' "$src" > "$work/$action.sh"
  if grep -q '/mnt/us' "$work/$action.sh"; then exit 1; fi
done
READER="$work/reader"
export READER
FIXTURE="$READER/extensions/bookfocus"
mkdir "$READER"
# On an app-capable reader the first tap only signals that Start ran.
sh "$work/Start.sh"
test -d "$READER/bookfocus-ready-v1"
test "$(ls -A "$READER")" = bookfocus-ready-v1
test -z "$(ls -A "$READER/bookfocus-ready-v1")"
if sh "$work/Start.sh" 2>/dev/null; then exit 1; fi
rmdir "$READER/bookfocus-ready-v1"
printf '%s' keep > "$READER/bookfocus-ready-v1"
if sh "$work/Start.sh" 2>/dev/null; then exit 1; fi
test "$(cat "$READER/bookfocus-ready-v1")" = keep
mkdir -p "$FIXTURE"
if sh "$work/Start.sh" || sh "$work/Stop.sh"; then exit 1; fi
printf '%s\n' '{}' > "$FIXTURE/device.json"
if sh "$work/Start.sh"; then exit 1; fi
printf '%s\n' '#!/bin/sh' 'echo ok > started' > "$FIXTURE/bookfocus"
chmod +x "$FIXTURE/bookfocus"
sh "$work/Start.sh"
i=0
while [ ! -s "$FIXTURE/started" ] && [ "$i" -lt 30 ]; do
  sleep 0.1
  i=$((i + 1))
done
test "$(cat "$FIXTURE/started")" = ok
ln -s device.json "$FIXTURE/stop.request"
if sh "$work/Stop.sh"; then exit 1; fi
test "$(cat "$FIXTURE/device.json")" = '{}'
unlink "$FIXTURE/stop.request"
sh "$work/Stop.sh"
test -f "$FIXTURE/stop.request"
bytes=$(cat documents/*.sh | wc -c | tr -d ' ')
test "$bytes" -le 512
echo "Passed. Setup, Start and Stop work in an isolated folder ($bytes bytes combined)."
