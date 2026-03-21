#!/usr/bin/env bash
# Devcontainer startup banner — prints tool versions and auth status.
# Sourced from ~/.bashrc; must be fast (no network calls).

# ── Colors ──────────────────────────────────────────────────────────────
GREEN='\033[0;32m'
RED='\033[0;31m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

CHECK="${GREEN}✔${RESET}"
CROSS="${RED}✘${RESET}"

# ── Helpers ─────────────────────────────────────────────────────────────
tool_version() {
  local cmd="$1" flag="${2:---version}"
  if command -v "$cmd" &>/dev/null; then
    local ver
    ver=$("$cmd" "$flag" 2>/dev/null | head -1)
    printf "  ${CHECK}  %-18s %s\n" "$cmd" "$ver"
  else
    printf "  ${CROSS}  %-18s ${DIM}not found${RESET}\n" "$cmd"
  fi
}

# ── Banner ──────────────────────────────────────────────────────────────
echo ""
printf "${BOLD}${CYAN}"
cat << 'BANNER'
  ╔══════════════════════════════════════════════════════════════╗
  ║              Coding Agent Sandbox — Dev Container            ║
  ╚══════════════════════════════════════════════════════════════╝
BANNER
printf "${RESET}"

# ── Runtimes ────────────────────────────────────────────────────────────
echo ""
printf "${BOLD}  Runtimes${RESET}\n"
printf "  ────────────────────────────────────────────────────────────\n"
tool_version node
tool_version python3
tool_version go version
tool_version gh

# ── Coding Agents ───────────────────────────────────────────────────────
echo ""
printf "${BOLD}  Coding Agents${RESET}\n"
printf "  ────────────────────────────────────────────────────────────\n"
tool_version claude
tool_version copilot
tool_version opencode

# ── Getting Started ─────────────────────────────────────────────────────
echo ""
printf "${BOLD}  Getting Started${RESET}\n"
printf "  ────────────────────────────────────────────────────────────\n"

# Claude Code
echo ""
printf "  ${BOLD}${CYAN}Claude Code${RESET}\n"
printf "    ${DIM}•${RESET} claude auth login --callback-port 19999  ${DIM}(OAuth via browser, port pre-forwarded)${RESET}\n"
printf "    ${DIM}•${RESET} Or set ${YELLOW}ANTHROPIC_API_KEY${RESET} env var         ${DIM}(API-key auth)${RESET}\n"
printf "    ${DIM}•${RESET} Or set ${YELLOW}CLAUDE_CODE_OAUTH_TOKEN${RESET} env var   ${DIM}(headless / CI)${RESET}\n"

# GitHub Copilot CLI
echo ""
printf "  ${BOLD}${CYAN}GitHub Copilot CLI${RESET}\n"
printf "    ${DIM}•${RESET} Requires an active GitHub Copilot subscription\n"
printf "    ${DIM}•${RESET} copilot /login                            ${DIM}(OAuth via browser)${RESET}\n"
printf "    ${DIM}•${RESET} Or set ${YELLOW}COPILOT_GITHUB_TOKEN${RESET} / ${YELLOW}GH_TOKEN${RESET}    ${DIM}(fine-grained PAT, needs \"Copilot Requests\")${RESET}\n"

# OpenCode
echo ""
printf "  ${BOLD}${CYAN}OpenCode${RESET}\n"
printf "    ${DIM}•${RESET} opencode auth login                       ${DIM}(interactive provider setup)${RESET}\n"
printf "    ${DIM}•${RESET} Or set ${YELLOW}ANTHROPIC_API_KEY${RESET} / ${YELLOW}OPENAI_API_KEY${RESET}  ${DIM}(env var auth)${RESET}\n"
printf "    ${DIM}•${RESET} opencode auth list                        ${DIM}(check configured providers)${RESET}\n"

echo ""
printf "  ────────────────────────────────────────────────────────────\n"
printf "  ${DIM}Happy coding!${RESET}\n"
echo ""
