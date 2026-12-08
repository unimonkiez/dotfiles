#!/bin/zsh
required_stable_reads=3
previous_size=""
stable_reads=0
for attempt in {1..40}; do
  current_size=$(stty size 2>/dev/null)
  if [[ -n "$current_size" && "$current_size" == "$previous_size" ]]; then
    stable_reads=$((stable_reads + 1))
    (( stable_reads >= required_stable_reads )) && exit 0
  else
    stable_reads=0
  fi
  previous_size=$current_size
  sleep 0.05
done
