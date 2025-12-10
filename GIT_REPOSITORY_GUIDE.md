# PPT Enhancement with AI - Git Repository Setup

## 📁 Repository Structure

This project is organized into **3 separate Git repositories**:

### 1. Frontend Repository
**Location:** `frontend/`  
**Technology:** React + TypeScript + Vite  
**Purpose:** User interface for uploading and viewing enhanced presentations

### 2. Backend (Node.js) Repository
**Location:** `backend/node-server/`  
**Technology:** Node.js + Express + PostgreSQL  
**Purpose:** Main API server with Gemini AI integration

### 3. Backend (Python) Repository
**Location:** `backend/python-parser/`  
**Technology:** Python + FastAPI  
**Purpose:** PPTX parsing and generation service

---

## ✅ Repository Status

All three repositories have been initialized with:
- ✅ Git repository initialized
- ✅ Proper .gitignore files
- ✅ Initial commit created
- ✅ Clean project structure

---

## 🚀 How to Push to GitHub

### Option 1: Push All Three Separately

#### **Frontend Repository**
```bash
cd frontend
git remote add origin https://github.com/YOUR_USERNAME/ppt-enhancement-frontend.git
git branch -M main
git push -u origin main
```

#### **Backend Node.js Repository**
```bash
cd backend/node-server
git remote add origin https://github.com/YOUR_USERNAME/ppt-enhancement-backend-nodejs.git
git branch -M main
git push -u origin main
```

#### **Backend Python Repository**
```bash
cd backend/python-parser
git remote add origin https://github.com/YOUR_USERNAME/ppt-enhancement-backend-python.git
git branch -M main
git push -u origin main
```

### Option 2: Create GitHub Repos via CLI (GitHub CLI required)

```bash
# Frontend
cd frontend
gh repo create ppt-enhancement-frontend --public --source=. --remote=origin --push

# Backend Node.js
cd ../backend/node-server
gh repo create ppt-enhancement-backend-nodejs --public --source=. --remote=origin --push

# Backend Python
cd ../python-parser
gh repo create ppt-enhancement-backend-python --public --source=. --remote=origin --push
```

---

## 📊 Repository Details

### Frontend Repository
```
Commit: f1f4c9b
Files: 41 files
Lines: 8,979 insertions
Description: React app with slide viewer and upload functionality
```

**Key Features:**
- React + TypeScript + Tailwind CSS
- Slide Viewer component with PowerPoint-like UI
- Upload page with drag-and-drop
- Zustand state management
- Responsive design system

### Backend Node.js Repository
```
Commit: 3741b90
Files: 67 files
Lines: 13,492 insertions
Description: Express API with Gemini AI integration and PostgreSQL
```

**Key Features:**
- Express.js REST API
- Gemini AI integration for slide enhancement
- PostgreSQL database with Sequelize ORM
- File upload handling with Multer
- Clean Microsoft PowerPoint-style HTML generation
- Python service integration

### Backend Python Repository
```
Commit: aa37a7e
Files: 8 files
Lines: 877 insertions
Description: FastAPI parser service for PPTX processing
```

**Key Features:**
- FastAPI framework
- PPTX parsing with python-pptx
- PPTX generation and enhancement
- Non-destructive slide modification
- Image handling support

---

## 🔧 Environment Setup

### Frontend (.env)
```env
VITE_API_URL=http://localhost:3001
```

### Backend Node.js (.env)
```env
# Server
PORT=3001
NODE_ENV=development

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=pptgenius_ai
DB_USER=postgres
DB_PASSWORD=your_password

# Gemini AI
GEMINI_API_KEY=your_api_key_here
GEMINI_MODEL=gemini-1.5-flash

# Python Service
PYTHON_SERVICE_URL=http://localhost:8000
```

### Backend Python (.env)
```env
PORT=8000
TEMP_DIR=./temp
```

---

## 📦 Installation & Running

### 1. Frontend
```bash
cd frontend
npm install
npm run dev
# Runs on http://localhost:5173
```

### 2. Backend Node.js
```bash
cd backend/node-server
npm install
npm run dev
# Runs on http://localhost:3001
```

### 3. Backend Python
```bash
cd backend/python-parser
python -m venv venv
venv\Scripts\activate  # Windows
source venv/bin/activate  # Mac/Linux
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
# Runs on http://localhost:8000
```

---

## 🌳 Git Workflow

### Making Changes

#### In Frontend:
```bash
cd frontend
git add .
git commit -m "feat: add new feature"
git push origin main
```

#### In Backend Node.js:
```bash
cd backend/node-server
git add .
git commit -m "feat: add new API endpoint"
git push origin main
```

#### In Backend Python:
```bash
cd backend/python-parser
git add .
git commit -m "feat: improve PPTX parsing"
git push origin main
```

### Creating Branches
```bash
# Frontend
cd frontend
git checkout -b feature/new-component
# ... make changes ...
git push -u origin feature/new-component

# Similar for backend repos
```

---

## 📝 Commit Message Convention

Follow conventional commits format:

- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting)
- `refactor:` - Code refactoring
- `test:` - Adding tests
- `chore:` - Maintenance tasks

**Examples:**
```
feat: add chart.js integration for data slides
fix: resolve PowerPoint style rendering issue
docs: update API documentation
refactor: improve slide HTML generation
```

---

## 🔗 Repository Dependencies

```
Frontend
   ↓
Node.js Backend → Python Backend
   ↓
PostgreSQL
```

**Note:** All three repos are independent but work together:
1. Frontend calls Node.js backend
2. Node.js backend calls Python backend for PPTX processing
3. Node.js backend uses Gemini AI for content enhancement

---

## 📚 Additional Resources

### Documentation Files Included:
- `IMPLEMENTATION.md` - Complete implementation guide
- `WORLD_CLASS_SLIDES.md` - Slide design documentation
- `GEMINI_INTEGRATION.md` - AI integration guide (in node-server)
- `README.md` - Each repo has its own README

---

## 🎯 Next Steps

1. **Create GitHub Repositories** - Create 3 repos on GitHub
2. **Add Remote Origins** - Link local repos to GitHub
3. **Push Code** - Push all three repositories
4. **Set Up CI/CD** - Optional: Add GitHub Actions
5. **Add Collaborators** - If working in a team
6. **Create Documentation** - Wiki or additional docs
7. **Add Issues/Projects** - For project management

---

## 🛡️ Security Notes

**Important Files to NEVER commit:**
- ✅ `.env` files (already in .gitignore)
- ✅ `node_modules/` (already in .gitignore)
- ✅ `venv/` (already in .gitignore)
- ✅ `uploads/*.pptx` (already in .gitignore)
- ✅ API keys or passwords

**Before pushing, verify:**
```bash
git status
# Make sure no sensitive files are staged
```

---

## 📞 Support

For questions or issues:
- Check individual README.md files in each repo
- Review documentation files
- Check git logs: `git log --oneline`

---

**Created:** December 9, 2024  
**Version:** 1.0.0  
**Repositories:** 3 (Frontend, Backend Node.js, Backend Python)
