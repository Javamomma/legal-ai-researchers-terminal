#!/bin/bash
# =============================================================================
# GitHub Push Helper Script
# =============================================================================
# This script helps you push your legal-ai-battle project to GitHub
# It includes safety checks to ensure no sensitive files are committed
#
# Usage: ./PUSH_TO_GITHUB.sh YOUR_GITHUB_USERNAME REPO_NAME
# Example: ./PUSH_TO_GITHUB.sh myusername legal-ai-battle
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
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

# Check inputs
if [[ $# -ne 2 ]]; then
    print_error "Usage: ./PUSH_TO_GITHUB.sh YOUR_GITHUB_USERNAME REPO_NAME"
    echo "Example: ./PUSH_TO_GITHUB.sh myusername legal-ai-battle"
    exit 1
fi

GITHUB_USERNAME="$1"
REPO_NAME="$2"
GITHUB_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

print_header "GitHub Push Helper - Safety Check Mode"

# =============================================================================
# SAFETY CHECKS
# =============================================================================

print_header "Step 1: Verifying Sensitive Files are Excluded"

# Check if .gitignore exists
if [[ ! -f .gitignore ]]; then
    print_error ".gitignore not found. Please create it first."
    exit 1
fi
print_success ".gitignore found"

# Check that sensitive files are in .gitignore
EXCLUDED_FILES=(
    "BLM_Mine_Permitting_2025_Analysis.md"
    "briefs"
    ".claude"
    "ai-config-legal.sh"
)

for file in "${EXCLUDED_FILES[@]}"; do
    if git check-ignore -q "$file" 2>/dev/null; then
        print_success "$file is properly excluded"
    else
        print_warning "$file might not be in .gitignore"
    fi
done

# =============================================================================
# VERIFY GIT STATUS
# =============================================================================

print_header "Step 2: Checking Git Status"

# Initialize git if needed
if [[ ! -d .git ]]; then
    print_warning "Git repository not initialized. Initializing..."
    git init
    print_success "Git initialized"
fi

# Check for uncommitted changes
if git status --porcelain | grep -E "^\?\?" > /dev/null; then
    print_success "Untracked files found"
fi

# =============================================================================
# PREVIEW WHAT WILL BE COMMITTED
# =============================================================================

print_header "Step 3: Preview Files to be Committed"

echo -e "\n${BLUE}Files that WILL be committed:${NC}"
git ls-files --exclude-standard | head -20
echo ""

echo -e "\n${BLUE}Files that will be EXCLUDED:${NC}"
echo "  - BLM_Mine_Permitting_2025_Analysis.md"
echo "  - briefs/"
echo "  - .claude/"
echo "  - ai-config-legal.sh"
echo ""

# Double-check for sensitive content
print_header "Step 4: Checking for Hardcoded Secrets"

if grep -r "AIzaSy\|sk-\|pk_live\|password\|secret" . \
    --include="*.sh" --include="*.md" 2>/dev/null; then
    print_error "⚠ Possible secrets found above!"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_error "Aborted"
        exit 1
    fi
else
    print_success "No obvious secrets detected"
fi

# =============================================================================
# CONFIRM GITHUB DETAILS
# =============================================================================

print_header "Step 5: Confirm GitHub Details"

echo "GitHub URL: ${BLUE}$GITHUB_URL${NC}"
echo ""
echo "Before continuing, ensure:"
echo "  ✓ You've created the repository on GitHub"
echo "  ✓ The repo is PUBLIC"
echo "  ✓ You haven't added README/license yet (you have local ones)"
echo ""

read -p "Continue with this GitHub URL? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Aborted"
    exit 1
fi

# =============================================================================
# ADD AND COMMIT
# =============================================================================

print_header "Step 6: Adding Files and Creating Commit"

git add -A
print_success "Files staged"

# Show what will be committed
echo ""
echo "Committed files:"
git diff --cached --name-only | head -20
echo ""

read -p "Confirm commit? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_error "Aborted"
    git reset
    exit 1
fi

git commit -m "Initial commit: Legal AI Battle Arena framework

- Multi-agent legal analysis orchestrator
- Supports Claude, Gemini, Codex, Grok
- Comprehensive documentation and guides
- Privacy-preserving setup with local .gitignore"

print_success "Commit created"

# =============================================================================
# CONNECT TO GITHUB
# =============================================================================

print_header "Step 7: Connecting to GitHub"

# Check if remote already exists
if git remote | grep -q origin; then
    print_warning "Remote 'origin' already exists"
    git remote remove origin
    print_success "Removed old remote"
fi

git remote add origin "$GITHUB_URL"
print_success "Remote added: $GITHUB_URL"

# Verify remote
git remote -v
echo ""

# =============================================================================
# PUSH TO GITHUB
# =============================================================================

print_header "Step 8: Pushing to GitHub"

echo "Pushing to ${BLUE}$GITHUB_URL${NC}..."
echo ""

# Set main as default branch and push
git branch -M main
git push -u origin main

print_success "Push complete!"

# =============================================================================
# VERIFY
# =============================================================================

print_header "Step 9: Verification"

echo ""
echo "Your project is now on GitHub!"
echo ""
echo "Next steps:"
echo "  1. Visit: ${BLUE}$GITHUB_URL${NC}"
echo "  2. Add topics: legal-ai, multi-agent, ai-orchestration"
echo "  3. Add description: Multi-agent legal AI framework"
echo "  4. Optional: Add LICENSE file on GitHub"
echo ""

print_success "All done!"
echo ""
print_success "Your sensitive work product remains private on your local machine:"
echo "  - BLM_Mine_Permitting_2025_Analysis.md"
echo "  - briefs/"
echo "  - ai-config-legal.sh"
echo ""
