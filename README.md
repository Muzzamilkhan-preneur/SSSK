# Saaf Sarak (SSSK)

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

## Configuration

Copy `.env.example` to `.env` and fill in:

- `FIREBASE_SERVICE_ACCOUNT_FILE` or `FIREBASE_SERVICE_ACCOUNT_JSON`
- `SUPABASE_URL`
- `SUPABASE_SERVICE_ROLE_KEY`
- `SUPABASE_STORAGE_BUCKET`
- `OPENAI_API_KEY`

`OPENAI_MODEL` defaults to `gpt-4o-mini`. `DEMO_SEED=true` adds example reports
and contractors. The frontend defaults to `http://localhost:8001`.

Keep `.env` and Firebase credential files out of source control. Never place
private service keys in `EXPO_PUBLIC_*` variables.

## Run locally

1. Open `.env.example`, copy it to `.env`, and fill in the API keys and service
   credentials.
2. Run `.\setup.ps1`.
3. Run `.\start.ps1`.

The setup script creates the virtual environment and installs frontend and
backend dependencies. The start script opens the API and Expo web app.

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
