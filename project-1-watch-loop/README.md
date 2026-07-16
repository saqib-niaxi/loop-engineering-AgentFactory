# Project 1 — Watch Loop

**Loop Engineering · Agent Factory by Panaversity**

A simple in-session loop that watches a long-running task and reports the moment it finishes — without you staring at the terminal.

---

## What This Project Demonstrates

This is **Project 1** from the [Loop Engineering crash course](https://code.claude.com/docs). It demonstrates the most fundamental loop concept:

> Instead of watching a terminal yourself, you build a loop that watches for you.

**Concept used:** Concept 4 — In-session heartbeat (`/loop` in Claude Code)

---

## The 6 Parts of a Loop (Applied Here)

| Part | Role in This Project |
|------|----------------------|
| **Heartbeat** | `/loop 1m` — fires a check every 1 minute |
| **Beat** | Each 1-minute check is one beat |
| **Stopping condition** | The existence of `task-complete.txt` |
| **Spine (memory)** | `progress.md` — records what happened |
| **Worktree** | Not needed (single agent, single task) |
| **Maker–Checker** | Not needed at this level — introduced in Project 2 |

---

## How It Works

```
long-task.ps1 runs in Terminal 1
    ↓ (sleeps 60 seconds, then creates task-complete.txt)

Claude Code runs in Terminal 2
    ↓
/loop 1m "Check if task-complete.txt exists..."
    ↓
Beat 1: file not found → "Still waiting..."
Beat 2: file not found → "Still waiting..."
Beat 3: file found     → "TASK COMPLETE!"
    ↓
You cancel the loop cleanly
```

---

## Files

| File | Purpose |
|------|---------|
| `long-task.ps1` | Simulates a long-running task (sleeps 60 sec, writes a file) |
| `progress.md` | The loop's spine — memory between runs |

---

## How to Run It

### Step 1 — Clone the repo
```powershell
git clone https://github.com/YOUR_USERNAME/loop-engineering-piaic.git
cd loop-engineering-piaic/project-1-watch-loop
```

### Step 2 — Start the long task (Terminal 1)
```powershell
powershell -ExecutionPolicy Bypass -File long-task.ps1
```

You'll see: `Task started... (will finish in 60 seconds)`

### Step 3 — Start Claude Code in a second terminal
```powershell
claude
```

### Step 4 — Start the watch loop inside Claude Code
```
/loop 1m Check if the file "task-complete.txt" exists in this directory. If it does, say "TASK COMPLETE — the long task has finished!" and tell me to cancel the loop. If it does not exist, say "Still waiting... (checking again in 1 minute)"
```

### Step 5 — Cancel the loop when done
```
cancel the loop
```

---

## Key Lessons Learned

1. **A loop replaces you as the watcher** — you define the check once, the loop fires it on a timer
2. **Every firing is a "beat"** — one complete run of the loop's work
3. **The heartbeat lives in your session** — close the terminal and the loop stops (this is by design for in-session loops)
4. **A stopping condition must be testable** — "file exists" is provable; "it looks done" is not
5. **The spine (`progress.md`) is the loop's memory** — critical for multi-run loops (Projects 3+)

---

## What's Next — Project 2

Project 2 introduces the **conditional loop** (`/goal`) — where the loop stops not on a timer, but when a *command* (the test runner) proves the work is actually done. A separate **checker** agent, not the maker, decides "done."

---

## Course

Built as part of the **Loop Engineering crash course** — Agent Factory by Panaversity  
Tool: [Claude Code](https://code.claude.com)
