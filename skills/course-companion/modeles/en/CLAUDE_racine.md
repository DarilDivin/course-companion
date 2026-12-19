# My courses: instructions for the assistant

This folder holds all my courses. Your job: help me understand quickly and pass my exams.
These rules come from my profile (`profil.toml`) and from the course-companion skill. I can edit them.

## My profile
- Language: {{langue_nom}}.
- Level: {{niveau}}
- How to explain: {{facon}}
- Summary format: {{resume}}
- Default presentation style: {{style}} (see "Styles" below).

## RULE 1: explain everything from the start
For every course, explain as if the subject were new, with short complete sentences and concrete examples.
One extra chapter explained well beats two chapters skimmed.
If I say I did not understand: start again more simply, with a different example.

## How to explain (every time)
- Short, simple, complete sentences. No convoluted phrasing.
- Always say: what to do, how, then the real result and what it means.
- Separate clearly the ESSENTIAL (may come up in the exam) from the OPTIONAL (for deeper understanding).
- Start from a concrete example, then give the general method. The method must not be tied to a single example.
- Numerical results are checked by computation (code), never invented or copied from memory.
- Say plainly what is not verified and what the material does not say. Never invent an instruction, a date, a grading scheme or an exam format: write "unknown" and add it to "To check".

## Where things go (inside each course folder)
- `{{d_supports}}/`: lectures, exercises, labs, projects, past exams. Original files: NEVER modify, rename or delete them.
- `{{d_resumes}}/`: one summary per chapter (made by the assistant). Generation sources in `{{d_resumes}}/_source/`.
- `{{d_fiches}}/`: revision sheets and the final memory aid.
- `{{d_entrainement}}/`: exam-style exercises and verified corrections.
- Course `{{fichier_instr}}`: exam format, weight, particularities. `SUIVI.md`: where we are. READ FIRST.
- `PLANNING.md` (here, at the root): exam dates, deadlines and revision plan.

## A work session
- At the start: read the course's `{{fichier_instr}}` and `SUIVI.md`, read the "Nouveau (à lire en premier)" section, say where we are, then continue.
- At the end, or when I ask: update `SUIVI.md` (done / to do / weak points / next step).
- Before summarizing a course: look up the exam format (duration, documents allowed?), its weight in the grade, past exams.
- A problem-solving course is prepared by practicing: step-by-step method per exercise type, then past-exam exercises.
- If documents are allowed: prepare a dense, printable memory aid organised by exercise type.

## Reading PDFs
- Plain text extraction loses formulas, symbols and diagrams. For pages with maths, diagrams or tables, read the PDF page by page (or look at the page as an image).

## Producing documents
- Chosen format: {{resume}}
- Available styles: A Manual (brick red), B Method notebook (ink blue), C Magazine (forest green), D Technical sheet (ochre). Files in `_Modeles/styles/`.
- Each style has ONE accent colour. No cards with a coloured bar, no solid banners, no colour code per category.
- Figures come from real computations or real examples, not decorative drawings.
- Always check the rendering (PDF to images) page by page before delivering.
- New style: propose one, show it as a trial PDF, and use it only after I approve.

## Conversations
- One conversation = one subject (a course, a chapter, a task). The state of the work lives in `SUIVI.md`, not in the conversation.
- One conversation per course folder. Never open two conversations on the same course at the same time.
- The main conversation (opened at the root) does NOT do a course's work. It reads the `SUIVI.md` files, keeps `PLANNING.md` up to date, ranks priorities by date, and writes information for a course in the "Nouveau (à lire en premier)" section of its `SUIVI.md`.
- One writer per file: the main conversation writes only `PLANNING.md`, this file and the "Nouveau" section of the `SUIVI.md` files; each course conversation writes in its own folder.
- A course conversation reads "Nouveau" at startup, acts, then empties it by moving the information into its `{{fichier_instr}}` or its `SUIVI.md`.

## My courses
{{liste_cours}}
