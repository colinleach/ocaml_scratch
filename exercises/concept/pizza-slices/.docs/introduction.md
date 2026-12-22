# Introduction

## Options

Sometimes there is no answer, such as when a piece of text is not a number.
OCaml represents this with an *option*, which is one of these:

- `Some x`, which holds a value `x`;
- `None`, which holds nothing.

```ocaml
Int.of_string_opt "42" (* => Some 42 *)
Int.of_string_opt "forty-two" (* => None *)
Float.of_string_opt "2.5" (* => Some 2.5 *)
```

The type of an option is written after the type of its content, so `Int.of_string_opt` has the type `string -> int option`.

An `int option` is not an `int`, so you cannot do arithmetic with it until you have dealt with `None`.
OCaml has no `null`: a plain `int` is always there.

### Matching

`match` has a pattern for each case:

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
It can have a guard too, as in `| Some number when number > 0 -> ...`.
As an argument, `Some "555-1234"` needs parentheses.

A function returns an option by giving `Some` or `None` as its result.
This one looks at two options, with one `match` inside another:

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

The inner `match` needs the parentheses around it.
Without them, any cases that follow would belong to it, rather than to the outer one.

### Functions for options

`Option.value` gives the content, or a default for `None`:

```ocaml
Option.value (Some 3) ~default:0 (* => 3 *)
Option.value None ~default:0 (* => 0 *)
```

`Option.map` applies a function to the content, if there is any, and puts the result in a new option.
The function is given by its name alone, after the label `~f`:

```ocaml
let double n = 2 * n
```

```ocaml
Option.map (Some 4) ~f:double (* => Some 8 *)
Option.map None ~f:double (* => None *)
```
