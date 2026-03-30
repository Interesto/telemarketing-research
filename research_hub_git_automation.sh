#!/bin/bash

# Research Hub Git Automation Script
# Automates git operations with proper error handling

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to log messages
log() {
    echo -e "${GREEN}[$(date '+%Y-%m-%d %H:%M:%S')]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

# Function to check if we're in a git repository
check_git_repo() {
    if [ ! -d .git ]; then
        error "Not a git repository"
    fi
    log "Git repository verified"
}

# Function to check for changes
check_changes() {
    if git diff-index --quiet HEAD --; then
        log "No changes detected"
        return 1
    else
        log "Changes detected"
        return 0
    fi
}

# Function to commit changes
commit_changes() {
    local commit_message="${1:-Research Hub Auto-Commit: $(date '+%Y-%m-%d %H:%M:%S')}"
    
    if ! check_changes; then
        warn "No changes to commit"
        return 0
    fi
    
    log "Staging changes..."
    git add .
    
    log "Creating commit..."
    git commit -m "$commit_message"
    
    log "✅ Changes committed successfully"
    echo "Commit: $(git log --oneline -1)"
}

# Function to attempt push with fallback
push_changes() {
    log "Attempting to push changes..."
    
    # Check if we're ahead of remote
    local ahead_count=$(git rev-list --count HEAD..origin/main 2>/dev/null || echo "0")
    local behind_count=$(git rev-list --count origin/main..HEAD 2>/dev/null || echo "0")
    
    if [ "$behind_count" -eq "0" ]; then
        log "No local commits to push"
        return 0
    fi
    
    # Try SSH first
    if git push 2>/dev/null; then
        log "✅ Changes pushed successfully via SSH"
        return 0
    fi
    
    # Try HTTPS fallback
    warn "SSH push failed, trying HTTPS..."
    if git push https://github.com/Interesto/telemarketing-research.git main 2>/dev/null; then
        log "✅ Changes pushed successfully via HTTPS"
        return 0
    fi
    
    warn "Push failed due to authentication. Commits are saved locally."
    warn "To push manually:"
    echo "  git push"
    echo "  or"
    echo "  git push https://github.com/Interesto/telemarketing-research.git main"
    return 1
}

# Function to pull latest changes
pull_changes() {
    log "Pulling latest changes..."
    
    # Try SSH first
    if git pull 2>/dev/null; then
        log "✅ Latest changes pulled"
        return 0
    fi
    
    # Try HTTPS fallback
    warn "SSH pull failed, trying HTTPS..."
    if git pull https://github.com/Interesto/telemarketing-research.git main 2>/dev/null; then
        log "✅ Latest changes pulled via HTTPS"
        return 0
    fi
    
    warn "Pull failed. Continuing with local changes."
    return 1
}

# Function to show git status
show_status() {
    echo ""
    log "=== Git Status ==="
    git status --short
    echo ""
    
    local ahead_count=$(git rev-list --count HEAD..origin/main 2>/dev/null || echo "unknown")
    local behind_count=$(git rev-list --count origin/main..HEAD 2>/dev/null || echo "unknown")
    
    echo "Commits ahead of remote: $ahead_count"
    echo "Commits behind remote: $behind_count"
    echo ""
    
    if [ "$ahead_count" != "unknown" ] && [ "$ahead_count" -gt "0" ]; then
        log "Recent commits:"
        git log --oneline -3
    fi
}

# Main function
main() {
    check_git_repo
    
    case "${1:-status}" in
        "commit")
            commit_changes "$2"
            ;;
        "push")
            push_changes
            ;;
        "pull")
            pull_changes
            ;;
        "sync")
            pull_changes
            commit_changes "$2"
            push_changes
            ;;
        "auto")
            pull_changes || true
            commit_changes "Research Hub Auto-Commit: $(date '+%Y-%m-%d %H:%M:%S')"
            push_changes || true
            ;;
        "status")
            show_status
            ;;
        *)
            echo "Research Hub Git Automation"
            echo "=========================="
            echo ""
            echo "Usage: $0 {status|commit|push|pull|sync|auto} [commit_message]"
            echo ""
            echo "Commands:"
            echo "  status           - Show current git status (default)"
            echo "  commit [message] - Commit changes with optional message"
            echo "  push             - Push commits to remote"
            echo "  pull             - Pull latest changes"
            echo "  sync [message]   - Pull, commit, and push"
            echo "  auto             - Automated sync with fallback handling"
            echo ""
            show_status
            exit 1
            ;;
    esac
}

main "$@"