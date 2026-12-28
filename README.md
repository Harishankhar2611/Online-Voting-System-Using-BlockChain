# SecureVote

SecureVote is a React voting interface with a Node.js backend and PostgreSQL database.

## Required configuration

Set these values in `.env`:

```env
DATABASE_URL=postgresql://USERNAME:PASSWORD@HOST:5432/DATABASE_NAME
DATABASE_SSL=false
ADMIN_NAME=ElectionAdmin
ADMIN_ACCESS_CODE=SecureVote!84-Lumen
```

Set `DATABASE_SSL=true` if your PostgreSQL provider requires SSL.

## Run locally

```powershell
npm install
npm run dev
```

The backend starts at `http://localhost:3001`; Vite starts the website and forwards `/api` requests to the backend.

## Database

`database/schema.sql` contains the PostgreSQL tables and demo data. The backend applies this schema when it starts. Vote recording, tally updates, administrator authentication, election scheduling, and result release happen on the backend.
