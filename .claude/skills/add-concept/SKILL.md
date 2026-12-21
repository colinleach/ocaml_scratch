---
name: add-concept
description: Write the files for a new concept in the Exercism OCaml track (about.md, introduction.md, links.json, .meta/config.json) and add it to the concepts list in config.json. Use when asked to add, draft or write up a concept, or to port a concept from another track.
---

# Add Concept

Full documentation is at <https://exercism.org/docs/building/tracks/concepts>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

A concept has no executable code, only snippets for illustration, so its files have the same layout in every track.

## Scope

Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
Its **Teaches** list sets the scope of `about.md`, and its **Prerequisites** say what the reader already knows.
If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before writing any files.

Each concept is practised by a single concept exercise, which should be easy for an experienced OCaml programmer and challenging, but not too hard, for a learner.
If the **Teaches** list covers too many distinct functions, expressions, types or ideas for one exercise, stop and suggest splitting the concept into smaller ones before writing anything.

## Files to create

Under `concepts/<slug>/`:

- `about.md`: the full documentation of the concept, with plenty of links to further reading.
  The learner reads it after the exercise, as a lasting reference, so it covers the whole **Teaches** list, with nuances, edge cases and common pitfalls.
  This is the most important file.
- `introduction.md`: the learner reads it before and during the exercise, so keep it short: only what the exercise needs, without giving away the solution.
  It can start as a stub with only a `# Introduction` heading.
  Fill it in when the concept exercise is written, since the exercise's `.docs/introduction.md` is generated from it.
- `links.json`: an array of `{"url": ..., "description": ...}` objects.
- `.meta/config.json`: `blurb` (at most 350 characters), `authors` (GitHub usernames) and `contributors` (may be empty).

Then add an entry to `concepts[]` in the top-level `config.json`:

```json
{
  "uuid": "<from bin/configlet uuid>",
  "slug": "<slug>",
  "name": "<Title Case Name>"
}
```

Where `about.md` or `introduction.md` mentions another concept of this syllabus, as in "the Arrays concept", link it with a `concept-` label, following **Links between concepts** in `CLAUDE.md`.
In `introduction.md`, link only concepts up the prerequisite chain.
These links are the one exception to checking that every link loads: they stay broken until the track is published.

Never guess a documentation URL.
Check that every link in `about.md`, `introduction.md` and `links.json` loads, and that each anchor exists on its page.
Check each page's title as well as its status, since a wrong page can load without an error:

```sh
curl -sL -o /dev/null -w '%{http_code}\n' <url>
curl -sL <url> | tr '\n' ' ' | grep -io '<title>[^<]*</title>'
```

For an anchor, such as `.../page.html#section`, also check that the page has `id="section"`.
The manual is precise about the language, the API pages are best for a library function or module, and the ocaml.org tutorials and the CS3110 book are often easier for a learner.
Prefer links to version 5.5 of the manual, which matches the test runner.

Compile and run every example, as described under **Checking examples** below, and fix any wrong result.
Finish with `bin/configlet lint`, then `git status` and `git diff` to check that only the concept's files and its `config.json` entry changed.
Report which checks ran and their results; if one could not run, say so.

## Next step

Offer to review the docs with the `review-concept-docs` skill.
Each concept is taught by exactly one concept exercise, so then offer to write its exercise with the `add-concept-exercise` skill.

## Sources

Never start from a blank sheet.
Find the same concept on other tracks with the `find-concept-exercises` skill, or with `grep -i '^<slug>' ../../exclones/concept_exercises.md`.
The source files are at `../../exclones/<track>/concepts/<slug>/`.

Look at Julia and R first for the shape of the docs: the user wrote most of those, so they show the house style.
The syllabi in `../d_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../free-pascal_scratch/` and `../fortran_scratch/` are in the same house style.
For content, F# is the closest language with a syllabus (`../../exclones/fsharp/concepts/`); Elm, Haskell, Gleam and Elixir (pattern matching, immutability, recursion, `option` and `result`) and Scala are also useful.
The OCaml manual, the tutorials on ocaml.org and the CS3110 book cover almost every concept, the book with exercises.

## Translating from another language

Adapted text will contain claims that are not true of OCaml.

- Rewrite every snippet in idiomatic OCaml with `Base` (see **`Base`** in `CLAUDE.md`), and check it as below.
- Keep to OCaml 5.5 and the libraries listed under **OCaml** in `CLAUDE.md`.
- Drop sections about features OCaml does not have, rather than forcing an analogy.
- Watch for differences that look small but change results:
  - integers and floating-point numbers have separate operators (`+` and `+.`), with no implicit conversion;
  - `/` on integers truncates towards zero, `%` never returns a negative result for a positive divisor (`Int.rem` takes the sign of the dividend), and dividing by zero raises `Division_by_zero`;
  - `int` is 63 bits on 64-bit platforms, and overflow wraps round silently;
  - under `open Base`, `=` compares only integers (other types use `String.equal` and the like), and `phys_equal` is physical equality;
  - `String.length` counts bytes, and a `char` is one byte;
  - `;` separates expressions, `;` also separates list elements, and `,` makes a tuple, so `[1, 2]` is a list of one pair;
  - the order in which function arguments are evaluated is not specified;
  - F#'s `|>` and pattern matching carry over, but indentation does not: a nested `match` needs parentheses or `begin ... end`.

### Checking examples

There is no script for this, so do it by hand, for every example in `about.md` and `introduction.md`:

1. Copy the example into a `.ml` file in the scratchpad, adding `open Base` at the top, a `Stdlib.Printf.printf` for each value the docs show, and any definitions it needs.
2. Compile it with warnings shown, and run it:

   ```sh
   ocamlfind ocamlopt -w +a-4-42-44-70 -package base -linkpkg example.ml -o example && ./example
   ```
3. Compare the output with the `(* => *)` comments.
   Where the docs show an inferred type, check it with `ocamlfind ocamlopt -package base -i example.ml`.
   Where they say that something is a type error, a warning or an exception, check that it is, and quote the message as the compiler gives it.
4. The local compiler is 5.4.0 and the runner's is 5.5: say so in the report if an example depends on anything that may differ.

## Common slips

Reviews of the concepts on the Free Pascal, Fortran, Scheme and Ballerina tracks found these again and again, so avoid them while writing:

1. **A kind of value used before it is taught.**
   Strings, characters, lists, tuples, records, variants and `option` are the usual cases: they look familiar, but may not be up the concept's prerequisite chain.
   Check every example, and the exercise's data, against the chain; where a value cannot be avoided, say in one sentence what it is.
2. **Comparisons with other languages.**
   Name the languages, such as "Python and JavaScript", rather than "most languages", and check each claim for each language named.
   Check each language separately: OCaml's `/` truncates towards zero, so `-7 / 2` is `-3`, but Python's `//` rounds down, to `-4`; and `Base`'s `Int.rem (-7) 2` is `-1`, but Python's `-7 % 2` is `1` (as is `Base`'s `(-7) % 2`).
3. **"Later", "comes later" or "a later concept".**
   Name the concept and link it, and check that its docs really cover the thing promised.
   If no concept covers it, say so (for example, "which this syllabus does not cover").
4. **A mention of another concept without a link**, such as "as in the Arrays concept", in concept docs or in an exercise's `hints.md`.
