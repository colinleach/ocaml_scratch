# About

*Pattern matching* compares a value with a list of patterns, and chooses the first one that fits.
It is one of the main tools of OCaml, and works on far more than the numbers and strings on this page.

## `match`

```ocaml
let medal place =
  match place with
  | 1 -> "gold"
  | 2 -> "silver"
  | 3 -> "bronze"
  | _ -> "none"
```

```ocaml
medal 2 (* => "silver" *)
medal 7 (* => "none" *)
```

Each case has a *pattern*, an arrow `->`, and the result for that pattern.
The `|` before the first case is optional, but usual.

[`match`][ref-manual-match] is an expression, like `if`:

- it has a value, so there is no `return`;
- every case must have a result of the same type.

The cases are tried from the top.
Only the first one that fits is used.
Unlike a `switch` in C, Java or JavaScript, a case never falls through to the next.

Patterns can compare strings directly, without `String.equal`:

```ocaml
let legs animal =
  match animal with
  | "cat" | "dog" -> 4
  | "bird" -> 2
  | _ -> 0
```

## Kinds of pattern

### Constants

A literal, such as `1`, `"cat"` or `true`, matches a value that is equal to it.

### The wildcard

`_` matches anything.
As the last case, it catches all that is left, like `default` in a `switch`.

### Or-patterns

`|` between patterns matches when either of them does, as in `"cat" | "dog"` above.

### Names

A name matches anything, and is bound to the value for use in the result:

```ocaml
let count_label n =
  match n with
  | 0 -> "no visitors"
  | 1 -> "one visitor"
  | other -> Int.to_string other ^ " visitors"
```

```ocaml
count_label 12 (* => "12 visitors" *)
```

This leads to a common mistake.
A name in a pattern is always a *new* name, and never a comparison with an existing value:

```ocaml
let limit = 5

let at_limit n =
  match n with
  | limit -> true
  | _ -> false
```

```ocaml
at_limit 3 (* => true *)
```

This `limit` has nothing to do with the one above, and matches every number.
The compiler warns that the second case is never used.
To compare with an existing value, use a guard.

### Guards

`when` adds a condition to a pattern:

```ocaml
let temperature_label degrees =
  match degrees with
  | 0 -> "freezing point"
  | d when d < 0 -> "frost"
  | d when d > 30 -> "heat"
  | _ -> "normal"
```

```ocaml
temperature_label (-5) (* => "frost" *)
```

The case is used only if the pattern fits *and* the [guard][ref-manual-guards] is `true`.
Otherwise, the next case is tried.
A guard applies to all the alternatives of an or-pattern.

If a `match` has nothing but guards, an `if` with `else if` is usually clearer.

## Every case must be covered

If no pattern fits, the program raises an [exception][concept-exceptions], `Match_failure`.
The compiler checks for this, and warns when some value has no case:

```text
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: 2
```

On this track a warning does not stop the tests from running, so it is easy to miss.
Treat this one as an error: it is nearly always a mistake.

The compiler does not try to understand guards.
It warns about a `match` with the guards `n > 0` and `n <= 0`, and nothing else, even though they cover every number.
Leave out the last guard, or end with `_`.

There is a warning for the opposite mistake too, a case that can never be reached:

```text
Warning 11 [redundant-case]: this match case is unused.
```

This check is most useful with types of your own, from the [Variants concept][concept-variants].
When you add a new value to such a type, the compiler lists every `match` that needs a new case.
For that reason, avoid `_` where you can list the cases instead.

## `function`

A function that only matches its last parameter can be written with [`function`][ref-manual-function], which leaves out the parameter's name and the `match`:

```ocaml
let is_weekend = function
  | "Saturday" | "Sunday" -> true
  | _ -> false
```

```ocaml
is_weekend "Sunday" (* => true *)
```

Other parameters go before the `=`, as usual:

```ocaml
let fare zone = function
  | "child" -> zone
  | _ -> 2 * zone
```

```ocaml
fare 3 "adult" (* => 6 *)
```

## A `match` inside a `match`

A `match` has no closing word, so a case belongs to the nearest `match` before it, whatever the indentation says.
Put an inner `match` in parentheses:

```ocaml
let room_price season guests =
  match season with
  | "summer" ->
    (match guests with
     | 1 -> 80
     | _ -> 120)
  | _ -> 60
```

```ocaml
room_price "winter" 1 (* => 60 *)
```

Without the parentheses, the last `| _ -> 60` would belong to the inner `match`.
The words `begin` and `end` can be used in place of parentheses.

Matching on [two values at once][concept-tuples] often avoids the need for this.

## More patterns

Patterns can also take a value apart, and give names to the pieces.
Each kind of data in OCaml has its own: see the concepts about [options][concept-options], [tuples][concept-tuples], [lists][concept-lists] and [records][concept-records].
Ranges, such as `'a' .. 'z'`, work only on characters, from the [Chars concept][concept-chars].

[concept-chars]: https://exercism.org/tracks/ocaml/concepts/chars
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-manual-function]: https://ocaml.org/manual/5.5/expr.html#sss:expr-function-definition
[ref-manual-guards]: https://ocaml.org/manual/5.5/expr.html#sss:guards-in-pattern-matchings
[ref-manual-match]: https://ocaml.org/manual/5.5/expr.html#sss:expr-case
