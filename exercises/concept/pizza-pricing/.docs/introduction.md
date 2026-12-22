# Introduction

## Recursive Variants

A [variant][concept-variants] type can refer to itself, which makes it possible to describe values of any size:

```ocaml
type gift =
  | Book
  | Chocolates of int
  | Wrapped of gift
  | Boxed of gift
```

A gift is a book, or a number of chocolates, or another gift with paper around it, or another gift in a box:

```ocaml
let present = Wrapped (Boxed (Wrapped Book))
```

### Functions that follow the type

A function on such a type usually has the same shape as the type.
A constructor that does not refer to the type is a base case, and a constructor that holds another value of the type is a recursive case:

```ocaml
let rec weight gift =
  match gift with
  | Book -> 500
  | Chocolates count -> 10 * count
  | Wrapped inner -> 5 + weight inner
  | Boxed inner -> 100 + weight inner
```

```ocaml
weight present (* => 610 *)
```

Each call deals with one layer, and leaves the rest to the next call:

```text
weight (Wrapped (Boxed (Wrapped Book)))
= 5 + weight (Boxed (Wrapped Book))
= 5 + (100 + weight (Wrapped Book))
= 5 + (100 + (5 + weight Book))
= 5 + (100 + (5 + 500))
= 610
```

### Building a new value

A function can also build a new value, layer by layer:

```ocaml
let rec without_boxes gift =
  match gift with
  | Book -> Book
  | Chocolates count -> Chocolates count
  | Wrapped inner -> Wrapped (without_boxes inner)
  | Boxed inner -> without_boxes inner
```

```ocaml
without_boxes present (* => Wrapped (Wrapped Book) *)
```

Every layer has to be put back, except the ones to leave out.

### Trees

A constructor can refer to the type more than once.
The function then calls itself for each part:

```ocaml
type tree =
  | Leaf
  | Node of tree * int * tree

let rec sum tree =
  match tree with
  | Leaf -> 0
  | Node (left, value, right) -> sum left + value + sum right
```

```ocaml
sum (Node (Node (Leaf, 1, Leaf), 2, Leaf)) (* => 3 *)
```

[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
