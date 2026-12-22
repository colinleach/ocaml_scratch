# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-21.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the D fork.
- `LEARNING_PATH_ROADMAP.md` plans 45 concepts: 41 with an exercise, and 4 that are docs only.
  `flowchart.md` is generated from it.
- All 45 concepts are written, and marked with a ✅ in the roadmap, as of 2026-12-21.
  All concept exercises have the status `wip` in `config.json`.
- The `review-syllabus` skill was run on 2026-12-21.
  `syllabus-review.md` has its findings, which have been applied, and lists the few exceptions.
- No person has read the docs or tried the exercises yet.

## Decisions

- **`Base`, not the standard library** (2026-12-21): the syllabus teaches Jane Street's `Base`, as the upstream docs recommend.
  What this changes is under **`Base`** in `CLAUDE.md`.
- **Syllabus** (2026-12-21): the user agreed to the order of concepts, the scope (modules through to functors, with `polymorphic-variants`, `gadts`, `objects` and `effects` docs only), and stubs that declare record and variant types.
  The reasons are under **Open questions** in the roadmap.
- **Docs and exercise together** (2026-12-21): each cycle writes a concept's docs and its exercise, rather than all the docs first, as on the other tracks.

- **Prerequisites added while writing** (2026-12-21): `string-formatting` for `pipelines`, `folds` for `arrays`, and `comparison` for `hash-tables`, because their exercises need them.
- **Prerequisites changed after the review** (2026-12-21): `references` needs `options` and `tuples` in place of `records`, and `mutable-fields` needs `records` as well as `references`.

## Conventions for concept exercises

All 41 exercises follow these.

- **Concept exercise files**: the same layout as practice exercises (`<snake>.ml`, `<snake>.mli`, `test.ml`, `dune`, `dune-project`, `Makefile`), with `.meta/exemplar.ml`.
- **Stubs**: every value in the `.mli` is defined.
  A function is `let name _ = failwith "'name' is missing"`, as in the practice exercises.
  A constant cannot be `failwith`, which would stop the whole test program, so it gets a wrong placeholder value and a comment.
- **`open Base`**: the stub and exemplar of every concept exercise start with it; `test.ml` does not need it.
- **Tests**: hand-written, one case per `test` wrapper call (see **The test runner** in `CLAUDE.md`), with names ending in ` @ task N`.

## The test runner

Checked on 2026-12-21 against the `exercism/ocaml-test-runner` image (OCaml 5.5.1, `base` v0.17.3, `ounit2` 2.2.7, `qcheck` 0.91), with trial exercises in the scratchpad.

- `results.json` is version 3, with per-test results and `task_id` from a ` @ task N` suffix.
- Parentheses in a test's name make the runner lose its `task_id`.
- One escaped exception anywhere gives `error`, `unknown compiler error`, and no tests.
  With the `test` wrapper, the unwritten function failed only its own test, with the message `'greet' is missing`.
- A failing top-level `failwith` gives `error` and no tests.
- A missing value gives the compiler's "does not match the interface" message.
- Unused values and variables do not fail the build.
- `Base` seeds its `Random` differently in every run, so the tests of `captains-log` really are random.
  They make so many calls that a right solution practically never fails.

## Open questions

None outside the roadmap.
Choices to make while writing one exercise are in that concept's **Note** in the roadmap.

## Deferred work

- The steps before a launch in `syllabus-review.md`: the status of the exercises, and 14 icons.
- Most practice stubs do not have `open Base`, and no practice exercise has `practices` or `prerequisites`.
- Practice exercises show no per-test results while unfinished, because of escaped exceptions.
  Wrapping their tests means changing `templates/` and regenerating.
