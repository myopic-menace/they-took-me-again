#!/bin/bash
# A robot plays the whole story, and every town case, start to finish. tools/play_through.sh [built game]
# SHARD=2/6 plays only the second sixth of it, for several computers at once.
set -uo pipefail
cd "$(dirname "$0")/.."
if [ -n "${1:-}" ]; then RUN=("$PWD/$1"); else RUN=(godot --path game); fi
part() { # name, options
  local home; home=$(mktemp -d); SECONDS=0
  HOME=$home XDG_DATA_HOME=$home timeout 1200 "${RUN[@]}" --headless --fixed-fps 30 -- --robot "${@:2}" > "build/robot-$1.log" 2>&1
  if grep -q "ROBOT DONE" "build/robot-$1.log" && ! grep -q "SCRIPT ERROR\|Error calling\|ROBOT FAILED" "build/robot-$1.log"; then echo "$1: finished in ${SECONDS}s"; else
    echo "$1: FAILED after ${SECONDS}s"; tail -3 "build/robot-$1.log"; grep -A3 "SCRIPT ERROR\|Error calling\|ROBOT FAILED\|STEP" "build/robot-$1.log" | tail -30; return 1; fi
}
mkdir -p build
# One part to a processor, and the longest ones first: all at once, each is so slow that it runs out of time.
parts=(
  "again --from=after --again"
  "ending1 --from=after --cases --half=1"
  "ending2 --from=after --cases --half=2"
  "ending3 --from=after --cases --half=3"
  "ending4 --from=after --cases --half=4"
  "cases1 --from=bill --until=tail --cases --half=1"
  "cases2 --from=bill --until=tail --cases --half=2"
  "cases3 --from=bill --until=tail --cases --half=3"
  "cases4 --from=bill --until=tail --cases --half=4"
  "sweep1 --sweep=1/4" # every stop of every case, from every point in the story it could be opened at
  "sweep2 --sweep=2/4"
  "sweep3 --sweep=3/4"
  "sweep4 --sweep=4/4"
  "first --until=sneak1"
  "opening --opening"
  "quits1 --quits --until=trust" # back to the title after everything he does, and on from the save
  "quits2 --quits --from=trust --until=tail"
  "quits3 --quits --from=tail"
  "detours1 --detours --until=trust" # off on a mission from every point that allows it, and back again
  "detours2 --detours --from=trust"
  "ways1 --ways" # he presses back in every small game there is, and skips it. It has to let him
  "ways2 --ways --from=after --cases --half=1"
  "ways3 --ways --from=after --cases --half=2"
  "ways4 --ways --from=after --cases --half=3"
  "ways5 --ways --from=after --cases --half=4"
  "clumsy --clumsy --until=after" # the story and the cases, played by somebody who presses everything in every small game
  "clumsy1 --clumsy --from=after --cases --half=1"
  "clumsy2 --clumsy --from=after --cases --half=2"
  "clumsy3 --clumsy --from=after --cases --half=3"
  "clumsy4 --clumsy --from=after --cases --half=4"
  "life --from=after --life"
  "tips --from=after --tips"
  "weather --from=after --weather"
  "chairs --from=after --chairs"
  "daily --from=after --daily"
  "petty --from=after --petty"
  "third --from=card --until=arrive"
  "drawers --from=after --loot"
  "fifth --from=alarm"
  "claus --claus"
  "second --from=sneak1 --until=card"
  "goose --until=sneak1 --second=goose" # the second time around, with something different about it
  "fourth --from=arrive --until=alarm"
  "dreams --from=after --dreams"
  "web --from=after --web"
  "air --from=after --air"
  "fumble --fumble" # small games, played by somebody who presses everything
)
rm -f build/robot-*
for f in game/extras/*.gd; do # whatever has a test of its own
  grep -q "^static func robot(" "$f" && f=$(basename "$f" .gd) && parts+=("$f --from=after --extra=$f")
done
if [ -n "${SHARD:-}" ]; then
  mine=()
  for i in "${!parts[@]}"; do [ $((i % ${SHARD#*/} + 1)) = "${SHARD%/*}" ] && mine+=("${parts[$i]}"); done
  parts=("${mine[@]}")
fi
for q in "${parts[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$(nproc)" ]; do wait -n; done
  # shellcheck disable=SC2086
  { part $q && touch "build/robot-${q%% *}.ok"; } &
done
wait
[ "$(ls build/robot-*.ok | wc -l)" = "${#parts[@]}" ]
