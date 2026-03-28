# 🚀 Deployment Guide - Telemarketing Knowledge Hub

This guide shows you how to automatically deploy the Community Knowledge Hub website to various hosting platforms.

## 📋 Overview

The Telemarketing Knowledge Hub is a static website built with HTML, CSS, and JavaScript. It can be deployed to any static hosting platform.

## 🔄 Automatic Deployment Options

### 1. GitHub Pages (Recommended)

**Best for:** Free hosting, easy setup, automatic deployments on every push to main branch

#### Setup Instructions:

1. **Enable GitHub Pages in your repository:**
   - Go to your repository on GitHub
   - Click **Settings** > **Pages**
   - Under Source, select **Deploy from a branch**
   - Select **main** branch
   - Click **Save**

2. **Configure Custom Domain (Optional):**
   - In the same Pages settings, enter your custom domain (e.g., `telemarketing-hub.interesto.nl`)
   - Create a CNAME record in your DNS pointing to `interesto.github.io`

3. **Enable Automatic Deployments:**
   - The GitHub Actions workflow (`.github/workflows/deploy.yml`) will handle automatic deployments
   - Every push to main branch will trigger a deployment

#### Manual GitHub Pages Deployment:
```bash
./deploy.sh github-pages
```

### 2. Netlify

**Best for:** Advanced features, global CDN, continuous deployment

#### Setup Instructions:

1. **Connect GitHub Repository:**
   - Sign up at [netlify.com](https://netlify.com)
   - Click "New site from Git"
   - Select your GitHub repository
   - Connect and authorize Netlify

2. **Configure Build Settings:**
   - Build command: `npm run build` (if you have a build script)
   - Publish directory: `.` (root directory)
   - Check "Deploy preview" for pull requests

3. **Set Environment Variables:**
   - Add any environment variables needed in the "Environment variables" section

4. **Deploy:**
```bash
./deploy.sh netlify
```

### 3. Vercel

**Best for:** Modern development experience, edge functions, analytics

#### Setup Instructions:

1. **Install Vercel CLI:**
```bash
npm install -g vercel
```

2. **Deploy:**
```bash
vercel
```

3. **Link to Project:**
```bash
vercel --link
```

4. **Deploy to Production:**
```bash
vercel --prod
```

### 4. Custom Server (SSH/FTP)

**Best for:** Existing infrastructure, full control

#### Using rsync:
```bash
# Sync files to remote server
rsync -avz --delete . user@server:/path/to/webroot/

# Or using the deploy script
./deploy.sh manual
```

#### Using FTP:
```bash
# Install lftp for better FTP support
sudo apt install lftp

# Upload via FTP
lftp -c "open ftp.yourserver.com; user username password; mirror -R . /public_html/"
```

## ⚡ CI/CD Automation

### GitHub Actions (Already Configured)

The repository includes a GitHub Actions workflow that:

1. ✅ Runs on every push to main branch
2. ✅ Builds the project (if needed)
3. ✅ Deploys to GitHub Pages automatically
4. ✅ Can be extended for additional deployment targets

#### To customize the workflow:

Edit `.github/workflows/deploy.yml`:

```yaml
name: Deploy Knowledge Hub

on:
  push:
    branches: [ main ]
  # Add other triggers as needed

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
      # Add your custom build steps here
      # Add deployment steps for additional platforms
```

### Webhook-based Deployments

Set up webhooks for automatic deployments:

1. **GitHub Webhooks:**
   - Repository Settings > Webhooks
   - Payload URL: `https://api.netlify.com/buildHooks/your-hook-id`
   - Content type: `application/json`
   - Which events: `Just the push event`

2. **Netlify Webhooks:**
   - Netlify Dashboard > Site Settings > Build & deploy > Webhooks
   - Add GitHub webhook URL

## 🔧 Environment Configuration

### Environment Variables

Create a `.env` file for environment-specific settings:

```env
# Analytics
GA_ID=G-XXXXXXXXXX

# API Keys
API_KEY=your-api-key-here

# Deployment Settings
NODE_ENV=production
```

### Custom Domain Configuration

1. **GitHub Pages Custom Domain:**
   - Add CNAME record to your DNS
   - Set custom domain in GitHub Pages settings

2. **Netlify Custom Domain:**
   - Add domain in Netlify dashboard
   - Netlify automatically provisions SSL certificates

3. **Cloudflare Custom Domain:**
   - Add CNAME record in Cloudflare
   - Configure proxy settings as needed

## 📊 Monitoring & Analytics

### Built-in Analytics

The website includes basic analytics tracking. To configure:

1. **Google Analytics:**
   - Add your GA tracking ID to the script
   - Update in `index.html`

2. **Custom Analytics:**
   - Add your analytics provider's tracking code
   - Place in the `<head>` section of `index.html`

### Deployment Monitoring

- **GitHub Actions:** Check deployment status in the Actions tab
- **Netlify:** Monitor deployments in the Netlify dashboard
- **Email Notifications:** Configure email alerts for deployment failures

## 🚨 Troubleshooting

### Common Issues

1. **Deployment Fails:**
   - Check git status for uncommitted changes
   - Verify GitHub authentication
   - Check build logs for errors

2. **404 Errors:**
   - Ensure `index.html` is in the root directory
   - Check routing configuration if using client-side routing

3. **SSL Certificate Issues:**
   - Wait for automatic SSL provisioning (Netlify/Cloudflare)
   - Verify DNS configuration
   - Check certificate expiration dates

### Debug Mode

Enable debug mode for troubleshooting:

```bash
# Enable verbose output
./deploy.sh --verbose

# Check deployment logs
git log --oneline -5
```

## 🔄 Maintenance Updates

### Automatic Updates

The system is designed for automatic updates:

1. **Content Updates:** Simply commit changes to markdown files
2. **Code Updates:** Update HTML/CSS/JS files and commit
3. **Dependencies:** Update any npm packages and commit changes

### Scheduled Deployments

For scheduled content updates, set up:

1. **GitHub Actions Scheduled Workflow:**
```yaml
name: Scheduled Update
on:
  schedule:
    - cron: '0 9 * * 1' # Every Monday at 9 AM
jobs:
  update-content:
    runs-on: ubuntu-latest
    steps:
      # Add update logic here
```

2. **Cron Job for Local Updates:**
```bash
# Add to crontab
0 9 * * 1 cd /path/to/project && git pull && ./deploy.sh github-pages
```

## 🎯 Next Steps

1. **Choose your preferred deployment method**
2. **Set up the chosen platform following the instructions above**
3. **Test the deployment**
4. **Configure monitoring and analytics**
5. **Set up automated deployment workflows**

For help with deployment or questions about the setup, please create an issue in the repository or contact the development team.