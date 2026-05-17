# GitHub Setup Guide

## Create GitHub Repository

1. Go to https://github.com/new
2. Enter repository name: `devops`
3. Add description: "Infrastructure as Code using Terraform"
4. Choose **Public** or **Private**
5. **DO NOT** initialize with README (we have one)
6. Click "Create repository"

## Push Local Code to GitHub

### Option 1: Using HTTPS

```bash
# Navigate to your devops directory
cd c:\Users\lisdibrani\OneDrive\Desktop\devops

# Initialize git (if not already done)
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial DevOps infrastructure setup"

# Rename branch to main
git branch -M main

# Add remote repository
git remote add origin https://github.com/YOUR_USERNAME/devops.git

# Push to GitHub
git push -u origin main
```

### Option 2: Using SSH (More Secure)

1. **Generate SSH Key** (if you don't have one)
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. **Add SSH Key to GitHub**
   - Go to https://github.com/settings/keys
   - Click "New SSH key"
   - Copy your public key from `~/.ssh/id_ed25519.pub`
   - Paste and save

3. **Push using SSH**
   ```bash
   git remote add origin git@github.com:YOUR_USERNAME/devops.git
   git push -u origin main
   ```

## GitHub Actions Setup

### 1. Add AWS Credentials (Secrets)

1. Go to your GitHub repository
2. Settings → Secrets and variables → Actions
3. Click "New repository secret"
4. Add these secrets:
   - `AWS_ACCESS_KEY_ID`: Your AWS access key
   - `AWS_SECRET_ACCESS_KEY`: Your AWS secret key
   - `AWS_DEFAULT_REGION`: us-east-1 (or your preferred region)

### 2. GitHub Actions Workflows

Workflows are automatically enabled. They will:
- Validate Terraform syntax on push
- Check formatting
- Run `terraform plan` on pull requests

View results in the "Actions" tab.

## Protect Main Branch

1. Go to Settings → Branches
2. Click "Add rule" under Branch protection rules
3. Pattern name: `main`
4. Enable:
   - Require pull request reviews before merging
   - Require status checks to pass
   - Require branches to be up to date

## Regular Workflow

### Creating a Feature Branch
```bash
git checkout -b feature/add-rds-module
```

### Making Changes
```bash
# Edit files
git add terraform/modules/new_module/
git commit -m "Add RDS module"
```

### Creating a Pull Request
```bash
git push origin feature/add-rds-module
```

Then create PR on GitHub to merge into `main`.

## Cloning Repository

To clone this repository on another machine:

```bash
git clone https://github.com/YOUR_USERNAME/devops.git
cd devops
terraform init
```

## Common Git Commands

```bash
# Check status
git status

# See commit history
git log --oneline

# See what changed
git diff

# Undo recent changes
git checkout -- <file>

# Delete a branch
git branch -d <branch_name>

# Switch branches
git checkout <branch_name>
```

## Troubleshooting

### Authentication Failed
```bash
# Clear cached credentials and re-enter
git config --global --unset user.password
git push  # Will prompt for token
```

### Large Files
If file is too large for GitHub:
1. Use Git LFS: `git lfs install`
2. Or add to .gitignore

### Already Exists Error
```bash
# Remote already configured
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/devops.git
```

## Next Steps

1. ✅ Repository created on GitHub
2. ✅ Code pushed to main branch
3. ✅ AWS secrets added to GitHub
4. ✅ GitHub Actions workflows configured
5. Configure branch protection rules
6. Set up automated deployments (optional)
