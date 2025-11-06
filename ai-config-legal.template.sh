#!/bin/bash
# AI Legal Battle - Configuration Template
# Copy this file to ai-config-legal.sh and customize the settings
# This file is sourced by start-battle-legal.sh to configure AI models and behavior

# ===== CLAUDE CONFIGURATION (GENERAL COUNSEL) =====
# Claude-specific settings for legal leadership role
CLAUDE_MODEL="${CLAUDE_MODEL:-claude-3.5-sonnet}"
CLAUDE_EXTRA_FLAGS="${CLAUDE_EXTRA_FLAGS:---dangerously-skip-permissions}"

# ===== GEMINI CONFIGURATION (STATUTORY & CASE LAW) =====
# Gemini model and flags for statutory research
# Note: Use gemini-2.5-flash (2.0-flash is not available in the API)
GEMINI_MODEL="${GEMINI_MODEL:-gemini-2.5-flash}"
GEMINI_EXTRA_FLAGS="${GEMINI_EXTRA_FLAGS:-}"

# ===== CODEX CONFIGURATION (RISK & COMPLIANCE) =====
# Codex settings for risk analysis
CODEX_MODEL="${CODEX_MODEL:-}"
CODEX_EXTRA_FLAGS="${CODEX_EXTRA_FLAGS:-}"

# ===== GROK/OPENCODE CONFIGURATION (COMMS & STAKEHOLDER) =====
# OpenCode (Grok) model and flags for communications drafting
OPENCODE_MODEL="${OPENCODE_MODEL:-grok-code-fast-1}"
OPENCODE_EXTRA_FLAGS="${OPENCODE_EXTRA_FLAGS:-}"

# ===== GLOBAL SETTINGS =====
# Timeout for agent startup (seconds)
AGENT_STARTUP_TIMEOUT="${AGENT_STARTUP_TIMEOUT:-5}"

# Temperature/creativity level (if supported)
TEMPERATURE="${TEMPERATURE:-0.7}"

# Max tokens for responses (if supported)
MAX_TOKENS="${MAX_TOKENS:-4096}"

# ===== LEGAL BATTLE SPECIFIC =====
# Output format for briefs (markdown, text, json)
BRIEF_FORMAT="${BRIEF_FORMAT:-markdown}"

# Auto-save brief file (true/false)
AUTO_SAVE_BRIEF="${AUTO_SAVE_BRIEF:-true}"

# Brief output directory (relative to project)
BRIEFS_DIR="${BRIEFS_DIR:-briefs}"

# ===== CUSTOM ROLE INSTRUCTIONS =====
# Override default roles by setting these variables
# If empty, uses defaults from start-battle-legal.sh

# Custom Claude role instruction (General Counsel)
# CLAUDE_ROLE_OVERRIDE="Your custom legal leadership instruction here"

# Custom Gemini role instruction (Statutory Research)
# GEMINI_ROLE_OVERRIDE="Your custom statutory research instruction here"

# Custom Codex role instruction (Risk Analysis)
# CODEX_ROLE_OVERRIDE="Your custom risk analysis instruction here"

# Custom Grok role instruction (Communications)
# GROK_ROLE_OVERRIDE="Your custom communications instruction here"
