# Introduction

## Sequences

A *sequence* gives its elements one after the other, like a [list][concept-lists].
But they are calculated only when somebody asks for them, which is called *lazy evaluation*.
So a sequence can be infinite, as long as you use only a part of it.

### Making a sequence

`Sequence.unfold` builds a sequence from a *state*:

```ocaml
let powers_of_two = Sequence.unfold ~init:1 ~f:(fun n -> Some (n, 2 * n))
```

- `~init` is the first state.
- `~f` takes the state, and returns `Some (element, next_state)`, or `None` at the end of the sequence.

This function never returns `None`, so the sequence never ends.
The type of `powers_of_two` is `int Sequence.t`.

This one has an end:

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

### Using a part

`Sequence.take` has the first few elements, and `Sequence.to_list` turns them into a list:

```ocaml
Sequence.to_list (Sequence.take powers_of_two 6) (* => [1; 2; 4; 8; 16; 32] *)
Sequence.to_list (Sequence.take triangular_numbers 5) (* => [1; 3; 6; 10; 15] *)
```

`Sequence.take_while` has the elements before the first one for which a function returns `false`:

```ocaml
Sequence.to_list (Sequence.take_while powers_of_two ~f:(fun n -> n < 50))
(* => [1; 2; 4; 8; 16; 32] *)
```

`Sequence.nth_exn` returns the element at a position, counted from 0:

```ocaml
Sequence.nth_exn powers_of_two 10 (* => 1024 *)
```

The ending `_exn` means that the function can raise an exception: here, if the sequence is too short, which cannot happen with an endless one.

### Transforming a sequence

`Sequence.map` and `Sequence.filter` work like those for lists.
They return a new sequence, and do their work later, one element at a time:

```ocaml
let multiples_of_three =
  Sequence.filter triangular_numbers ~f:(fun n -> n % 3 = 0)
```

```ocaml
Sequence.to_list (Sequence.take multiples_of_three 4) (* => [3; 6; 15; 21] *)
```

### Beware of infinity

`Sequence.to_list` and `Sequence.length` need every element, so on an infinite sequence they never end.
Take a part first.

`Sequence.filter` can go on forever too.
After it has found every small number in `powers_of_two`, it goes on looking for another one, so use `Sequence.take_while` for this.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
