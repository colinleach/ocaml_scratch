# Introduction

## Pipelines

When several functions are applied one after the other, the usual way to write it puts the first step in the middle:

```ocaml
String.uppercase (String.rev (String.strip "  hello ")) (* => "OLLEH" *)
```

The operator `|>`, called the *pipe*, turns this around.
`x |> f` means the same as `f x`, so the steps can be written in the order in which they happen:

```ocaml
"  hello " |> String.strip |> String.rev |> String.uppercase (* => "OLLEH" *)
```

Such a chain is called a *pipeline*.

### The steps

Each step has to be a function that takes one argument, the result of the step before.

When a function needs more arguments, partial application fills in the others.
This is easy with `Base`, where most arguments have labels, apart from the value that the function works on:

```ocaml
[3; 8; 5; 12]
|> List.filter ~f:(fun n -> n > 4)
|> List.map ~f:(( * ) 10)
|> List.rev
(* => [120; 50; 80] *)
```

`List.filter ~f:...` waits for its list, and gets it from the pipe.

`List.take list 2` returns the first two elements of a [list][concept-lists], and takes the list first.
If the value has to go somewhere else than at the end, as here, use an anonymous function, in parentheses:

```ocaml
[3; 8; 5; 12]
|> (fun list -> List.take list 2)
|> List.length
(* => 2 *)
```

An operator can be a step too.
The value goes on its right side:

```ocaml
"Ada" |> ( ^ ) "Hello, " (* => "Hello, Ada" *)
```

### Pipelines in functions

A longer pipeline has a line for each step:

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

`String.split` cuts a string into a list, at each character given by `~on`.
`String.concat` does the opposite, and puts `~sep` between the strings:

```ocaml
["red"; "green"] |> String.concat ~sep:" and " (* => "red and green" *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
