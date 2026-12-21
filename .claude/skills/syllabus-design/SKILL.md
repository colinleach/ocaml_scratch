---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism OCaml track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the OCaml syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **Ballerina**, in `../ballerina_scratch/`, and **Scheme**, in `../scheme_scratch/`: the syllabi the user finished most recently.
   Their `docs/learning-path-development/` show the planning documents this track should end up with: the roadmap, the generated flowchart, `STATUS.md` (Ballerina), and `DECISIONS.md`, `REVIEW_GUIDE.md` and `REVIEW_TRACKER.md` (Scheme).
3. **D**, in `../d_scratch/`, whose skills these were adapted from, and **Free Pascal** and **Fortran**, planned the same way.
4. For content, the tracks whose languages are closest to OCaml: **F#** above all, then **Elm**, **Haskell**, **Gleam**, **Elixir**, **Scala** and **Rust** (variants, pattern matching, `option` and `result`).
   Upstream OCaml has no syllabus.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
The OCaml manual, <https://ocaml.org/manual/5.5/index.html>, the tutorials at <https://ocaml.org/docs>, and the CS3110 book, <https://cs3110.github.io/textbook/>, which is ordered for learners, are good checks that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R, Scheme and Ballerina: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals`, `numbers` and `booleans` compete for which comes first.
On Scheme the user chose `booleans`, then `conditionals` and `numbers`; see what the other roadmaps chose.
That choice has not been made for OCaml: put it to the user, along with the **Open questions** in `docs/learning-path-development/STATUS.md`.
The syllabus teaches `Base` (see **`Base`** in `CLAUDE.md`), so order and word concepts with its modules and functions in mind.

## OCaml-specific constraints

- Everything must run on OCaml 5.5 with the libraries listed under **OCaml** in `CLAUDE.md`.
- `basics` needs: `let` definitions and `let ... in`, functions and application, integer arithmetic, and comments.
  It should say what the `.mli` file is, and what `failwith` in the stub means.
- The test runner limits what an exercise can do: see **The test runner** in `CLAUDE.md`.
  Every value in the `.mli` must exist for anything to compile, so types the student declares are awkward.
- Features that need their own concepts and stories include: separate numeric types, `if` as an expression, pattern matching, tuples, records, variants, `option`, `result`, lists, recursion and tail recursion, higher-order functions and `List` folds, currying and partial application, labelled and optional arguments, `|>`, strings and chars, arrays and mutation (`ref`, mutable fields, loops), exceptions, modules, module types and functors, `Seq`, `Map`, `Set` and `Hashtbl`, and perhaps polymorphic variants, GADTs, objects, and effects.
- Static types with inference mean that stories from dynamically typed tracks need types designed for them.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.
If not, this is the first run: create it once the user agrees to a proposal, modelled on `../free-pascal_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and `../ballerina_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, with their sections **Design principles**, **Open questions** and **Concepts**.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A finished concept has ` ✅` at the end of its heading.
   Do not change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
