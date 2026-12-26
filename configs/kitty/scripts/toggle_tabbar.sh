#!/bin/sh
state="${XDG_RUNTIME_DIR:-/tmp}/kitty-tabbar-hidden-$KITTY_PID"

if [ -e "$state" ]; then
	kitten @ load-config --ignore-overrides && rm "$state"
else
	kitten @ load-config --override tab_bar_style=hidden && touch "$state"
fi

# force kitty to recompute the layout
kitten @ set-font-size -- +1
kitten @ set-font-size -- -1
