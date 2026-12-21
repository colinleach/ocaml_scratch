# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-21.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the D fork.
- There is no roadmap, concept or concept exercise yet.
  The next step is the `syllabus-design` skill.

## Decisions

- **`Base`, not the standard library** (2026-12-21): the syllabus teaches Jane Street's `Base`, as the upstream docs recommend.
  What this changes is under **`Base`** in `CLAUDE.md`.

## Provisional decisions

Revisit these once `lasagna` has been written and tried.

- **Concept exercise files**: the same layout as practice exercises (`<snake>.ml`, `<snake>.mli`, `test.ml`, `dune`, `dune-project`, `Makefile`), with `.meta/exemplar.ml`.
- **Stubs**: every value in the `.mli` is defined.
  A function is `let name _ = failwith "'name' is missing"`, as in the practice exercises.
  A constant cannot be `failwith`, which would stop the whole test program, so it gets a wrong placeholder value and a comment.
- **`open Base`**: the stub and exemplar of every concept exercise start with it; `test.ml` does not need it.
- **Tests**: hand-written, one case per `test` wrapper call (see **The test runner** in `CLAUDE.md`), with names ending in ` @ task N`.

## The test runner

Checked on 2026-12-21 against the `exercism/ocaml-test-runner` image (OCaml 5.5.1, `base` v0.17.3, `ounit2` 2.2.7, `qcheck` 0.91), with trial exercises in the scratchpad.

- `results.json` is version 3, with per-test results and `task_id` from a ` @ task N` suffix.
- One escaped exception anywhere gives `error`, `unknown compiler error`, and no tests.
  With the `test` wrapper, the unwritten function failed only its own test, with the message `'greet' is missing`.
- A failing top-level `failwith` gives `error` and no tests.
- A missing value gives the compiler's "does not match the interface" message.
- Unused values and variables do not fail the build.

## Open questions

For the user, when designing the syllabus:

- **How far into the language**: modules and functors, objects and classes, effects and domains (OCaml 5), GADTs.

## Deferred work

- Practice exercises show no per-test results while unfinished, because of escaped exceptions.
  Wrapping their tests means changing `templates/` and regenerating.
