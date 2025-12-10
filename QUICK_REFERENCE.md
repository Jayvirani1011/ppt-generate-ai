# 🚀 Quick Reference Guide - Node.js PPT System

## 📁 Project Structure (Updated)

```
PPT_GenerateAI/
├── frontend/                      # React frontend (port 3000)
├── backend/
│   └── node-server/              # Node.js API (port 3001) ✨ NOW HANDLES EVERYTHING
│       ├── src/
│       │   ├── services/
│       │   │   ├── ppt-parser.service.js      # ✅ NEW: Parse PPTX
│       │   │   ├── ppt-generator.service.js   # ✅ NEW: Generate PPTX
│       │   │   └── gemini.service.js          # AI Enhancement
│       │   └── controllers/
│       │       └── upload.controller.js       # ✅ UPDATED: Uses Node.js services
│       └── test-ppt-services.js   # ✅ NEW: Test script
└── MIGRATION_COMPLETE.md          # ✅ Migration summary
```

## ⚡ Quick Commands

### Start Everything
```bash
# Terminal 1: Node.js Server
cd backend/node-server
npm run dev

# Terminal 2: Frontend
cd frontend
npm run dev
```

### Test PPT Services
```bash
cd backend/node-server
npm run test-ppt
```

### Check Health
```bash
curl http://localhost:3001/health
curl http://localhost:3000
```

### View Logs
```bash
# Recent logs
cat backend/node-server/logs/app.log | tail -30

# Follow logs
tail -f backend/node-server/logs/app.log

# Search for errors
cat backend/node-server/logs/app.log | grep -i error
```

## 🔧 Key Configuration

### Environment Variables (.env)
```ini
# Server
PORT=3001
NODE_ENV=development

# Database
DB_HOST=localhost
DB_NAME=pptgenius_ai
DB_USER=postgres
DB_PASSWORD=root

# AI
GEMINI_API_KEY=your_key_here

# Files
UPLOAD_DIR=./uploads
TEMP_DIR=./temp

# ❌ REMOVED: PYTHON_API_URL (no longer needed!)
```

## 📊 How It Works Now

### Upload Flow (100% Node.js)
```
1. Frontend uploads PPTX
   ↓
2. Node.js receives file
   ↓
3. ppt-parser.service.js parses PPTX
   ↓
4. gemini.service.js enhances content
   ↓
5. ppt-generator.service.js creates enhanced PPTX
   ↓
6. Frontend downloads result
```

### Technologies Used

| Component | Library | Purpose |
|-----------|---------|---------|
| Parsing | adm-zip | Extract PPTX (it's a ZIP) |
| Parsing | xml2js | Parse slide XML |
| Images | sharp | Validate images |
| Generation | pptxgenjs | Create PPTX files |
| AI | @google/generative-ai | Gemini API |
| Database | sequelize | PostgreSQL ORM |

## 🧪 Testing

### Unit Test
```bash
npm run test-ppt
```

### Integration Test
1. Open http://localhost:3000
2. Upload `SIH2025-IDEA-Presentation-Format.pptx`
3. Select "Enhance content with AI"
4. Click "Upload & Enhance"
5. Download and open the result

### Expected Result
- ✅ File parses successfully
- ✅ Slides are extracted
- ✅ AI enhances content
- ✅ Download works
- ✅ PPTX opens in PowerPoint

## 🐛 Troubleshooting

### Issue: "Failed to parse PPT"
**Solution:**
- Check file is valid PPTX
- Check file permissions
- View logs for details

### Issue: "Enhancement failed"
**Solution:**
- Check GEMINI_API_KEY in .env
- Verify Gemini API quota
- Check network connection

### Issue: Downloads corrupt file
**Solution:**
- Check TEMP_DIR exists and is writable
- View logs for generation errors
- Try different enhancement options

### Issue: Server won't start
**Solution:**
```bash
# Check PostgreSQL is running
psql -U postgres -l

# Check port is not in use
netstat -ano | findstr :3001

# Check environment
cat .env
```

## 📝 API Endpoints

### Health Check
```bash
GET /health
Response: {"healthy":true,"service":"pptgenius-api"}
```

### Upload & Enhance
```bash
POST /api/upload/ppt
Content-Type: multipart/form-data

Form Data:
- file: PPTX file
- enhancements: ["Enhance content with AI"]
- customInstructions: "Make it professional"
```

### Download
```bash
GET /api/presentations/:sessionId/download
Response: PPTX file
```

## 🗑️ Removing Python Backend

### When Ready
```powershell
# Run cleanup script
.\cleanup-python.ps1

# Choose option:
# 1 = Backup (safe)
# 2 = Delete (permanent)
# 3 = Cancel
```

### Manual Removal
```powershell
# Backup
Rename-Item backend\python-parser backend\python-parser.backup

# Or delete
Remove-Item -Recurse -Force backend\python-parser
```

## 📚 Documentation

- **Migration Details**: `MIGRATION_NODEJS.md`
- **Completion Summary**: `MIGRATION_COMPLETE.md`
- **Verification**: `VERIFICATION_CHECKLIST.md`
- **Node.js README**: `backend/node-server/README.md`

## 🎯 Key Benefits

| Aspect | Improvement |
|--------|------------|
| **Architecture** | Single stack (Node.js only) |
| **Performance** | No HTTP overhead between services |
| **Development** | All code in JavaScript |
| **Deployment** | Simpler, fewer dependencies |
| **Maintenance** | Easier to debug and update |

## 💡 Tips

1. **Always check logs first** when troubleshooting
2. **Test with small files** before large ones
3. **Backup originals** before enhancement
4. **Monitor memory usage** with large files
5. **Keep Python backup** until fully verified

## 📞 Quick Checks

```bash
# Is Node server running?
curl http://localhost:3001/health

# Is frontend running?
curl http://localhost:3000

# Any recent errors?
cat backend/node-server/logs/app.log | grep ERROR | tail -10

# Database connected?
psql -U postgres -d pptgenius_ai -c "SELECT COUNT(*) FROM \"Presentations\";"

# Test PPT services?
npm run test-ppt
```

## 🎉 Success!

If everything above works, you have successfully migrated to a **100% Node.js** architecture!

**No Python needed!** 🐍 ❌ → 🟢 ✅

---

**Quick Help**: If stuck, check `VERIFICATION_CHECKLIST.md` for detailed testing steps.
