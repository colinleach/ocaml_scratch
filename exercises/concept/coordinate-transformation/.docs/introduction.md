# Introduction

## Currying

In OCaml, every function takes exactly *one* argument.

```ocaml
let add x y = x + y
```

`add` has the type `int -> int -> int`, which means `int -> (int -> int)`.
It takes an integer, and returns a function, which takes the second integer.
`add 3 4` first calls `add` with 3, and then calls the result with 4.

These two definitions are the same:

```ocaml
let add x y = x + y
let add x = fun y -> x + y
```

Writing functions in this way is called *currying*.

### Partial application

Calling a function with fewer arguments than it has parameters gives a function that waits for the rest:

```ocaml
let add_three = add 3
```

```ocaml
add_three 4 (* => 7 *)
List.map [1; 2; 3] ~f:(add 3) (* => [4; 5; 6] *)
```

This is called *partial application*, and it often replaces an anonymous function.

It works for labelled arguments too, in any order:

```ocaml
let shout_all = List.map ~f:String.uppercase
```

```ocaml
shout_all ["hello"; "bye"] (* => ["HELLO"; "BYE"] *)
```

### Operators as functions

An operator in parentheses is an ordinary function:

```ocaml
( + ) 3 4 (* => 7 *)
List.map [1; 2; 3] ~f:(( * ) 10) (* => [10; 20; 30] *)
```

The spaces in `( * )` are necessary, since `(*` starts a comment.

### Functions that return functions

Because of currying, there are two ways to write a function that makes another function:

```ocaml
let make_greeting greeting = fun name -> greeting ^ ", " ^ name ^ "!"
let make_greeting greeting name = greeting ^ ", " ^ name ^ "!"
```

Both can be used like this:

```ocaml
let welcome = make_greeting "Welcome"
```

```ocaml
welcome "Ada" (* => "Welcome, Ada!" *)
```

The arguments can be functions themselves:

```ocaml
let unless_empty f text = if String.is_empty text then text else f text

let careful_welcome = unless_empty welcome
```

```ocaml
careful_welcome "Bo" (* => "Welcome, Bo!" *)
careful_welcome "" (* => "" *)
```

### Tuples are different

A function whose parameter is a [tuple][concept-tuples] has only one parameter:

```ocaml
let add_pair (x, y) = x + y
```

Its type is `int * int -> int`.
It needs both numbers at once, so it cannot be partially applied to one of them.

[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
