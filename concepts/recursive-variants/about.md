# About

A [variant][concept-variants] type can refer to itself.
This makes it possible to describe values of any size, such as nested boxes, family trees, or the formulas in a spreadsheet.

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

There has to be a way to stop.
Here, `Book` and `Chocolates` do not refer to `gift`, so every gift starts from one of them.

Unlike a function, a type needs no `rec`: a type definition can always refer to itself.

## Functions that follow the type

A function on a recursive type usually has the same shape as the type:

- a constructor that does not refer to the type is a base case;
- a constructor that holds another value of the type is a recursive case.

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
weight (Boxed (Chocolates 20)) (* => 300 *)
```

There is no need to know how deep the value goes.
Each call deals with one layer, and leaves the rest to the next call.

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
The old value does not change.

When two cases have the same result, `|` joins them, and `as` can name the whole value.
The first two cases above could be one: `| (Book | Chocolates _) as plain -> plain`.

## Lists are recursive variants

A [list][concept-lists] is a value of this kind.
If OCaml had no lists, you could define one for integers:

```ocaml
type int_list =
  | Empty
  | Cons of int * int_list

let rec length numbers =
  match numbers with
  | Empty -> 0
  | Cons (_, rest) -> 1 + length rest
```

```ocaml
length (Cons (5, Cons (7, Empty))) (* => 2 *)
```

`Empty` is `[]`, and `Cons` is `::`.

## Trees

A constructor can refer to the type more than once.
The values then have branches, and are called [*trees*][wiki-tree]:

```ocaml
type tree =
  | Leaf
  | Node of tree * int * tree
```

A `Node` holds a number, with a smaller tree on each side.
A function calls itself once for each branch:

```ocaml
let rec sum tree =
  match tree with
  | Leaf -> 0
  | Node (left, value, right) -> sum left + value + sum right

let rec depth tree =
  match tree with
  | Leaf -> 0
  | Node (left, _, right) -> 1 + Int.max (depth left) (depth right)
```

```ocaml
let small = Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf))
```

```ocaml
sum small (* => 6 *)
depth small (* => 2 *)
```

These functions are not tail-recursive, as the [Tail Recursion concept][concept-tail-recursion] explains, and do not need to be.
A tree whose branches are about equally long is seldom more than a few dozen layers deep.

A constructor can hold a list of the type too, when there may be any number of branches:

```ocaml
type file =
  | File of string
  | Folder of string * file list
```

## Expressions

Compilers, calculators and spreadsheets use recursive variants to represent formulas:

```ocaml
type expression =
  | Number of int
  | Add of expression * expression
  | Multiply of expression * expression

let rec evaluate expression =
  match expression with
  | Number n -> n
  | Add (a, b) -> evaluate a + evaluate b
  | Multiply (a, b) -> evaluate a * evaluate b
```

```ocaml
evaluate (Add (Number 2, Multiply (Number 3, Number 4))) (* => 14 *)
```

The order of the operations is in the shape of the value, so there is no need for parentheses.
OCaml's own compiler works in this way.

## Types that refer to each other

Two types can be defined together with `and`, and so can the functions for them:

```ocaml
type person = Person of string * pet list
and pet =
  | Cat of string
  | Dog of string * person

let rec count_people person =
  match person with
  | Person (_, pets) -> 1 + count_in_pets pets

and count_in_pets pets =
  match pets with
  | [] -> 0
  | Cat _ :: rest -> count_in_pets rest
  | Dog (_, walker) :: rest -> count_people walker + count_in_pets rest
```

```ocaml
count_people (Person ("Ada", [Cat "Tom"; Dog ("Rex", Person ("Bo", []))])) (* => 2 *)
```

## Types with parameters

`tree` above can hold only integers.
The [Type Parameters concept][concept-type-parameters] shows how to define a tree that can hold any type.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-tail-recursion]: https://exercism.org/tracks/ocaml/concepts/tail-recursion
[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[wiki-tree]: https://en.wikipedia.org/wiki/Tree_(abstract_data_type)
