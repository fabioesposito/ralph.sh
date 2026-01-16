while :; do
  # result=$(agent --prompt "$(cat prompt.md)")
  result=$(opencode -m opencode/minimax-m2.1-free run "$(cat prompt.md)")
  echo "$result"

  # Check for completion condition
  if [[ "$result" == *"<promise>COMPLETE</promise>"* ]]; then
    echo "Task complete, exiting."
    break
  fi

done
