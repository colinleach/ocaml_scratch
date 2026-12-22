# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism OCaml track, used for experimentation, mainly to develop a concept syllabus: the track has practice exercises only, and upstream has no concepts or concept exercises.
Work goes directly on `main`; there is no PR workflow here, and no `.github/` (so no CI runs on push).
The user reviews and commits: leave changes uncommitted unless asked, and push only when asked.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../d_scratch/` | the same kind of fork for D; the skills here are adapted from it |
| `../free-pascal_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../fortran_scratch/` | the same kind of fork for other languages, with syllabi finished or under way |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `ocaml/` is upstream |

The test runner is `exercism/ocaml-test-runner` on GitHub; there is no local clone, but the Docker image of the same name is used by `bin/verify-exercises-in-docker`.
Edit only this repository unless asked to work on another.

## Commands

```sh
# Run an exercise's tests against its example solution (practice) or exemplar (concept),
# in a temporary directory
bin/test-exercise exercises/practice/<slug>
bin/test-exercise exercises/concept/<slug>

# The same for every exercise (-j N to run N at once)
bin/test-all-exercises [-j N]

# Run the real test runner, in Docker, on the example or exemplar of one exercise, or of all
bin/verify-exercises-in-docker [<slug>]

# Run the tests in a copy of an exercise: dune clean, then dune runtest
make

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet sync
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate

# After changing prerequisites: check config.json against the roadmap, the concept- link rules,
# and (heuristically) that each exemplar uses only concepts up its chain
bin/check-prerequisites [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

Run `make` or `dune` in a copy of an exercise in the scratchpad, not in the repository: it leaves a `_build/` directory, and testing a reference solution means putting it in place of the stub.
`bin/test-exercise` and `bin/verify-exercises-in-docker` are safe: they work on a copy in a temporary directory, with the reference solution (`.files.example[0]` or `.files.exemplar[0]`) copied over the solution file.

The upstream `Makefile` at the root (`make test`, `make generate_exercises`) lists exercises with `git ls-tree HEAD`, so it finds only committed exercises.
The test generator, `test-generator/` with `templates/`, needs the `problem-specifications` submodule, which is not checked out.

## OCaml

The test runner's Docker image has OCaml 5.5.1 and `dune`; the local switch is 5.4.0, so `bin/verify-exercises-in-docker` is the final check.
The runner has no network. The only libraries a solution or test may use are the standard library and `base`, `ounit2`, `qcheck`, `react`, `calendar`, `ppx_deriving` and `ppx_sexp_conv`.
`calendar` and `ppx_deriving` were not installed locally on 2026-12-21, so `meetup` and `palindrome-products` pass only in Docker.

### `Base`

The syllabus teaches Jane Street's `Base`, not the standard library (decided 2026-12-21).
Concept docs, exemplars, stubs and examples are written with `open Base`, which changes what students see:

- `List`, `String` and so on are `Base`'s modules, with labelled arguments, such as `List.map xs ~f`.
- `=`, `<`, `compare` and friends work only on `int`; other types use their module's, such as `String.equal` or `Float.( = )`.
- `mod` and `==` raise deprecation alerts: use `%` or `Int.rem`, and `phys_equal`.
  `%` and `Int.rem` differ for negative numbers: `(-7) % 2` is `1`, and `Int.rem (-7) 2` is `-1`.
- `Printf.printf` does not exist in `Base`; in a scratch program, use `Stdlib.Printf.printf`.

The track's `dune` file sets `-warn-error -A`, so **warnings never fail a build**, including non-exhaustive matches and unused variables.
Exemplars, stubs and examples should still compile without warnings, apart from unused arguments in a stub, which `_` names avoid.

Write idiomatic OCaml: 2-space indentation, `snake_case` for values and types, `Capitalized` constructors and modules, and pattern matching rather than `List.hd` or `Option.get`.
Format as `ocamlformat` would; check layout by eye, since it is not installed.

## Exercise layout

Each exercise is a directory, where `<snake>` is the slug with hyphens replaced by underscores:

- `<snake>.ml`: the student's solution (`files.solution`).
- `<snake>.mli`: the interface (`files.editor`, which the website shows read-only). The `.ml` must define everything in it.
- `test.ml`: the OUnit2 tests (`files.test`). It does `open <Module>`.
- `dune`, `dune-project`, `Makefile`: the standard files, copied from another exercise. The runner compiles standard layouts with a faster path, so do not restyle them.
- `.meta/example.ml` (practice) or `.meta/exemplar.ml` (concept): the reference solution.
- `.meta/config.json` (files and authors), `.meta/tests.toml` (practice only), `.meta/design.md` (concept only) and `.docs/`.

A concept exercise defines any types in both the `.mli` and the `.ml`.

### The test runner

It writes `results.json` **version 3**, with a result for each test case.

- A test name ending in ` @ task N` gets `task_id` N, and the suffix is removed from the name.
  A name with parentheses in it gets neither, so leave them out.
- Names come out as `<suite name>:<index>:<test name>`, sorted as strings.
- A failed assertion is a `fail` for that test, with OUnit's message. `test_code` and `output` are always null.
- **An exception that escapes any one test discards every result**: the run is `error` with the message `unknown compiler error` and no tests.
- **An exception raised outside a test**, such as in a top-level value or while building the test list, stops the program: `error`, with no tests.
- A compile error, including a value in the `.mli` that the `.ml` does not define, gives `error` with the compiler's message and no tests.

So in concept exercises, every test goes through this wrapper, which turns an exception into a failure of that test alone:

```ocaml
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)
```

and a test looks like this:

```ocaml
test "one layer takes two minutes @ task 2" (fun () ->
  assert_equal ~printer:string_of_int 2 (preparation_time_in_minutes 1));
```

`assert_raises` inside `f` still works for an expected exception.
The first case passes on OUnit's own failure exception, which the last one would catch otherwise.
The last one is a catch-all because `Base` raises exceptions of its own, such as `Not_found_s` from `Map.find_exn`, and not all of them can be named in a pattern.

The practice exercises do not do this: their stubs are `failwith`, and most call the function while building the test list, so an unfinished stub shows no per-test results.
They are no model for concept exercise tests.

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time.
- Mark code blocks as `ocaml`, and show results in comments, as in `(* => 42 *)`.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-manual-` for the OCaml manual, <https://ocaml.org/manual/5.5/index.html>;
  - `ref-stdlib-` for the standard library API, <https://ocaml.org/manual/5.5/api/index.html>;
  - `ref-base-` for the `Base` API, <https://ocaml.org/p/base/latest/doc/index.html>;
  - `ref-ocaml-` for other pages on ocaml.org, such as the tutorials at <https://ocaml.org/docs>;
  - `ref-cs3110-` for *OCaml Programming: Correct + Efficient + Beautiful*, <https://cs3110.github.io/textbook/>;
  - `ref-rwo-` for *Real World OCaml*, <https://dev.realworldocaml.org/>;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.

### Wording

Everything students read (concept docs, and exercise instructions and hints) avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They confuse students with weaker English.
Possessives, such as "the list's length", are fine.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
A list, from the [Lists concept][concept-lists], holds many values of one type.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
- In `about.md`, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Concepts and concept exercises

The plan for the syllabus is `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill, where a ✅ marks the concepts already written; keep it in step with `concepts/` and `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, what is known about the test runner, and deferred work; keep it up to date.
The syllabus is strictly one concept per concept exercise.
`lasagna` (concept `basics`) is the first, and the model for the rest.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` has the files above, plus `.docs/` (`introduction.md`, `instructions.md` and `hints.md`) and `.meta/design.md`.
- The exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.

## Finishing a task

Before finishing, look at `git status` and `git diff` (untracked files do not show in `git diff`), and run the checks that fit the change.
Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.
