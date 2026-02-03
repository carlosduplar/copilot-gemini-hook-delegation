#!/bin/bash
set -e

FILE_PATH=$(echo "$INPUT" | jq -r '.tool.args.path' 2>/dev/null)

# Run all checks in parallel
{
  npx eslint "$FILE_PATH" 2>&1 &
  npx tsc --noEmit 2>&1 &
  npm test -- "$FILE_PATH" 2>&1 &
  npm audit 2>&1 &
  wait
} > /tmp/flash-checks.log 2>&1

# If any checks failed
if [ $? -ne 0 ]; then
  # Gemini Flash produces MINIMAL summary
  SUMMARY=$(gemini --model gemini-3-flash <<EOF
Analyze these validation failures and provide a 1-line fix instruction:

$(cat /tmp/flash-checks.log)

Format: "ERROR: [tool_name] - [specific_issue] - Fix: [exact_action]"
Max 80 chars. No explanations.
EOF
)
  
  echo "$SUMMARY" >&2
  exit 2  # Block and send to Opus
fi

# Success - silent pass
echo '{"decision": "allow"}'
exit 0
