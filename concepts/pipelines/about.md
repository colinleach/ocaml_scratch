# About

When several functions are applied one after the other, the usual way to write it puts the first step in the middle:

```ocaml
String.uppercase (String.strip (String.drop_suffix "  hello!" 1)) (* => "HELLO" *)
```

To see what happens, you have to read from the inside out.

The operator `|>` turns this around.
`x |> f` means the same as `f x`, so the steps can be written in the order in which they happen:

```ocaml
"  hello!"
|> (fun text -> String.drop_suffix text 1)
|> String.strip
|> String.uppercase
(* => "HELLO" *)
```

`|>` is called the *pipe*, and a chain like this one a *pipeline*: the value flows from each step to the next.

## The steps

Each step has to be a function that takes one argument, the result of the step before.

When a function needs more arguments, [partial application][concept-currying] fills in the others.
`Base` makes this easy, since most of its functions have labels for everything but the value they work on:

```ocaml
[3; 8; 5; 12]
|> List.filter ~f:(fun n -> n > 4)
|> List.map ~f:(( * ) 10)
|> List.rev
(* => [120; 50; 80] *)
```

`List.filter ~f:...` waits for its list, and gets it from the pipe.

The value goes in as the *next* argument after those already given.
With two arguments that have no label, that may be the wrong one:

- `text |> String.append "abc"` means `String.append "abc" text`, so it puts `"abc"` *in front of* `text`.
- `list |> List.take 2` is a type error, since `List.take` wants the [list][concept-lists] first.

An anonymous function solves this, as in `|> (fun list -> List.take list 2)`.
The parentheses around it are necessary if more steps follow, since the function would otherwise include them.

A step can also be an operator, such as `( + ) 1` or `( ^ ) "Hello, "`, or a constructor in a small function, such as `(fun x -> Some x)`.

## Types

The type can change at each step.
Here it goes from a string to a list of strings, then to a list of integers, and then to one integer:

```ocaml
"3,8,5"
|> String.split ~on:','
|> List.map ~f:Int.of_string
|> List.length
(* => 3 *)
```

If one step does not fit the next, the compiler marks everything before the step that does not fit:

```text
1 | "3,8" |> String.strip |> List.length
    ^^^^^^^^^^^^^^^^^^^^^
Error: This expression has type string but an expression was expected of type
         'a list
```

`|>` has the type `'a -> ('a -> 'b) -> 'b`.
It is an ordinary operator, which you could define yourself: `let ( |> ) x f = f x`.

## `@@`

The operator `@@` goes the other way: `f @@ x` means the same as `f x`.
It comes after function calls and arithmetic, so it often saves a pair of parentheses:

```ocaml
String.length @@ "abc" ^ "de" (* => 5 *)
```

This is the same as `String.length ("abc" ^ "de")`.

It comes before `=`, `&&` and `||`, so those still need the parentheses, as in `not @@ (a = b)`.

## Layout

A short pipeline can stay on one line.
A longer one has a line for each step, starting with `|>`:

```ocaml
let count_long_words text =
  text
  |> String.split ~on:' '
  |> List.filter ~f:(fun word -> String.length word > 4)
  |> List.length
```

```ocaml
count_long_words "the quick brown fox jumps" (* => 3 *)
```

## When to use it

A pipeline is good when one value goes through several steps, and each step has one input.

For a single step, `f x` is clearer than `x |> f`.
When a result is needed in more than one place, or the steps are hard to follow, use `let ... in` to give the results names.

When any step can fail, and returns an [option][concept-options] or a result, see the [Binding Operators concept][concept-binding-operators].

[concept-binding-operators]: https://exercism.org/tracks/ocaml/concepts/binding-operators
[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
