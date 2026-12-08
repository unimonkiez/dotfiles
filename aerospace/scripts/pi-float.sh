#!/bin/zsh
open -na Alacritty --args \
  --title pi-float \
  -o window.dynamic_title=false \
  -o window.dimensions.columns=150 \
  -o window.dimensions.lines=42 \
  --working-directory "$HOME" \
  -e /bin/zsh -lc "exec zellij --layout pi"
