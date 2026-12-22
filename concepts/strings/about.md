# About

A `string` holds text.
Its literals go between double quotes:

```ocaml
let greeting = "Hello, world!"
let empty = ""
```

Single quotes are for something else: a `char`, a single character, such as `'a'`, which the [Chars concept][concept-chars] covers.

## Special characters

A backslash starts an [escape sequence][ref-manual-string-literals], for a character that is hard to write directly:

| Escape   | Character                   |
| -------- | --------------------------- |
| `\n`     | the start of a new line     |
| `\t`     | a tab                       |
| `\"`     | a double quote              |
| `\\`     | a backslash                 |

```ocaml
String.length "a\tb" (* => 3 *)
```

A literal may run over several lines, and then contains the line breaks.
A backslash at the end of a line leaves out the line break, and the spaces at the start of the next line.

A *quoted string* goes between `{|` and `|}`, and has no escapes at all.
It is handy for text with many quotes or backslashes:

```ocaml
String.equal {|C:\new "folder"|} "C:\\new \"folder\"" (* => true *)
```

## Strings never change

A string cannot be changed once it is made.
Every function that seems to change a string returns a new one, and leaves the original alone:

```ocaml
let name = "Ada"
let shouted = String.uppercase name
```

```ocaml
shouted (* => "ADA" *)
name (* => "Ada" *)
```

## Joining

`^` joins two strings:

```ocaml
"Hello, " ^ name ^ "!" (* => "Hello, Ada!" *)
```

`+` is only for integers, and `"a" + "b"` is a type error.

OCaml does not turn other values into text by itself, so convert them first:

```ocaml
"Room " ^ Int.to_string 101 (* => "Room 101" *)
```

`Float.to_string` and `Bool.to_string` do the same for the other types, but a `float` such as `3.` becomes `"3."`.
The [String Formatting concept][concept-string-formatting] gives more control.

In the other direction, `Int.of_string "42"` is `42`, but it raises an [exception][concept-exceptions] when the text is not a number.
The [Options concept][concept-options] shows a safer way.

## Functions in the `String` module

The functions for strings are in the module [`String`][ref-base-string].
These are some of the most useful:

| Call                                          | Result          |
| --------------------------------------------- | --------------- |
| `String.length "OCaml"`                       | `5`             |
| `String.is_empty ""`                          | `true`          |
| `String.uppercase "OCaml"`                    | `"OCAML"`       |
| `String.lowercase "OCaml"`                    | `"ocaml"`       |
| `String.capitalize "camel"`                   | `"Camel"`       |
| `String.strip "  spaces  "`                   | `"spaces"`      |
| `String.rev "abc"`                            | `"cba"`         |
| `String.make 3 '-'`                           | `"---"`         |

`String.strip` removes spaces, tabs and line breaks from both ends, and `String.lstrip` and `String.rstrip` from one end only.

### Labelled arguments

Some functions have *labelled arguments*.
A label starts with `~`, and a colon separates it from its value:

```ocaml
String.is_prefix "OCaml" ~prefix:"OC" (* => true *)
String.is_suffix "OCaml" ~suffix:"ML" (* => false *)
String.is_substring "OCaml" ~substring:"Cam" (* => true *)
String.substr_replace_all "a-b-c" ~pattern:"-" ~with_:"+" (* => "a+b+c" *)
```

The label says what the argument is for, so nobody has to remember an order.
In the documentation, and in error messages, a labelled argument appears in the function's type, as in `String.t -> prefix:String.t -> bool`.

`String.t` is another name for `string`.
Each module in `Base` for a type calls that type `t`.

The [Labelled Arguments concept][concept-labelled-arguments] shows how to define such functions.

## Parts of a string

Positions in a string are counted from 0.

`String.sub` takes a part of a string, given its start and its length:

```ocaml
String.sub "functional" ~pos:4 ~len:3 (* => "tio" *)
```

If the part does not fit inside the string, it raises an exception:

```text
Exception: Invalid_argument "pos + len past end: 2 + 5 > 3".
```

Four functions work from one end, and never fail, even when the number is larger than the string's length:

```ocaml
String.prefix "functional" 3 (* => "fun" *)
String.suffix "functional" 2 (* => "al" *)
String.drop_prefix "functional" 3 (* => "ctional" *)
String.drop_suffix "functional" 2 (* => "function" *)
```

To get a single character, as a `char`, write its position between square brackets, after a point:

```ocaml
"OCaml".[0] (* => 'O' *)
```

A position outside the string raises an exception, `Invalid_argument "index out of bounds"`.

Functions that search, such as `String.index`, may find nothing.
Their result is an `option`, which the [Options concept][concept-options] covers.

## Comparing

With `Base`, `=` works only on integers, so use [`String.equal`][ref-base-string-equal]:

```ocaml
String.equal "OCaml" "ocaml" (* => false *)
String.Caseless.equal "OCaml" "ocaml" (* => true *)
```

`String.Caseless` holds versions of the functions that ignore the difference between capital and small letters.

As with `Float`, the operators are available inside `String.( ... )`:

```ocaml
String.("apple" < "banana") (* => true *)
String.("Zebra" < "apple") (* => true *)
```

Strings are compared one byte at a time, and all the capital letters come before the small ones.

## Characters and bytes

An OCaml string is a sequence of *bytes*, with no fixed meaning.
Text is nearly always stored as [UTF-8][wiki-utf-8], where the letters, digits and punctuation of English take one byte each, and other characters take from two to four:

```ocaml
String.length "naive" (* => 5 *)
String.length "naïve" (* => 6 *)
```

So for text that is not in English, the length and the positions are not what a reader would expect.
`String.uppercase` and `String.lowercase` change only the letters from `a` to `z`.

[concept-chars]: https://exercism.org/tracks/ocaml/concepts/chars
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-labelled-arguments]: https://exercism.org/tracks/ocaml/concepts/labelled-arguments
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-string-formatting]: https://exercism.org/tracks/ocaml/concepts/string-formatting
[ref-base-string]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html
[ref-base-string-equal]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-equal
[ref-manual-string-literals]: https://ocaml.org/manual/5.5/lex.html#sss:stringliterals
[wiki-utf-8]: https://en.wikipedia.org/wiki/UTF-8
