# Introduction

## Pattern Matching

`match` compares a value with a list of patterns, and chooses the first one that fits:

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

Each case has a pattern, an arrow `->`, and a result.
`match` is an expression, like `if`, so it has a value, and every case must have a result of the same type.
The cases are tried from the top, and only the first one that fits is used.

`_` matches anything, so as the last case it catches all that is left.

### Several values in one case

`|` between patterns matches when either of them does.
Patterns can also be strings, with no need for `String.equal`:

```ocaml
let legs animal =
  match animal with
  | "cat" | "dog" -> 4
  | "bird" -> 2
  | _ -> 0
```

`as` gives a name to whatever such a pattern matched, as in `| ("cat" | "dog") as pet -> "a " ^ pet`.

### Names and guards

A name in a pattern matches anything, and stands for the value in the rest of the case.
`when` adds a condition, called a *guard*:

```ocaml
let count_label n =
  match n with
  | 0 -> "no visitors"
  | few when few < 10 -> "a few visitors"
  | many -> Int.to_string many ^ " visitors"
```

```ocaml
count_label 5 (* => "a few visitors" *)
count_label 12 (* => "12 visitors" *)
```

If the guard is `false`, the next case is tried.

A name in a pattern is always a new name.
It does not compare the value with something else that has the same name; use a guard for that.

### Every case must be covered

If no pattern fits, the program fails with an exception, `Match_failure`.
The compiler warns you when it finds a value with no case:

```text
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
```

The tests still run after a warning, but treat this one as an error.
The compiler does not work out what guards mean, so end with a case that has none.

### `function`

A function that only matches its last parameter can be written with `function`, which leaves out the parameter's name and the `match`:

```ocaml
let is_weekend = function
  | "Saturday" | "Sunday" -> true
  | _ -> false
```

```ocaml
is_weekend "Sunday" (* => true *)
```
