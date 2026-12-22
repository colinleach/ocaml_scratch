# Hints

## General

- The functions for sequences are in the module [`Sequence`][ref-base-sequence].
- The [Sequences concept][concept-sequences] shows how to make a sequence, and how to use a part of it.
- If the tests never end, you are probably asking for all the elements of an infinite sequence.
- Tasks 2 to 5 all need the same sequence, so give it a name.

## 1. Make a sequence

- Use [`Sequence.unfold`][ref-base-sequence-unfold].
- To know the next number, you need the last two, so the state can be a tuple.
- In each step, the element is the older of the two numbers.
  What are the two numbers for the next step?

## 2. Get the first numbers

- First [take a part][ref-base-sequence-take] of the sequence, and then turn it into a list.

## 3. Get a single number

- There is a [function][ref-base-sequence-nth-exn] that returns the element at a position.

## 4. Get all the small numbers

- After the first number that is too large, all the others are too large as well.
- A filter would go on looking forever, so use the function that [stops][ref-base-sequence-take-while].

## 5. Get the even numbers

- The order of the steps matters: you need the first few of the even numbers, not the even ones of the first few numbers.
- A sequence can be [filtered][ref-base-sequence-filter] even if it is infinite.

[concept-sequences]: https://exercism.org/tracks/ocaml/concepts/sequences
[ref-base-sequence]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html
[ref-base-sequence-filter]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html#val-filter
[ref-base-sequence-nth-exn]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html#val-nth_exn
[ref-base-sequence-take]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html#val-take
[ref-base-sequence-take-while]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html#val-take_while
[ref-base-sequence-unfold]: https://ocaml.org/p/base/latest/doc/base/Base/Sequence/index.html#val-unfold
