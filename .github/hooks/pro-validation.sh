#!/bin/bash
set -e

OPUS_PLAN=$(jq -r '.toolResult' < /dev/stdin)

# Gemini Pro performs DEEP analysis
REVIEW=$(gemini --model gemini-3-pro <<EOF
You are a senior architect reviewing this plan. Provide COMPREHENSIVE analysis:

$OPUS_PLAN

Structure your review:

## Critical Issues
- Security vulnerabilities
- Scalability bottlenecks  
- Maintainability concerns

## Alternative Approaches
- Better design patterns
- More efficient solutions
- Trade-off analysis

## Dependencies & Risks
- External dependencies
- Timeline risks
- Technical debt implications

## Final Verdict
APPROVE or REVISE_NEEDED with specific recommendations

Be thorough. This is a high-stakes decision.
EOF
)

# Check verdict
if echo "$REVIEW" | grep -q "REVISE_NEEDED"; then
  echo "⚠️  GEMINI 3.0 PRO ARCHITECTURAL REVIEW" >&2
  echo "========================================" >&2
  echo "$REVIEW" >&2
  exit 2
fi

echo "✓ Pro validation passed"
exit 0
