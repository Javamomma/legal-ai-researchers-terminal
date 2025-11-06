# AI Legal Battle - Setup & Usage Guide

## Overview

The `ai-legal-battle` system has been completely refactored to match the reliability and structure of the `ai-coding-battle` version. It now provides:

- ✅ Proper error handling and pre-flight checks
- ✅ Configuration system with sensible defaults
- ✅ Interactive prompt creation tool
- ✅ Auto-save brief documentation
- ✅ Clear role-based AI agent delegation
- ✅ Better logging and status feedback

---

## Quick Start

### 1. Initial Setup

```bash
cd ~/ai-legal-battle
./setup-legal.sh
```

This will:
- Create the `briefs/` directory for saving outputs
- Generate `ai-config-legal.sh` from the template
- Create `prompt.txt` with your legal scenario (interactive or template-based)

### 2. Run the Battle

```bash
./start-battle-legal.sh
```

This will:
- Verify all prerequisites (tmux, Claude CLI, prompt file)
- Launch 4 AI agents in a tmux 4-pane layout
- Initialize a markdown brief file for auto-saving
- Attach you to the tmux session

---

## Files Created

### 1. `ai-config-legal.template.sh`
Configuration template with all customizable parameters:
- Model selections (Claude, Gemini, Codex, Grok)
- Agent startup timeouts
- Brief output format and directory
- Custom role instruction overrides

**Usage:** Copy to `ai-config-legal.sh` and customize

```bash
cp ai-config-legal.template.sh ai-config-legal.sh
# Edit ai-config-legal.sh as needed
```

### 2. `setup-legal.sh`
Interactive setup script with multiple features:

**Run full setup:**
```bash
./setup-legal.sh
```

**Create prompt from command line:**
```bash
./setup-legal.sh --prompt "Review our employment contract for California compliance"
```

**Get help:**
```bash
./setup-legal.sh --help
```

**Features:**
- Creates directories (briefs/)
- Creates/copies configuration file
- Prompt creation with 7 templates:
  1. Contract Review
  2. Regulatory Compliance Audit
  3. Employment Law Scenario
  4. Litigation Risk Assessment
  5. M&A Due Diligence
  6. Data Privacy/GDPR Review
  7. Custom/Interactive

### 3. `start-battle-legal.sh`
Main orchestration script (refactored):

**New Features:**
- `set -euo pipefail` for safer execution
- Pre-flight checks (tmux, Claude CLI, prompt file)
- Loads `ai-config-legal.sh` if it exists
- Color-coded output (✓/✗/ℹ)
- Organized agent startup functions
- Clear role-based instructions for each agent
- Pane-by-pane logging

**Error Handling:**
- Checks for required tools (tmux)
- Validates prompt file exists and is not empty
- Verifies Claude CLI is installed
- Provides helpful error messages and fixes

### 4. `prompt.txt`
Default legal scenario (UK/EU expansion analysis):
- Edit this file to customize your legal question
- Or use `setup-legal.sh` to regenerate

---

## Agent Roles & Responsibilities

### Pane 0.0 - Claude (General Counsel)
**Role:** Leadership & Synthesis
- Reads and understands the legal scenario
- Delegates to other agents
- Synthesizes all responses
- Provides executive summary with 3-bullet highlights
- Identifies critical issues

**Output:** Executive summary + detailed recommendations

### Pane 0.1 - Gemini (Statutory & Case Law)
**Role:** Research & Precedent
- Researches federal and state statutes
- Finds relevant case law
- Identifies regulatory requirements (OSHA, SEC, EPA, FCPA)
- Analyzes compliance gaps

**Output Format:** `[Rule] → [Applicable Case] → [Risk Assessment]`

### Pane 0.2 - Codex (Risk & Compliance)
**Role:** Risk Analysis
- Identifies legal, regulatory, and financial risks
- Flags high-risk areas (FCPA, permitting, labor, environmental)
- Assesses severity and likelihood
- Recommends mitigation strategies

**Output Format:** `[Risk Area] → [Severity] → [Mitigation Action]`

### Pane 0.3 - Grok (Communications & Stakeholder)
**Role:** Strategic Communications
- Drafts executive communications
- Creates board memos and investor updates
- Develops crisis response messaging
- Frames legal outcomes for different audiences

**Output Format:** `[Audience] → [Message] → [Talking Points]`

---

## Configuration

Edit `ai-config-legal.sh` to customize:

```bash
# Model versions
CLAUDE_MODEL="claude-3.5-sonnet"
GEMINI_MODEL="gemini-2.0-flash"
OPENCODE_MODEL="grok-code-fast-1"

# Startup timing (adjust if agents are slow to initialize)
AGENT_STARTUP_TIMEOUT=5

# Auto-save briefs (recommended: true)
AUTO_SAVE_BRIEF=true

# Brief output directory
BRIEFS_DIR="briefs"

# Custom role overrides (optional)
# CLAUDE_ROLE_OVERRIDE="Your custom instruction here"
```

---

## Output Files

Brief files are saved to: `briefs/brief-YYYY-MM-DD--HH-MM-SS.md`

Example structure:
```markdown
# AI LEGAL BRIEF — 2024-11-06--14-30-45

**Battle Session:** legal-battle

**Prompt:** Conduct a comprehensive legal analysis...

---

## Executive Summary
[Claude's 3-bullet summary]

---

## CLAUDE – EXECUTIVE SUMMARY
[Claude's detailed analysis]

## GEMINI – STATUTES & PRECEDENT
[Gemini's statutory research]

## CODEX – RISK AUDIT
[Codex's risk analysis]

## GROK – BOARD MEMO / EMAIL DRAFT
[Grok's communications]
```

---

## Troubleshooting

### "tmux is not installed"
```bash
brew install tmux
```

### "claude CLI not found"
Install Claude Code from https://claude.com/claude-code

### "Prompt file not found"
```bash
./setup-legal.sh
```

### Agents not responding
- Increase `AGENT_STARTUP_TIMEOUT` in `ai-config-legal.sh`
- Check that CLI tools are properly installed
- Verify your API keys/authentication

### Brief file not created
- Check `briefs/` directory exists
- Verify write permissions: `ls -la briefs/`
- Check disk space

---

## Differences from Original Script

| Aspect | Original | New |
|--------|----------|-----|
| Error Handling | None | `set -euo pipefail` + pre-flight checks |
| Configuration | Hard-coded | External config file with defaults |
| Prompt Management | Assumed to exist | Setup tool with templates |
| CLI Commands | Invalid (`gemini`, `codex`) | Uses actual CLI tools |
| Logging | Minimal | Color-coded with status |
| Extensibility | Low | High (config overrides, role customization) |
| Debugging | Difficult | Clear error messages and fixes |

---

## Next Steps

1. Run `./setup-legal.sh` to initialize
2. Edit `ai-config-legal.sh` if needed
3. Customize `prompt.txt` with your legal scenario
4. Run `./start-battle-legal.sh`
5. Review outputs in `briefs/` directory

---

## Tips for Best Results

1. **Detailed Prompts:** More specific scenarios → better analysis
2. **Jurisdiction Clarity:** Specify applicable laws (federal, state, international)
3. **Context:** Include relevant company info (industry, size, prior issues)
4. **Templates:** Use setup templates as starting points, then customize
5. **Review Outputs:** Each agent brings different expertise—synthesize all perspectives

---

## Support

For issues with the scripts, check:
- `start-battle-legal.sh` comments (lines 155-273)
- `setup-legal.sh` help: `./setup-legal.sh --help`
- Compare with working `ai-coding-battle` structure
