# AI Legal Battle - Quick Start (2 Minutes)

## Installation

```bash
cd ~/ai-legal-battle
```

## Setup (First Time Only)

```bash
./setup-legal.sh
```

Choose:
1. **Template-based prompt** (recommended for first run)
   - Select from 7 legal scenario templates
   - Fastest way to get started

2. **Custom prompt**
   - Type your own legal question interactively

3. **Skip** (use default UK/EU expansion scenario)

What it creates:
- ✓ `ai-config-legal.sh` - Configuration file
- ✓ `prompt.txt` - Your legal scenario
- ✓ `briefs/` - Output directory

## Run the Legal Battle

```bash
./start-battle-legal.sh
```

What happens:
1. Validates prerequisites (tmux, CLI tools)
2. Loads your configuration
3. Launches 4 AI agents in parallel:
   - **Pane 1 (top-left):** Claude → General Counsel (leadership)
   - **Pane 2 (top-right):** Gemini → Statutory research
   - **Pane 3 (bottom-left):** Codex → Risk analysis
   - **Pane 4 (bottom-right):** Grok → Communications

## View Results

```bash
ls -lh briefs/
cat briefs/brief-*.md
```

Brief files contain:
- Claude's executive summary (3 bullets)
- Gemini's statutory research and precedents
- Codex's risk assessment matrix
- Grok's communications templates

## Customize

### Change the Legal Scenario
```bash
# Option 1: Edit directly
nano prompt.txt

# Option 2: Regenerate with setup
./setup-legal.sh
```

### Change AI Models
```bash
nano ai-config-legal.sh

# Edit these:
CLAUDE_MODEL="claude-3.5-sonnet"
GEMINI_MODEL="gemini-2.0-flash"
AGENT_STARTUP_TIMEOUT=5
```

### Custom Agent Instructions
```bash
nano ai-config-legal.sh

# Uncomment and customize:
# CLAUDE_ROLE_OVERRIDE="You are an expert in M&A law..."
```

## Keyboard Shortcuts (in tmux)

- `Ctrl-b` + arrow keys → Navigate between panes
- `Ctrl-b` + `z` → Zoom pane (full screen)
- `Ctrl-b` + `[` → Scroll up (press `q` to exit)
- `Ctrl-b` + `c` → Create new window
- `Ctrl-b` + `d` → Detach session (leave running)
- `Ctrl-b` + `:kill-session` → Kill session

## Troubleshooting

**"tmux not found"**
```bash
brew install tmux
```

**"claude CLI not found"**
→ Install Claude Code from https://claude.com/claude-code

**"Prompt file not found"**
```bash
./setup-legal.sh
```

**Agents not responding**
→ Increase `AGENT_STARTUP_TIMEOUT` in `ai-config-legal.sh`

**Brief not saving**
→ Check `briefs/` exists: `ls -la briefs/`

## Files Reference

| File | Purpose | Edit? |
|------|---------|-------|
| `start-battle-legal.sh` | Main script | No |
| `setup-legal.sh` | Setup tool | No |
| `ai-config-legal.template.sh` | Config template | No |
| `ai-config-legal.sh` | Your config | **Yes** |
| `prompt.txt` | Legal scenario | **Yes** |
| `SETUP_GUIDE.md` | Full documentation | No |
| `QUICK_START.md` | This file | No |

## Agent Roles

### Claude (General Counsel) - Pane 0.0
- Reads the legal scenario
- Delegates to other agents
- Synthesizes all responses
- Provides 3-bullet executive summary
- **Output:** Leadership + strategy

### Gemini (Statutory Expert) - Pane 0.1
- Researches statutes and regulations
- Finds case law precedents
- Identifies compliance gaps
- Cites authorities
- **Output:** [Rule] → [Case] → [Risk]

### Codex (Risk Analyst) - Pane 0.2
- Identifies all legal risks
- Flags high-risk areas (FCPA, labor, environmental)
- Assesses severity (High/Medium/Low)
- Recommends mitigation
- **Output:** [Risk] → [Severity] → [Action]

### Grok (Comms Strategist) - Pane 0.3
- Drafts executive communications
- Creates board memos and email templates
- Develops crisis messaging
- Frames outcomes for stakeholders
- **Output:** [Audience] → [Message] → [Talking Points]

## Template Prompts

Run `./setup-legal.sh` and choose from:

1. **Contract Review** - Analyze legal risks in contracts
2. **Compliance Audit** - Regulatory gaps and requirements
3. **Employment Scenario** - Hiring, firing, discrimination issues
4. **Litigation Risk** - Dispute analysis and settlement strategy
5. **M&A Due Diligence** - Acquisition legal review
6. **Data Privacy** - GDPR, CCPA, privacy compliance
7. **Custom** - Write your own

## Example: Custom Prompt

```bash
./setup-legal.sh --prompt "We're acquiring a German manufacturing company. Analyze employment law, environmental permits, and IP ownership issues. Focus on worker protections and union obligations."
```

## Next Level

For advanced usage, see:
- `SETUP_GUIDE.md` - Detailed documentation
- `REFACTOR_SUMMARY.md` - Technical details
- `ai-config-legal.sh` - All configuration options

## Support

**Check error messages first** - they include fixes!

**Common issues & fixes:**
```bash
# Verify setup
./setup-legal.sh --help

# Test CLI tools
which tmux
which claude
which gemini

# Check brief directory
ls -la briefs/

# View recent brief
tail -50 briefs/brief-*.md | head -100
```

---

**Ready? Run this:**
```bash
cd ~/ai-legal-battle && ./setup-legal.sh && ./start-battle-legal.sh
```
