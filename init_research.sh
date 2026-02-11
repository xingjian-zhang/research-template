#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/_template"

usage() {
    echo "Usage: $0 <project-name> [project-title]"
    echo ""
    echo "  project-name   Directory name (no spaces, used as folder name)"
    echo "  project-title   Human-readable title (defaults to project-name)"
    echo ""
    echo "Example:"
    echo "  $0 causal_llm \"Causal Reasoning in Large Language Models\""
    exit 1
}

if [[ $# -lt 1 ]]; then
    usage
fi

PROJECT_NAME="$1"
PROJECT_TITLE="${2:-$PROJECT_NAME}"
PROJECT_DIR="$SCRIPT_DIR/$PROJECT_NAME"
TODAY="$(date +%Y-%m-%d)"

# Validate
if [[ -d "$PROJECT_DIR" ]]; then
    echo "Error: Directory '$PROJECT_DIR' already exists."
    exit 1
fi

if [[ ! -d "$TEMPLATE_DIR" ]]; then
    echo "Error: Template directory '$TEMPLATE_DIR' not found."
    exit 1
fi

echo "Creating research project: $PROJECT_TITLE"
echo "  Directory: $PROJECT_DIR"
echo ""

# Copy template
cp -r "$TEMPLATE_DIR" "$PROJECT_DIR"

# Substitute project title in CLAUDE.md (using | delimiter to handle / and & in titles)
sed -i '' "s|PROJECT_TITLE_PLACEHOLDER|${PROJECT_TITLE//&/\\&}|g" "$PROJECT_DIR/CLAUDE.md"

# Set today's date in status.md
sed -i '' "s|DATE_PLACEHOLDER|$TODAY|g" "$PROJECT_DIR/docs/status.md"

# Initialize git repo
cd "$PROJECT_DIR"
git init -q
git add -A
git commit -q -m "Initialize research project from template"

echo "Done! Project initialized at: $PROJECT_DIR"
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_DIR"
echo "  2. Fill in docs/scope.md with your research questions"
echo "  3. Start exploring in exploration/"
echo "  4. Run 'claude' to begin a session — Claude will read docs/status.md first"
