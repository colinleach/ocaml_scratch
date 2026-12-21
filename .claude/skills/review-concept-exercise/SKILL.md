---
name: review-concept-exercise
description: Review an OCaml track concept exercise (exercises/concept/<slug>/) in four areas - instructions, hints and metadata; the stub; the tests; and the exemplar. Read-only; runs the exercise's tests and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

Review a concept exercise in `exercises/concept/<slug>/` for documentation, stub, tests and exemplar.

**This skill is read-only.**
Do not create, edit or delete repository files.
You may run the read-only checks listed below, and build in the scratchpad (never in the repository, where `make` leaves `_build/`).
Report findings; apply them only if the user then asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json` whose `concepts` lists it.
   If they say something like "review this", use the exercise most recently created or discussed.
   Ask only if none of these gives a slug.
2. Read its entry in `config.json`: `concepts`, `prerequisites` and `status`.
3. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
4. Read the concept's `introduction.md` and its prerequisites' introductions, to establish what the learner knows.
5. Read the Markdown rules, **OCaml** and **The test runner** in `CLAUDE.md`, the decisions in `docs/learning-path-development/STATUS.md`, and **The learner** section of the `review-concept-docs` skill: review the docs as that learner.

### 2. Read every file

In `exercises/concept/<slug>/`, where `<snake>` is the slug with hyphens replaced by underscores:

1. `.docs/instructions.md`
2. `.docs/hints.md`
3. `.docs/introduction.md.tpl`, which should contain only `# Introduction` and `%{concept:<concept>}`, and the generated `.docs/introduction.md`
4. `.meta/config.json` and `.meta/design.md`
5. `<snake>.mli`, `<snake>.ml` (the stub) and `test.ml`
6. `.meta/exemplar.ml` (the exemplar)
7. `dune`, `dune-project` and `Makefile`, which should be the same as `exercises/practice/leap/`'s

### 3. Run the checks

Record the exact result of each:

- Follow the **Verify** section of the `add-concept-exercise` skill for the exemplar (passes, without warnings), the stub (compiles, fails with `Errors: 0`), the accretive check (for one or two values of K), wrong solutions (two or three), and the examples in the instructions.
- From the repository root, run the commands below.
  Without `-u`, `generate` and `fmt` only report; they should find nothing outdated or unformatted.

  ```sh
  bin/configlet lint
  bin/configlet generate
  bin/configlet fmt -e <slug>
  bin/check-prerequisites
  ```

- Where Docker is available, `bin/verify-exercises-in-docker <slug>`.

If a check cannot run, say so; never report it as passed.

### 4. Review four areas

#### A. Instructions, hints and metadata

- **Readable for the learner**: no abrupt jumps, dense sentences, jargon without context, or overload.
- **Complete tasks**: a short story, then numbered `## N. Title` tasks.
  Each names the function, gives its type and what each argument is, what it returns, and any edge cases or exceptions, with an example using `(* => *)`.
- **Prerequisites only**: nothing in the instructions needs OCaml the learner has not been taught.
- **Hints**: a `## General` section, then one section per task with the same headings as the instructions.
  Hints point towards the right idea or library function and link to documentation; they never give a line that can be copied into the solution.
- **Common slips**: check the instructions and hints for the slips listed under **Common slips** in the `review-concept-docs` skill.
  In particular, a mention of another concept in `hints.md`, such as "as in the Numbers concept", needs a `concept-` link, and the exercise's data may use only kinds of value up its prerequisite chain.
- **Markdown and wording**: follow `CLAUDE.md` (ventilated prose, blank lines around headings and lists, heading levels, reference-style links with the right label prefixes, no contractions).
- **`.meta/config.json`**: `authors`, `files` (`solution`, `test`, `exemplar` and `editor`) and a one-sentence `blurb`, consistent with `config.json`.
- **`.meta/design.md`**: each learning objective is taught (in the introduction, instructions or hints) and practised (in a task and its tests).
  Nothing listed under Out of scope is needed by any task.

#### B. Stub and interface

- The `.mli` declares every value the tests use and the instructions describe, with matching names, argument order and types, and any types.
- The `.ml` defines all of it: each function is only a `failwith "'name' is missing"`, each constant a wrong placeholder, never `failwith`.
- It contains no part of the solution, and gives nothing away that the tasks are meant to teach, such as a `rec` or a type the student should find.

#### C. Tests

- Every test uses the `test` wrapper (see **The test runner** in `CLAUDE.md`), and no student function is called outside one.
- Names are unique, say what is checked, and end in ` @ task N` with the right N.
- `assert_equal expected actual`, with a `~printer`, and `~cmp` for floating-point values.
- No test of an early task calls a function of a later task.
- Every task, and every example in the instructions, is covered, as are edge cases (zero, negative numbers, empty strings and lists) and documented exceptions.
- A correct solution written differently from the exemplar passes.
- A long-list case is tested only if the instructions ask for tail recursion.

#### D. Exemplar

- Idiomatic OCaml, using only the concept and its prerequisites.
- Compiles without warnings, with `snake_case` names, 2-space indentation, and no dead code or debugging output.
- Models the style the learner should copy.

### 5. Report

Organize the report as:

1. **Summary**: whether the exercise is ready, and the number of findings at each severity.
2. **Checks**: each command run and its result.
3. **Instructions, hints and metadata**
4. **Stub**
5. **Tests**
6. **Exemplar**

Tag each finding with a severity:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub, interface and tests, solution code in the stub, or something the learner has not been taught that blocks them.
- **Suggestion**: clearer wording, better hints, more idiomatic code, or stronger edge-case tests.
- **Nit**: minor style or Markdown issues.

Give each finding its file and line number, what is wrong, and a concrete suggested edit.
If an area has no findings, write `No issues found.`
