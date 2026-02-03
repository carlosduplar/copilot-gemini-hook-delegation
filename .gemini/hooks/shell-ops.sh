#!/bin/bash
# .gemini/hooks/shell-ops.sh

COMMAND=$1  # e.g., "npm run build"

# Execute with Gemini Flash supervision
RESULT=$(gemini --model gemini-3-flash "Execute and validate: $COMMAND")

if [ $? -ne 0 ]; then
  # Minimal error report
  echo "FAILED: $COMMAND - check build logs" >&2
  exit 2
fi

# Auto-commit if build succeeded
git add .
git commit -m "Auto: $COMMAND succeeded"
git push

echo "✓ Built and pushed"
exit 0
