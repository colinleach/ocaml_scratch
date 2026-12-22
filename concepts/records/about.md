# About

A *record* keeps several values together, and gives each of them a name.
Records are for data that belongs together, such as everything you know about a book:

```ocaml
type book = { title : string; author : string; pages : int }
```

A record type lists its *fields*, each with a name and a type.
Unlike a [tuple][concept-tuples], a record needs a type definition before you can use it.

## Making a record

Give a value for every field, with `=` this time, not `:`:

```ocaml
let emma = { title = "Emma"; author = "Jane Austen"; pages = 474 }
```

There are semicolons between the fields, as in a [list][concept-lists].
The order of the fields does not matter.

OCaml works out from the names of the fields that `emma` is a `book`.
A field cannot be left out:

```text
Error: Some record fields are undefined: pages
```

When a variable has the same name as the field, the name alone is enough.
This is called *punning*:

```ocaml
let make_book title author pages = { title; author; pages }
```

## Using the fields

`.` gives the value of a field:

```ocaml
emma.title (* => "Emma" *)
emma.pages + 1 (* => 475 *)
```

Records can be inside other records, and then the dots follow each other:

```ocaml
type loan = { book : book; borrower : string; days : int }

let first_loan = { book = emma; borrower = "Harriet"; days = 14 }
```

```ocaml
first_loan.book.author (* => "Jane Austen" *)
```

A function call binds less tightly than `.`, so `String.length emma.title` needs no parentheses.

## Patterns

A pattern can take a record apart.
Name the fields you need, and write `_` for the others:

```ocaml
let is_long { pages; _ } = pages > 400
```

```ocaml
is_long emma (* => true *)
```

A field can have another name in the pattern, or a pattern of its own:

```ocaml
let describe book =
  match book with
  | { pages = 0; _ } -> "an empty book"
  | { title = t; author = "Jane Austen"; _ } -> "Jane Austen's " ^ t
  | { title; author; _ } -> title ^ " by " ^ author
```

```ocaml
describe emma (* => "Jane Austen's Emma" *)
```

The `; _` says that you left out the other fields on purpose.

## Changing a record

The fields of a record cannot be changed.
Instead, `with` makes a copy in which some fields are different:

```ocaml
let second_edition = { emma with pages = 512 }
```

```ocaml
second_edition.pages (* => 512 *)
second_edition.title (* => "Emma" *)
emma.pages (* => 474 *)
```

This works for more than one field, as in `{ emma with title = "Emma!"; pages = 10 }`.
For a record inside another, copy both:

```ocaml
let fix_pages loan pages = { loan with book = { loan.book with pages } }
```

```ocaml
(fix_pages first_loan 480).book.pages (* => 480 *)
```

The copy is cheap: the parts that do not change are shared, not copied.

A field can be declared as one that changes, with `mutable`.
See the [Mutable Fields concept][concept-mutable-fields].

## Comparing records

With `Base`, `=` works only on integers, so `emma = second_edition` is a type error.
Compare the fields that matter, each with the function for its type:

```ocaml
let equal_book a b =
  String.equal a.title b.title
  && String.equal a.author b.author
  && a.pages = b.pages
```

```ocaml
equal_book emma emma (* => true *)
equal_book emma second_edition (* => false *)
```

You decide what "the same" means.
Two editions of a book might count as equal, in which case the function would leave out `pages`.

The [Comparison concept][concept-comparison] goes further, with sorting and other ways to get such functions.

## Two types with the same field

If two record types share a field name, OCaml assumes the type that was defined last, unless something tells it otherwise:

```ocaml
type cat = { name : string; age : int }
type ship = { name : string; length : float }

let name_of thing = thing.name
```

`name_of` works for a `ship`, not for a `cat`:

```text
Error: The value tom has type cat but an expression was expected of type ship
```

A type annotation on the parameter solves this:

```ocaml
let name_of_cat (cat : cat) = cat.name
```

```ocaml
name_of_cat { name = "Tom"; age = 4 } (* => "Tom" *)
```

Making a record is seldom a problem, since the other fields show which type it is.

## Records, tuples and variants

- A [tuple][concept-tuples] is good for two or three values, used close to where they are made.
- A record is better when there are more, when some have the same type, or when they are used all over a program.
- A variant, from the [Variants concept][concept-variants], is for a value that is *one of* several things; a record holds *all* of them.

They work well together.
A field can hold a variant, and a constructor can hold a record, which may be written right in the definition:

```ocaml
type shape =
  | Circle of { radius : float }
  | Rectangle of { width : float; height : float }

let area shape =
  match shape with
  | Circle { radius } -> Float.pi *. radius *. radius
  | Rectangle { width; height } -> width *. height
```

```ocaml
area (Rectangle { width = 2.; height = 3. }) (* => 6. *)
```

[concept-comparison]: https://exercism.org/tracks/ocaml/concepts/comparison
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-mutable-fields]: https://exercism.org/tracks/ocaml/concepts/mutable-fields
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
