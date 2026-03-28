#!/bin/bash

# Setup script for Telemarketing Knowledge Hub
# This script helps users get the project ready for deployment

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Telemarketing Knowledge Hub Setup${NC}"
echo "====================================="

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install Node.js if not present
install_nodejs() {
    if ! command_exists node; then
        echo -e "${YELLOW}📦 Installing Node.js...${NC}"
        curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
        sudo apt-get install -y nodejs
        echo -e "${GREEN}✅ Node.js installed${NC}"
    else
        echo -e "${GREEN}✅ Node.js already installed: $(node --version)${NC}"
    fi
}

# Function to install Python if not present
install_python() {
    if ! command_exists python3; then
        echo -e "${YELLOW}🐍 Installing Python...${NC}"
        sudo apt-get update
        sudo apt-get install -y python3 python3-pip
        echo -e "${GREEN}✅ Python installed${NC}"
    else
        echo -e "${GREEN}✅ Python already installed: $(python3 --version)${NC}"
    fi
}

# Function to install Git if not present
install_git() {
    if ! command_exists git; then
        echo -e "${YELLOW}📥 Installing Git...${NC}"
        sudo apt-get update
        sudo apt-get install -y git
        echo -e "${GREEN}✅ Git installed${NC}"
    else
        echo -e "${GREEN}✅ Git already installed: $(git --version)${NC}"
    fi
}

# Function to create .env file
create_env_file() {
    if [ ! -f .env ]; then
        echo -e "${YELLOW}🔧 Creating .env file...${NC}"
        cp .env.example .env
        echo -e "${GREEN}✅ .env file created from template${NC}"
        echo -e "${YELLOW}📝 Please edit .env file with your configuration${NC}"
    else
        echo -e "${GREEN}✅ .env file already exists${NC}"
    fi
}

# Function to install dependencies
install_dependencies() {
    echo -e "${YELLOW}📦 Installing dependencies...${NC}"
    npm install
    echo -e "${GREEN}✅ Dependencies installed${NC}"
}

# Function to setup deployment tools
setup_deployment_tools() {
    echo -e "${YELLOW}🛠️ Setting up deployment tools...${NC}"
    
    # Check if GitHub CLI is installed
    if ! command_exists gh; then
        echo -e "${YELLOW}🔑 Installing GitHub CLI...${NC}"
        curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
        echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
        sudo apt update
        sudo apt install gh
    fi
    
    # Authenticate with GitHub
    echo -e "${YELLOW}🔐 GitHub CLI setup:${NC}"
    echo "Run 'gh auth login' to authenticate with GitHub"
    echo "Or 'gh auth status' to check current status"
    echo ""
    
    # Check if Netlify CLI is installed
    if ! command_exists netlify; then
        echo -e "${YELLOW}🌐 Installing Netlify CLI...${NC}"
        npm install -g netlify-cli
    fi
    
    echo -e "${GREEN}✅ Deployment tools configured${NC}"
}

# Function to setup local development environment
setup_local_dev() {
    echo -e "${YELLOW}🔧 Setting up local development...${NC}"
    
    # Create local development server script
    cat > serve-local.sh << 'EOF'
#!/bin/bash
# Local development server
echo "🚀 Starting local development server..."
echo "📍 Available at: http://localhost:8000"
echo "⏹️  Press Ctrl+C to stop"
python3 -m http.server 8000
EOF
    
    chmod +x serve-local.sh
    echo -e "${GREEN}✅ Local development setup complete${NC}"
}

# Function to show next steps
show_next_steps() {
    echo ""
    echo -e "${BLUE}🎉 Setup completed successfully!${NC}"
    echo ""
    echo -e "${YELLOW}📋 Next steps:${NC}"
    echo "1. Edit .env file with your configuration"
    echo "2. Choose your deployment method:"
    echo "   - GitHub Pages: ./deploy.sh github-pages"
    echo "   - Netlify: ./deploy.sh netlify"
    echo "   - Manual: ./deploy.sh manual"
    echo "3. For local development: ./serve-local.sh"
    echo ""
    echo -e "${YELLOW}📚 Documentation:${NC}"
    echo "- DEPLOYMENT.md: Detailed deployment instructions"
    echo "- README.md: Project overview"
    echo ""
    echo -e "${BLUE}Happy deploying! 🚀${NC}"
}

# Main execution
echo -e "${YELLOW}🔍 Checking system requirements...${NC}"

# Check and install required tools
install_git
install_nodejs
install_python

# Setup project files
create_env_file
install_dependencies
setup_deployment_tools
setup_local_dev

# Show next steps
show_next_steps