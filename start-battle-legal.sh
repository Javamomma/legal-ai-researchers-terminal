#!/bin/bash
# -------------------------------------------------
# AI LEGAL BATTLE - MULTI-AGENT ARENA
# -------------------------------------------------
# Orchestrates 4 legal AI agents in parallel:
#   - Claude: General Counsel (Leadership)
#   - Gemini: Statutory & Case Law Research
#   - Codex: Risk & Compliance Analysis
#   - Grok: Communications & Stakeholder Strategy
#
# Run: ./start-battle-legal.sh
# Output: Briefs saved to briefs/ directory with auto-save

set -euo pipefail

SESSION="legal-battle"
PROJECT_DIR="${HOME}/ai-legal-battle"
PROMPT_FILE="${PROJECT_DIR}/prompt.txt"
BRIEFS_DIR="${PROJECT_DIR}/briefs"
TIMESTAMP=$(date +"%Y-%m-%d--%H-%M-%S")
BRIEF_FILE="${BRIEFS_DIR}/brief-${TIMESTAMP}.md"

# Load configuration if it exists
if [[ -f "${PROJECT_DIR}/ai-config-legal.sh" ]]; then
    # shellcheck source=/dev/null
    source "${PROJECT_DIR}/ai-config-legal.sh"
fi

# Set defaults if not provided by config file
CLAUDE_MODEL="${CLAUDE_MODEL:-claude-3.5-sonnet}"
CLAUDE_EXTRA_FLAGS="${CLAUDE_EXTRA_FLAGS:---dangerously-skip-permissions}"
GEMINI_MODEL="${GEMINI_MODEL:-gemini-2.0-flash}"
GEMINI_EXTRA_FLAGS="${GEMINI_EXTRA_FLAGS:-}"
OPENCODE_MODEL="${OPENCODE_MODEL:-grok-code-fast-1}"
OPENCODE_EXTRA_FLAGS="${OPENCODE_EXTRA_FLAGS:-}"
AGENT_STARTUP_TIMEOUT="${AGENT_STARTUP_TIMEOUT:-3}"
AUTO_SAVE_BRIEF="${AUTO_SAVE_BRIEF:-true}"
BRIEFS_DIR="${BRIEFS_DIR:-briefs}"

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# -------------------------------------------------
# HELPER FUNCTIONS
# -------------------------------------------------

print_error() {
    echo -e "${RED}✗ Error: $1${NC}" >&2
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# -------------------------------------------------
# PRE-FLIGHT CHECKS
# -------------------------------------------------

check_prerequisites() {
    print_info "Running pre-flight checks..."

    # Check tmux
    if ! command -v tmux &> /dev/null; then
        print_error "tmux is not installed. Install with: brew install tmux"
        exit 1
    fi

    # Check prompt file
    if [[ ! -f "$PROMPT_FILE" ]]; then
        print_error "Prompt file not found: $PROMPT_FILE"
        print_info "Run './setup-legal.sh' to create it."
        exit 1
    fi

    # Check prompt is not empty
    if [[ ! -s "$PROMPT_FILE" ]]; then
        print_error "Prompt file is empty: $PROMPT_FILE"
        print_info "Run './setup-legal.sh' to populate it."
        exit 1
    fi

    # Check Claude CLI
    if ! command -v claude &> /dev/null; then
        print_error "claude CLI not found. Install Claude Code: https://claude.com/claude-code"
        exit 1
    fi

    print_success "All prerequisites met"
}

# -------------------------------------------------
# SETUP
# -------------------------------------------------

setup_directories() {
    print_info "Setting up directories..."
    mkdir -p "$BRIEFS_DIR"
    print_success "Created: $BRIEFS_DIR"
}

initialize_brief_file() {
    print_info "Initializing brief file..."

    cat > "$BRIEF_FILE" << EOF
# AI LEGAL BRIEF — ${TIMESTAMP}

**Battle Session:** ${SESSION}

**Prompt:** $(head -1 "$PROMPT_FILE")

---

## Executive Summary
[To be populated by agents]

---

EOF

    print_success "Brief file: $BRIEF_FILE"
}

# -------------------------------------------------
# TMUX SESSION MANAGEMENT
# -------------------------------------------------

setup_tmux_session() {
    print_info "Setting up tmux session..."

    # Kill existing session
    tmux has-session -t "$SESSION" 2>/dev/null && tmux kill-session -t "$SESSION"

    # Create new session
    tmux new-session -d -s "$SESSION" -n "LEGAL" -c "$PROJECT_DIR"

    # Split into 4 panes: top-left, top-right, bottom-left, bottom-right
    tmux select-pane -t "$SESSION:0.0"
    tmux split-window -h -p 50 -t "$SESSION:0"          # Split right
    tmux split-window -v -p 50 -t "$SESSION:0.0"        # Split bottom-left
    tmux split-window -v -p 50 -t "$SESSION:0.1"        # Split bottom-right
    tmux select-layout -t "$SESSION" tiled

    print_success "Tmux session created: $SESSION"
}

# -------------------------------------------------
# AGENT STARTUP FUNCTIONS
# -------------------------------------------------

start_claude_general_counsel() {
    local pane="$SESSION:0.0"

    print_info "[PANE 0.0] Starting Claude (General Counsel)..."

    tmux send-keys -t "$pane" "echo 'CLAUDE – CHIEF LEGAL STRATEGIST'" C-m
    tmux send-keys -t "$pane" "echo '════════════════════════════════════════'" C-m
    sleep 1

    tmux send-keys -t "$pane" "claude $CLAUDE_EXTRA_FLAGS" C-m
    sleep "$AGENT_STARTUP_TIMEOUT"

    tmux send-keys -t "$pane" "cat '$PROMPT_FILE'" C-m
    sleep 1

    # Send role instruction
    tmux send-keys -t "$pane" \
      "You are the GENERAL COUNSEL and LEADER of this legal battle. Your role:
1. Read and understand the legal scenario
2. Delegate sub-tasks: Statutes → Gemini, Risk → Codex, Comms → Grok
3. Synthesize responses from all agents
4. Provide executive summary with actionable recommendations
5. Highlight critical issues requiring immediate attention

Output format: Start with 3-bullet executive summary, then detailed analysis." C-m

    print_success "[PANE 0.0] Claude initialization sent"
}

start_gemini_statutory_research() {
    local pane="$SESSION:0.1"

    print_info "[PANE 0.1] Starting Gemini (Statutory & Case Law)..."

    tmux send-keys -t "$pane" "echo 'GEMINI – STATUTORY & CASE LAW EXPERT'" C-m
    tmux send-keys -t "$pane" "echo '════════════════════════════════════════'" C-m
    sleep 1

    tmux send-keys -t "$pane" "gemini --model '$GEMINI_MODEL' $GEMINI_EXTRA_FLAGS" C-m
    sleep "$AGENT_STARTUP_TIMEOUT"

    tmux send-keys -t "$pane" "cat '$PROMPT_FILE'" C-m
    sleep 1

    # Send role instruction
    tmux send-keys -t "$pane" \
      "You are the STATUTORY & CASE LAW EXPERT. Your role:
1. Research applicable federal and state statutes
2. Find relevant case law precedents
3. Identify regulatory requirements (OSHA, SEC, EPA, FCPA, etc.)
4. Analyze statutory compliance gaps

Output format: [Rule] → [Applicable Case] → [Risk Assessment]
Cite authority for all claims. Be specific with statute/regulation numbers." C-m

    print_success "[PANE 0.1] Gemini initialization sent"
}

start_codex_risk_analysis() {
    local pane="$SESSION:0.2"

    print_info "[PANE 0.2] Starting Codex (Risk & Compliance)..."

    tmux send-keys -t "$pane" "echo 'CODEX – RISK & COMPLIANCE ANALYST'" C-m
    tmux send-keys -t "$pane" "echo '════════════════════════════════════════'" C-m
    sleep 1

    # Note: Codex may not have a standard CLI; adjust command as needed
    tmux send-keys -t "$pane" "codex" C-m
    sleep "$AGENT_STARTUP_TIMEOUT"

    tmux send-keys -t "$pane" "cat '$PROMPT_FILE'" C-m
    sleep 1

    # Send role instruction
    tmux send-keys -t "$pane" \
      "You are the RISK & COMPLIANCE ANALYST. Your role:
1. Identify all legal, regulatory, and financial risks
2. Flag high-risk areas (FCPA, permitting, labor, environmental, IP)
3. Assess likelihood and severity of exposure
4. Recommend risk mitigation strategies

Output format: [Risk Area] → [Severity: High/Medium/Low] → [Mitigation Action]
Quantify risks where possible. Include timeline for remediation." C-m

    print_success "[PANE 0.2] Codex initialization sent"
}

start_grok_communications() {
    local pane="$SESSION:0.3"

    print_info "[PANE 0.3] Starting Grok (Communications & Stakeholder Strategy)..."

    tmux send-keys -t "$pane" "echo 'GROK – COMMUNICATIONS & STAKEHOLDER STRATEGIST'" C-m
    tmux send-keys -t "$pane" "echo '════════════════════════════════════════'" C-m
    sleep 1

    tmux send-keys -t "$pane" "opencode --model '$OPENCODE_MODEL' $OPENCODE_EXTRA_FLAGS" C-m
    sleep "$AGENT_STARTUP_TIMEOUT"

    tmux send-keys -t "$pane" "cat '$PROMPT_FILE'" C-m
    sleep 1

    # Send role instruction
    tmux send-keys -t "$pane" \
      "You are the COMMUNICATIONS & STAKEHOLDER STRATEGIST. Your role:
1. Draft executive communications (CEO letter, board memo, investor update)
2. Develop crisis/incident response messaging
3. Craft regulatory/counsel responses
4. Frame legal outcomes for different audiences

Output format: [Audience] → [Message] → [Talking Points]
Tone: Professional, confident, action-oriented. Include 'So what?' → business impact." C-m

    print_success "[PANE 0.3] Grok initialization sent"
}

# -------------------------------------------------
# MAIN EXECUTION
# -------------------------------------------------

main() {
    print_info "Starting AI Legal Battle Arena"
    echo ""

    check_prerequisites
    setup_directories
    setup_tmux_session
    initialize_brief_file

    echo ""
    print_info "Launching legal agents..."
    echo ""

    start_claude_general_counsel
    start_gemini_statutory_research
    start_codex_risk_analysis
    start_grok_communications

    echo ""
    print_success "All agents initialized"
    print_info "Brief auto-save: ${AUTO_SAVE_BRIEF}"
    print_info "Brief location: ${BRIEF_FILE}"
    echo ""
    print_info "Attaching to tmux session in 2 seconds..."
    sleep 2

    tmux attach-session -t "$SESSION"
}

main "$@"