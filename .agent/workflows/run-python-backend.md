---
description: How to run the Python parser backend
---

# Running the Python Parser Backend

Follow these simple steps to get the Python backend up and running:

## Step 1: Navigate to the Python Parser Directory

```bash
cd d:\Personal\PPT_GenerateAI\backend\python-parser
```

## Step 2: Create Virtual Environment (First Time Only)

```bash
python -m venv venv
```

## Step 3: Activate Virtual Environment

```bash
venv\Scripts\activate
```

You should see `(venv)` prefix in your terminal.

## Step 4: Install Dependencies (First Time or When Updated)

```bash
pip install -r requirements.txt
```

## Step 5: Verify Environment File

Make sure `.env` file exists. If not, copy from example:

```bash
copy .env.example .env
```

## Step 6: Ensure Temp Directory Exists

```bash
if not exist temp mkdir temp
```

// turbo
## Step 7: Run the FastAPI Server

```bash
uvicorn app.main:app --reload --port 8000
```

The server will start at: **http://localhost:8000**

## ✅ Verify It's Running

Open your browser and visit:
- **Health Check**: http://localhost:8000/health
- **API Docs**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## 🛑 To Stop the Server

Press `Ctrl + C` in the terminal

## 📋 Quick Reference

| Command | Purpose |
|---------|---------|
| `venv\Scripts\activate` | Activate virtual environment |
| `deactivate` | Deactivate virtual environment |
| `pip install -r requirements.txt` | Install/update dependencies |
| `uvicorn app.main:app --reload --port 8000` | Start the server |

## 🔥 Common Issues

### Issue: "python not found"
**Solution**: Make sure Python is installed. Download from [python.org](https://www.python.org/downloads/)

### Issue: "Port 8000 already in use"
**Solution**: Either stop the other process or change the port:
```bash
uvicorn app.main:app --reload --port 8001
```

### Issue: Module not found errors
**Solution**: Make sure virtual environment is activated and dependencies are installed:
```bash
venv\Scripts\activate
pip install -r requirements.txt --upgrade
```
