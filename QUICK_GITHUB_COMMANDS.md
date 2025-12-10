# Quick GitHub Setup - Copy & Paste Commands

## 🚀 FASTEST WAY (Monorepo - Single Repository)

### Step 1: Create Repository on GitHub
1. Go to https://github.com/new
2. Repository name: `ppt-generate-ai`
3. Description: "AI-powered PowerPoint presentation generator"
4. Choose Public or Private
5. **DO NOT** check any boxes
6. Click "Create repository"

### Step 2: Copy & Paste These Commands in PowerShell

```powershell
# Navigate to project
cd D:\Personal\PPT_GenerateAI

# Initialize git
git init

# Configure git (replace with your info - only needed once)
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: PPT Generate AI - Complete project"

# Add remote (REPLACE YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

### Step 3: Enter GitHub Credentials
- Username: Your GitHub username
- Password: Use Personal Access Token (not your password)
  - Get token: GitHub → Settings → Developer settings → Personal access tokens → Generate new token

---

## 📝 Example with Real Values

```powershell
cd D:\Personal\PPT_GenerateAI
git init
git add .
git commit -m "Initial commit: PPT Generate AI - Complete project"
git remote add origin https://github.com/johndoe/ppt-generate-ai.git
git branch -M main
git push -u origin main
```

---

## 🔄 Future Updates (After Initial Push)

```powershell
# Navigate to project
cd D:\Personal\PPT_GenerateAI

# Check what changed
git status

# Add changes
git add .

# Commit
git commit -m "Your commit message here"

# Push
git push
```

---

## ⚠️ Important Notes

1. **Replace `YOUR_USERNAME`** with your actual GitHub username
2. **Use Personal Access Token** for password (not GitHub password)
3. **Check `.gitignore`** exists in root before adding files
4. **Never commit** `.env` files or `node_modules/`

---

## 🆘 If Something Goes Wrong

### Authentication Failed?
```powershell
# Use Personal Access Token instead of password
# Or switch to SSH:
git remote set-url origin git@github.com:YOUR_USERNAME/ppt-generate-ai.git
```

### Already Have Git Initialized?
```powershell
# Check if .git exists
Test-Path .git

# If exists, just add remote and push
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git
git push -u origin main
```

### Want to Start Fresh?
```powershell
# Remove existing git
Remove-Item -Recurse -Force .git

# Start over
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git
git push -u origin main
```

