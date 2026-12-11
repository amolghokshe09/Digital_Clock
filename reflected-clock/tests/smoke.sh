#!/bin/sh
set -eu
pkg=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
t=$(mktemp -d)
trap 'rm -rf -- "$t"' EXIT
mkdir -m 700 "$t/run" "$t/home" "$t/test"
cp "$pkg"/src/*.qml "$pkg/tests/Probe.qml" "$t/test/"
cd "$t/test"
env -i PATH="$PATH" HOME="$t/home" XDG_RUNTIME_DIR="$t/run" QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software LC_ALL=C timeout 10 "${QML:-/usr/lib/qt6/bin/qml}" Probe.qml
python - <<'PY'
from PIL import Image
im = Image.open('face.png').convert('RGBA')
a = im.getchannel('A')
assert im.size == (275, 120)
assert a.getpixel((274, 119)) == 0
for left, right, baseline in [(0,50,27),(52,102,27),(104,120,35),(122,172,27),(174,224,27)]:
    split = baseline + (50 if right-left == 16 else 64)
    assert a.crop((left,baseline,right,split)).getextrema()[1] > 200
    assert 0 < a.crop((left,split,right,116)).getextrema()[1] < 180
print('PASS: 11:58 PM clock face, transparent background and five reflected tiles (offscreen)')
PY
