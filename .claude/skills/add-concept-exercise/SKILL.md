---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism OCaml track, given a concept slug. Creates exercises/concept/<slug>/ with the stub, interface, OUnit2 tests, dune files, exemplar and all docs, adds the entry to config.json, then verifies it. Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

Once `exercises/concept/lasagna/` (concept `basics`) exists, it is the model for every concept exercise: read it before starting, and copy its structure.
Until then, see `../d_scratch/exercises/concept/lasagna/` for the docs and metadata, and a practice exercise, such as `leap`, for the build files.

## Inputs

Collect these, and ask the user for any that are missing:

- **Concept slug**: a concept in `concepts/` and in `concepts[]` of `config.json`.
- **Exercise slug**: kebab-case, named after the story, not the concept (`lasagna` or `bird-count`, not `basics`).
- **Exercise name**: the display name, such as `Lasagna`.
- **Story**: the short narrative that frames the tasks.
- **Author**: the GitHub username for `.meta/config.json`, `colinleach` unless the user says otherwise.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one: it comes with an icon and is familiar from other tracks.
  Exercism's list of stories is at <https://exercism.org/docs/building/tracks/stories>.
- Read **OCaml** and **The test runner** in `CLAUDE.md`, and the decisions about stubs and tests in `docs/learning-path-development/STATUS.md`.
- Treat the concept's files in `concepts/<concept>/` as fixed unless the user asks for changes.
  If the exercise needs something the concept's introduction does not teach, stop and say so.
- Decide which items of the concept's **Teaches** list the tasks will practise, and which are out of scope.
  An exercise need not practise everything in `about.md`.
  If in doubt about an item, ask the user.
- Plan the tasks so that each adds new functions, rather than changing a function from an earlier task, as some C# exercises do by adding validation or a default value in a later task.
  A later task's requirement would then make an earlier task's tests fail: merge such a task into the earlier one, and note it in `design.md`.
- Where a task asks the student to declare a type, remember that the type also has to be in the `.mli`, and that nothing compiles until the two match.
  Prefer to give types in both files; if declaring one is the point of the exercise, put it to the user.

## Files to create

In `exercises/concept/<slug>/`, where `<snake>` is the slug with hyphens replaced by underscores:

- `dune`, `dune-project` and `Makefile`: copied unchanged from `exercises/practice/leap/`.
- `<snake>.mli`: a `val` for every value the tests use, each with a short `(** *)` comment, and any types.
  The student sees it, read-only.
- `<snake>.ml`: the stub, which defines everything in the `.mli`:

  ```ocaml
  open Base

  (* Task 1: replace 0 with the expected number of minutes. *)
  let expected_minutes_in_oven = 0

  let preparation_time_in_minutes _ =
    failwith "'preparation_time_in_minutes' is missing"
  ```

  A function's body is only the `failwith`, with `_` or `_name` parameters.
  A constant gets a wrong placeholder, never `failwith`, which would stop the whole test program.
- `.meta/exemplar.ml`: the reference solution, idiomatic, without warnings, using only the concept and its prerequisites, starting with `open Base`.
- `test.ml`, written by hand, in task order:

  ```ocaml
  open OUnit2
  open Lasagna

  let test name f =
    name >:: fun _ ->
      try f () with
      | Failure message -> assert_failure message
      | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
        | Match_failure _ | Assert_failure _) as e ->
        assert_failure (Printexc.to_string e)

  let tests = [
    test "expected minutes in oven @ task 1" (fun () ->
      assert_equal ~printer:string_of_int 40 expected_minutes_in_oven);
    test "one layer @ task 2" (fun () ->
      assert_equal ~printer:string_of_int 2 (preparation_time_in_minutes 1));
  ]

  let () =
    run_test_tt_main ("lasagna tests" >::: tests)
  ```

  - Every call of a student's function is inside the `fun () ->`, never at the top level or in a `let` that the test list evaluates.
  - Each name says what is checked, is unique, and ends in ` @ task N`.
  - `assert_equal expected actual`, always with a `~printer`, so that the failure shows both values.
  - Floating-point results need `~cmp:(cmp_float ~epsilon:1e-9)`.
  - For an expected exception, `assert_raises (Invalid_argument "...") (fun () -> ...)`; add any other exception a student's code may raise to the wrapper.
  - Aim for 3 or more tests per task, including the edge cases from the instructions.
  - No test of an early task may call a later task's function.
- `.docs/introduction.md.tpl`: exactly these lines:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the function, gives its type (such as `int -> int -> int`) and what each argument is, and shows an example as an `ocaml` code block with `(* => *)` before the result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same headings as the instructions.
  Hints point towards the right idea or library function and link to documentation.
  Where a hint mentions another concept, link it with a `concept-` label (see **Links between concepts** in `CLAUDE.md`).
  They never give a line, or part of a line, that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
  Each learning objective must be taught and, where practical, practised in a task and its tests.
- `.meta/config.json`: `authors`, `contributors`, `files`, `blurb`, and `forked_from` if adapted from another track.
  `files` has `solution` (`<snake>.ml`), `test` (`test.ml`), `exemplar` (`.meta/exemplar.ml`) and `editor` (`<snake>.mli`).

Then add an entry to `exercises.concept[]` in `config.json` (add the `concept` list if there is not one yet), in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Verify

Run each of these from the repository root unless noted, and fix anything that fails.
Report which checks ran and their results; if one could not run, say so, and never report it as passed.

Build copies in new directories in the scratchpad, never in the exercise directory, where `make` leaves `_build/`.

1. For each learning objective in `.meta/design.md`, name the files that teach it and the task that practises it.
   Check that no task needs anything listed under Out of scope.
2. The exemplar passes: `bin/test-exercise exercises/concept/<slug>`, ending in `OK`, with no warnings above it.
3. The stub compiles, and fails test by test: copy the exercise and run `make` in the copy.
   The last lines must show `Errors: 0`: an error means an exception escaped, and the website would then show no results at all.
4. The exercise is accretive: for each task K, a `.ml` with the exemplar's code for tasks 1..K and the stub's for the rest passes every test of tasks 1..K, fails the rest, and still has `Errors: 0`.
5. Wrong solutions fail: try a few plausible mistakes (a missing edge case, cases matched in the wrong order, an off-by-one, a base case that is wrong), and check that a test of the right task fails for each.
   Also run one correct solution written differently from the exemplar, which should pass.
6. Each example in the instructions gives the result shown, with the exemplar.
7. `bin/configlet fmt -e <slug> -u -y`, then `bin/configlet lint` passes, `bin/configlet generate` reports nothing outdated, and `bin/check-prerequisites` has no errors.
8. `bin/verify-exercises-in-docker <slug>`, where Docker is available: it is the only check with the runner's compiler version and libraries.
9. `git status` shows changes only in `exercises/concept/<slug>/`, `config.json` and the roadmap, and no `_build/` directory in the exercise.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.

Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, anything that did not fit D, and the checks that ran.
Leave the changes uncommitted for the user to review, and offer a review with the `review-concept-exercise` skill.

Mention these follow-ups, but do them only if asked:

- If the story is new rather than forked from another track, the exercise needs an icon: the `request-exercise-icon` skill opens an issue in the `exercism/website-icons` repository.
- When the exercise is ready for students, change its `status` from `wip` to `beta`.
  When the first concept exercise reaches `beta`, also set `status.concept_exercises` to `true` at the top of `config.json`.
