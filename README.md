# Loop Engineering — Agent Factory by Panaversity

Building 8 loops, easy to hard, from the **Loop Engineering crash course**.

> *"I don't prompt Claude anymore. I have loops running that prompt Claude... my job is to write loops."*  
> — Boris Cherny, creator of Claude Code

---

## What Is Loop Engineering?

The shift from manually prompting an AI agent step-by-step to **designing a system that prompts the agent for you** — automatically, on a schedule, while you sleep.

Every loop has 6 parts:

| Part | Role |
|------|------|
| **Heartbeat** | Starts each run (schedule, event, or timer) |
| **Worktree** | Isolation — parallel agents don't overwrite each other |
| **Skill** | Project knowledge written once, loaded every run |
| **Maker–Checker** | One agent writes, a different agent checks |
| **Connector (MCP)** | Acts in real tools — opens PRs, posts to Slack, etc. |
| **Spine** | A file on disk that survives between runs — *no spine, no loop* |

---

## Projects

| # | Project | Concept | Status |
|---|---------|---------|--------|
| 1 | [Watch Loop](./project-1-watch-loop/) | In-session heartbeat (`/loop`) | ✅ Done |
| 2 | Make the Tests Pass, Then Stop | Conditional loop (`/goal`) + Maker–Checker | 🔜 Coming soon |
| 3 | Morning Brief with Memory | Scheduled loop + Spine | 🔜 Coming soon |
| 4 | PR Reviewer | Event-driven loop | 🔜 Coming soon |
| 5 | Dependency Auditor | Scheduled + MCP Connector | 🔜 Coming soon |
| 6 | Self-Improving Loop | Spine + Dreaming | 🔜 Coming soon |
| 7 | Multi-Agent Triage | Worktrees + Subagents | 🔜 Coming soon |
| 8 | Full Morning Maintenance Loop | All 6 parts | 🔜 Coming soon |

---

## Tool

Built with **[Claude Code](https://code.claude.com)** — Anthropic's official coding agent CLI.

---

## Course

**Loop Engineering: A Crash Course** · Agent Factory by Panaversity  
*15 Concepts · From agentic coding to self-prompting systems*
