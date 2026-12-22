# Introduction

## Records

A *record* keeps several values together, and gives each of them a name:

```ocaml
type book = { title : string; author : string; pages : int }
```

A record type lists its *fields*, each with a name and a type.

### Making a record

Give a value for every field, with `=` this time, not `:`, and semicolons between the fields:

```ocaml
let emma = { title = "Emma"; author = "Jane Austen"; pages = 474 }
```

When a variable has the same name as the field, the name alone is enough:

```ocaml
let make_book title author pages = { title; author; pages }
```

### Using the fields

`.` gives the value of a field:

```ocaml
emma.title (* => "Emma" *)
```

A field can hold another record, and then the dots follow each other:

```ocaml
type loan = { book : book; borrower : string }

let first_loan = { book = emma; borrower = "Harriet" }
```

```ocaml
first_loan.book.author (* => "Jane Austen" *)
```

A pattern can take a record apart.
Name the fields you need, and write `_` for the others:

```ocaml
let is_long { pages; _ } = pages > 400
```

```ocaml
is_long emma (* => true *)
```

### Changing a record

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

### Comparing records

`=` works only on integers, not on records.
Compare the fields, each with the function for its type:

```ocaml
let equal_book a b =
  String.equal a.title b.title
  && String.equal a.author b.author
  && a.pages = b.pages
```

```ocaml
equal_book emma second_edition (* => false *)
```

For two `bool` values, there is `Bool.equal`.

### Two types with the same field

If two record types share a field name, OCaml assumes the type that was defined last, unless something tells it otherwise.
When you want the other one, write the type of the parameter, with parentheses around both:

```ocaml
type cat = { name : string; age : int }
type ship = { name : string; length : float }

let is_tom (cat : cat) = String.equal cat.name "Tom"
```

```ocaml
is_tom { name = "Tom"; age = 4 } (* => true *)
```
