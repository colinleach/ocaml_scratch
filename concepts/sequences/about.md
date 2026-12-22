# About

A *sequence* gives its elements one after the other, like a [list][concept-lists].
But they are calculated only when somebody asks for them, which is called *lazy evaluation*.
So a sequence can be infinite, as long as you use only a part of it.

## Making a sequence

`Sequence.unfold` builds a sequence from a *state*:

```ocaml
let powers_of_two = Sequence.unfold ~init:1 ~f:(fun n -> Some (n, 2 * n))
```

```ocaml
Sequence.to_list (Sequence.take powers_of_two 6) (* => [1; 2; 4; 8; 16; 32] *)
```

- `~init` is the first state.
- `~f` takes the state, and returns `Some (element, next_state)`, or `None` at the end of the sequence.

The function above never returns `None`, so the sequence never ends.
This one does:

```ocaml
let countdown n =
  Sequence.unfold ~init:n ~f:(fun i -> if i = 0 then None else Some (i, i - 1))
```

```ocaml
Sequence.to_list (countdown 4) (* => [4; 3; 2; 1] *)
```

The state does not have to be the element.
When the next element depends on more than the last one, the state can be a [tuple][concept-tuples]:

```ocaml
let triangular_numbers =
  Sequence.unfold ~init:(0, 1) ~f:(fun (total, i) ->
    let next = total + i in
    Some (next, (next, i + 1)))
```

```ocaml
Sequence.to_list (Sequence.take triangular_numbers 5) (* => [1; 3; 6; 10; 15] *)
```

There are other ways to make a sequence:

```ocaml
Sequence.to_list (Sequence.range 1 5) (* => [1; 2; 3; 4] *)
Sequence.to_list (Sequence.of_list ["a"; "b"]) (* => ["a"; "b"] *)
Sequence.to_list (Sequence.take (Sequence.repeat "x") 3) (* => ["x"; "x"; "x"] *)
```

## Transforming a sequence

Functions such as `Sequence.map` and `Sequence.filter` have the same names and labels as those for lists.
They return a new sequence at once, and do their work later, one element at a time.
So they work for infinite sequences too:

```ocaml
let multiples_of_three =
  Sequence.filter triangular_numbers ~f:(fun n -> n % 3 = 0)
```

```ocaml
Sequence.to_list (Sequence.take multiples_of_three 4) (* => [3; 6; 15; 21] *)
```

These take a part of a sequence:

- `Sequence.take s n` has the first `n` elements.
- `Sequence.drop s n` has all the elements after those.
- `Sequence.take_while s ~f` has the elements before the first one for which `f` returns `false`.
- `Sequence.drop_while s ~f` has the rest.

```ocaml
Sequence.to_list (Sequence.take_while powers_of_two ~f:(fun n -> n < 50))
(* => [1; 2; 4; 8; 16; 32] *)
```

`Sequence.zip` puts two sequences together, and stops at the end of the shorter one:

```ocaml
Sequence.to_list (Sequence.zip powers_of_two (countdown 3)) (* => [(1, 3); (2, 2); (4, 1)] *)
```

## Getting elements

```ocaml
Sequence.hd powers_of_two (* => Some 1 *)
Sequence.nth powers_of_two 10 (* => Some 1024 *)
Sequence.nth_exn powers_of_two 10 (* => 1024 *)
Sequence.find powers_of_two ~f:(fun n -> n > 1000) (* => Some 1024 *)
```

Positions are counted from 0.
`Sequence.nth` returns an [option][concept-options], because the sequence may be too short, and `Sequence.nth_exn` raises an [exception][concept-exceptions] in that case.

## Beware of infinity

Some functions need every element: `Sequence.to_list`, `Sequence.length`, `Sequence.fold`, `Sequence.iter` and others.
On an infinite sequence, they never end.

`Sequence.filter` followed by `Sequence.to_list` does not end either, even if only three elements fit.
The function cannot know that there are no more.
Use `Sequence.take_while` or `Sequence.take` to stop.

## Calculated again each time

A sequence does not remember its elements.
If you use it twice, everything is calculated twice.
`Sequence.memoize` returns a sequence that keeps what has been calculated:

```ocaml
let remembered = Sequence.memoize powers_of_two
```

This is useful when an element is slow to calculate, but it needs memory.

## A single lazy value

`lazy` puts off the calculation of one value, and `Lazy.force` asks for it:

```ocaml
let answer = lazy (List.length (List.range 0 1000))
```

```ocaml
Lazy.force answer (* => 1000 *)
Lazy.force answer (* => 1000 *)
```

The calculation is done the first time only, and then the result is remembered.

## Sequence or list?

A list is simpler, and the better choice when you need all of its elements anyway.
A sequence is useful:

- when you do not know in advance how many elements you need;
- when it would be a waste to calculate all of them;
- when several steps follow each other on a long list, since no lists are made in between.

The standard library has its own version, [`Seq`][ref-stdlib-seq], which works in a similar way.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-stdlib-seq]: https://ocaml.org/manual/5.5/api/Seq.html
