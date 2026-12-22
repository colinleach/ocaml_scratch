# Introduction

## Strings

A `string` holds text, and is written between double quotes:

```ocaml
let name = "Ada"
```

A string cannot be changed.
Functions that work on strings return new ones.

### Joining

`^` joins two strings:

```ocaml
"Hello, " ^ name ^ "!" (* => "Hello, Ada!" *)
```

Other values have to be converted first, as with `Int.to_string`:

```ocaml
"Room " ^ Int.to_string 101 (* => "Room 101" *)
```

### Functions for strings

The functions for strings are in the module `String`:

```ocaml
String.length "OCaml" (* => 5 *)
String.uppercase "OCaml" (* => "OCAML" *)
String.lowercase "OCaml" (* => "ocaml" *)
String.strip "  spaces  " (* => "spaces" *)
```

`String.strip` removes spaces, tabs and line breaks from both ends.

#### Labelled arguments

Some functions have *labelled arguments*.
Write a label with `~` before its name, and a colon before its value:

```ocaml
String.is_prefix "OCaml" ~prefix:"OC" (* => true *)
String.is_suffix "OCaml" ~suffix:"ML" (* => false *)
```

The label says what the argument is for.
Always write it: if you leave it out, the compiler gives a warning.

### Parts of a string

Positions in a string are counted from 0.
`String.sub` takes a part of a string, given its start and its length:

```ocaml
String.sub "functional" ~pos:4 ~len:3 (* => "tio" *)
```

`String.prefix` keeps characters from the start.
`String.drop_prefix` and `String.drop_suffix` remove them from the start or the end:

```ocaml
String.prefix "functional" 3 (* => "fun" *)
String.drop_prefix "functional" 3 (* => "ctional" *)
String.drop_suffix "functional" 2 (* => "function" *)
```

### Comparing

`=` works only on integers.
To compare strings, use `String.equal`:

```ocaml
String.equal "OCaml" "ocaml" (* => false *)
```

Capital and small letters are different.
