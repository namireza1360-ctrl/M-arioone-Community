# Installation Guide — M.arioone Community

This guide installs the public Community Edition skill into compatible coding agents. It does not connect accounts or grant GitHub, terminal, browser, or deployment permissions.

## Before you start

1. Open the public repository: https://github.com/namireza1360-ctrl/M-arioone-Community
2. Open `SKILL.md`, choose **Raw**, and save the file as `SKILL.md` on your computer.
3. Create the folder for the AI tool you use, then place the file inside it as shown below.
4. Restart the coding agent or reload its skills if it does not detect the new skill.

Use a separate project folder and repository for each independent product or client. Do not copy private project files into this public Community repository.

## Windows installation (PowerShell)

Replace `YOUR-PROJECT-FOLDER` with the actual folder of the project you are working on. These commands create the folder only; they do not download or run code.

### Codex

For a skill available in the current project, create:

```powershell
New-Item -ItemType Directory -Force ".agents\skills\m-arioone-community"
Copy-Item "$HOME\Downloads\SKILL.md" ".agents\skills\m-arioone-community\SKILL.md"
```

Run these commands from the project's root folder. Codex also supports user-level skills under `$HOME\.agents\skills\` if you want the skill available across projects.

### Claude Code

For a skill available in the current project:

```powershell
New-Item -ItemType Directory -Force ".claude\skills\m-arioone-community"
Copy-Item "$HOME\Downloads\SKILL.md" ".claude\skills\m-arioone-community\SKILL.md"
```

For personal use across projects, Claude Code supports `$HOME\.claude\skills\m-arioone-community\SKILL.md`.

### Gemini CLI

For a skill available in the current project:

```powershell
New-Item -ItemType Directory -Force ".gemini\skills\m-arioone-community"
Copy-Item "$HOME\Downloads\SKILL.md" ".gemini\skills\m-arioone-community\SKILL.md"
```

Gemini CLI discovers skills from its supported project and user skill locations. Check the current Gemini CLI documentation for user-level paths and reload behavior.

### Cursor

Cursor's support and discovery paths can vary by release. If your installed Cursor version exposes Agent Skills, use its documented project skill directory and place the same `SKILL.md` in a folder named `m-arioone-community`. Do not assume that a Codex, Claude Code, or Gemini path is automatically recognized by Cursor. If your version only supports project rules, you can add the skill's instructions to a project rule file, but that is a manual adaptation rather than native skill installation.

## First-use verification

After installation, open the project in the coding agent and send:

> Load the M.arioone Community skill. Before changing anything, confirm the active project and repository, summarize the no-PHP and zero-cost rules, and tell me which tools and permissions are actually available. Do not make changes yet.

A successful response should accurately identify the skill and its constraints. This confirms instruction loading only; it does not prove that GitHub access, tests, deployment, or every workflow works.

## Important limits

- The skill is an instruction package, not an autonomous agent or remote computer.
- Each AI product must separately support the skill format and be given the necessary tools and permissions.
- Do not enable paid plans, paid APIs, paid hosting, paid runners, or billing to install or use this package. Ask the project owner before any action that may incur cost.
- PHP and PHP-dependent platforms are prohibited for projects governed by this skill.
- Never paste passwords, API keys, access tokens, private customer records, or private repository content into prompts or public issues.
- Review commands before execution, especially commands that delete data, alter databases, change permissions, or deploy services.

## Official references

- Codex customization and skill locations: https://learn.chatgpt.com/docs/customization/overview
- Codex / ChatGPT skill format and discovery: https://learn.chatgpt.com/docs/build-skills
- Claude custom skills: https://support.claude.com/en/articles/12512198-how-to-create-custom-skills
- Claude Code skill locations: https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview
- Gemini CLI Agent Skills: https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/tutorials/skills-getting-started.md

Product interfaces and documentation can change. Re-check the official documentation before relying on a path that is not explicitly listed above.
