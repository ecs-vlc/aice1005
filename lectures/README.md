# Lectures for AICE1005: Algorithms and Analysis

YAML-driven layout with one standalone .tex file per lecture, as in AICE3001.
Promoted from `lectures_dev/` on 2026-11-03; the previous layout (master
`lectures.tex`, `update`, `subsidiary.yml`) is in `../old_lectures/`.

* `lectures.yaml` — the lecture list (`lectures`, `draft_lectures`,
  `old_lectures`), the sample code (`code:`) **and** the timetable config.
  Single source of truth.
* `preamble.tex` — extracted from the old `lectures.tex`, so title slides
  look exactly as before. Each lecture inputs it on line 1.
* `lesson_numbers.tex` — **generated**, do not edit. Maps each id to its
  position in `lectures:`, which is where "Lesson N:" on the title slide
  comes from. `build` and `go` regenerate it.
* `figures/` — every figure the lectures use, with its Asymptote (or older
  MetaPost/xfig) source. `\graphicspath` lists only this folder.
* `code/` — sample code. `code:` in `lectures.yaml` says which files are
  published with which lecture (label: file), read from `code_dir`.

`build` makes the PDFs in `<site_dir>/lecture_pdf/` and finishes by running
`lecturehtml`, so `lectures.html` and the copied code are refreshed on every
build (even when no PDF was out of date). Nothing is committed or pushed.

Scripts, all reading `lectures.yaml`: `build`, `go`, `lecturehtml`,
`make_timetable.py`, `list_lectures.py`, `combineNotes.py`.
Run them with `python`, not `python3` (only miniconda has pyyaml).

## Before semester 2

* **`timetable:` holds LAST YEAR'S slots.** Retype day/time/location from the
  timetabling system, and check `term_start`.
* **Quote every time value.** Unquoted `13:00` is parsed by YAML as 780.
* Lab slots default to every week — add `weeks: [2, 4, 6]` if that is wrong.
