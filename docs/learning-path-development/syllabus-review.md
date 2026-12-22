# Review of the syllabus

## Method

- **Date and commit**: 2026-12-21, at `271c4e3`, with a clean working tree.
- **Scope**: all 45 concepts and all 41 concept exercises. Practice exercises were left out.
- **Reviewers**: nine agents that played students, one for each batch of five concepts, and one that reviewed the structure.
  They worked from a snapshot without the design notes.
  Each solved an exercise from the docs before opening the exemplar.
- **Limits**: the reviewers already know OCaml, so a pass shows that the docs are sufficient, not that a beginner finds them easy.
  No person has tried the exercises.
  The structure reviewer read `STATUS.md`, which they were asked not to do, and says that only two of their checks, and the remark that no person has tried the exercises, came from it.
  Two reviewers were stopped by a usage limit, and finished after it reset.
- **Confirming**: every **Must Fix** below was reproduced or checked in the files, after the reviewers reported it.
  The Suggestions and Nits were not all checked again: the ones that were are marked *(confirmed)*.
- **Dropped or changed**: no finding was dropped as false.
  One Must Fix became a Suggestion (`gross-store`, whose instructions can be read either way), and two became launch steps (status fields and icons).
  The fix proposed for the test wrapper did not compile, and was replaced.

In the findings, *intro*, *about*, *instructions*, *hints*, *tests* and *exemplar* are the files of the concept or exercise in the heading.

## Summary

The syllabus is sound: no reviewer found a reason to reorder it, no example in the docs gave a wrong value, and every exercise could be solved from its docs.
38 of the 41 exercises passed on the first run; `bandwagoner`, `wine-cellar` and `red-vs-blue-darwin-style` took two, each after one compile error.

It is not ready for students yet.
The most serious problem is in the test wrapper that all 41 exercises share: some natural mistakes make a student lose every test result.
The other Must Fix findings are small.

## Must Fix

| # | File | Problem | Fix | Confirmed by |
| --- | --- | --- | --- | --- |
| 1 | `test.ml` of all 41 exercises, and the wrapper in `CLAUDE.md` and the skills | The wrapper does not catch `Base`'s own exceptions, `Not_found_s` and the one raised by `Error`. `Map.of_alist_exn` with a duplicate key, `Map.find_exn`, `Hashtbl.find_exn`, `List.find_exn`, `Array.find_exn`, `String.index_exn` and `Option.value_exn` all raise one of them. | Use the wrapper below. | The Docker runner: a wrong `top-scorers` and a wrong `gross-store` each gave `unknown compiler error` and no tests. With the new wrapper they gave 2 and 1 ordinary failures. |
| 2 | `tisbury-treasure-hunt/test.ml:77` | The parentheses in the test's name make the runner lose its `task_id`, and show ` @ task 4` to the student. | Take "(Island of Mystery)" out of the name, and note the rule in `CLAUDE.md`. | The Docker runner, and a search: no other test name has parentheses. |
| 3 | `secrets/test.ml:57-64` | The instructions allow positions up to 62, but 10 is the highest tested. `value land (1 lsl position) > 0`, wrong at 62, passes. | Test that `is_bit_set (-1) 62` is `true`. | The wrong solution passes all 21 tests. |
| 4 | `concepts/pipelines/about.md:80` | "It binds very loosely" is false: `@@` binds tighter than `=`, `&&`, `\|\|` and `\|>`. | Say that it comes after function calls and arithmetic, but before `=`, `&&` and `\|\|`. | `not @@ 1 = 2` is a type error, and `not @@ true \|\| true` is `true`. |
| 5 | `concepts/recursive-variants/about.md:21` | "At least one constructor must be like this" is false. | "There has to be a way to stop. Here, `Book` and `Chocolates` do not refer to `gift`." | `type folder = Folder of string * folder list` compiles and can be used. |
| 6 | `concepts/numbers/about.md:163` | The value is not printed as `-infinity`. | "which OCaml shows as `infinity`, `neg_infinity` and `nan`"; as text it is `-inf`. | The toplevel and `Float.to_string`. |
| 7 | `concepts/sets/about.md:81` | The standard library's `=` does not give a wrong answer for `Base` sets: it raises. | "The standard library's `=` does not work for sets: it raises an exception." | A set compared with itself raises `Invalid_argument`. |
| 8 | `cheese-club/.docs/instructions.md:10` | "Each task needs only one call to a function from the module `List`": task 6 needs two. | Say that the last task needs two, and introduce `List.nth` there. | The exemplar uses `List.count` and `List.nth`. |
| 9 | `elyses-enchantments/.docs/hints.md:14` | The hint explains `<-` by mutable fields, which are on another branch. | "`<-` replaces an element. On its left is what you would write to get the element." | `mutable-fields` is not up the chain of `arrays`. |
| 10 | `docs/LEARNING.md` | It recommends `Core_kernel`, has a broken link, and calls `List.for_all` without `~f`. | Rewrite it around `Base` and the syllabus. | Reading the file. |
| 11 | `docs/INSTALLATION.md:18,31` | It speaks of a 5.1 switch and then creates 5.5.0, and installs `core_kernel`, but not `react`, `calendar`, `ppx_deriving` or `ppx_sexp_conv`. | Correct the version and the list of packages. | Reading the file. |

`LEARNING.md` and `INSTALLATION.md` come from upstream, so those problems are older than the syllabus.

The new wrapper, which was tried in the runner with a correct solution and three wrong ones:

```ocaml
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)
```

`CLAUDE.md` says not to add a catch-all, because it would catch OUnit's own exception.
This one passes that exception on first, so the reason no longer applies.

## Themes

1. **Tests that let a wrong solution through**, against a rule in the instructions.
   Besides `secrets`, these wrong solutions pass every test *(all confirmed)*:
   - `valentines-day`: only `Movie Horror` becomes a romance, and other movies stay as they are.
   - `go`: `capture` before the one stone rule.
   - `password-checker`: the length checked last; or only `#` and `*` accepted as symbols.
   - `red-vs-blue-darwin-style`: a car that stops only when its battery is at 0.
2. **An exercise needs something that no introduction up its chain teaches.**
   Each needs a sentence or two:
   - `unit` and `()` in `modules` *(confirmed)*;
   - `char` in `randomness` *(confirmed)*;
   - `String.concat` in `maps` and `functors`, taught on the Pipelines branch;
   - `Option.bind` in the examples of `secure-treasure-chest` *(confirmed)*;
   - the meaning of `_exn`, used in `maps`, `hash-tables`, `sequences` and `randomness`;
   - nested patterns in `tuples`, strings with several lines in `pipelines`, and `let ... in` with `;` in `references`;
   - reusing a name with `let` in `binding-operators`, which is explained only in the Basics about page.
3. **Error messages are not what students see.**
   Basics says that `Base__Int.t` means `int`, but `make` and the runner print `int`, or `int/2` followed by `File "_none_", line 1: Definition of type int/2` *(confirmed on 5.5.1)*.
   Only the Numbers about page explains `/2`.
   Fix the note in the Basics introduction, and take the quotes in `basics` and `numbers` from `make`.
   Two about pages (`exceptions`, `arrays`) also quote uncaught exceptions as the toplevel shows them, not as a program does.
4. **About pages use concepts from other branches without a link**, as listed under each concept.
5. **Some tasks do not give the function's type**: `go` 4 and 5, `coordinate-transformation` 4 and 5, `tisbury-treasure-hunt` 4, `calculator-conundrum` 3, and all of `lillys-lasagna-leftovers`.
6. **An introduction gives a solution away**: `describe_point` in `tuples` for task 5, and `change_content` in `type-parameters` for task 3.
7. **No `introduction.md` links to another concept** *(confirmed)*, although `CLAUDE.md` asks for a link at every mention, and some do mention one, such as "As for a map" in Hash Tables.
8. **Spelling** is mostly American, with "metres" (`basics`) and "colours" (`bitwise-operations`).

## Findings by concept

### `basics` / `lasagna`: minor fixes

The learner was not stuck anywhere; only the error messages were baffling.

- Suggestion: *intro* 73 and *about* 71, 118, 204-212: theme 3.
- Suggestion: *intro* 36: say that a negative argument needs parentheses, as in `area 3 (-4)`.
- Suggestion: *tests* 20-39: three examples from the instructions are not tested: `remaining_minutes_in_oven 30`, `preparation_time_in_minutes 2` and `total_time_in_minutes 3 20`.

### `booleans` / `annalyns-infiltration`: ready

- Suggestion: *about* 110: there is an operator for exclusive or, `Bool.(a <> b)` *(confirmed)*.
- Nit: *instructions* 66: the only example of `can_free_prisoner` is `false`; add one that is `true`.

### `numbers` / `currency-exchange`: minor fixes

Must Fix 6. Task 6 needs the most thought, and its hint is good.

- Suggestion: *about* 30 and *hints* 32: `%` does exist for `float`, as `Float.(7.5 % 2.)` *(confirmed)*.
- Suggestion: *about* 41-48: theme 3.
- Nit: *about* 125-130: a table row is out of line.

### `conditionals` / `cars-assemble`: ready

- Suggestion: *intro* 29-38: say that comparing `float` values is not needed in this exercise.

### `bitwise-operations` / `secrets`: minor fixes

Must Fix 3.

- Suggestion: *intro* 35, 38, 53: show `lnot 5 (* => -6 *)`, a mask, and `1 lsl 3 (* => 8 *)`; now they are only described.
- Suggestion: *hints* 11: it mentions two shifts to the right, but the introduction has only one.
- Nit: *tests*: `0x` is explained only in the about page.

### `strings` / `log-levels`: minor fixes

- Suggestion: *intro* 41-49: say that a label left out gives a warning.
- Nit: *intro* 60: split the sentence, so that it is clear which function keeps and which removes.

### `string-formatting` / `party-robot`: minor fixes

- Suggestion: *about* 109: `^^` gives a deprecation alert with `Base` *(confirmed)*; drop it.
- Suggestion: *intro* 39-43: say that the value is rounded.
- Nit: *about* 30, 98: link Chars and Currying.

### `pattern-matching` / `blackjack`: ready

The best fit of its batch.

- Nit: *about* 31: the comparison with `switch` can be read the wrong way round.
  "Unlike a `switch` in C, Java or JavaScript, a case never falls through to the next."

### `options` / `pizza-slices`: ready

The structure reviewer thinks it hard for a first use of options, and would put `rounded_size` first.

- Suggestion: *intro* 36: show a guard on `Some`.
- Nit: *instructions* 35: `"nan"` counts as a number for `Float.of_string_opt`, and is not tested.

### `tuples` / `tisbury-treasure-hunt`: minor fixes

Must Fix 2.

- Suggestion: *intro* 13-25: show a nested pattern, which task 3 needs.
- Suggestion: *intro* 63-69: `describe_point` is nearly the solution of task 5.
- Suggestion: *intro* 76: `match a, b with` is described, but not shown.
- Suggestion: *instructions* 77: give the type of `combine_entries`.
- Nit: *intro* 8: `5_600_000` is explained only in the Basics about page.
- Nit: *instructions* 110: `-2` inside a tuple needs no parentheses, unlike an argument.

### `variants` / `valentines-day`: minor fixes

- Suggestion: *tests* 94-98: test another movie in task 4 (theme 1).
- Suggestion: *about* 62, 64, 129: link Options, Tuples and Records.

### `lists` / `tracks-on-tracks-on-tracks`: ready

- Nit: *about* 21-26, 120-125: the messages differ from what the page's own code gives.
- Nit: *about* 100: a table row is out of line.

### `recursion` / `bird-count`: ready

A stack overflow fails one test only, also in Docker.

- Nit: *hints* 7: the message says `Stack overflow`, with a space.

### `tail-recursion` / `pipers-pie`: ready

- Suggestion: *about* 149: trees belong to Recursive Variants; name and link it.
- Nit: *exemplar* 19: a line of 81 characters.

### `recursive-variants` / `pizza-pricing`: minor fixes

Must Fix 5. Task 2 is the hardest, and the hint explains it.

- Suggestion: *about* 127: "tail-recursive" needs a link, and "a few dozen layers deep" is true only of balanced trees.
- Suggestion: *about* 171: a pattern in place of a parameter comes from Tuples.
- Nit: *about* 67: "or-pattern" is not a term the learner has met.
- Nit: *exemplar* 36: `as` is not taught in any introduction.

### `records` / `bandwagoner`: ready

Took two runs: a helper needed `(a : coach)`, as the introduction and the hint explain.

- Suggestion: *about* 172-194: link Variants and Tuples, or move the example with variants there.

### `higher-order-functions` / `cheese-club`: minor fixes

Must Fix 8. Tasks 1 to 5 are "a pleasure".

- Nit: *intro* 4: "or returns one" has no example here.

### `chars` / `squeaky-clean`: ready

- Suggestion: *exemplar* 13: `as` is taught only in the Recursive Variants about page.
- Suggestion: *about* 117: `Char.equal 'a'` alone is partial application, from Currying.
- Nit: *instructions*, task 3: say what happens to a name that starts with a capital.

### `currying` / `coordinate-transformation`: ready

- Suggestion: *instructions* 54, 73: give the types of `combine` and `keep_on_canvas`, the hardest in the exercise.
- Nit: *about* 52: the message is simplified.

### `pipelines` / `high-school-sweetheart`: needs small fixes

Must Fix 4.

- Suggestion, strong: *hints* 28: the only way of writing several lines that the learner has met is a backslash at the end of a line, which removes the spaces at the start of the next, so the heart comes out wrong and both tests fail.
  Say that a string can run over several lines, and that a backslash does not work here.
- Nit: *exemplar* 4: put the anonymous function in parentheses, as the introduction says to.
- Nit: *intro* 39: say what `List.take` does.

### `folds` / `librarians-ledger`: ready

- Suggestion: *intro* 49: explain `Int.max`.

### `comparison` / `blorkemon-cards`: minor fixes

- Suggestion: *tests* 44: Bitterfree has power 12, but 6 in the instructions *(confirmed)*, so the same call has a different result in each.
- Suggestion: *intro* 52-81: sorting by title, and by pages then title, gives the same list; add a book with 324 pages.
- Suggestion: *intro* 66-68: `longest_first` is never used, and task 4 needs the idea.
- Nit: *intro* 84: the `match` form is described, but not shown.
- Nit: *about* 176: true only of the standard library's sets.

### `labelled-arguments` / `wine-cellar`: minor fixes

Took two runs: `=` was used on a color.

- Suggestion: *intro* 76-84: `sum_if` uses a local loop with an accumulator, from Tail Recursion; plain recursion does as well.
- Suggestion: *instructions* 31-36: say that `=` does not work on colors.
- Nit: *intro* 35: "literal" is not defined.
- Nit: *about* 95, 109, 117: link Currying, Pipelines and Folds.

### `optional-arguments` / `lillys-lasagna-leftovers`: minor fixes

- Suggestion: *tests* 50 and *intro* 49: a test puts optional arguments after the last positional one, which the introduction's rule seems to forbid.
- Suggestion: *instructions*: no task gives a type.
- Nit: *about* 58: link Currying.

### `results` / `password-checker`: minor fixes

- Suggestion: *tests*: check the order of the rules with `"secret"` and `"123456789012"`, and check all eight symbols (theme 1).
- Suggestion: *exemplar* 29: `String.map ~f:...` alone is partial application, from Currying.
- Nit: *hints* 22: "from its length" needs `String.make`.

### `binding-operators` / `go`: minor fixes

- Suggestion: *instructions* 59-85: give types for tasks 4 and 5, and examples for tasks 2 to 5.
- Suggestion: *tests* 95-119: make a rule depend on `black_captured_stones`, and another on `player`, so that the order is checked (theme 1).
- Suggestion: *hints* 24: `let*` on the capture rule gives a long message about the interface; say what to look for.
- Suggestion: *intro* 36-48: explain what `f` is, and that the new `width` hides the old one.
- Suggestion: *about* 149: link Pipelines, or drop the comparison.
- Nit: `go.mli` 14-15: say that `'a`, `'b` and `'e` stand for any type.

### `exceptions` / `calculator-conundrum`: ready

- Suggestion: *instructions* 65-68: show that dividing by zero gives `Ok "Division by zero is not allowed."`, which surprises.
- Suggestion: *about* 51, 68: defining labelled arguments is taught on another branch.
- Suggestion: *about* 8-12: theme 3.
- Nit: *about* 153: explain `()`.
- Nit: *instructions* 17: "the fraction is discarded" is clearer.

### `references` / `election-day`: minor fixes

- Suggestion: *intro* 41-55: show `let ... in` followed by `;`, which task 6 needs.
- Suggestion: *intro* 43: warn against a `;` after the last expression, whose syntax error points at the next function.
- Suggestion: *intro* 59: say why `else` is not needed.
- Suggestion: *about* 73-74: "This never happens in a program without mutable values" is not true of input, the time or random numbers.
- Suggestion: *about* 143-167: link Higher-Order Functions, Recursion and Folds.

### `mutable-fields` / `jedliks-toys`: minor fixes

- Suggestion: *instructions* 90-91: say that task 6 compares the *total* distances.
- Suggestion: *intro* 31: say that `:=` does not work for a field.
- Nit: *instructions* 7: say that the battery drain is at least 1.
- Nit: *about* 119, 127: link Maps and Hash Tables, and explain `'a ref`.

### `arrays` / `elyses-enchantments`: minor fixes

Must Fix 9. The lightest exercise of its batch; the structure reviewer would add a task that combines operations.

- Suggestion: *about* 34: theme 3.
- Nit: *tests* 37-44: setting the top card is not tested.

### `loops` / `bird-watcher`: ready

- Suggestion: *intro* 84: say that a `while` loop can run forever.
- Nit: *exemplar* 3-6: task 1 uses `Array.iter`, though the instructions ask for loops.
- Nit: *about* 104: link Exceptions.
- Nit: *tests* 70-77: no test of an empty array in the last two tasks.

### `maps` / `top-scorers`: minor fixes

This exercise showed Must Fix 1, since its introduction leads students to `Map.of_alist_exn`.

- Suggestion: *intro* 11: explain `alist` and `_exn`, and that a duplicate key raises.
- Suggestion: *hints* 31: name `String.concat`.
- Suggestion: *about* 4: a Python dictionary can be changed, and does not sort its keys.
- Nit: *about* 92-101, 170: link Chars and Variants.

### `sets` / `gotta-snatch-em-all`: minor fixes

Must Fix 7.

- Nit: *instructions* 3: the story continues `blorkemon-cards`, which the learner may not have done.
- Nit: *about* 60: a table row is out of line.

### `hash-tables` / `gross-store`: minor fixes

- Suggestion: *exemplar* 38-43: it sorts the finished lines, so "carrot cake" comes before "carrot".
  "The lines are in alphabetical order" allows that, but sorting by item is more natural.
  Say "in the alphabetical order of the items", and sort by name.
- Suggestion: *tests* 62-65: test an unknown unit with an empty bill.
- Nit: *about* 130: replacing a value while going through the table raises too.
- Nit: *about* 51, 130: introduce `List.iter` and `Hashtbl.iter`.
- Nit: *intro* 9: the definition does not compile alone in a file.

### `sequences` / `lucas-numbers`: ready

The best match of concept and exercise in its batch.

- Nit: *intro* 16: show an example with `None`.
- Nit: *intro* 69: filtering an endless sequence can also go on forever.

### `randomness` / `captains-log`: minor fixes

- Suggestion: *instructions* 18: explain `char`.
- Suggestion: *intro* 46: explain `_exn`.
- Suggestion: *about* 89-113: explain `;`, and link Tuples.
- Suggestion: *tests* 72-85: failures say only "expected: true but got: false".
- Nit: *intro* 30: write the type `unit -> int`.

### `type-parameters` / `treasure-chest`: ready

- Suggestion: *intro* 56-57: `change_content` is the solution of task 3 with other names.
- Suggestion: *intro* 49-50: show values of `answer` and `choice`.
- Suggestion: *about* 47-196: link Arrays, Results and References.
- Nit: *intro* 36, 56: the name `labelled` recalls labelled arguments.
- Nit: *about* 140: the inferred type of `count_equal` is more general.

### `modules` / `red-vs-blue-darwin-style`: minor fixes

Took two runs: `leader` needed the types of its parameters, as the introduction and the hint explain.

- Suggestion, strong: *intro*: explain `unit` and `()`, which `make` needs.
- Suggestion: *tests* 43, 52: test a battery of 3 and of 5 (theme 1).
- Suggestion: *intro* 49-50: write `Float.(temperature.degrees > 20.0)`, as Conditionals does.
- Suggestion: `red_vs_blue_darwin_style.mli` 35: explain `type t = Blue.t = { ... }` in a comment.
- Suggestion: *about* 140-168: link Folds and References, or avoid them.

### `abstract-types` / `secure-treasure-chest`: ready

Letting the student choose the hidden type was called "a very good exercise for this concept".

- Suggestion: *instructions* 48-86: explain `Option.bind`, which every example uses.
- Suggestion: *intro* 12-24: explain `module X : sig ... end = struct ... end`, which is new here.
- Nit: *about* 94-95: 273.0 should be 273.15.
- Nit: *instructions* 17: "You can wait with each until you need it" is awkward.

### `module-types` / `airport-robot`: ready

- Suggestion: *intro* 56-64: show a module held in a variable, which needs no `(module ...)`.
- Suggestion: *intro* 16-33: say that a module without `: Animal` also fits.
- Suggestion: *about* 156, 165: "You have seen an example in `Map.empty`" is not true here; link Maps and Folds.
- Nit: *tests* 66: test the German example of `meet_and_part`.
- Nit: *intro* 12: `lives_for` is never used.

### `functors` / `relic-keeper`: minor fixes

- Suggestion: *intro* 38: say why `Yes_no` has no `: Showable`: it would hide that `t` is `bool`.
- Suggestion: *intro* 28, 70: explain `String.concat`.
- Suggestion: *instructions* 10 and the stub: say what the module type `Keeper` is for.
- Suggestion: `relic_keeper.mli` 28, 34: `include Relic with type t := t` is explained only in an about page.
- Suggestion: *instructions* 90: say that the word is `sparks` even for 1.
- Suggestion: *tests*: apply `Make_keeper` to `Lantern`, as the examples do.
- Nit: *instructions* 72: "in the next three tasks" should be "in tasks 3 to 5".
- Nit: *about* 158: "used once" should be "applied once for each type".

### `polymorphic-variants` (docs only): minor fixes

- Suggestion: *intro* 20-21: say why the type of a value is open, and that of a parameter is not.
- Suggestion: *intro* 34: say that a mistyped constructor is simply a new one.
- Suggestion: *about* 95-103: link Hash Tables.

### `gadts` (docs only): minor fixes

- Suggestion: *intro* 8-9 and *about* 28-29: the constructors `Int` and `Bool` look like the modules; use `Number` and `Truth`.
- Suggestion: *intro* 23-24 and *about* 53-54: `a` is both a type and a value.
- Suggestion: *intro* 7: explain the `_`.
- Nit: *about* 43, 77: the messages are shortened.

### `objects` (docs only): minor fixes

- Suggestion: *intro* 22-23: say that a method without parameters needs no `()`.
- Suggestion: `links.json`: add the classes chapter of *Real World OCaml*.
- Nit: *about* 124: "the main difference" is an opinion.

### `effects` (docs only): minor fixes

- Suggestion: *intro* 11 and *about* 29: explain `+=` and the type after the colon, and link GADTs.
- Suggestion: *about* 69-76: link References.
- Nit: *intro* 6, 9: mention OCaml 5.3, and why `Stdlib.Effect` is needed.

## Structure and readiness

- **Order**: sensible for a newcomer. It was suggested that `references` does not need `records`, nor `records` `lists`, which would open the tree earlier.
- **Difficulty**: rises steadily. `elyses-enchantments` and `airport-robot` are easy for their place, and `pizza-slices` and `go` hard.
- **Docs-only concepts**: only `gadts` has a link to it. Suggested: from Variants to Polymorphic Variants, from Modules or Mutable Fields to Objects, and from Exceptions to Effects.
- **Printing and debugging** are hardly mentioned, and printed text does not appear in the runner's results. `docs/TESTS.md` could say so.
- **`exercises/shared/.docs/help.md` and `docs/RESOURCES.md`** link to the standard library's documentation, not to `Base`'s.
- **Practice exercises** mostly have stubs without `open Base`, so what students have learned does not compile there, and none has `practices` or `prerequisites` *(confirmed)*.

Before a launch, besides the Must Fix list:

1. Change the status of the 41 exercises from `wip`, and set `status.concept_exercises` to `true`. `beta` was recommended, until people have tried them.
2. Provide icons. 14 exercises have none under their own slug (four of these were checked again):
   `airport-robot`, `blorkemon-cards`, `currency-exchange`, `go`, `gotta-snatch-em-all`, `high-school-sweetheart`, `librarians-ledger`, `lillys-lasagna-leftovers`, `lucas-numbers`, `password-checker`, `pipers-pie`, `relic-keeper`, `secure-treasure-chest` and `top-scorers`.
   All but `lucas-numbers`, `password-checker` and `relic-keeper` could use an icon that another track uses.

## Checks

| Check | Result |
| --- | --- |
| `review_tool.py verify`: every exemplar and stub | 0 exercises with problems |
| Exemplars in the Docker runner | all 41 pass |
| Unchanged stubs in the Docker runner | all 41 fail with a result for each test |
| Examples in the docs, compared with their `(* => *)` values | no differences; random examples were run, but not compared |
| `bin/configlet lint` | exit 0 |
| `bin/configlet generate` | up to date |
| `bin/configlet fmt` | exit 1: five practice exercises from upstream (`dnd-character`, `isbn-verifier`, `nth-prime`, `square-root`, `sum-of-multiples`) |
| `bin/check-prerequisites --strict` | 0 errors, 0 warnings; it does not see the slips under theme 2 |
| External links | one broken, in `docs/LEARNING.md`; the structure reviewer could not check 18 Wikipedia pages and Stack Overflow, which refused the requests |

The Docker image was a local copy, 7 days old.

## Decisions

On 2026-12-21 the user chose to apply these three groups.
They are done, so the text above describes the syllabus as it was before.

1. **All 11 Must Fix findings.**
2. **The tests under theme 1**: `valentines-day`, `go`, `password-checker` and `red-vs-blue-darwin-style`.
   Each of the wrong solutions now fails, and so does a `go` that changes the player before the last rules.
3. **The explanations under theme 2**, and from theme 3 the note on error messages in Basics, with the quotes in `basics` and `numbers`.
   Strings with several lines are explained in String Formatting and in the hints of `high-school-sweetheart`, instead of in Pipelines.

The same day, the user chose to apply the remaining Suggestions and Nits as well, and these are done too.
The choices made on the way:

- **`pizza-slices`**: `rounded_size` is now task 1, and the other two tasks moved down.
  `"nan"` is not mentioned to students; `design.md` explains it.
- **`elyses-enchantments`** has a new task 8, `swap_cards`, which combines finding a card with changing the stack.
- **Prerequisites**: `references` now needs `options` and `tuples`, and no longer `records`, so `mutable-fields` needs `records` itself.
- **`blorkemon-cards`**: the test card with power 12 is now called Caterwaul.
- **`as`** is now in the Pattern Matching introduction, since two exemplars use it.
- **`gadts`**: the constructors are now `Number` and `Truth`.
- **Links**: the first mention of another concept in each file is linked, and in introductions only if it is up the chain.
  Later mentions in the same file often are not.

Not applied:

- `records` still needs `lists`.
  The suggestion was optional, and the learning path opens up earlier only a little.
- The message in *about* 52 of `currying` already is what `make` shows.
- `airport-robot` is still easy for its place: the review suggested no change.

Still open are the steps before a launch, and the practice exercises, under **Structure and readiness**.
