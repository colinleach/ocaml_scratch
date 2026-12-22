# Instructions

Your design company draws its web pages with transformations that move and resize shapes.
You have decided to write these transformations in OCaml, as functions that can be used again and again.

A point is a tuple of two integers: its distance from the left, `x`, and its distance from the bottom, `y`.
A *transformation* is a function that takes a point and returns another one, so its type is `int * int -> int * int`.

Each of your functions gives back a function that is ready to use.

## 1. Move a point

Define the function `translate`, of type `int -> int -> int * int -> int * int`.
It takes two distances, and returns a transformation that adds the first to `x` and the second to `y`:

```ocaml
let move_right = translate 2 0
```

```ocaml
move_right (4, 8) (* => (6, 8) *)
```

## 2. Scale a point

Define the function `scale`, of type `int -> int -> int * int -> int * int`.
It takes two factors, and returns a transformation that multiplies `x` by the first and `y` by the second:

```ocaml
let double = scale 2 2
```

```ocaml
double (6, -3) (* => (12, -6) *)
```

## 3. Transform a shape

A shape is a list of points.

Define the function `transform_shape`, of type `(int * int -> int * int) -> (int * int) list -> (int * int) list`.
It takes a transformation, and returns a function that takes a shape and transforms each of its points:

```ocaml
let double_shape = transform_shape double
```

```ocaml
double_shape [(0, 0); (4, 0); (0, 3)] (* => [(0, 0); (8, 0); (0, 6)] *)
```

## 4. Combine two transformations

Define the function `combine`, of type `(int * int -> int * int) -> (int * int -> int * int) -> int * int -> int * int`.
It takes two transformations, and returns a transformation that applies the first to a point, and then the second to the result:

```ocaml
let move_then_double = combine move_right double
```

```ocaml
move_then_double (0, 1) (* => (4, 2) *)
```

Moving `(0, 1)` to the right gives `(2, 1)`, and doubling that gives `(4, 2)`.

## 5. Stay on the canvas

The canvas runs from 0 to its width along `x`, and from 0 to its height along `y`.
The edges belong to it.
A transformation should never move a point off the canvas.

Define the function `keep_on_canvas`, of type `int -> int -> (int * int -> int * int) -> int * int -> int * int`.
It takes the width of the canvas, its height, and a transformation, in this order.
It returns a new transformation, which applies the old one to a point.
If the result is on the canvas, it returns the result, and otherwise the point it was given.

```ocaml
let careful_move_right = keep_on_canvas 10 10 move_right
```

```ocaml
careful_move_right (3, 4) (* => (5, 4) *)
careful_move_right (9, 4) (* => (9, 4) *)
```

The second point stays where it is, because `(11, 4)` is off the canvas.
