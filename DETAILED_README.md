# 💰 Expense Tracker Application

A modern full-stack expense management application built with **Next.js** (Frontend) and **FastAPI** (Backend), integrated with **Azure Cosmos DB** for data storage and **Azure Blob Storage** for file uploads.

## ✨ Features

- ✅ **Category Management** - Create, read, update, delete expense categories with custom colors and icons
- ✅ **Expense Tracking** - Add, view, and delete expenses with detailed information
- ✅ **Receipt Upload** - Upload receipt images and attach them to expenses
- ✅ **Responsive UI** - Modern, mobile-friendly interface with dark/light theme support
- ✅ **Real-time Sync** - Frontend syncs with Python backend for data persistence
- ✅ **Azure Integration** - Full Azure Cosmos DB and Blob Storage integration

## 🏗️ Architecture

```
┌─────────────────────┐         ┌──────────────────┐
│   Next.js Frontend  │         │  Python Backend  │
│  (Port 3000)        │◄───────►│  (Port 8000)     │
│                     │         │  FastAPI         │
└─────────────────────┘         └──────────────────┘
         │                               │
         │                               │
         ▼                               ▼
    ┌─────────────────────────────────────────┐
    │     Azure Services                      │
    │  ├─ Cosmos DB (Data)                    │
    │  └─ Blob Storage (Files)                │
    └─────────────────────────────────────────┘
```

## 📋 Prerequisites

- **Python 3.8+** - For backend
- **Node.js 16+** - For frontend
- **npm or pnpm** - For package management

## 🚀 Quick Start

### Option 1: Automated Startup

**PowerShell (Windows):**
```powershell
cd expense-tracker-app
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
.\start.ps1
```

**Bash (Linux/Mac):**
```bash
cd expense-tracker-app
chmod +x start.sh
./start.sh
```

### Option 2: Manual Startup

**Terminal 1 - Backend:**
```bash
cd expense-tracker-app/backend
python -m pip install -r requirements.txt
python -m uvicorn main:app --port 8000 --reload
```

**Terminal 2 - Frontend:**
```bash
cd expense-tracker-app
npm install
npm run dev
```

## 🌐 Accessing the Application

| Component | URL | Details |
|-----------|-----|---------|
| **Frontend** | http://localhost:3000 | Next.js application |
| **Backend API** | http://localhost:8000 | FastAPI server |
| **API Docs** | http://localhost:8000/docs | Swagger UI documentation |
| **API Health** | http://localhost:8000/health | Health check endpoint |

## 🔌 Backend API Endpoints

### Health & Status
- `GET /` - Root endpoint with API info
- `GET /health` - Health check endpoint

### Categories
- `GET /categories` - Get all categories
- `POST /categories` - Create new category
- `PUT /categories/{id}` - Update category
- `DELETE /categories/{id}` - Delete category

### Expenses
- `GET /expenses` - Get all expenses (sorted by date)
- `POST /expenses` - Create new expense
- `DELETE /expenses/{id}` - Delete expense

### File Upload
- `POST /upload` - Upload receipt file
  - Supports: PNG, JPG, JPEG, PDF
  - Returns: File URL for storage

## 📦 Project Structure

```
expense-tracker-app/
├── app/                          # Next.js app directory
│   ├── page.tsx                  # Main page
│   ├── client-page.tsx           # Client components
│   ├── layout.tsx                # Root layout
│   └── api/                      # API routes
│       ├── categories/
│       │   ├── route.ts          # GET/POST categories
│       │   └── [id]/route.ts     # DELETE category
│       ├── expenses/
│       │   ├── route.ts          # GET/POST expenses
│       │   └── [id]/route.ts     # DELETE expense
│       └── upload/
│           └── route.ts          # POST upload
├── components/                   # React components
│   ├── expense-form.tsx          # Expense form
│   ├── expenses-dashboard.tsx    # Dashboard
│   ├── categories-panel.tsx      # Category panel
│   └── ui/                       # UI components
├── backend/                      # Python backend
│   ├── main.py                   # FastAPI app
│   ├── requirements.txt          # Python dependencies
│   ├── test_simple.py            # API tests
│   └── .env                      # Environment variables
├── .env                          # Root environment variables
├── .env.local                    # Local overrides
├── package.json                  # Frontend dependencies
├── tsconfig.json                 # TypeScript config
├── next.config.mjs               # Next.js config
└── README.md                     # This file
```

## ⚙️ Environment Setup

### Frontend (.env.local)
```
NEXT_PUBLIC_API_BASE_URL=http://localhost:8000
```

### Backend (.env)
```
# Azure Cosmos DB
COSMOS_DB_URL=your_cosmos_url
COSMOS_DB_KEY=your_cosmos_key
COSMOS_DB_NAME=expense_db
CATEGORIES_CONTAINER=categories
EXPENSES_CONTAINER=expenses

# Azure Storage
AZURE_STORAGE_ACCOUNT=your_storage_account
AZURE_STORAGE_CONTAINER=bills
AZURE_STORAGE_KEY=your_storage_key
```

## 🧪 Testing the API

### Using Swagger UI
1. Open http://localhost:8000/docs
2. Try out all endpoints directly in the browser

### Using cURL

**Create Category:**
```bash
curl -X POST http://localhost:8000/categories \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Food",
    "color": "#FF5733",
    "icon": "🍔"
  }'
```

**Get All Expenses:**
```bash
curl http://localhost:8000/expenses
```

**Create Expense:**
```bash
curl -X POST http://localhost:8000/expenses \
  -H "Content-Type: application/json" \
  -d '{
    "amount": 50.75,
    "date": "2025-12-28",
    "category_id": "cat-123",
    "note": "Lunch",
    "file_url": null
  }'
```

### Using Python
```bash
cd backend
python test_simple.py
```

## 🔧 Common Issues & Solutions

### Issue: Backend returns "Not Found"
**Solution:** Make sure backend is running on port 8000 and the environment variable `COSMOS_DB_URL` is set correctly in `.env`

### Issue: Frontend cannot connect to backend
**Solution:** Check that `.env.local` has `NEXT_PUBLIC_API_BASE_URL=http://localhost:8000`

### Issue: File upload fails
**Solution:** Ensure Azure Storage credentials are set in `.env` or the backend is running in development mode

### Issue: Port already in use
**Solution:** Kill existing processes:
```powershell
# PowerShell
Stop-Process -Name python -Force
Stop-Process -Name node -Force
```

## 📊 Data Models

### Category
```json
{
  "id": "uuid",
  "name": "Food",
  "color": "#FF5733",
  "icon": "🍔"
}
```

### Expense
```json
{
  "id": "uuid",
  "amount": 50.75,
  "date": "2025-12-28",
  "category_id": "uuid",
  "note": "Lunch at cafe",
  "file_url": "https://..."
}
```

## 🔐 Azure Services Configuration

### Cosmos DB
- **Partition Key:** `/id`
- **Containers:** `categories`, `expenses`
- **Default DB:** `expense_db`

### Blob Storage
- **Container:** `bills`
- **File Access:** Public read

## 🚢 Deployment

### Frontend (Vercel)
```bash
# Connected to main branch
# Auto-deploys on push
npm run build
```

### Backend (Azure App Service)
```bash
# Create Azure App Service
az appservice plan create --name expenseTrackerPlan --sku B1
az webapp create --resource-group myGroup --plan expenseTrackerPlan --name expenseTrackerAPI
git push azure main
```

## 📝 API Response Format

### Success Response
```json
{
  "id": "123",
  "name": "Food",
  "color": "#FF5733",
  "icon": "🍔"
}
```

### Error Response
```json
{
  "detail": "Error message describing what went wrong"
}
```

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/amazing-feature`
2. Commit changes: `git commit -m 'Add amazing feature'`
3. Push to branch: `git push origin feature/amazing-feature`
4. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For issues and questions:
1. Check the troubleshooting section above
2. Review API documentation at http://localhost:8000/docs
3. Check backend logs in terminal
4. Check browser console for frontend errors

## 🎯 Future Enhancements

- [ ] Budget alerts and notifications
- [ ] Monthly expense reports
- [ ] Expense categories analytics
- [ ] Multi-user support with authentication
- [ ] Mobile app (React Native)
- [ ] Recurring expenses
- [ ] Expense splitting
- [ ] Export to CSV/PDF

---

**Last Updated:** December 28, 2025  
**Status:** ✅ Production Ready
