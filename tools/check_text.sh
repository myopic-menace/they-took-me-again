#!/bin/bash
# Reads every word on every page while a robot plays, and says which are tiny, cut off, off the edge,
# on top of each other or hard to read, which numbers can't be right, and which pages have no way back.
# tools/check_text.sh "name --from=after --cases" ... plays only those parts of tools/play_through.sh.
# Cards and people are dealt afresh each time, so run it more than once. DEAL=1 always deals the same.
# LARGE=1 plays with large text, and says as well what comes out of its box.
# What it finds is in build/text.txt, and it fails if there's anything there that isn't in tools/text_is_fine.txt.
set -uo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
COPY=$(mktemp -d)
cp -r game "$COPY/game"
python3 - "$COPY/game" "${DEAL:-}" "${LARGE:-}" <<'PY' || exit 1
import glob, re, sys
root = sys.argv[1]
for f in glob.glob(root + "/*.gd") + glob.glob(root + "/extras/*.gd"):
    s = was = open(f).read()
    for a, b in (("draw_string", "s"), ("draw_multiline_string", "m"), ("draw_set_transform_matrix", "x"), ("draw_set_transform", "t"),
                 ("draw_rect", "r"), ("draw_texture_rect", "p"), ("draw_texture_rect_region", "q"), ("draw_circle", "o"), ("draw_colored_polygon", "g"), ("draw_style_box", "b")):
        if not f.endswith("/solid.gd"): # it has a draw_rect and the rest of its own, and Ink knows
            s = re.sub(r"(?<![\w.])%s\(" % a, "Ink.%s(self, " % b, s)
        s = re.sub(r"(?<![\w.])([A-Za-z_]\w*)\.%s\(" % a, r"Ink.%s(\1, " % b, s)
    if f.endswith("/mini.gd"):
        s = s.replace("	_clicks()\n	queue_redraw()\n", "	_clicks()\n	queue_redraw()\n	if t > 0.1 and Engine.get_process_frames() % 4 == 0: Ink.look(self, Ink.name_of(self))\n", 1)
    if f.endswith("/game.gd"):
        s = s.replace("func _ready() -> void:\n", "func _ready() -> void:\n	get_window().size = Vector2i(1280, 800)\n" + ("	seed(%d)\n" % int(sys.argv[2]) if sys.argv[2] else "") + ("	Settings.large = true\n	Settings.apply()\n" if sys.argv[3] else ""), 1)
        s = s.replace("		else: m.robot = true\n", "		elif is_page(m): Ink.way_back(m)\n		else: m.robot = true\n", 1)
        s = s.replace('		await _robot.seen("say")\n', '		await _robot.seen("say")\n		Ink.look(ui.talk, "talk")\n', 1)
        s = s.replace('		await _robot.seen("ask")\n', '		await _robot.seen("ask")\n		Ink.look(ui.talk, "ask")\n		Ink.look(ui.notes, "clues")\n		Ink.look(ui.goal_box, "goal")\n		Ink.look(ui.case_box, "case")\n		Ink.look(ui.toasts, "news")\n', 1)
    if s != was: open(f, "w").write(s)
assert "Ink.look" in open(root + "/mini.gd").read() and all(k in open(root + "/game.gd").read() for k in ("Ink.way_back", "ui.talk", "\"ask\"", "Vector2i(1280, 800)"))
PY
HOME=$COPY godot --headless --path "$COPY/game" --import > build/import.log 2>&1
if grep "Parse Error" build/import.log; then echo "It does not load with Ink in it"; exit 1; fi # or every part of it waits ten minutes for nothing
part() { # name, options
  local home; home=$(mktemp -d)
  HOME=$home XDG_DATA_HOME=$home timeout "${SECS:-1700}" godot --headless --path "$COPY/game" --fixed-fps 30 -- --robot "${@:2}" > "build/text-$1.log" 2>&1
  grep -q "ROBOT DONE" "build/text-$1.log" || echo "INK $1: DIDN'T GET TO THE END" >> "build/text-$1.log"
  echo "$1: $(grep -c '^INK' "build/text-$1.log") things"
}
if [ $# = 0 ]; then # the story, every case, every small game there is, and whatever has a test of its own
  set -- "cases1 --from=after --cases --half=1" "cases2 --from=after --cases --half=2" "cases3 --from=after --cases --half=3" "cases4 --from=after --cases --half=4" \
    "story1 --until=arrive" "story2 --from=arrive" "claus --claus" "fumble --fumble" "web --from=after --web" "petty --from=after --petty" "chairs --from=after --chairs" "daily --from=after --daily" "dreams --from=after --dreams" "air --from=after --air"
  for f in game/extras/*.gd; do grep -q "^static func robot(" "$f" && f=$(basename "$f" .gd) && set -- "$@" "$f --from=after --extra=$f"; done
fi
if [ -n "${SHARD:-}" ]; then # SHARD=2/3 plays the second third of it
  mine=()
  i=0; for q in "$@"; do [ $((i++ % ${SHARD#*/} + 1)) = "${SHARD%/*}" ] && mine+=("$q"); done
  set -- "${mine[@]}"
fi
rm -f build/text-*.log
for q in "$@"; do
  while [ "$(jobs -rp | wc -l)" -ge "$(nproc)" ]; do wait -n; done
  # shellcheck disable=SC2086
  part $q &
done
wait
for q in "$@"; do cat "build/text-${q%% *}.log"; done | grep '^INK' | sort -u | grep -vFf tools/text_is_fine.txt > build/text.txt
cat build/text.txt
grep -h -A2 'SCRIPT ERROR' build/text-*.log | head
rm -rf "$COPY"
[ ! -s build/text.txt ]
