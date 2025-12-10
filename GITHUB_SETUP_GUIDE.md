# Complete GitHub Setup Guide - PPT Generate AI

## Repository Name Suggestions:
- **Monorepo (Recommended)**: `ppt-generate-ai` or `pptgenius-ai`
- **Separate Repos**: 
  - Frontend: `ppt-generate-ai-frontend`
  - Backend: `ppt-generate-ai-backend`

---

## OPTION 1: Single Repository (Monorepo) - RECOMMENDED

### Step 1: Create GitHub Repository

1. Go to [GitHub.com](https://github.com) and sign in
2. Click the **"+"** icon in the top right corner
3. Select **"New repository"**
4. Fill in the details:
   - **Repository name**: `ppt-generate-ai` (or your preferred name)
   - **Description**: "AI-powered PowerPoint presentation generator and enhancer"
   - **Visibility**: Choose Public or Private
   - **DO NOT** check "Initialize with README" (we already have code)
   - **DO NOT** add .gitignore or license (we'll add them)
5. Click **"Create repository"**

### Step 2: Initialize Git in Root Directory

Open PowerShell/Terminal in your project root: `D:\Personal\PPT_GenerateAI`

```powershell
# Navigate to project root
cd D:\Personal\PPT_GenerateAI

# Initialize git repository
git init

# Check git status
git status
```

### Step 3: Create/Update Root .gitignore

Create a `.gitignore` file in the root directory:

```powershell
# Create .gitignore in root
New-Item -Path .gitignore -ItemType File -Force
```

Add this content to `.gitignore`:

```
# Dependencies
node_modules/
/.pnp
.pnp.js

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Build outputs
/build
/dist
*.zip

# Logs
logs/
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
lerna-debug.log*

# Temporary files
temp/
uploads/
*.pptx
!SIH2025-IDEA-Presentation-Format.pptx

# OS files
.DS_Store
Thumbs.db
*.swp
*.swo
*~

# Editor directories
.vscode/
.idea/
*.suo
*.ntvs*
*.njsproj
*.sln

# Testing
/coverage
.nyc_output

# Misc
*.local
.vite/
dist-ssr/

# Python (if any)
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
venv/
env/

# Database
*.db
*.sqlite
*.sqlite3

# Documentation (keep only essential)
# Uncomment if you want to exclude docs
# *.docx
# *.pdf
```

### Step 4: Update Backend .gitignore

Update `backend/node-server/.gitignore`:

```
node_modules/
.env
.env.local
logs/
*.log
temp/
uploads/
*.pptx
!test_enhanced.pptx
.DS_Store
coverage/
.nyc_output
```

### Step 5: Add All Files to Git

```powershell
# Add all files
git add .

# Check what will be committed
git status
```

### Step 6: Create Initial Commit

```powershell
# Create first commit
git commit -m "Initial commit: PPT Generate AI - Frontend and Backend"

# Verify commit
git log --oneline
```

### Step 7: Add Remote Repository

```powershell
# Add GitHub remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git

# Verify remote
git remote -v
```

### Step 8: Push to GitHub

```powershell
# Rename default branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

### Step 9: Verify on GitHub

1. Go to your GitHub repository
2. Refresh the page
3. You should see all your files uploaded

---

## OPTION 2: Separate Repositories (Frontend & Backend)

### FRONTEND REPOSITORY SETUP

#### Step 1: Create Frontend Repository on GitHub

1. Go to GitHub and create new repository
2. Name: `ppt-generate-ai-frontend`
3. Description: "Frontend for AI-powered PowerPoint generator"
4. Don't initialize with README

#### Step 2: Initialize Git in Frontend

```powershell
# Navigate to frontend directory
cd D:\Personal\PPT_GenerateAI\frontend

# Initialize git
git init

# Add files
git add .

# First commit
git commit -m "Initial commit: PPT Generate AI Frontend"

# Add remote
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai-frontend.git

# Push
git branch -M main
git push -u origin main
```

### BACKEND REPOSITORY SETUP

#### Step 1: Create Backend Repository on GitHub

1. Go to GitHub and create new repository
2. Name: `ppt-generate-ai-backend`
3. Description: "Backend API for AI-powered PowerPoint generator"
4. Don't initialize with README

#### Step 2: Initialize Git in Backend

```powershell
# Navigate to backend directory
cd D:\Personal\PPT_GenerateAI\backend\node-server

# Initialize git
git init

# Add files
git add .

# First commit
git commit -m "Initial commit: PPT Generate AI Backend"

# Add remote
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai-backend.git

# Push
git branch -M main
git push -u origin main
```

---

## Complete Step-by-Step Commands (Monorepo - Copy & Paste)

### For Windows PowerShell:

```powershell
# 1. Navigate to project root
cd D:\Personal\PPT_GenerateAI

# 2. Initialize git
git init

# 3. Create root .gitignore (copy content from Step 3 above)
# Or use: notepad .gitignore

# 4. Add all files
git add .

# 5. Check status
git status

# 6. Configure git (if not done before)
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# 7. Create initial commit
git commit -m "Initial commit: PPT Generate AI - Complete project with frontend and backend"

# 8. Add remote (REPLACE YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git

# 9. Rename branch to main
git branch -M main

# 10. Push to GitHub
git push -u origin main
```

---

## Troubleshooting

### If you get "repository already exists" error:

```powershell
# Check if git is already initialized
ls -Force .git

# If .git exists, remove remote and re-add
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/ppt-generate-ai.git
```

### If push fails due to authentication:

**Option A: Use Personal Access Token**
1. Go to GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token with `repo` permissions
3. Use token as password when pushing

**Option B: Use SSH (Recommended)**
```powershell
# Generate SSH key (if not exists)
ssh-keygen -t ed25519 -C "your.email@example.com"

# Add SSH key to GitHub (copy public key)
cat ~/.ssh/id_ed25519.pub

# Change remote to SSH
git remote set-url origin git@github.com:YOUR_USERNAME/ppt-generate-ai.git
```

### If files are too large:

```powershell
# Check large files
git ls-files | ForEach-Object { Get-Item $_ | Select-Object Name, @{Name="Size(MB)";Expression={[math]::Round($_.Length/1MB,2)}} } | Where-Object {$_.'Size(MB)' -gt 50}

# Remove large files from git history if needed
git rm --cached "path/to/large/file"
```

---

## Recommended Repository Structure (Monorepo)

```
ppt-generate-ai/
├── frontend/
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── ...
├── backend/
│   └── node-server/
│       ├── src/
│       ├── package.json
│       └── ...
├── .gitignore
├── README.md
└── LICENSE
```

---

## Next Steps After Pushing

1. **Add README.md** to root with project description
2. **Add LICENSE** file (MIT recommended)
3. **Set up GitHub Actions** for CI/CD (optional)
4. **Add branch protection rules** (optional)
5. **Add collaborators** if working in team

---

## Quick Reference Commands

```powershell
# Check status
git status

# Add files
git add .

# Commit changes
git commit -m "Your commit message"

# Push to GitHub
git push

# Pull latest changes
git pull

# Check remote
git remote -v

# View commit history
git log --oneline
```

---

## Important Notes

1. **Never commit** `.env` files (contains API keys)
2. **Never commit** `node_modules/` (too large)
3. **Never commit** temporary files in `temp/` or `uploads/`
4. **Always check** `git status` before committing
5. **Use meaningful** commit messages

---

## Repository URLs Format

- **HTTPS**: `https://github.com/YOUR_USERNAME/ppt-generate-ai.git`
- **SSH**: `git@github.com:YOUR_USERNAME/ppt-generate-ai.git`

Replace `YOUR_USERNAME` with your actual GitHub username!

