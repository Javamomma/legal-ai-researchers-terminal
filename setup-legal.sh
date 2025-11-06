#!/bin/bash
# -------------------------------------------------
# AI LEGAL BATTLE - SETUP SCRIPT
# -------------------------------------------------
# Creates:
#   1. Configuration file (ai-config-legal.sh)
#   2. Prompt file (prompt.txt)
#   3. Required directories (briefs/)
#
# Usage: ./setup-legal.sh
#        ./setup-legal.sh --interactive
#        ./setup-legal.sh --prompt "Your custom legal scenario"

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="${SCRIPT_DIR}"
CONFIG_FILE="${PROJECT_DIR}/ai-config-legal.sh"
PROMPT_FILE="${PROJECT_DIR}/prompt.txt"
BRIEFS_DIR="${PROJECT_DIR}/briefs"

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# -------------------------------------------------
# HELPER FUNCTIONS
# -------------------------------------------------

print_header() {
    echo -e "${BLUE}===================================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}===================================================${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# -------------------------------------------------
# CREATE DIRECTORIES
# -------------------------------------------------

create_directories() {
    print_header "Creating Directories"

    if mkdir -p "$BRIEFS_DIR"; then
        print_success "Created: $BRIEFS_DIR"
    else
        print_error "Failed to create $BRIEFS_DIR"
        exit 1
    fi
}

# -------------------------------------------------
# CREATE CONFIGURATION FILE
# -------------------------------------------------

create_config() {
    print_header "Configuration Setup"

    if [[ -f "$CONFIG_FILE" ]]; then
        print_warning "Config file already exists: $CONFIG_FILE"
        read -p "Overwrite? (y/n) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_success "Keeping existing config"
            return
        fi
    fi

    # Copy from template
    if [[ -f "${PROJECT_DIR}/ai-config-legal.template.sh" ]]; then
        cp "${PROJECT_DIR}/ai-config-legal.template.sh" "$CONFIG_FILE"
        chmod +x "$CONFIG_FILE"
        print_success "Created config: $CONFIG_FILE"
    else
        print_error "Template not found: ai-config-legal.template.sh"
        exit 1
    fi
}

# -------------------------------------------------
# INTERACTIVE PROMPT CREATION
# -------------------------------------------------

create_prompt_interactive() {
    print_header "Create Legal Prompt (Interactive Mode)"

    echo -e "\n${BLUE}Enter your legal scenario/question:${NC}"
    echo "(Press CTRL+D or type '---END---' on a new line to finish)"
    echo ""

    PROMPT_CONTENT=""
    while IFS= read -r line; do
        if [[ "$line" == "---END---" ]]; then
            break
        fi
        PROMPT_CONTENT="${PROMPT_CONTENT}${line}"$'\n'
    done

    # Remove trailing newline
    PROMPT_CONTENT="${PROMPT_CONTENT%$'\n'}"

    if [[ -z "$PROMPT_CONTENT" ]]; then
        print_error "Prompt cannot be empty"
        return 1
    fi

    echo "$PROMPT_CONTENT" > "$PROMPT_FILE"
    print_success "Prompt saved to: $PROMPT_FILE"

    echo -e "\n${BLUE}Prompt content:${NC}"
    cat "$PROMPT_FILE"
}

# -------------------------------------------------
# TEMPLATE-BASED PROMPT CREATION
# -------------------------------------------------

create_prompt_template() {
    print_header "Create Legal Prompt (Template Selection)"

    echo -e "\n${BLUE}Choose a prompt template:${NC}\n"
    echo "1) General Contract Review"
    echo "2) Regulatory Compliance Audit"
    echo "3) Employment Law Scenario"
    echo "4) Litigation Risk Assessment"
    echo "5) M&A Due Diligence"
    echo "6) Data Privacy / GDPR Review"
    echo "7) Custom (enter your own)"
    echo ""

    read -p "Select option (1-7): " choice

    case "$choice" in
        1)
            cat > "$PROMPT_FILE" << 'EOF'
Review the following contract for legal risks, compliance gaps, and negotiation points:
- Scope: Identify liability exposure, termination clauses, indemnification, IP ownership
- Focus on: Regulatory alignment (FCPA, state laws), force majeure, dispute resolution
- Output: Risk summary (High/Medium/Low), key vulnerabilities, recommended amendments
EOF
            ;;
        2)
            cat > "$PROMPT_FILE" << 'EOF'
Conduct a regulatory compliance audit for our operations:
- Jurisdiction: Federal & State
- Key areas: Labor (OSHA, wage laws), Environmental (EPA), Financial (SEC), Data (CCPA)
- Output: Compliance gaps, violation risks, remediation timeline, resource requirements
EOF
            ;;
        3)
            cat > "$PROMPT_FILE" << 'EOF'
Analyze the following employment law scenario for legal exposure:
- Scenario: [Employee relations issue, termination, discrimination claim, etc.]
- Focus: Statutory obligations, case precedent, litigation risk, settlement strategy
- Output: Liability assessment, recommended HR actions, communication strategy
EOF
            ;;
        4)
            cat > "$PROMPT_FILE" << 'EOF'
Assess litigation risk in the following dispute:
- Facts: [Briefly describe the facts, parties, claims]
- Legal Questions: What are the key legal theories? What precedents apply?
- Output: Win/loss probability, damages exposure, settlement range, discovery risks
EOF
            ;;
        5)
            cat > "$PROMPT_FILE" << 'EOF'
Conduct legal due diligence for this M&A transaction:
- Target: [Company name, industry, size]
- Key concerns: IP ownership, licensing, litigation, contracts, regulatory status
- Output: Deal-breaking issues, conditions precedent, indemnification structure
EOF
            ;;
        6)
            cat > "$PROMPT_FILE" << 'EOF'
Review our data handling practices for privacy law compliance:
- Jurisdiction: GDPR, CCPA, state privacy laws
- Focus: Consent mechanisms, data processing agreements, breach protocols, rights management
- Output: Compliance gaps, recommended policy updates, incident response improvements
EOF
            ;;
        7)
            create_prompt_interactive
            return $?
            ;;
        *)
            print_error "Invalid selection"
            return 1
            ;;
    esac

    print_success "Prompt created: $PROMPT_FILE"
    echo -e "\n${BLUE}Prompt content:${NC}"
    cat "$PROMPT_FILE"
}

# -------------------------------------------------
# CREATE PROMPT FILE
# -------------------------------------------------

create_prompt() {
    print_header "Prompt File Setup"

    if [[ -f "$PROMPT_FILE" ]]; then
        print_warning "Prompt file already exists: $PROMPT_FILE"
        read -p "Overwrite? (y/n) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_success "Keeping existing prompt"
            return
        fi
    fi

    echo -e "\n${BLUE}How would you like to create the prompt?${NC}\n"
    echo "1) Use template (recommended for first-time setup)"
    echo "2) Enter custom prompt interactively"
    echo "3) Skip (create empty prompt file)"
    echo ""

    read -p "Select option (1-3): " prompt_choice

    case "$prompt_choice" in
        1)
            create_prompt_template
            ;;
        2)
            create_prompt_interactive
            ;;
        3)
            touch "$PROMPT_FILE"
            print_warning "Empty prompt file created. Edit $PROMPT_FILE before running battles."
            ;;
        *)
            print_error "Invalid selection"
            return 1
            ;;
    esac
}

# -------------------------------------------------
# VERIFY SETUP
# -------------------------------------------------

verify_setup() {
    print_header "Verifying Setup"

    local missing=0

    if [[ ! -d "$BRIEFS_DIR" ]]; then
        print_error "Missing: $BRIEFS_DIR"
        ((missing++))
    else
        print_success "Found: $BRIEFS_DIR"
    fi

    if [[ ! -f "$CONFIG_FILE" ]]; then
        print_error "Missing: $CONFIG_FILE"
        ((missing++))
    else
        print_success "Found: $CONFIG_FILE"
    fi

    if [[ ! -f "$PROMPT_FILE" ]]; then
        print_error "Missing: $PROMPT_FILE"
        ((missing++))
    else
        print_success "Found: $PROMPT_FILE"
    fi

    if [[ ! -f "$PROJECT_DIR/start-battle-legal.sh" ]]; then
        print_error "Missing: start-battle-legal.sh"
        ((missing++))
    else
        print_success "Found: start-battle-legal.sh"
    fi

    if (( missing > 0 )); then
        print_error "Setup incomplete. Please fix missing files."
        return 1
    fi

    echo ""
    print_success "Setup complete!"
    echo -e "\n${BLUE}Next steps:${NC}"
    echo "1. Review and customize: $CONFIG_FILE"
    echo "2. Review your prompt:   $PROMPT_FILE"
    echo "3. Run the battle:       ./start-battle-legal.sh"
}

# -------------------------------------------------
# MAIN
# -------------------------------------------------

main() {
    print_header "AI Legal Battle - Setup"

    # Check for command-line arguments
    if [[ $# -gt 0 ]]; then
        case "$1" in
            --interactive)
                # Full interactive setup
                ;;
            --prompt)
                if [[ -z "${2:-}" ]]; then
                    print_error "Please provide prompt text with --prompt"
                    exit 1
                fi
                echo "$2" > "$PROMPT_FILE"
                print_success "Prompt created from command line"
                exit 0
                ;;
            --help)
                cat << EOF
Usage: ./setup-legal.sh [OPTIONS]

Options:
  --interactive   Run full interactive setup (default)
  --prompt TEXT   Create prompt.txt with TEXT
  --help         Show this help message

Examples:
  ./setup-legal.sh --interactive
  ./setup-legal.sh --prompt "Review contract for IP ownership issues"
EOF
                exit 0
                ;;
            *)
                print_error "Unknown option: $1"
                exit 1
                ;;
        esac
    fi

    # Run setup steps
    create_directories
    create_config
    create_prompt
    verify_setup

    echo ""
}

main "$@"
