# OCaml Track Learning Path Roadmap

This document is the plan for the OCaml track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
  The **Prerequisites** lines list only the direct ones.
- **OCaml 5.5 and `Base`**: everything must run in the test runner's Docker image, which has no network.
  The syllabus teaches Jane Street's `Base`, not the standard library, and every stub and exemplar starts with `open Base`.
- **The functional core comes first**: recursion, higher-order functions and folds come before references, arrays and loops, so that students do not reach for a loop where OCaml programmers would not.
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.
  Julia and R come first; F#, Elm and Gleam where OCaml's features are closer to theirs, and the Scheme fork for adaptations already made.
- **Stubs compile**: every value in the `.mli` is defined in the stub, so that a student can do the tasks one at a time.
  The stub also declares every record type, variant type and exception that the `.mli` shows; see **Types in stubs** below.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **Start of the syllabus (decided, 2026-12-21)**: a single line, `basics`, `booleans`, `numbers`, then `conditionals`, as on the Ballerina, Free Pascal, D and Fortran tracks.
  `cars-assemble` mixes `int` and `float`, which OCaml keeps strictly separate, so `numbers` has to come first.
  The `numbers` exercise cannot use any branching.
- **How far into the language (decided, 2026-12-21)**: modules are taught through to functors, since they are central to OCaml and to `Base`.
  `polymorphic-variants`, `gadts`, `objects` and `effects` are docs only.
- **Types in stubs (decided, 2026-12-21)**: the stub declares the record and variant types, because a missing type stops everything compiling, and the student then sees no test results.
  The cost is that students rarely write a type themselves, so the introductions of `records`, `variants`, `recursive-variants` and `type-parameters` must show how a type is written, and source exercises whose tasks are to define types need other tasks.
  Abstract types are the exception: the `.mli` does not show the representation, so the student chooses it, in place of a placeholder in the stub.
- **Left out**: regular expressions, which none of the runner's libraries covers; dates and times, which would need `calendar`; and domains and other parallelism, which are hard to test reliably.

Laziness, `ppx` derivers, input and output, and first-class modules are covered only in the docs of a related concept.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: `let` definitions of values and functions, function application without parentheses or commas, the `int` type, `+`, `-` and `*`, local definitions with `let ... in`, the last expression being the result, type inference and how to read a signature such as `int -> int -> int`, `(* *)` comments, and `snake_case` naming.
  It also says what the `.mli` file, `open Base`, and `failwith` in the stub are.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.
- **Note**: The expected oven time is a constant, whose stub cannot be `failwith`; it gets a wrong placeholder value and a comment (see `STATUS.md`).

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: The `bool` type, `true` and `false`, `&&`, `||` and `not`, short-circuit evaluation, precedence, and when `not` needs parentheses.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from boolean flags.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `int` (63-bit) and `float`, their literals, separate operators for each (`+` and `+.`), no implicit conversion, `Float.of_int`, and `Int.of_float`, which truncates; integer division truncating towards zero, `%` and `Int.rem`, `Float.round_down` and related functions, `**` for `int` and `**.` for `float`, negative arguments needing parentheses, and calling a function from a module.
  `about.md` also covers overflow, division by zero, and `Int.max_value`.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if` or comparisons, since `conditionals` is not one of its prerequisites.
  `%` and `Int.rem` differ for negative numbers, so tests that use a remainder keep to non-negative ones.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: The comparison operators `=`, `<>`, `<`, `>`, `<=` and `>=` on `int`, comparing floats with `Float.( < )` or `Float.(a < b)`, `if ... then ... else` as an expression, both branches having the same type, and `else if`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.
- **Note**: The introduction explains that `Base` limits `=` and `<` to `int`, since the compiler's message for comparing two floats does not say so.

### `bitwise-operations` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `land`, `lor`, `lxor` and `lnot`, the shifts `lsl`, `lsr` and `asr`, and binary and hexadecimal literals such as `0b101` and `0xFF`.
  `about.md` also covers `Int.popcount`, and `int` having 63 bits.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: String literals and escapes, `^` for concatenation, `String.length`, `String.equal`, `String.uppercase` and `String.lowercase`, `String.strip`, `String.is_prefix` and `String.is_suffix`, `String.sub` and `String.drop_prefix`, `Int.to_string`, and passing a labelled argument, as in `String.is_prefix s ~prefix:"a"`.
  `about.md` also covers `s.[0]` and the `char` type, `{|...|}` literals, and strings being immutable and made of bytes.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`, adapted as on the Scheme track): extract the level and message from log lines, and reformat them.
- **Note**: This is where students first pass a labelled argument; `labelled-arguments` teaches how to define one.
  `String.index`, `String.substr_index` and `String.chop_prefix` return options, which `options` teaches, so the exercise avoids them: the level is found with `String.is_prefix`.

### `string-formatting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `Printf.sprintf`, the conversions `%s`, `%d`, `%f`, `%b` and `%c`, width, zero padding and precision, `%%`, and the compiler checking the arguments against the format string.
  `about.md` also covers `Printf.failwithf`, and `Base` having no `Printf.printf`.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions with formatted strings.

### `pattern-matching` ✅

- **Prerequisites**: `strings`
- **Teaches**: `match ... with` as an expression, constant patterns, or-patterns with `|`, the wildcard `_`, patterns that bind a name, guards with `when`, cases being tried in order, `function`, and the compiler's warning for a match that is not exhaustive.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.
- **Note**: Matching on two values at once builds a tuple, which `tuples` teaches, so no task needs it.
  A variable name in a pattern binds a new name and does not compare; the introduction must say so.
  The track's `dune` file stops warnings from failing a build, so the tests must cover every case.

### `options` ✅

- **Prerequisites**: `pattern-matching`
- **Teaches**: The type `'a option`, `Some` and `None`, matching on an option, `Option.value ~default`, `Option.map`, functions that return options, such as `Int.of_string_opt` and `Float.of_string_opt`, and why OCaml has no null.
  `about.md` also covers `Option.bind`, `Option.value_map`, `Option.value_exn`, and the `_exn` naming convention.
- **Concept Exercise**: *Pizza Slices* (`pizza-slices`, existing story, from `swift/pizza-slices`): compute the size of a slice when the input may be missing or invalid, and find the bigger of two slices.
- **Note**: `options` comes before `lists`, since `List.hd`, `List.nth` and `List.find` return options in `Base`.
  `Option.map` needs a function argument, which is only a named function here; `higher-order-functions` teaches `fun`.
  The Swift exercise has two functions, and the second does a lot, so split the reading of its strings into a task of its own.

### `tuples` ✅

- **Prerequisites**: `pattern-matching`
- **Teaches**: Tuple values and types such as `string * int`, destructuring with `let (x, y) = ...` and in a parameter, `fst` and `snd`, returning several values, and matching on several values at once with `match a, b with`.
- **Concept Exercise**: *Tisbury Treasure Hunt* (`tisbury-treasure-hunt`, existing story, from `fsharp/tisbury-treasure-hunt`): extract, format, match and combine treasure coordinates.
- **Note**: F#'s coordinates are an `int` and a `char`, but `chars` is not a prerequisite; choose between explaining `s.[0]` and `char` literals in the introduction, and using one-character strings, when writing the exercise.

### `variants` ✅

- **Prerequisites**: `pattern-matching`
- **Teaches**: Variant type definitions, constructors with and without data, matching on constructors and binding their data, the compiler finding a missing case, and comparing variants by matching.
- **Concept Exercise**: *Valentine's Day* (`valentines-day`, existing story, from `fsharp/valentines-day`): choose an activity from a partner's suggestions.
- **Note**: Four of F#'s five tasks define types, which the stub declares, so only rating the activity stays; the exercise needs new tasks on the same types, such as describing an activity.
  Its introduction must show how a variant type is written.

### `lists` ✅

- **Prerequisites**: `options`
- **Teaches**: List literals with `;`, the type `'a list`, all elements having one type, `[]` and `::`, `@`, `List.length`, `List.rev`, `List.is_empty`, `List.mem ~equal`, `List.hd` returning an option, matching with `[]`, `[x]` and `x :: rest`, and lists being immutable and linked.
- **Concept Exercise**: *Tracks on Tracks on Tracks* (`tracks-on-tracks-on-tracks`, existing story, from `fsharp/tracks-on-tracks-on-tracks` and the Elm version): build and query a list of programming languages.
- **Note**: The first two tasks define values rather than functions, unless they take `()`, so decide how to stub them; a constant needs a wrong placeholder value.

### `recursion` ✅

- **Prerequisites**: `lists`
- **Teaches**: `let rec`, base cases and recursive cases, recursion over a list with `[]` and `x :: rest`, building a list on the way back, and what happens when a base case is missing.
- **Concept Exercise**: *Bird Count* (`bird-count`, existing story, from `elixir/bird-count`, with the task that builds a list from the Scheme track): total and query daily bird counts held in a list.

### `tail-recursion` ✅

- **Prerequisites**: `recursion`
- **Teaches**: Tail calls, accumulators, a local helper function defined with `let rec ... in`, reversing an accumulated list, and when tail recursion matters.
  `about.md` also covers the `[@tailcall]` attribute.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`): compute factorials, double factorials and an approximation of π.
- **Note**: The tests cannot tell a tail-recursive solution from a plain recursive one.
  OCaml 5 has a large stack: a plain recursion one million calls deep ran without trouble (checked on 2026-12-21), so the docs must not say that it overflows after a few thousand calls.

### `recursive-variants` ✅

- **Prerequisites**: `variants`, `recursion`
- **Teaches**: Variant types that refer to themselves, recursive functions that follow the shape of the type, and simple trees and expressions as examples.
  `about.md` also covers mutually recursive types and functions with `and`.
- **Concept Exercise**: *Pizza Pricing* (`pizza-pricing`, existing story, from `fsharp/pizza-pricing`): price pizzas with any number of extras, and whole orders.
- **Note**: The stub declares the `pizza` type, which is F#'s task 1, so a new task is needed.

### `records` ✅

- **Prerequisites**: `lists`, `tuples`
- **Teaches**: Record type definitions, record literals, field access with `.`, copying with `{ r with field = value }`, field punning, matching on records with `{ name; _ }`, records being immutable by default, and comparing records field by field, since `=` works only on `int`.
- **Concept Exercise**: *Bandwagoner* (`bandwagoner`, existing story, from `fsharp/bandwagoner`): model sports teams and their coaches.
- **Note**: The stub declares the types, which is F#'s task 1.
  Checking for the same team is a good exercise in `String.equal` and field-by-field comparison; `comparison` goes further.

### `higher-order-functions` ✅

- **Prerequisites**: `recursion`
- **Teaches**: Functions as values, function types such as `(int -> bool) -> int list -> int list`, anonymous functions with `fun`, closures, and `List.map`, `List.filter`, `List.filter_map`, `List.for_all`, `List.exists`, `List.count` and `List.find`, with their `~f` argument.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`, adapted as on the Scheme track): classify customers and transform their ratings.
- **Note**: As on the Scheme track, ratings are plain lists, since `records` and `maps` are not prerequisites.
  `List.fold` is left to `folds`.

### `chars` ✅

- **Prerequisites**: `higher-order-functions`
- **Teaches**: The `char` type and its literals, character ranges in patterns such as `'a' .. 'z'`, `Char.is_alpha`, `Char.is_digit` and `Char.is_whitespace`, `Char.uppercase` and `Char.lowercase`, `Char.equal`, `Char.to_int` and `Char.of_int`, `s.[i]`, and `String.map`, `String.filter`, `String.concat_map`, `String.exists`, `String.to_list` and `String.of_char_list`.
  `about.md` also covers a `char` being one byte, and Unicode text.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character.
- **Note**: A `char` holds one byte, so Julia's tasks with Greek letters and emoji need ASCII replacements.

### `currying` ✅

- **Prerequisites**: `higher-order-functions`, `tuples`
- **Teaches**: Every function taking one argument, `a -> b -> c` as `a -> (b -> c)`, partial application, functions that return functions, and operators as functions, as in `( + ) 1`.
  `about.md` also covers `Fn.compose`, `Fn.flip`, and the value restriction.
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from the Scheme fork's adaptation of `clojure/coordinate-transformation`): build, compose and bound transformation functions.
- **Note**: Points are tuples, in place of Scheme's lists.

### `pipelines` ✅

- **Prerequisites**: `currying`, `string-formatting`
- **Teaches**: `|>`, pipelines of partially applied functions, labelled arguments making `Base` functions easy to pipe into, and `@@`.
- **Concept Exercise**: *High School Sweetheart* (`high-school-sweetheart`, existing story, from `gleam/high-school-sweetheart`): turn two names into initials in a heart.
- **Note**: The tests cannot check that a solution uses `|>`.

### `folds` ✅

- **Prerequisites**: `currying`
- **Teaches**: `List.fold` with `~init` and `~f`, choosing the accumulator, a tuple as the accumulator, `List.reduce` returning an option, `List.sum`, `List.folding_map`, and replacing accumulator recursion with a fold.
  `about.md` also covers `List.fold_right` and `List.fold_result`.
- **Concept Exercise**: *Librarian's Ledger* (`librarians-ledger`, existing story, from `factor/librarians-ledger`): work out patrons' balances from their fines and payments.
- **Note**: Factor's first three tasks are folds and running folds; the fourth, `halve-until`, is an unfold, so replace it.
  The introduction explains `(module Int)`, if a task needs `List.sum`, in a sentence.

### `comparison` ✅

- **Prerequisites**: `records`, `higher-order-functions`
- **Teaches**: `compare` functions and what their result means, `Int.compare`, `String.compare` and others, `equal` functions, `List.sort ~compare`, `List.max_elt`, comparing by a key, reversing an order, and comparing by several keys with `Comparable.lexicographic`.
  `about.md` also covers `Comparable.lift`, `Ordering.t`, polymorphic comparison, and why `Base` hides it.
- **Concept Exercise**: *Blorkemon Cards* (`blorkemon-cards`, existing story, from `elm/blorkemon-cards`): compare and sort trading cards by name, power and shininess.
- **Note**: Elm's `Order` result becomes the `int` of a `compare` function, so tests check only its sign.

### `labelled-arguments` ✅

- **Prerequisites**: `records`, `variants`, `higher-order-functions`
- **Teaches**: Defining a function with labelled parameters, `~name` and `~name:pattern`, label punning, passing labelled arguments in any order, labels in function types, and labels with partial application.
- **Concept Exercise**: *Wine Cellar* (`wine-cellar`, existing story, from `gleam/wine-cellar`): filter a restaurant's wines by colour and country.
- **Note**: Gleam's three tasks are short, so add one or two, such as one that takes a labelled function.

### `optional-arguments` ✅

- **Prerequisites**: `labelled-arguments`
- **Teaches**: Optional parameters with a default, `?(name = value)`, and without, `?name`, which is an `option` inside the function; passing them with `~name`, passing an option on with `?name`, and why a function with optional parameters needs a positional one after them, often `()`.
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `common-lisp/lillys-lasagna-leftovers`): make the lasagna functions easier to use for different recipes.
- **Note**: Common Lisp's rest and keyword parameters need adapting: a list for the first, and labels for the second.

### `results` ✅

- **Prerequisites**: `variants`, `chars`
- **Teaches**: The type `('a, 'e) Result.t`, `Ok` and `Error`, a variant as the error type, matching on a result, `Result.map`, `Result.map_error`, and when to use a result rather than an option.
  `about.md` also covers `Result.of_option`, `Or_error.t`, and `Error.t`.
- **Concept Exercise**: *Password Checker* (`password-checker`, existing story, from `fsharp/password-checker`): check a password against a set of rules, and report the rule it breaks.
- **Note**: `chars` is a prerequisite for `String.exists` with `Char.is_uppercase` and the like.
  F# has only two tasks, so add at least one.

### `binding-operators` ✅

- **Prerequisites**: `results`, `records`
- **Teaches**: Chaining steps that can fail with `Result.bind` and `Option.bind`, the operators `>>=` and `>>|`, and defining and using `let*` and `let+`.
  `about.md` also covers `Let_syntax`, the `ppx_let` syntax that students will see elsewhere, and monads as the general idea.
- **Concept Exercise**: *Go* (`go`, existing story, from `gleam/go` and `elm/go`): apply the rules of the game of Go, and stop at the first broken one.
- **Note**: The source exercise is a single function, `apply_rules`, so it needs smaller tasks leading up to it.
  `Base` does not define `let*`, so the student, or the stub, defines it with `Result.bind`.

### `exceptions` ✅

- **Prerequisites**: `results`, `string-formatting`
- **Teaches**: `raise`, `failwith` and `invalid_arg`, `try ... with`, `match ... with exception`, defining an exception, with and without data, built-in exceptions such as `Division_by_zero`, and choosing between exceptions, options and results.
  `about.md` also covers `Result.try_with`, `Exn.to_string`, and `Exn.protect`.
- **Concept Exercise**: *Calculator Conundrum* (`calculator-conundrum`, existing story, from `csharp/calculator-conundrum`): calculate, and handle bad operations and division by zero.
- **Note**: The usual `test` wrapper does not catch an exception that the exercise defines, and one that escapes would discard every result, so this exercise's wrapper must list its own exceptions too.

### `references` ✅

- **Prerequisites**: `records`
- **Teaches**: `ref`, `!` and `:=`, the type `int ref`, the `unit` type and `()`, sequencing with `;`, `begin ... end`, aliasing, `Int.incr` and `Int.decr`, and when mutation is worth it.
  `about.md` also covers a counter kept in a closure, `ignore`, and `phys_equal`.
- **Concept Exercise**: *Election Day* (`election-day`, existing story, from `go/election-day`, as on the Free Pascal and Fortran tracks for `pointers`): count votes and announce the result.
- **Note**: Go's nil counter becomes an `int ref option`.
  Its last task decrements a vote through a map, which is not up the chain, so it needs another task.

### `mutable-fields` ✅

- **Prerequisites**: `references`
- **Teaches**: `mutable` record fields, `<-`, a record of mutable state compared with `{ r with ... }`, and `'a ref` being a record with one mutable field.
- **Concept Exercise**: *Jedlik's Toys* (`jedliks-toys`, existing story, from `go/jedliks-toys`): drive a remote-controlled car, display its distance and battery, and check whether it can finish a track.
- **Note**: The stub declares the `car` type, with its mutable fields, since the tests read them.

### `arrays` ✅

- **Prerequisites**: `references`, `folds`
- **Teaches**: Array literals `[|1; 2|]`, `a.(i)` and `a.(i) <- x`, `Array.create ~len`, `Array.init`, `Array.length`, fixed length, `Invalid_argument` for an index out of bounds, `Array.map`, `Array.fold`, `Array.find`, `Array.swap`, `Array.copy`, and choosing between a list and an array.
  `about.md` also covers arrays of arrays, and `Array.create` with a mutable element sharing it.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from the Scheme fork's adaptation of `julia/elyses-enchantments`): manipulate a stack of cards held in an array.
- **Note**: Julia's tasks insert and remove cards, but OCaml arrays have a fixed length, so use the Scheme fork's seven tasks.

### `loops` ✅

- **Prerequisites**: `arrays`
- **Teaches**: `for ... to` and `for ... downto`, whose bounds are inclusive, `while`, loop bodies having type `unit`, `Array.iter` and `Array.iteri`, no `break` or `continue`, and preferring folds and recursion.
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `go/bird-watcher`): total and query daily bird counts, and fix a counting mistake in place.
- **Note**: The tests cannot check that a solution uses a loop; changing the array in place is the task where a loop is the natural choice.

### `maps` ✅

- **Prerequisites**: `folds`
- **Teaches**: `Map.empty (module String)` and `Map.of_alist_exn`, what `(module String)` is for, the type `int Map.M(String).t`, `Map.find` returning an option, `Map.set`, `Map.update`, `Map.change`, `Map.remove`, `Map.mem`, `Map.map`, `Map.filter`, `Map.fold`, `Map.to_alist` in key order, `Map.merge_skewed`, and maps being immutable.
- **Concept Exercise**: *Top Scorers* (`top-scorers`, existing story, from `elm/top-scorers`): count the goals each player scores, and combine games.
- **Note**: Tests compare maps through `Map.to_alist`.

### `sets` ✅

- **Prerequisites**: `maps`
- **Teaches**: `Set.empty` and `Set.of_list`, `Set.add`, `Set.remove`, `Set.mem`, `Set.length`, `Set.union`, `Set.inter`, `Set.diff`, `Set.is_subset`, `Set.filter`, `Set.partition_tf`, `Set.union_list`, and `Set.to_list` in order.
- **Concept Exercise**: *Gotta Snatch 'Em All* (`gotta-snatch-em-all`, existing story, from `elm/gotta-snatch-em-all`): collect and trade Blorkemon cards.
- **Note**: Elm's version has eight tasks, more than one exercise needs.

### `hash-tables` ✅

- **Prerequisites**: `maps`, `references`, `comparison`
- **Teaches**: `Hashtbl.create (module String)`, `Hashtbl.set`, `Hashtbl.find`, `Hashtbl.mem`, `Hashtbl.remove`, `Hashtbl.update`, `Hashtbl.find_or_add`, `Hashtbl.length`, no guaranteed order, and choosing between a map and a hash table.
- **Concept Exercise**: *Gross Store* (`gross-store`, existing story, from `go/gross-store`, as on the D and Free Pascal tracks): track units and a customer's bill.

### `sequences` ✅

- **Prerequisites**: `higher-order-functions`, `tuples`
- **Teaches**: The type `'a Sequence.t`, lazy evaluation, infinite sequences, `Sequence.unfold`, `Sequence.map` and `Sequence.filter`, `Sequence.take` and `Sequence.take_while`, `Sequence.nth`, and `Sequence.to_list`, which never ends on an infinite sequence.
  `about.md` also covers `lazy` and `Lazy.force`, `Sequence.memoize`, and the standard library's `Seq`.
- **Concept Exercise**: *Lucas Numbers* (`lucas-numbers`, existing story, from `elixir/lucas-numbers`): generate a sequence like the Fibonacci numbers, as far as it is needed.
- **Note**: The Elixir exercise is a single function, and its first task raises an error, which needs `exceptions`; so drop that task, and add ones that build and query an infinite sequence.

### `randomness` ✅

- **Prerequisites**: `lists`, `string-formatting`
- **Teaches**: `Random.int`, `Random.int_incl`, `Random.float` and `Random.float_range`, `Random.bool`, `List.random_element_exn`, functions that take `()`, and seeding with `Random.init` and `Random.self_init`.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random planets, registry numbers and stardates.
- **Note**: The tests are statistical, checking ranges and variety, not particular values.

### `type-parameters` ✅

- **Prerequisites**: `records`, `variants`, `higher-order-functions`
- **Teaches**: Type variables such as `'a`, polymorphic functions and their inferred types, defining types with one or more parameters, and `option`, `list` and `Result.t` as examples.
  `about.md` also covers weak type variables such as `'_weak1`, and type annotations with `type a.`.
- **Concept Exercise**: *Treasure Chest* (`treasure-chest`, existing story, from `elm/treasure-chest`): keep any kind of treasure in a chest with a password.
- **Note**: Two of Elm's three tasks define types, which the stub declares, so take more tasks from `lean/sealed-chests`, such as changing what is inside a chest.

### `modules` ✅

- **Prerequisites**: `records`
- **Teaches**: `module ... = struct ... end`, `M.name`, `open`, local opens such as `M.(...)`, module aliases, `include`, one type named `t` for each module, a file being a module, and `.mli` files and `module M : sig ... end`.
- **Concept Exercise**: *Red vs. Blue: Darwin Style* (`red-vs-blue-darwin-style`, existing story, from `csharp/red-vs-blue-darwin-style` and the Cairo version): keep two teams' remote-controlled car code apart, and combine them.
- **Note**: The source tasks are refactorings, which tests cannot check, so most tasks are new: functions in a `Red` and a `Blue` module, with the same names, and code that uses both.
  The stub declares both modules.

### `abstract-types` ✅

- **Prerequisites**: `modules`, `type-parameters`
- **Teaches**: Hiding a representation with `type t` in a signature, keeping an invariant by offering only checked ways to make a value, functions as the only access to it, and changing the representation without breaking users.
  `about.md` also covers `private` types and phantom types.
- **Concept Exercise**: *Secure Treasure Chest* (`secure-treasure-chest`, existing story, from `elm/secure-treasure-chest`): make a treasure chest that opens only with its password.
- **Note**: The `.mli` declares the types without their definitions, and the stub defines them with a placeholder, such as `type 'a t = unit`, which the student replaces with a representation of their own.
  A stub like this was tried on 2026-12-21: it compiles, and only the unwritten functions' tests fail.

### `module-types` ✅

- **Prerequisites**: `abstract-types`
- **Teaches**: `module type S = sig ... end`, several modules that satisfy one signature, `include` in a signature, sharing constraints with `with type t = ...`, and passing a module to a function with `(module S)`.
  `about.md` also covers `:=` in signatures, and lists of first-class modules.
- **Concept Exercise**: *Airport Robot* (`airport-robot`, existing story, from `go/airport-robot`): greet travellers in different languages through one module type.
- **Note**: The stub declares the module type and the language modules, since the tests use them.

### `functors` ✅

- **Prerequisites**: `module-types`, `folds`
- **Teaches**: Modules that take modules as parameters, applying a functor, a functor's signature and its sharing constraints, and why a functor suits code that works for any module of one type.
  `about.md` also covers what `(module String)` in `maps` has to do with them, `Comparable.Make`, `Comparator.Make`, and functors compared with first-class modules and type classes.
- **Concept Exercise**: *Relic Keeper* (`relic-keeper`, existing story, from `lean/relic-keeper`): account for the sparks that each kind of relic draws, with one functor for them all.
- **Note**: Lean's type class becomes a module type, and its generic functions become the body of a functor.
  A stub with a functor was tried on 2026-12-21, and works with the `test` wrapper.
  `maps` is not up the chain, so the introduction must not rely on it.

### `polymorphic-variants` ✅

- **Prerequisites**: `recursive-variants`, `type-parameters`
- **Teaches**: Constructors with a backtick, which need no type definition, open and closed types such as `` [> `A ] `` and `` [< `A | `B ] ``, combining types, and why ordinary variants are usually better.
- **Concept Exercise**: None: docs only

### `gadts` ✅

- **Prerequisites**: `recursive-variants`, `type-parameters`
- **Teaches**: Variant types whose constructors choose the type parameter, a typed expression evaluator, `type a.` annotations, and when a GADT is worth its cost.
- **Concept Exercise**: None: docs only

### `objects` ✅

- **Prerequisites**: `mutable-fields`, `module-types`
- **Teaches**: `object ... end`, method calls with `#`, classes, `inherit`, structural object types, and why most OCaml code uses records and modules instead.
- **Concept Exercise**: None: docs only

### `effects` ✅

- **Prerequisites**: `exceptions`, `references`
- **Teaches**: Declaring an effect, `Effect.perform`, handling it with `effect` in a `match`, continuations and `continue`, and effects compared with exceptions.
- **Concept Exercise**: None: docs only
- **Note**: `Base` has no module for effects, so the docs use the standard library's `Stdlib.Effect`.
