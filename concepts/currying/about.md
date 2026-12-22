# About

Look at the type of a function with two parameters:

```ocaml
let add x y = x + y
```

Its type is `int -> int -> int`.
There is a reason for the two arrows: in OCaml, every function takes exactly *one* argument.
The type means `int -> (int -> int)`: `add` takes an integer, and returns a function, which takes the second integer.

These three definitions are the same:

```ocaml
let add x y = x + y
let add x = fun y -> x + y
let add = fun x -> fun y -> x + y
```

And `add 3 4` means `(add 3) 4`: call `add` with 3, and call the result with 4.

Writing functions in this way is called *currying*, after the logician [Haskell Curry][wiki-haskell-curry].

## Partial application

Since `add 3` is a function, you can give it a name:

```ocaml
let add_three = add 3
```

```ocaml
add_three 4 (* => 7 *)
add_three 10 (* => 13 *)
```

Calling a function with fewer arguments than it has parameters is called *partial application*.
The result is a function that waits for the rest.

It often replaces an anonymous function:

```ocaml
List.map [1; 2; 3] ~f:(add 3) (* => [4; 5; 6] *)
List.map [1; 2; 3] ~f:(fun n -> add 3 n) (* => [4; 5; 6] *)
```

Forgetting an argument is not an error in itself, for the same reason.
The compiler complains only when the function that comes back is used as something else, with a message such as this one:

```text
Error: This expression has type int -> int
       but an expression was expected of type int
Hint: This function application is partial, maybe some arguments are missing.
```

### The order of the parameters

Partial application fills in the parameters from the left.
So the parameter that changes least often should come first, and the value that a function works on should come last.

Labelled arguments can be filled in in any order.
This is one reason why `Base` uses them:

```ocaml
let shout_all = List.map ~f:String.uppercase
```

```ocaml
shout_all ["hello"; "bye"] (* => ["HELLO"; "BYE"] *)
```

`shout_all` waits for the [list][concept-lists], although the list is the first parameter of `List.map`.

## Operators as functions

An operator in parentheses is an ordinary function, whose arguments come after it:

```ocaml
( + ) 3 4 (* => 7 *)
List.map [1; 2; 3] ~f:(( * ) 10) (* => [10; 20; 30] *)
List.map ["Ada"; "Bo"] ~f:(( ^ ) "Hello, ") (* => ["Hello, Ada"; "Hello, Bo"] *)
```

The spaces in `( * )` are necessary, since `(*` starts a comment.

The argument fills in the *left* side of the operator.
This does not matter for `+`, but `( - ) 1` is the function that subtracts its argument *from* 1:

```ocaml
List.map [1; 2; 3] ~f:(( - ) 1) (* => [0; -1; -2] *)
```

When you need the other side, write `(fun n -> n - 1)`.

## Functions that return functions

There are two ways to write a function that makes another function.
This one shows it openly:

```ocaml
let make_greeting greeting = fun name -> greeting ^ ", " ^ name ^ "!"
```

And this one has two parameters, but because of currying it is the same function:

```ocaml
let make_greeting greeting name = greeting ^ ", " ^ name ^ "!"
```

```ocaml
let welcome = make_greeting "Welcome"
```

```ocaml
welcome "Ada" (* => "Welcome, Ada!" *)
```

The first way is useful to do some work only once, before the inner function is made.
Otherwise the second is shorter, and more common.

### Combining functions

A function can take functions and return a new one:

```ocaml
let apply_both f g x = g (f x)

let shout = apply_both String.uppercase (fun s -> s ^ "!")
```

```ocaml
shout "hello" (* => "HELLO!" *)
```

The module [`Fn`][ref-base-fn] has some functions of this kind.
`Fn.compose` is like `apply_both`, but calls its *second* argument first, as in mathematics:

```ocaml
let increment_then_double = Fn.compose (( * ) 2) (( + ) 1)
```

```ocaml
increment_then_double 5 (* => 12 *)
```

`Fn.flip` changes the order of two arguments, `Fn.non` turns a function that returns a `bool` into its opposite, and `Fn.id` returns its argument unchanged:

```ocaml
let halve = Fn.flip ( / ) 2
```

```ocaml
halve 10 (* => 5 *)
List.filter [1; 2; 3; 4] ~f:(Fn.non (fun n -> n > 2)) (* => [1; 2] *)
```

Use them in moderation, since a plain `fun` is often easier to read.

## Tuples are different

A function with a [tuple][concept-tuples] as its parameter has only one parameter, and cannot be partially applied:

```ocaml
let add_pair (x, y) = x + y
```

Its type is `int * int -> int`.
Use a tuple when the values belong together, such as the coordinates of a point, and separate parameters otherwise.

## Types with an underscore

Sometimes a partial application has a type such as `'_weak1 list -> '_weak1 list`.

```ocaml
let swap_twice = Fn.compose List.rev List.rev
```

`'_weak1` is not "any type", but "one type, not known yet".
The first use of `swap_twice` decides which, and after that it works only for lists of that type.
In an exercise, the type in the `.mli` file usually decides it.

This is known as the *value restriction*.
The solution is to write out the last parameter:

```ocaml
let swap_twice list = Fn.compose List.rev List.rev list
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-fn]: https://ocaml.org/p/base/latest/doc/base/Base/Fn/index.html
[wiki-haskell-curry]: https://en.wikipedia.org/wiki/Haskell_Curry
