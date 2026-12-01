# Tech Deep-Dive Challenge Skill (`tech-deep-dive-challenge`)

A portable Antigravity skill that turns your AI assistant into a **30-minute No-AI Tech Challenge Host & Technical Judge** with progressive difficulty (Junior -> Mid -> Senior -> Expert) across Frontend, Backend, CS Fundamentals, and DevOps/Security.

## Repository Structure
```text
tech-deep-dive-challenge/
├── SKILL.md                      # Main skill instructions for the agent
├── README.md                     # Portable setup & usage guide
├── SCHEDULE.md                   # Daily auto-sync schedule specification
├── .gitignore
├── references/
│   ├── topics-ladder.md          # Curated Junior -> Expert topics (FE/BE/CS/DevOps)
│   └── rubric.md                 # Scoring rubric & calibrated cross-examination guide
└── scripts/
    ├── daily-sync.ps1            # Windows: commit-if-changed -> pull --rebase -> push
    ├── daily-sync.sh             # macOS/Linux: commit-if-changed -> pull --rebase -> push
    ├── install-schedule.ps1      # Registers Windows Task Scheduler daily sync
    └── install-schedule.sh       # Registers cron daily sync on macOS/Linux
```

---

## Setup on a New Machine

### 1. Clone directly into Global Antigravity Skills directory
**Windows (PowerShell):**
```powershell
git clone https://github.com/TienDatCactus/tech-deep-dive-challenge.git "$env:USERPROFILE\.gemini\config\skills\tech-deep-dive-challenge"
```
**macOS / Linux:**
```bash
git clone https://github.com/TienDatCactus/tech-deep-dive-challenge.git "$HOME/.gemini/config/skills/tech-deep-dive-challenge"
```

### 2. Enable the Daily Auto-Sync Schedule
See [SCHEDULE.md](./SCHEDULE.md) for full details, or run:
- **Windows:** `powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\.gemini\config\skills\tech-deep-dive-challenge\scripts\install-schedule.ps1"`
- **macOS / Linux:** `"$HOME/.gemini/config/skills/tech-deep-dive-challenge/scripts/install-schedule.sh"`

---

## Note for AI Assistants (Agent Onboarding)
If the user cloned this repository on a new machine and asks you to set it up:
1. Ensure this folder resides at `~/.gemini/config/skills/tech-deep-dive-challenge` (or symlink it there).
2. Read `SCHEDULE.md` and run the OS-appropriate `scripts/install-schedule.*` script to enable daily `commit + pull --rebase + push` synchronization.
3. Ensure the challenge log directory exists (`C:\learn\challenges\` on Windows, or `~/learn/challenges/` on macOS/Linux).
