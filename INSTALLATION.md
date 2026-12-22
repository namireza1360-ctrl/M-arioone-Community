## Windows one-click installer

1. Extract the downloaded ZIP.
2. Double-click INSTALL-WINDOWS.bat.
3. Select the AI tool, skill language, and global or project-only scope.
4. For project-only installation, browse to an existing project/repository folder.
5. Click Install, reload the AI tool, and verify that it detects the skill.

The readable PowerShell source is scripts/windows/Install-Marioone.ps1. It copies only the skill instruction files. It does not require administrator rights, access the network, modify the registry, install dependencies, or execute project code. Existing skill folders are renamed as timestamped backups. GitHub Copilot is installed at repository level under .github/skills/. Product support and discovery paths may vary by version.

# Installation Guide — M.arioone Community

This guide installs the public Community Edition skill into compatible AI coding tools on Windows 10. The skill is a text instruction package. It does not connect accounts, grant permissions, or install GitHub, terminal, browser, or deployment tools.

## 1. Download the skill

1. Open the [M.arioone Community repository](https://github.com/namireza1360-ctrl/M-arioone-Community).
2. Select **Code → Download ZIP** and extract the ZIP.
3. Open the extracted folder (usually named `M-arioone-Community-main`).
4. Confirm that its root contains `SKILL.md`.

The commands below assume the extracted file is at `$HOME\Downloads\M-arioone-Community-main\SKILL.md`. If yours is elsewhere, change the `$source` value in the commands.

## 2. Install for your AI tool

Open **PowerShell** and run only the section for the tool you use. These commands copy one text file; they do not run project code.

### OpenAI Codex

This user-level location makes the skill available across projects:

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.agents\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Restart/reload Codex, then check `/skills`. If listed, invoke it with `$m-arioone-community` where supported, or ask Codex to use the M.arioone Community engineering skill.

For one project only, put the folder at `.agents/skills/m-arioone-community/SKILL.md` inside that project's root instead.

### Claude Code

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.claude\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Restart Claude Code or run `/reload-skills`, then check `/skills`. The skill may be invoked as `/m-arioone-community` when slash-command invocation is supported.

For one project only, use `.claude/skills/m-arioone-community/SKILL.md` inside the project root.

### Cursor

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.cursor\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Restart or reopen Cursor and check its Agent/Skills interface. Cursor's supported skill locations can vary by release; if it does not detect this path, use the current Cursor documentation. A project-level alternative in supported versions is `.agents/skills/m-arioone-community/SKILL.md`.

### Gemini CLI

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.gemini\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Restart Gemini CLI and check its skills list (for example, `/skills list` in versions that support it). Gemini CLI versions may also support project-level `.gemini/skills/` or `.agents/skills/` directories.

### GitHub Copilot

For a single repository, create `.github/skills/m-arioone-community/SKILL.md` inside that repository and copy the downloaded `SKILL.md` there. Reload the repository or Copilot session. Personal skill locations vary by Copilot product and version; check the current GitHub documentation before setting up a global installation.

## 3. Confirm that the skill was copied

For Codex, run:

```powershell
Test-Path "$HOME\.agents\skills\m-arioone-community\SKILL.md"
```

`True` confirms the file exists at that path. It does not by itself prove the AI tool loaded it. Confirm the skill appears in the tool's own skills list or ask the tool to identify the skill it loaded.

## 4. First-use prompt

After the tool has loaded the skill, send:

> Use the M.arioone Community engineering skill. First inspect this project's instructions, repository status, architecture, and existing code. Summarize the project, constraints, risks, and proposed acceptance criteria. Do not modify files until I approve the plan. Keep this project isolated, do not use PHP, and do not enable paid services or spending.

For a new project, also ask the agent to confirm the repository name and whether it is private before creating or changing anything.

## 5. Important limits

- Installing this file does not automatically connect the AI tool to your GitHub account or any other service.
- The host application must support Agent Skills (or an equivalent instruction-loading mechanism).
- GitHub, terminal, browser, deployment, and connector access must be configured and authorized separately.
- The skill cannot make unsupported tools available, bypass provider restrictions, or guarantee that every instruction will be followed.
- Keep each customer/product project in its own repository. Never copy private project files or internal engineering materials into this public Community edition.
- This repository is free to download under its MIT license. AI providers, hosting providers, and other services may have separate fees and terms. This package does not authorize spending.
- Review commands before execution, especially commands that delete data, alter databases, change permissions, or deploy services.

## 6. Update or remove

To update, download the latest repository ZIP and replace the installed `SKILL.md` with the new version. To remove it, delete only the `m-arioone-community` folder from the skill directory used by your AI tool.

## Official references

- [Codex skills and customization](https://developers.openai.com/codex/skills/)
- [Claude Code skills](https://code.claude.com/docs/en/skills)
- [Gemini CLI skills](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md)
- [Cursor documentation](https://docs.cursor.com/)

Product interfaces and discovery paths can change. If a skill is not detected, verify the current official documentation for your installed version.

> راهنمای فارسی: [INSTALLATION.fa.md](INSTALLATION.fa.md)
