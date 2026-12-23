#!/bin/bash
# A robot plays the whole story, and every town case, start to finish. tools/play_through.sh [built game]
set -uo pipefail
cd "$(dirname "$0")/.."
if [ -n "${1:-}" ]; then RUN=("$PWD/$1"); else RUN=(godot --path game); fi
part() { # name, options
  local home; home=$(mktemp -d)
  HOME=$home XDG_DATA_HOME=$home timeout 480 "${RUN[@]}" --headless --fixed-fps 30 -- --robot "${@:2}" > "build/robot-$1.log" 2>&1
  if grep -q "ROBOT DONE" "build/robot-$1.log" && ! grep -q "SCRIPT ERROR\|NO VOICE\|ROBOT FAILED" "build/robot-$1.log"; then echo "$1: finished"; else
    echo "$1: FAILED after ${SECONDS}s"; tail -3 "build/robot-$1.log"; grep -A3 "SCRIPT ERROR\|NO VOICE\|ROBOT FAILED\|STEP" "build/robot-$1.log" | tail -30; return 1; fi
}
mkdir -p build
pids=()
part first --until=sneak1 & pids+=($!)
part second --from=sneak1 --until=card & pids+=($!)
part third --from=card --until=arrive & pids+=($!)
part fourth --from=arrive --until=alarm & pids+=($!)
part fifth --from=alarm & pids+=($!)
for q in 1 2 3 4; do part cases$q --from=bill --until=tail --cases --half=$q & pids+=($!); done
for q in 1 2 3 4; do part ending$q --from=after --cases --half=$q $([ $q = 4 ] && echo --hurry) & pids+=($!); done
part air --from=after --air & pids+=($!)
part life --from=after --life & pids+=($!)
part tips --from=after --tips & pids+=($!)
part chairs --from=after --chairs & pids+=($!)
part again --from=after --again & pids+=($!)
part web --from=after --web & pids+=($!)
part claus --claus & pids+=($!)
part dreams --from=after --dreams & pids+=($!)
part drawers --from=after --loot & pids+=($!)
bad=0
for p in "${pids[@]}"; do wait "$p" || bad=1; done
pids=() # and every case, from every point in the story it could be opened at
for q in 1 2 3 4; do part sweep$q --sweep=$q/4 & pids+=($!); done
for p in "${pids[@]}"; do wait "$p" || bad=1; done
exit $bad
