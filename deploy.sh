#!/bin/bash

# Auto-deploy script for Telemarketing Knowledge Hub
# Usage: ./deploy.sh [github-pages|netlify|manual]

set -e

# Configuration
REPO_URL="https://github.com/Interesto/telemarketing-research.git"
PROJECT_NAME="telemarketing-research"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Telemarketing Knowledge Hub Deployment${NC}"
echo "============================================"

# Function to check git status
check_git_status() {
    echo -e "${YELLOW}📋 Checking git status...${NC}"
    if [ -n "$(git status --porcelain)" ]; then
        echo -e "${RED}❌ Uncommitted changes found!${NC}"
        echo "Please commit or stash changes before deployment."
        exit 1
    fi
    echo -e "${GREEN}✅ Git status clean${NC}"
}

# Function to deploy to GitHub Pages
deploy_github_pages() {
    echo -e "${YELLOW}📤 Deploying to GitHub Pages...${NC}"
    
    # Check if gh cli is installed
    if ! command -v gh &> /dev/null; then
        echo -e "${RED}❌ GitHub CLI not found. Installing...${NC}"
        curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
        echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
        sudo apt update
        sudo apt install gh
    fi
    
    # Authenticate with GitHub
    echo -e "${YELLOW}🔐 Authenticating with GitHub...${NC}"
    gh auth status
    
    # Create and push deployment branch
    git checkout -b gh-pages
    git add .
    git commit -m "Deploy Knowledge Hub - $(date)"
    git push origin gh-pages --force
    
    echo -e "${GREEN}✅ Deployed to GitHub Pages!${NC}"
    echo "Your site will be available at: https://interesto.github.io/telemarketing-research/"
}

# Function to deploy to Netlify
deploy_netlify() {
    echo -e "${YELLOW}📤 Deploying to Netlify...${NC}"
    
    if ! command -v netlify &> /dev/null; then
        echo -e "${YELLOW}📦 Installing Netlify CLI...${NC}"
        npm install -g netlify-cli
    fi
    
    echo -e "${YELLOW}🔐 Please configure Netlify CLI first:${NC}"
    echo "1. Run 'netlify login' to authenticate"
    echo "2. Run 'netlify sites:create' to create a new site"
    echo "3. Use this directory as the publish directory"
    echo ""
    read -p "Press Enter when Netlify is configured..."
    
    netlify deploy --prod --dir .
    
    echo -e "${GREEN}✅ Deployed to Netlify!${NC}"
}

# Function for manual deployment
deploy_manual() {
    echo -e "${YELLOW}📋 Manual Deployment Options:${NC}"
    echo ""
    echo "Choose your deployment method:"
    echo "1. GitHub Pages (Recommended)"
    echo "2. Netlify"
    echo "3. Vercel"
    echo "4. Custom Server (SCP/FTP)"
    echo "5. GitHub Pages with Custom Domain"
    echo ""
    
    read -p "Enter your choice (1-5): " choice
    
    case $choice in
        1)
            deploy_github_pages
            ;;
        2)
            deploy_netlify
            ;;
        3)
            echo -e "${YELLOW}📤 Vercel deployment instructions:${NC}"
            echo "1. Install Vercel CLI: npm i -g vercel"
            echo "2. Run: vercel"
            echo "3. Follow the prompts to deploy your static site"
            ;;
        4)
            echo -e "${YELLOW}📤 Custom Server deployment:${NC}"
            echo "1. Set up SSH key or FTP credentials"
            echo "2. Use rsync or similar tool to sync files:"
            echo "   rsync -avz --delete . user@server:/path/to/webroot/"
            ;;
        5)
            echo -e "${YELLOW}📤 GitHub Pages with Custom Domain:${NC}"
            echo "1. Deploy to GitHub Pages first (option 1)"
            echo "2. Go to repository Settings > Pages"
            echo "3. Set custom domain in the 'Custom domain' field"
            echo "4. Create DNS CNAME record pointing to your GitHub Pages site"
            ;;
        *)
            echo -e "${RED}❌ Invalid choice${NC}"
            exit 1
            ;;
    esac
}

# Main execution
case "${1:-manual}" in
    "github-pages")
        check_git_status
        deploy_github_pages
        ;;
    "netlify")
        check_git_status
        deploy_netlify
        ;;
    "manual")
        check_git_status
        deploy_manual
        ;;
    *)
        echo "Usage: $0 [github-pages|netlify|manual]"
        echo ""
        echo "Options:"
        echo "  github-pages  Deploy to GitHub Pages"
        echo "  netlify      Deploy to Netlify"
        echo "  manual       Interactive deployment selection"
        exit 1
        ;;
esac

echo ""
echo -e "${GREEN}🎉 Deployment completed successfully!${NC}"