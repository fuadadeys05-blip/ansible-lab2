#!/bin/bash
# Helper used inside the ansible-control container.
# 1. Copies the project from /workspace (host folder) to /ansible/lab2
#    (Ansible ignores ansible.cfg in world-writable folders such as Windows mounts).
# 2. Runs every command listed in commands/<name>.txt (one per line, lines
#    starting with "#" are printed as comments) and saves "$ command" + output
#    to evidence/logs/<name>.txt.
#
# Usage: run-and-log.sh <name>

NAME="$1"
CMD_FILE=/workspace/commands/$NAME.txt
LOG_FILE=/workspace/evidence/logs/$NAME.txt
mkdir -p /workspace/evidence/logs /ansible/lab2

rsync -a --delete \
  --exclude lab-environment --exclude evidence --exclude .git --exclude .vault_pass.txt \
  /workspace/ /ansible/lab2/
chmod -R go-w /ansible/lab2

cd /ansible/lab2 || exit 1
: > "$LOG_FILE"

while IFS= read -r CMD || [ -n "$CMD" ]; do
  CMD="${CMD%$'\r'}"
  [ -z "$CMD" ] && continue
  if [[ "$CMD" == \#* ]]; then
    echo "$CMD" | tee -a "$LOG_FILE"
    continue
  fi
  {
    echo "root@ansible-control:/ansible/lab2# $CMD"
    bash -c "$CMD" 2>&1 < /dev/null
    echo
  } | tee -a "$LOG_FILE"
done < "$CMD_FILE"
