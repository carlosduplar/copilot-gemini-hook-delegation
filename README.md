# Copilot-Gemini Hook Delegation

Automated task delegation from GitHub Copilot (Claude Opus 4.5) to Gemini CLI using hooks for code quality validation and architectural review.

## Why This Architecture

- **40-80% token savings** on Opus 4.5 by offloading validation to Gemini
- **Deterministic quality gates** that cannot be bypassed
- **Two-tier validation**: Fast Flash checks + deep Pro architectural reviews
- **Automatic fix loops**: Failed checks feed minimal errors back to Opus for correction
- **Zero manual intervention**: Hooks run automatically after every file edit

## How It Works

### Tier 1: Gemini 3.0 Flash (Quality Gates)
- Runs after every file write/edit via `AfterTool` hooks
- Executes: linting, type checking, unit tests, security audits
- **Minimal feedback**: Single-line error summaries to preserve Opus tokens
- **Fast execution**: Sub-second validation for immediate feedback

### Tier 2: Gemini 3.0 Pro (Architecture Review)  
- Triggered on planning/design tasks via `postToolUse` hooks
- Provides: security analysis, scalability review, alternative approaches
- **Verbose feedback**: Comprehensive architectural assessment
- **Second opinion**: Validates Opus 4.5 plans before implementation

### Workflow

```
Opus 4.5 writes code
↓
Gemini Flash validates (lint/test/security)
↓
Pass? → Continue
Fail? → Minimal error to Opus → Auto-fix → Re-validate
↓
Planning task detected?
↓
Gemini Pro reviews architecture
↓
Approved? → Proceed
Issues? → Verbose feedback to Opus → Revise plan
```

## Token Efficiency

| Task Type | Without Hooks | With Hooks | Savings |
|-----------|---------------|------------|---------|
| Linting validation | 2000 tokens (Opus) | 50 tokens (Flash feedback) | 97% |
| Architecture review | 3000 tokens (Opus only) | 500 tokens (Pro feedback) | 83% |
| Successful operations | 500 tokens (Opus checks) | 0 tokens (silent pass) | 100% |

