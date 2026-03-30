#!/bin/bash

# Simple Git Auto-Commit Script
# Commits changes locally for later manual push

set -e

# Check if we're in git repo
if [ ! -d .git ]; then
    echo "Error: Not a git repository"
    exit 1
fi

# Check for changes
if git diff-index --quiet HEAD --; then
    echo "No changes to commit"
    exit 0
fi

# Add all changes
echo "Adding changes..."
git add .

# Create commit with timestamp
commit_msg="Auto-commit: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Committing changes..."
git commit -m "$commit_msg"

echo "✅ Changes committed locally"
echo "Commit: $(git log --oneline -1)"
echo ""
echo "To push changes when ready:"
echo "  git push"
echo ""
echo "Current git status:"
git status --short