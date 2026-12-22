# Instructions

You are a fan of videos about numbers, and have just seen one about the *Lucas numbers*.
The first two are 2 and 1.
After that, each number is the sum of the two before it:

```text
2, 1, 3, 4, 7, 11, 18, 29, 47, 76, ...
```

They go on forever.
You want to generate as many of them as you need, but only when you need them, so you decide to use a sequence.

## 1. Make a sequence

There are other sequences with the same rule.
The *Fibonacci numbers*, for example, start with 0 and 1.

Define the function `make_sequence`, of type `int -> int -> int Sequence.t`.
It takes the first two numbers, and returns the infinite sequence that starts with them, and in which every other number is the sum of the two before it.

```ocaml
Sequence.to_list (Sequence.take (make_sequence 2 1) 6) (* => [2; 1; 3; 4; 7; 11] *)
Sequence.to_list (Sequence.take (make_sequence 0 1) 6) (* => [0; 1; 1; 2; 3; 5] *)
```

## 2. Get the first numbers

Define the function `first_lucas_numbers`, of type `int -> int list`.
It takes a count, and returns this many Lucas numbers, from the start.

```ocaml
first_lucas_numbers 4 (* => [2; 1; 3; 4] *)
```

## 3. Get a single number

Define the function `lucas_number`, of type `int -> int`.
It takes a position, counted from 0, and returns the Lucas number there.
The position is never negative.

```ocaml
lucas_number 0 (* => 2 *)
lucas_number 5 (* => 11 *)
```

## 4. Get all the small numbers

Define the function `lucas_numbers_below`, of type `int -> int list`.
It takes a limit, and returns all the Lucas numbers that are less than this limit.
The limit is always at least 3.

```ocaml
lucas_numbers_below 20 (* => [2; 1; 3; 4; 7; 11; 18] *)
```

## 5. Get the even numbers

Define the function `even_lucas_numbers`, of type `int -> int list`.
It takes a count, and returns this many *even* Lucas numbers, from the start.

```ocaml
even_lucas_numbers 3 (* => [2; 4; 18] *)
```
