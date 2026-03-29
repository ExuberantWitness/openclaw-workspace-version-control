#!/bin/bash
# OpenClaw Workspace Version Control - Installation Script
# 
# This script installs the version control system for OpenClaw workspace

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Directories
WORKSPACE_DIR="$HOME/.openclaw/workspace"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"

echo -e "${BLUE}=====================================${NC}"
echo -e "${BLUE}OpenClaw Workspace Version Control${NC}"
echo -e "${BLUE}        Installation Script${NC}"
echo -e "${BLUE}=====================================${NC}"
echo ""

# Check if Git is installed
echo -e "${BLUE}[1/6] Checking dependencies...${NC}"
if ! command -v git &> /dev/null; then
    echo -e "${RED}Error: Git is not installed.${NC}"
    echo "Please install Git first:"
    echo "  Ubuntu/Debian: sudo apt install git"
    echo "  macOS: brew install git"
    exit 1
fi
echo -e "${GREEN}✓ Git is installed${NC}"

# Check if OpenClaw workspace exists
echo -e "${BLUE}[2/6] Checking OpenClaw workspace...${NC}"
if [ ! -d "$WORKSPACE_DIR" ]; then
    echo -e "${YELLOW}OpenClaw workspace not found at $WORKSPACE_DIR${NC}"
    echo "Creating workspace directory..."
    mkdir -p "$WORKSPACE_DIR"
fi
echo -e "${GREEN}✓ Workspace directory exists${NC}"

# Copy openclaw-git script
echo -e "${BLUE}[3/6] Installing openclaw-git command...${NC}"
mkdir -p "$BIN_DIR"
cp "$SCRIPT_DIR/openclaw-git.sh" "$BIN_DIR/openclaw-git"
chmod +x "$BIN_DIR/openclaw-git"
echo -e "${GREEN}✓ openclaw-git installed to $BIN_DIR/openclaw-git${NC}"

# Copy .gitignore
echo -e "${BLUE}[4/6] Installing .gitignore...${NC}"
if [ -f "$WORKSPACE_DIR/.gitignore" ]; then
    echo -e "${YELLOW}.gitignore already exists, backing up...${NC}"
    mv "$WORKSPACE_DIR/.gitignore" "$WORKSPACE_DIR/.gitignore.backup.$(date +%s)"
fi
cp "$SCRIPT_DIR/.gitignore" "$WORKSPACE_DIR/.gitignore"
echo -e "${GREEN}✓ .gitignore installed${NC}"

# Copy SKILL.md to skills directory
echo -e "${BLUE}[5/6] Installing skill documentation...${NC}"
SKILL_DIR="$WORKSPACE_DIR/skills/workspace-version-control"
mkdir -p "$SKILL_DIR"
cp "$SCRIPT_DIR/SKILL.md" "$SKILL_DIR/SKILL.md"
echo -e "${GREEN}✓ Skill documentation installed${NC}"

# Initialize Git repository
echo -e "${BLUE}[6/6] Initializing Git repository...${NC}"
cd "$WORKSPACE_DIR"
if [ ! -d ".git" ]; then
    git init
    git config user.name "OpenClaw Agent"
    git config user.email "openclaw@local"
    git add .
    git commit -m "Initial commit: OpenClaw workspace with version control"
    echo -e "${GREEN}✓ Git repository initialized${NC}"
else
    echo -e "${YELLOW}Git repository already exists${NC}"
fi

# Verify installation
echo ""
echo -e "${GREEN}=====================================${NC}"
echo -e "${GREEN}   Installation Complete! 🎉${NC}"
echo -e "${GREEN}=====================================${NC}"
echo ""
echo "You can now use the following commands:"
echo ""
echo "  openclaw-git status    - Check workspace status"
echo "  openclaw-git backup    - Create a backup"
echo "  openclaw-git log 10    - View recent history"
echo "  openclaw-git help      - Show all commands"
echo ""
echo "Documentation:"
echo "  Skill: $SKILL_DIR/SKILL.md"
echo "  README: $SCRIPT_DIR/README.md"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Review .gitignore to ensure sensitive files are excluded"
echo "2. Create your first backup: openclaw-git backup"
echo "3. Read the documentation: cat $SKILL_DIR/SKILL.md"
echo ""
echo -e "${BLUE}Happy safe AI evolution! 🚀${NC}"
