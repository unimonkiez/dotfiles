#!/bin/zsh
open -na Alacritty --args \
  --working-directory "$HOME" \
  -e /bin/zsh -lc "~/.config/aerospace/scripts/wait-for-stable-size.sh; exec zellij"
