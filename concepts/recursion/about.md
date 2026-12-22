# About

A *recursive* function is one that calls itself.
In OCaml, recursion is the basic way to repeat something, and it fits lists especially well.

## `let rec`

A recursive function is defined with `let rec`:

```ocaml
let rec factorial n =
  if n <= 1 then 1 else n * factorial (n - 1)
```

```ocaml
factorial 5 (* => 120 *)
```

Without `rec`, the name is not known inside its own definition:

```text
Error: Unbound value factorial
Hint: If this is a recursive definition,
you should add the rec keyword on line 1
```

If an older value has the same name, there is no error, and the function calls the older one, so look for a missing `rec` when a result is strange.

## Base cases and recursive cases

Every recursive function needs both of these:

- a *base case*, which gives a result without another call;
- a *recursive case*, which calls the function with a smaller problem, one step closer to a base case.

For `factorial`, the smaller problem is a smaller number.
This is how the result comes about:

```text
factorial 4
= 4 * factorial 3
= 4 * (3 * factorial 2)
= 4 * (3 * (2 * factorial 1))
= 4 * (3 * (2 * 1))
= 24
```

You do not have to follow all the calls in your head to write a function like this.
Assume that the call for the smaller problem gives the right result, and work out what is left to do.

## Recursion over a list

A [list][concept-lists] is either empty, or an element in front of a shorter list.
A function that goes through a list has the same shape: a case for `[]`, and a case for `first :: rest`, which calls the function with `rest`.

```ocaml
let rec product numbers =
  match numbers with
  | [] -> 1
  | first :: rest -> first * product rest
```

```ocaml
product [2; 3; 7] (* => 42 *)
```

The product of an empty list is 1, since multiplying by 1 changes nothing.
For a sum, the base case would be 0.

### Stopping early

Not every case needs a recursive call.
This function stops as soon as it knows the answer:

```ocaml
let rec has_negative numbers =
  match numbers with
  | [] -> false
  | first :: _ when first < 0 -> true
  | _ :: rest -> has_negative rest
```

```ocaml
has_negative [3; -1; 4] (* => true *)
has_negative [] (* => false *)
```

### Counting only some elements

When the elements need different treatment, use a case for each kind:

```ocaml
let rec count_empty strings =
  match strings with
  | [] -> 0
  | "" :: rest -> 1 + count_empty rest
  | _ :: rest -> count_empty rest
```

```ocaml
count_empty ["a"; ""; "b"; ""] (* => 2 *)
```

### Building a list

The result can be a list too.
The recursive call gives the rest of the result, and `::` puts the new element in front of it:

```ocaml
let rec double_all numbers =
  match numbers with
  | [] -> []
  | first :: rest -> (2 * first) :: double_all rest
```

```ocaml
double_all [1; 2; 3] (* => [2; 4; 6] *)
```

The order stays the same.
To leave an element out, return the result for `rest` with nothing in front.

### Other shapes

A function can take two elements at a time, with the pattern `first :: second :: rest`, or go through two lists together:

```ocaml
let rec add_pairs xs ys =
  match xs, ys with
  | x :: xs_rest, y :: ys_rest -> (x + y) :: add_pairs xs_rest ys_rest
  | _ -> []
```

```ocaml
add_pairs [1; 2; 3] [10; 20; 30] (* => [11; 22; 33] *)
```

`match xs, ys with` looks at two values at once, as the [Tuples concept][concept-tuples] describes.

## When there is no way to stop

If a base case is missing, or the calls never reach it, the function goes on calling itself:

```ocaml
let rec count_down n = if n = 0 then 0 else count_down (n - 2)
```

`count_down 5` calls itself with 3, 1, -1, -3 and so on, and never meets 0.

One of two things happens then:

- the program runs forever, which on Exercism ends with a message that the tests took too long;
- the program runs out of memory for unfinished calls, and raises the [exception][concept-exceptions] `Stack_overflow`.

`n <= 0` is a safer test than `n = 0`, if a negative number is possible.

Each unfinished call takes a little memory, on the *stack*.
OCaml 5 lets the stack grow large, and a recursion that is a million calls deep usually works.
The [Tail Recursion concept][concept-tail-recursion] shows how to write recursion that does not use the stack at all.

## Functions that call each other

Two functions can be recursive together, joined with `and`:

```ocaml
let rec is_even n = if n = 0 then true else is_odd (n - 1)
and is_odd n = if n = 0 then false else is_even (n - 1)
```

```ocaml
is_even 10 (* => true *)
```

## Do you need to write it yourself?

Many recursive functions over lists follow the same few plans: change every element, keep some of them, combine them all.
`Base` has functions for these, which the concepts about [higher-order functions][concept-higher-order-functions] and [folds][concept-folds] introduce.
They are shorter, and usually preferred.

Recursion of your own is still needed when the problem has another shape, and it is the way to understand how those functions work.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-higher-order-functions]: https://exercism.org/tracks/ocaml/concepts/higher-order-functions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-tail-recursion]: https://exercism.org/tracks/ocaml/concepts/tail-recursion
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
