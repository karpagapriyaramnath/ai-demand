# AI Demand Forecasting

Enterprise demand forecasting platform with FastAPI, SQLAlchemy, MySQL, React, Vite, Electron, Recharts, notifications, admin analytics, report exports, and model comparison workflows.

## Setup

Fast local start on Windows:

```powershell
.\start-backend.bat
.\start-frontend.bat
```

If dependency installation was interrupted or the backend reports missing modules, reset the backend environment:

```powershell
.\reset-backend-env.bat
```

The backend now automatically uses SQLite in development when the default placeholder MySQL password is still present. Set a real `DB_PASSWORD` or `DATABASE_URL` when you want MySQL.

### Backend

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
copy .env.example .env
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

If you do not have `.env.example`, copy `backend/.env` and replace the database password and JWT secret before running outside local development.

Seed demo data after the backend environment is installed:

```powershell
python scripts\seed_demo.py
```

Demo login:

```text
admin@example.com / Admin@12345
```

### Frontend

```powershell
cd frontend
npm install
npm run dev
```

Production build:

```powershell
npm run build
npm run serve:dist
```

Desktop packaging:

```powershell
npm run desktop:build
```

## API

- Health: `GET /health`
- Docs: `GET /api/v1/docs`
- Datasets: `/api/v1/datasets`
- Forecasts: `/api/v1/forecasts`
- Analytics: `/api/v1/analytics`
- Admin: `/api/v1/admin`
- Notifications: `/api/v1/notifications`
- Reports: `/api/v1/reports`

All v1 APIs use a standard response envelope:

```json
{
  "success": true,
  "message": "ok",
  "data": {},
  "meta": null
}
```

## Forecasting Engine

The forecasting service supports model strategy names for ARIMA, Prophet, LSTM, XGBoost, and Random Forest. The current implementation uses deterministic baseline strategies under a shared pipeline so the API, metrics, comparison, versioning, and dashboard are production-shaped even when heavyweight model runtimes are not installed. Swap individual strategy methods in `backend/services/forecasting.py` with real library-backed implementations as infrastructure allows.

## Deployment Notes

- Use MySQL 8+ and Alembic migrations in production.
- Run long forecasts and report exports in a background worker.
- Serve the frontend `dist` directory behind a CDN or reverse proxy.
- Keep `SECRET_KEY`, database credentials, and CORS origins in a secret manager.
- Exclude `node_modules`, `dist`, `dist-electron`, virtualenv folders, and generated reports from source control.
