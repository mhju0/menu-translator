# menu-translator
Full-stack web app: upload a Korean menu photo, get a structured translation (5 languages).
Azure Computer Vision OCR, then Azure OpenAI analysis. Portfolio repo; no license granted.

Execution: CLOUD-OK
UI checks in the cloud: headless Playwright against a dev server inside the VM, or the PR preview URL; never the owner's Chrome.

## Layout
- `backend/app/`: FastAPI. `main.py` (app, CORS, middleware), `database.py` (SQLAlchemy/SQLite), `routers/scan.py`, `services/ocr.py`, `services/translator.py`, `models/schemas.py`.
- `frontend/src/`: Next.js 16 + React 19 + Tailwind. `app/` pages, `components/`, `lib/api.ts` (API client).

## Commands
- Backend: `cd backend && python -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt`, then `uvicorn app.main:app --reload --port 8000` (health: `/api/health`).
- Frontend: `cd frontend && npm install && npm run dev` (http://localhost:3000); `npm run build`.
- API: `POST /api/scan`, `GET /api/history`, `GET /api/history/{id}`, `GET /api/health`.

## Verify
- `scripts/check.sh` (full: Python compile, `tsc --noEmit`, `next build`) and `scripts/check.sh --fast` (no build); ends with `GATE: PASS`.
- There is no test suite or lint config yet.
- Browser/e2e checks: headless Playwright via `~/.agents/bin/heavy browser -- <cmd>`.

## Gotchas
- `backend/.env` holds real Azure keys and is gitignored; copy from `backend/.env.example`. Frontend uses `frontend/.env.local` (`NEXT_PUBLIC_API_BASE`).
- Scan requests are IP rate-limited (`RATE_LIMIT_PER_MINUTE`) with file size/type validation. Keep both when editing `routers/scan.py`.
- `backend/menu_translator.db` is local SQLite data; do not commit it.

## Docs
- `README.md` (Korean): setup, env vars, API response example.
