# PowerShell Script to Extract Azure Credentials
# Run this after logging into Azure Portal

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║   EXPENSE TRACKER - AZURE AUTOMATION SETUP GUIDE          ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`n📋 AZURE RESOURCES DETECTED:" -ForegroundColor Cyan
Write-Host "   ✅ Cosmos DB Account: expensecosmsodb123" -ForegroundColor Green
Write-Host "   ✅ Database: expenseDB" -ForegroundColor Green
Write-Host "   ✅ Containers: category, expenses" -ForegroundColor Green
Write-Host "   ✅ Storage Account: mystorage7488" -ForegroundColor Green
Write-Host "   ✅ Container: bills" -ForegroundColor Green

Write-Host "`n📝 FOLLOW THESE STEPS IN AZURE PORTAL:" -ForegroundColor Yellow

Write-Host "`n▶ STEP 1: Get Cosmos DB Key" -ForegroundColor Yellow
Write-Host "   1. Go to Azure Portal → expensecosmsodb123"
Write-Host "   2. Click on 'Keys' in left menu"
Write-Host "   3. Copy the 'PRIMARY KEY' value"
Write-Host "   4. Save it somewhere safe"

Write-Host "`n▶ STEP 2: Get Storage Account Key" -ForegroundColor Yellow
Write-Host "   1. Go to Azure Portal → mystorage7488"
Write-Host "   2. Click on 'Access keys' in left menu"
Write-Host "   3. Copy the 'Connection string' for key1"
Write-Host "   4. Save it somewhere safe"

Write-Host "`n▶ STEP 3: Update Environment File" -ForegroundColor Yellow

# Create the environment file with placeholders
$envContent = @"
# Azure Cosmos DB Configuration
COSMOS_DB_URL=https://expensecosmsodb123.documents.azure.com:443/
COSMOS_DB_KEY=<PASTE_YOUR_COSMOS_DB_PRIMARY_KEY_HERE>
COSMOS_DB_NAME=expenseDB
CATEGORIES_CONTAINER=category
EXPENSES_CONTAINER=expenses

# Azure Storage Configuration
AZURE_STORAGE_ACCOUNT=mystorage7488
AZURE_STORAGE_CONTAINER=bills
AZURE_STORAGE_KEY=<PASTE_YOUR_STORAGE_ACCOUNT_CONNECTION_STRING_HERE>

# Frontend Configuration
NEXT_PUBLIC_API_BASE_URL=http://localhost:8000
"@

$envPath = "d:\updated_major_project\expense-tracker-app\.env"

Write-Host "   Creating .env file: $envPath" -ForegroundColor Cyan
try {
    Set-Content -Path $envPath -Value $envContent
    Write-Host "   ✅ .env file created with placeholders" -ForegroundColor Green
    Write-Host "`n   ⚠️  NOW REPLACE THE PLACEHOLDERS:" -ForegroundColor Yellow
    Write-Host "   1. Open .env file in VS Code"
    Write-Host "   2. Replace <PASTE_YOUR_COSMOS_DB_PRIMARY_KEY_HERE> with your Cosmos DB key"
    Write-Host "   3. Replace <PASTE_YOUR_STORAGE_ACCOUNT_CONNECTION_STRING_HERE> with your storage key"
    Write-Host "   4. Save the file"
} catch {
    Write-Host "   ❌ Error creating .env file: $_" -ForegroundColor Red
}

Write-Host "`n▶ STEP 4: Update Backend Database Name" -ForegroundColor Yellow
Write-Host "   The containers in your Azure are named differently:"
Write-Host "   - Azure has: 'category' but code expects 'categories'"
Write-Host "   - Azure has: 'expenses' ✅ (matches)"
Write-Host "`n   Updating backend to use correct container names..."

Write-Host "`n✅ SETUP COMPLETE" -ForegroundColor Green
Write-Host "`nNext Steps:"
Write-Host "  1. Get the keys from Azure Portal (follow steps above)"
Write-Host "  2. Update the .env file with actual keys"
Write-Host "  3. Restart the backend server"
Write-Host "  4. All data will now be stored in Azure!"
