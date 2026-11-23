# Saaf Sarak

Saaf Sarak (SSSK) is a civic-reporting app for documenting road damage and
tracking reports through review and repair. It includes a citizen app, a
review workflow for the Mayor's designated team, and a contractor workflow.

The project is built with Expo, React Native, TypeScript, FastAPI, Firebase
Firestore, Supabase Storage, and OpenAI's API.

## Repository layout

- `backend/` — FastAPI service and Python dependencies.
- `frontend/` — Expo Router application.
- `design_guidelines.json` — app design tokens and guidelines.

## Requirements

- Python 3.10 or newer.
- Node.js and Yarn 1.22 (the version pinned in `frontend/package.json`).
- Firebase project with Firestore enabled.
- Supabase project with a private Storage bucket.
- OpenAI API key for AI-powered image analysis.

## Configure the backend

1. Copy `backend/.env.example` to `backend/.env`.
2. Set `FIREBASE_SERVICE_ACCOUNT_FILE` to the path of a Firebase service
   account JSON file. Alternatively, set `FIREBASE_SERVICE_ACCOUNT_JSON` to
   the complete service-account JSON on one line.
3. Set `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`, and
   `SUPABASE_STORAGE_BUCKET` for the private bucket.
4. Set `OPENAI_API_KEY` for AI image analysis. The optional `OPENAI_MODEL`
   defaults to `gpt-4o-mini`.

Keep all secret values in local environment files or your hosting provider's
secret manager. Never commit service-account files, API keys, or `.env` files.
The checked-in environment examples contain placeholders only.

## Run locally

In PowerShell, create and activate a backend virtual environment, then install
its dependencies:

```powershell
cd backend
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
Copy-Item .env.example .env
python -m uvicorn server:app --reload --host 0.0.0.0 --port 8001
```

In a second terminal, configure and start the frontend:

```powershell
cd frontend
Copy-Item .env.example .env
yarn install
yarn web
```

Set `EXPO_PUBLIC_BACKEND_URL` in `frontend/.env` to `http://localhost:8001`
for a web preview on the same computer. For Expo Go on a phone, use the
computer's LAN address instead, and keep the phone and computer on the same
network.

## Checks

From `frontend/`:

```powershell
yarn tsc --noEmit
yarn lint
yarn expo export --platform web
```

From `backend/`:

```powershell
python -m compileall -q .
```

## Deployment and security

Set backend secrets in the hosting provider, and set
`EXPO_PUBLIC_BACKEND_URL` to the deployed backend URL before building the app.
Never put private API keys in `EXPO_PUBLIC_*` variables; those are included in
the client bundle.

This repository is a project prototype. The backend does not provide
server-side citizen or staff authentication and authorization. Add appropriate
access control, abuse protection, and deployment-specific CORS configuration
before exposing a production service or real user data.
