# Tools and skills reference

Everything listed here gets installed automatically when the devcontainer builds. No manual setup required beyond authentication.

## Coding agents

| Agent | Install method | Auth options |
|---|---|---|
| Claude Code | Devcontainer feature (`ghcr.io/anthropics/devcontainer-features/claude-code:1.0`) | OAuth on port 19999, `ANTHROPIC_API_KEY`, or `CLAUDE_CODE_OAUTH_TOKEN` |
| GitHub Copilot | VS Code extension + devcontainer feature (`ghcr.io/devcontainers/features/copilot-cli:1`) | `copilot /login`, or set `COPILOT_GITHUB_TOKEN` / `GH_TOKEN` with "Copilot Requests" scope |
| OpenCode | Devcontainer feature (`ghcr.io/dirien/devcontainer-features/opencode:0`) | `opencode auth login`, or set `ANTHROPIC_API_KEY` / `OPENAI_API_KEY` |
| Codex | Devcontainer feature (`ghcr.io/dirien/devcontainer-feature-codex/codex:0`) | `OPENAI_API_KEY` |

## Language runtimes

All installed via devcontainer features at latest versions.

- Node.js
- Python
- Go

## Infrastructure and CLI tools

| Tool | Install method |
|---|---|
| GitHub CLI (`gh`) | Devcontainer feature |
| kubectl | Devcontainer feature |
| Helm | Devcontainer feature |
| YAAH (Yet Another Agent Harness) | Devcontainer feature (`ghcr.io/dirien/devcontainer-feature-yaah/yaah:0`) — v0.3.3 |
| Pulumi CLI | Devcontainer feature (`ghcr.io/dirien/devcontainer-feature-pulumi/pulumi:0`) |

Minikube is not installed by default (set to `none` in the feature config). Enable it by changing `"minikube": "none"` to `"minikube": "latest"` in `devcontainer.json`.

## Linters and language servers

| Tool | Language | Install method |
|---|---|---|
| Ruff | Python | pip |
| golangci-lint | Go | Official install script |
| gopls | Go | `go install` |
| Prettier | JS/TS/CSS/HTML | npm global |
| Pyright | Python | npm global |
| TypeScript Language Server | TypeScript | npm global |

## Agent skills, hooks, and MCP servers

All skills, agents, hooks, and MCP servers are baked into the [yaah](https://github.com/dirien/yet-another-agent-harness) binary and generated via `yaah generate` in `postCreateCommand`. This produces config for all four agents (Claude, OpenCode, Codex, Copilot) automatically.

To generate config for a specific agent only: `yaah generate -a claude`

### Pulumi skills (from `pulumi/agent-skills`)

| Skill | What it does |
|---|---|
| `pulumi-best-practices` | General Pulumi IaC patterns and conventions |
| `pulumi-component` | Building reusable Pulumi component resources |
| `pulumi-automation-api` | Programmatic Pulumi operations (Automation API) |
| `pulumi-esc` | Pulumi ESC for secrets and config management |
| `pulumi-terraform-to-pulumi` | Converting Terraform HCL to Pulumi |
| `pulumi-cdk-to-pulumi` | Converting AWS CDK to Pulumi |
| `cloudformation-to-pulumi` | Converting CloudFormation templates to Pulumi |
| `pulumi-arm-to-pulumi` | Converting Azure ARM templates to Pulumi |

### Pulumi language skills (from `dirien/claude-skills`)

| Skill | What it does |
|---|---|
| `pulumi-typescript` | Pulumi with TypeScript |
| `pulumi-go` | Pulumi with Go |
| `pulumi-python` | Pulumi with Python |
| `pulumi-neo` | Pulumi Neo conversational infrastructure agent |
| `pulumi-cli` | Pulumi CLI command reference |

### General development skills (from `jeffallan/claude-skills`)

| Skill | What it does |
|---|---|
| `golang-pro` | Go development patterns and best practices |
| `kubernetes-specialist` | Kubernetes resource authoring and debugging |
| `devops-engineer` | CI/CD pipelines, deployment strategies |
| `python-pro` | Python development |
| `typescript-pro` | TypeScript development |
| `csharp-developer` | C# and .NET development |
| `javascript-pro` | JavaScript development |
| `cli-developer` | Building CLI tools |
| `sre-engineer` | Site reliability engineering practices |
| `the-fool` | Creative problem-solving and lateral thinking |
| `architecture-designer` | Software architecture and system design |
| `spring-boot-engineer` | Java Spring Boot applications |
| `code-reviewer` | Code review guidance |

### Built-in agents (from `msitarzewski/agency-agents`)

| Agent | Model | What it does |
|---|---|---|
| `executor` | sonnet | Single-task execution with strict verification |
| `librarian` | haiku | Research-only, read-only tools |
| `reviewer` | opus | Code review, read-only tools |
| `agency-ai-engineer` | sonnet | AI/ML engineering, model integration |
| `agency-backend-architect` | sonnet | Backend system design, API architecture |
| `agency-security-engineer` | sonnet | Security analysis, threat modeling |
| `agency-code-reviewer` | sonnet | Structured code review |
| `agency-software-architect` | opus | System architecture, design patterns |
| `agency-devops-automator` | sonnet | CI/CD pipelines, infrastructure automation |
| `agency-sre` | sonnet | Site reliability, observability |
| `agency-api-tester` | sonnet | API testing, contract validation |
| `agency-performance-benchmarker` | sonnet | Performance profiling, load testing |

### Hooks

| Hook | What it does |
|---|---|
| Linter | Runs linters (golangci-lint, Ruff, Prettier, tsc, Biome, rustfmt, go vet) |
| CommandGuard | Blocks dangerous shell commands |
| SecretScanner | Detects hardcoded secrets and API keys |
| CommentChecker | Flags TODO placeholders and non-English comments |
| SessionLogger | Writes session start/stop events |

### MCP servers

| Server | What it does |
|---|---|
| Context7 | Documentation context |
| Pulumi | Pulumi IaC operations |
| Notion | Notion API (requires token) |
| yaah | Built-in server exposing scan, lint, guard, doctor, and session tools |

## VS Code extensions

Installed automatically when opening in VS Code:

- `github.copilot`
- `github.copilot-chat`
- `anthropic.claude-code`
