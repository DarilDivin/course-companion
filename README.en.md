# Course Companion

A skill that organises your courses and explains them from the start. It reproduces a study method refined over eight courses: one folder per course, one conversation per folder, the state of your work kept in files, simple explanations whose numbers are checked by computation.

[Version française](README.md)

## What it does

Three modes, picked from what you ask.

1. Install. About ten questions (language, level, how to explain, summary format, presentation style, folder names, tool, list of courses). It writes `profil.toml` and builds the tree: one folder per course with its instructions and `SUIVI.md`, plus a `PLANNING.md` at the root.
2. Explain and summarize a course. Everything from scratch, short sentences, a concrete example then the general method. Essential is separated from optional. Numbers come from a program, never invented. What is not verified is flagged, and no instruction is ever invented. Output is a Typst PDF in four styles, with a Markdown or Word fallback. An "illustrated course" variant tells the chapter around a single example, with one picture per idea (the method file is in French).
3. Weekly review. It reads the `SUIVI.md` of every course, updates `PLANNING.md`, lists deadlines and proposes priorities with reasons.

## Install

Requirements: Python 3.11 or newer. For PDFs: [Typst](https://github.com/typst/typst) (`winget install --id Typst.Typst` on Windows, `brew install typst` on macOS, or `pip install typst`). Without Typst the skill writes Markdown.

With the `skills` command (from [vercel-labs/skills](https://github.com/vercel-labs/skills), needs Node.js 22.20 or newer):

```powershell
npx skills add DarilDivin/course-companion
```

```powershell
npx skills add DarilDivin/course-companion --skill course-companion -a claude-code -g
```


By hand, copy `skills/course-companion/` to `.claude/skills/` or `~/.claude/skills/` (Claude Code), or to `.agents/skills/` or `~/.agents/skills/` (Codex). The folder must be named `course-companion`.

Without skills (ChatGPT and others): paste [docs/instructions-a-coller.en.md](docs/instructions-a-coller.en.md) into a ChatGPT Project's instructions. Nothing is read from or written to your disk: attach your courses and `SUIVI.md` files to each conversation.

## First run

1. Create an empty folder for your courses and open your tool in it.
2. Say "Install course-companion". Answer the questions ("default" is a valid answer).
3. Put your materials in each course's `Materials` folder. Do not rename them.
4. Open the tool in a course folder: "Read the instructions and `SUIVI.md`, then summarize chapter 1."
5. At the root: "Do the weekly review."

Or write the profile by hand: copy `skills/course-companion/modeles/profil.exemple.toml` to `profil.toml`, edit it, then run `python skills/course-companion/scripts/init_workspace.py --profil profil.toml` (add `--dry-run` first to preview). The script never overwrites an existing file. With `langue = "en"` the generated files and folder names are in English. The section titles inside `SUIVI.md` ("Nouveau (à lire en premier)", "Échéances", "Prochaine étape") stay in French on purpose: the weekly script reads them.

## Customise

Language, level, style, accent colour (`accent = "#RRGGBB"`), folder names and courses are all in `profil.toml`. The styles are `skills/course-companion/styles/style_a.typ` to `style_d.typ`: A Manual (brick red), B Method notebook (ink blue), C Magazine (forest green), D Technical sheet (ochre). One accent colour each; the four share one interface, so a document changes style by changing its import line.

## What does not carry over

The original system ran in the Claude desktop app, with one dedicated session per course and automatic relaying between sessions. Neither exists elsewhere. The skill replaces them with a file convention: one folder per course, one conversation per folder, one main conversation at the root that reads the `SUIVI.md` files, and one writer per file. Relaying becomes manual: you reopen the course conversation to pick up what the main one left in "Nouveau". Details in `skills/course-companion/references/conventions.md`.

## Licence

MIT. You can use, copy, modify and share this project freely, as long as you keep the copyright notice. See the `LICENSE` file.
