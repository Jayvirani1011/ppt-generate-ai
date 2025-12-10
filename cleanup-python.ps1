# Remove Python Backend Script
# This script backs up and optionally removes the Python parser backend

Write-Host "🧹 Python Backend Cleanup Script" -ForegroundColor Cyan
Write-Host "================================`n" -ForegroundColor Cyan

$pythonDir = ".\backend\python-parser"
$backupDir = ".\backend\python-parser.backup"

if (Test-Path $pythonDir) {
    Write-Host "📁 Found Python backend at: $pythonDir" -ForegroundColor Yellow
    
    # Ask user what to do
    Write-Host "`nWhat would you like to do?" -ForegroundColor White
    Write-Host "1. Backup Python backend (rename to .backup)" -ForegroundColor Green
    Write-Host "2. Delete Python backend completely" -ForegroundColor Red
    Write-Host "3. Cancel (do nothing)" -ForegroundColor Gray
    
    $choice = Read-Host "`nEnter your choice (1/2/3)"
    
    switch ($choice) {
        "1" {
            Write-Host "`n📦 Creating backup..." -ForegroundColor Yellow
            
            # Remove existing backup if exists
            if (Test-Path $backupDir) {
                Write-Host "   Removing old backup..." -ForegroundColor Gray
                Remove-Item -Path $backupDir -Recurse -Force
            }
            
            # Rename to backup
            Rename-Item -Path $pythonDir -NewName "python-parser.backup"
            Write-Host "✅ Python backend backed up to: $backupDir" -ForegroundColor Green
            Write-Host "`n💡 You can restore it by renaming back to 'python-parser'" -ForegroundColor Cyan
        }
        
        "2" {
            Write-Host "`n⚠️  WARNING: This will permanently delete the Python backend!" -ForegroundColor Red
            $confirm = Read-Host "Are you sure? Type 'DELETE' to confirm"
            
            if ($confirm -eq "DELETE") {
                Write-Host "`n🗑️  Deleting Python backend..." -ForegroundColor Red
                Remove-Item -Path $pythonDir -Recurse -Force
                Write-Host "✅ Python backend deleted successfully" -ForegroundColor Green
            } else {
                Write-Host "❌ Deletion cancelled" -ForegroundColor Yellow
            }
        }
        
        "3" {
            Write-Host "`n❌ Cancelled - No changes made" -ForegroundColor Gray
        }
        
        default {
            Write-Host "`n❌ Invalid choice - No changes made" -ForegroundColor Red
        }
    }
    
} else {
    Write-Host "ℹ️  Python backend not found at: $pythonDir" -ForegroundColor Gray
    Write-Host "   It may have already been removed." -ForegroundColor Gray
}

Write-Host "`n✨ Cleanup script completed!" -ForegroundColor Cyan
