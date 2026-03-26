#!/usr/bin/env bash
set -euo pipefail

# LayerFlow Installer
# Copies LayerFlow skills/commands and rules into your project.
# Supports both Cursor IDE and Claude Code.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
RULES_SRC="${SCRIPT_DIR}/rules"
COMMANDS_SRC="${SCRIPT_DIR}/commands"
CLAUDE_MD_SRC="${SCRIPT_DIR}/CLAUDE.md"

# Determine target directory
if [ -n "${1:-}" ] && [ "${1}" != "--cursor" ] && [ "${1}" != "--claude" ] && [ "${1}" != "--both" ]; then
    TARGET_DIR="$1"
    shift
else
    TARGET_DIR="$(pwd)"
fi

# Determine platform
PLATFORM="${1:-}"

echo ""
echo "  ╔═══════════════════════════════════════════╗"
echo "  ║                                           ║"
echo "  ║          ⬡  LayerFlow Installer           ║"
echo "  ║     Document-Driven Dev Workflow          ║"
echo "  ║                                           ║"
echo "  ╚═══════════════════════════════════════════╝"
echo ""
echo "Source:  ${SCRIPT_DIR}"
echo "Target:  ${TARGET_DIR}"
echo ""

# Check source exists
if [ ! -d "${SKILLS_SRC}" ]; then
    echo "Error: Skills directory not found at ${SKILLS_SRC}"
    exit 1
fi

# Platform selection
if [ -z "${PLATFORM}" ]; then
    echo "Select installation target:"
    echo ""
    echo "  1) Cursor IDE       (.cursor/skills/ + .cursor/rules/)"
    echo "  2) Claude Code      (.claude/commands/ + CLAUDE.md)"
    echo "  3) Both"
    echo ""
    read -rp "  Enter choice [1/2/3]: " choice
    case "${choice}" in
        1) PLATFORM="--cursor" ;;
        2) PLATFORM="--claude" ;;
        3) PLATFORM="--both" ;;
        *) echo "Invalid choice. Defaulting to Both."; PLATFORM="--both" ;;
    esac
    echo ""
fi

install_cursor() {
    local SKILLS_DST="${TARGET_DIR}/.cursor/skills"
    local RULES_DST="${TARGET_DIR}/.cursor/rules"

    mkdir -p "${SKILLS_DST}"
    mkdir -p "${RULES_DST}"

    echo "Installing Cursor skills..."
    for skill_dir in "${SKILLS_SRC}"/layerflow-*; do
        skill_name="$(basename "${skill_dir}")"
        echo "  → ${skill_name}"
        cp -r "${skill_dir}" "${SKILLS_DST}/"
    done

    echo "Installing Cursor rules..."
    for rule_file in "${RULES_SRC}"/*.mdc; do
        rule_name="$(basename "${rule_file}")"
        echo "  → ${rule_name}"
        cp "${rule_file}" "${RULES_DST}/"
    done

    echo ""
    echo "  ✅ Cursor installation complete!"
    echo "    Skills: ${SKILLS_DST}/"
    echo "    Rules:  ${RULES_DST}/"
}

install_claude() {
    local COMMANDS_DST="${TARGET_DIR}/.claude/commands"

    mkdir -p "${COMMANDS_DST}"

    echo "Installing Claude Code commands..."
    for cmd_file in "${COMMANDS_SRC}"/layerflow-*.md; do
        cmd_name="$(basename "${cmd_file}")"
        echo "  → ${cmd_name}"
        cp "${cmd_file}" "${COMMANDS_DST}/"
    done

    # Copy skills directory for template/resource access
    local LAYERFLOW_DST="${TARGET_DIR}/.claude/layerflow"
    mkdir -p "${LAYERFLOW_DST}"
    echo "Installing shared resources..."
    cp -r "${SKILLS_SRC}"/layerflow-common "${LAYERFLOW_DST}/"
    cp -r "${SKILLS_SRC}"/layerflow-init/resources "${LAYERFLOW_DST}/"
    cp -r "${SKILLS_SRC}"/layerflow-init/templates "${LAYERFLOW_DST}/"
    cp -r "${SKILLS_SRC}"/layerflow-plan/templates/memory_bank/tasks "${LAYERFLOW_DST}/templates/memory_bank/"
    echo "  → shared resources (templates, audit-checklist)"

    # Install CLAUDE.md
    if [ -f "${TARGET_DIR}/CLAUDE.md" ]; then
        echo ""
        echo "  ⚠️  CLAUDE.md already exists at ${TARGET_DIR}/CLAUDE.md"
        read -rp "  Overwrite? [y/N]: " overwrite
        if [ "${overwrite}" = "y" ] || [ "${overwrite}" = "Y" ]; then
            cp "${CLAUDE_MD_SRC}" "${TARGET_DIR}/CLAUDE.md"
            echo "  → CLAUDE.md (overwritten)"
        else
            echo "  → CLAUDE.md (skipped)"
        fi
    else
        cp "${CLAUDE_MD_SRC}" "${TARGET_DIR}/CLAUDE.md"
        echo "  → CLAUDE.md"
    fi

    echo ""
    echo "  ✅ Claude Code installation complete!"
    echo "    Commands:  ${COMMANDS_DST}/"
    echo "    Resources: ${LAYERFLOW_DST}/"
    echo "    Rules:     ${TARGET_DIR}/CLAUDE.md"
}

case "${PLATFORM}" in
    --cursor)
        install_cursor
        ;;
    --claude)
        install_claude
        ;;
    --both)
        install_cursor
        echo ""
        install_claude
        ;;
esac

echo ""
echo "  ┌─────────────────────────────────────────┐"
echo "  │  Quick start:                           │"
echo "  │                                         │"

case "${PLATFORM}" in
    --cursor)
        echo "  │  1. Open your project in Cursor         │"
        echo "  │  2. Type: /layerflow-init               │"
        ;;
    --claude)
        echo "  │  1. Open your project in Claude Code    │"
        echo "  │  2. Type: /project:layerflow-init       │"
        ;;
    --both)
        echo "  │  Cursor:                                │"
        echo "  │    1. Open project in Cursor             │"
        echo "  │    2. Type: /layerflow-init              │"
        echo "  │                                         │"
        echo "  │  Claude Code:                           │"
        echo "  │    1. Open project in Claude Code        │"
        echo "  │    2. Type: /project:layerflow-init      │"
        ;;
esac

echo "  │  3. Follow the prompts                  │"
echo "  │                                         │"
echo "  │  Full workflow:                         │"
echo "  │  init → [spec] → [arch] → plan →       │"
echo "  │  analyze → impl → review                │"
echo "  │                                         │"
echo "  │  Docs: https://github.com/              │"
echo "  │    layerflow-dev/layerflow              │"
echo "  └─────────────────────────────────────────┘"
