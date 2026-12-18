# 🤖 AI Coding Rules

A shared set of software engineering rules for AI coding agents, with stack-specific templates for backend and full-stack projects.

**Claude Code** ![](assets/readme/divider.svg) **Gemini CLI** ![](assets/readme/divider.svg) **Codex CLI** ![](assets/readme/divider.svg) **Cursor** ![](assets/readme/divider.svg) **Windsurf**

[![Core rules](assets/readme/nav-core-rules.svg)](#core-rules) ![](assets/readme/nav-divider.svg) [![Quick start](assets/readme/nav-quick-start.svg)](#quick-start) ![](assets/readme/nav-divider.svg) [![Project templates](assets/readme/nav-project-templates.svg)](#project-templates) ![](assets/readme/nav-divider.svg) [![Updating rules](assets/readme/nav-updating-rules.svg)](#updating-rules)

<a name="core-rules"></a>

## 🧭 Core rules

[![AGENTS.md](assets/readme/link-agents.svg)](AGENTS.md) is the source for rules shared across projects.

| Principle | What the agent should do |
| --- | --- |
| 🏗️ **Separation of concerns** | Keep request parsing, validation, and response formatting in controllers. Put business logic and ownership checks in services. Keep database access in repositories. |
| 🔐 **Application security** | Keep secrets on the server. Authenticate callers and check ownership or permissions for protected operations. Validate external input at the boundary and sanitize it where the context requires it. Parameterize queries and keep sensitive details out of responses and logs. |
| 🔎 **Research and reuse** | Check shared code before creating utilities, components, or types. For unfamiliar, complex, or infrastructure-level work, compare 2–3 established open-source options on GitHub by fit, maintenance, license, and trade-offs. Get approval before implementing one of these features or installing packages for it. |
| ✅ **Quality and verification** | Keep changes scoped. Handle empty data, timeouts, and concurrent or duplicate requests. Avoid N+1 queries. Run existing checks, add tests for critical logic and bug fixes, and review the diff for security issues and leftover debug code. |

<a name="quick-start"></a>

## 🚀 Quick start

### 1. Clone the repository

Choose a location you plan to keep. The installers link to the source file in that checkout.

```sh
git clone https://github.com/februus268/ai-rules.git
cd ai-rules
```

### 2. Set up your tools

The installers create symbolic links at the three CLI paths below. Before replacing an existing rule, they move it to a uniquely named backup next to the original, such as `CLAUDE.md.backup.A1b2C3d4`. The script prints each backup path and skips links that already point to this checkout. If you use a custom configuration directory, set up the corresponding link there manually.

| Tool | Global rule location | Setup |
| --- | --- | --- |
| Claude Code | `~/.claude/CLAUDE.md` | Installer ![](assets/readme/divider.svg) [![Claude Code docs](assets/readme/link-claude-docs.svg)](https://code.claude.com/docs/en/memory) |
| Gemini CLI | `~/.gemini/GEMINI.md` | Installer ![](assets/readme/divider.svg) [![Gemini CLI docs](assets/readme/link-gemini-docs.svg)](https://geminicli.com/docs/cli/gemini-md/) |
| Codex CLI | `~/.codex/AGENTS.md` | Installer ![](assets/readme/divider.svg) [![Codex docs](assets/readme/link-codex-docs.svg)](https://learn.chatgpt.com/docs/agent-configuration/agents-md) |
| Cursor | **User Rules** in Settings, where available | Copy the shared rules into the editor or merge them with your existing rules. |
| Windsurf | **Global Rules** in Cascade | Copy the shared rules into the editor or merge them with your existing rules. |

#### 🪟 Windows (PowerShell)

Enable Developer Mode or run PowerShell as Administrator if your setup requires it to create symbolic links.

```powershell
.\install.ps1
```

#### 🐧 macOS / Linux (Bash)

```bash
bash install.sh
```

### 3. Confirm the rules loaded

Open a new session. In Claude Code, use `/context all`. In Gemini CLI, use `/memory show`. In Codex, ask the agent to list the instruction files it loaded. [![Claude Code docs](assets/readme/link-claude-docs.svg)](https://code.claude.com/docs/en/memory) ![](assets/readme/divider.svg) [![Gemini CLI docs](assets/readme/link-gemini-docs.svg)](https://geminicli.com/docs/cli/gemini-md/) ![](assets/readme/divider.svg) [![Codex docs](assets/readme/link-codex-docs.svg)](https://learn.chatgpt.com/docs/agent-configuration/agents-md)

<a name="project-templates"></a>

## 🧩 Project templates

Pick a template from [![stacks/](assets/readme/link-stacks.svg)](stacks/) and adapt it to the project’s directory layout, authentication, and verification commands. Save the result at the project root as `AGENTS.md` for Codex, `CLAUDE.md` for Claude Code, or `GEMINI.md` for Gemini CLI. For editor-based agents, use the editor’s project rules. [![Codex docs](assets/readme/link-codex-docs.svg)](https://learn.chatgpt.com/docs/agent-configuration/agents-md) ![](assets/readme/divider.svg) [![Claude Code docs](assets/readme/link-claude-docs.svg)](https://code.claude.com/docs/en/memory) ![](assets/readme/divider.svg) [![Gemini CLI docs](assets/readme/link-gemini-docs.svg)](https://geminicli.com/docs/cli/gemini-md/)

| Template | Topics covered |
| --- | --- |
| ⚛️ [![Next.js + Supabase](assets/readme/link-nextjs.svg)](stacks/nextjs-supabase.md) | App Router, Server Actions, Supabase Auth, RLS, and environment variables |
| 🐍 [![FastAPI + Python](assets/readme/link-fastapi.svg)](stacks/fastapi-python.md) | Pydantic schemas, dependency-based authentication, SQLAlchemy, and async I/O |
| 🧱 [![NestJS + Prisma](assets/readme/link-nestjs.svg)](stacks/nestjs-prisma.md) | Controllers, services, repositories, guards, and DTO validation |
| 🟢 [![Express + Node.js](assets/readme/link-express.svg)](stacks/express-nodejs.md) | Routes, middleware, Zod validation, and centralized error handling |

<a name="updating-rules"></a>

## 🔄 Updating rules

- **Shared rules** ![](assets/readme/divider.svg) Edit the source file in your checkout. Linked CLI files pick up the change when the tools reload their instructions.
- **Rules pasted into an editor** ![](assets/readme/divider.svg) Update the copy in the editor’s rule settings.
- **Project rules** ![](assets/readme/divider.svg) Update and commit them with the project when its conventions, directories, or commands change.

## 📂 Repository layout

```text
ai-rules/
├── AGENTS.md      # Shared engineering rules
├── stacks/        # Four project rule templates
├── assets/readme/ # Navigation and link graphics
├── install.ps1
├── install.sh
└── README.md
```

## 📄 License

The previous README listed MIT. The repository currently has no standalone license file.
