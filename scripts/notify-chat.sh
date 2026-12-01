
#!/bin/sh

set -eu

MESSAGE="$1"

curl --fail --silent --show-error \
  -X POST \
  -H "Content-Type: application/json" \
  -d "$(jq -n --arg text "$MESSAGE" '{text: $text}')" \
  "$CHAT_WEBHOOK"
