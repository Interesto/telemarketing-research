#!/bin/bash

# Git Automation Script
# This script automates git operations for the research hub

set -e

# Function to check if we're in a git repository
check_git_repo() {
    if [ ! -d .git ]; then
        echo "Error: Not a git repository"
        exit 1
    fi
}

# Function to commit changes
commit_changes() {
    local commit_message="${1:-Automated commit: $(date)}"
    
    # Check if there are changes to commit
    if git diff-index --quiet HEAD --; then
        echo "No changes to commit"
        return 0
    fi
    
    # Add all changes
    git add .
    
    # Create commit
    git commit -m "$commit_message"
    
    echo "Changes committed successfully"
}

# Function to push changes
push_changes() {
    # Check if we have a remote
    if ! git remote get-url origin >/dev/null 2>&1; then
        echo "No remote repository configured"
        return 1
    fi
    
    # Push changes
    git push
    
    echo "Changes pushed successfully"
}

# Function to pull latest changes
pull_changes() {
    git pull
    echo "Latest changes pulled"
}

# Main function
main() {
    check_git_repo
    
    case "${1:-}" in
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
        *)
            echo "Usage: $0 {commit|push|pull|sync} [commit_message]"
            echo ""
            echo "Commands:"
            echo "  commit [message]  - Commit changes with optional message"
            echo "  push              - Push committed changes to remote"
            echo "  pull              - Pull latest changes from remote"
            echo "  sync [message]    - Pull, commit, and push in one operation"
            exit 1
            ;;
    esac
}

main "$@"