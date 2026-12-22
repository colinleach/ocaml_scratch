# About

Sometimes there is no answer: text that is not a number, a search that finds nothing, a customer who gave no phone number.
OCaml represents this with an *option*, a value that is one of these:

- `Some x`, which holds a value `x`;
- `None`, which holds nothing.

```ocaml
let phone = Some "555-1234"
let fax = None
```

## The type

The type of an option says what it can hold.
It is written after the type of the content: `string option` or `int option`.

```ocaml
Int.of_string_opt "42" (* => Some 42 *)
Int.of_string_opt "forty-two" (* => None *)
```

`Int.of_string_opt` has the type `string -> int option`.
The function's type tells every caller that there may be no result.

In the documentation, you will often see `'a option`.
`'a`, a letter after an apostrophe, stands for any type, so this means "an option of anything".

An `int option` is not an `int`, and cannot be used as one:

```text
1 | Some 3 + 1
    ^^^^^^
Error: This expression should not be a constructor, the expected type is int
```

This is the point of options.
In languages such as Java, JavaScript and Python, almost any variable may hold `null`, `undefined` or `None`, and forgetting to check for it is a common cause of crashes.
OCaml has no such value.
An `int` is always a number, and where something may be missing, the compiler makes you deal with it.

## Getting the value out

The basic tool is a `match`, with a pattern for each case:

```ocaml
let describe_phone phone =
  match phone with
  | Some number -> "Call " ^ number
  | None -> "No phone"
```

```ocaml
describe_phone (Some "555-1234") (* => "Call 555-1234" *)
describe_phone None (* => "No phone" *)
```

`Some number` matches any option that holds a value, and names the value.
Other patterns can go inside `Some`, as in `Some 0` or `Some (1 | 2)`.

`Some "555-1234"` needs parentheses when it is an argument, like any other argument that is more than a name or a literal.

If a case is missing, the compiler warns about it, and shows an example:

```text
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: None
```

### Two options

When there are two options to look at, a `match` can go inside another, in parentheses:

```ocaml
let add_options a b =
  match a with
  | None -> None
  | Some x ->
    (match b with
     | None -> None
     | Some y -> Some (x + y))
```

```ocaml
add_options (Some 2) (Some 3) (* => Some 5 *)
add_options (Some 2) None (* => None *)
```

The [Tuples concept][concept-tuples] shows a shorter way, which matches both at once.

## Functions for options

The module [`Option`][ref-base-option] has functions for the most common kinds of `match`.

`Option.value` gives the content, or a default for `None`:

```ocaml
Option.value (Some 3) ~default:0 (* => 3 *)
Option.value None ~default:0 (* => 0 *)
```

`Option.map` applies a function to the content, if there is any, and puts the result in a new option.
The function is the labelled argument `~f`, given by its name alone:

```ocaml
let double n = 2 * n
```

```ocaml
Option.map (Some 4) ~f:double (* => Some 8 *)
Option.map None ~f:double (* => None *)
```

`Option.bind` is for a function that returns an option itself.
`Option.map` would give an option inside an option:

```ocaml
Option.bind (Some "42") ~f:Int.of_string_opt (* => Some 42 *)
Option.map (Some "42") ~f:Int.of_string_opt (* => Some (Some 42) *)
```

The [Binding Operators concept][concept-binding-operators] uses `Option.bind` to join many such steps.

A few more:

| Call                                                | Result         |
| --------------------------------------------------- | -------------- |
| `Option.is_some (Some 3)`                           | `true`         |
| `Option.is_none (Some 3)`                           | `false`        |
| `Option.value_map (Some 4) ~default:0 ~f:double`    | `8`            |
| `Option.first_some None (Some 2)`                   | `Some 2`       |
| `Option.some_if (3 > 5) "big"`                      | `None`         |
| `Option.equal Int.equal (Some 3) None`              | `false`        |

`Option.value_map` does the work of `Option.map` followed by `Option.value`.
`Option.equal` needs to know how to compare the contents, so it takes a function for that first.

## Functions that raise an exception

`Option.value_exn` gives the content, and raises an [exception][concept-exceptions] for `None`:

```ocaml
Option.value_exn (Some 3) (* => 3 *)
```

In `Base`, a name that ends in `_exn` is a warning that the function can fail in this way.
Many functions come in pairs, one that returns an option and one that raises, such as `String.chop_prefix` and `String.chop_prefix_exn`.
(`Int.of_string` is older than this rule, and raises an exception too.)

Use an `_exn` function only when you know that the value is there.
Otherwise, the compiler's protection is lost.

## Functions that return options

With `Base`, a function that may have no answer usually returns an option:

```ocaml
Float.of_string_opt "2.5" (* => Some 2.5 *)
String.index "hello" 'l' (* => Some 2 *)
String.chop_prefix "Mr Smith" ~prefix:"Mr " (* => Some "Smith" *)
String.chop_prefix "Dr Jones" ~prefix:"Mr " (* => None *)
```

`'l'`, in single quotes, is a single character.

`None` says only that there is no result, not why.
When the reason matters, use a result, from the [Results concept][concept-results].

[concept-binding-operators]: https://exercism.org/tracks/ocaml/concepts/binding-operators
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-option]: https://ocaml.org/p/base/latest/doc/base/Base/Option/index.html
