# About

A `char` is a single character.
It is written in single quotes, and a string in double quotes:

```ocaml
let letter = 'a'
let digit = '7'
let space = ' '
```

`'a'` is a `char`, and `"a"` is a string that happens to have a length of 1.
The two have different types, and one cannot be used in place of the other.

A few characters need a backslash: `'\n'` is a new line, `'\t'` a tab, `'\''` a single quote and `'\\'` a backslash.

## Asking about a character

The module [`Char`][ref-base-char] has functions for the common questions:

| Call                         | Result  |
| ---------------------------- | ------- |
| `Char.is_alpha 'a'`          | `true`  |
| `Char.is_digit '7'`          | `true`  |
| `Char.is_alphanum '_'`       | `false` |
| `Char.is_whitespace ' '`     | `true`  |
| `Char.is_uppercase 'a'`      | `false` |
| `Char.is_lowercase 'a'`      | `true`  |

*Whitespace* means spaces, tabs and new lines.

`=` works only on integers, so compare characters with `Char.equal`, or with the operators in `Char`:

```ocaml
Char.equal 'a' 'A' (* => false *)
Char.('a' < 'b') (* => true *)
```

## Changing a character

```ocaml
Char.uppercase 'a' (* => 'A' *)
Char.lowercase 'A' (* => 'a' *)
Char.uppercase '7' (* => '7' *)
Char.to_string 'a' (* => "a" *)
```

A character that is not a letter stays the same.

## Characters as numbers

Every character has a number, between 0 and 255.
For the first 128 of them, it is the number in the [ASCII][wiki-ascii] table.

```ocaml
Char.to_int 'A' (* => 65 *)
Char.of_int 97 (* => Some 'a' *)
Char.of_int 300 (* => None *)
```

The letters of the alphabet follow each other, and so do the digits, so you can calculate with them:

```ocaml
Char.to_int 'd' - Char.to_int 'a' (* => 3 *)
```

For the value of a digit, there is a function:

```ocaml
Char.get_digit '7' (* => Some 7 *)
Char.get_digit 'x' (* => None *)
```

## Patterns

Characters can be used in a `match`.
Two dots make a *range*, which matches all the characters from the first to the last:

```ocaml
let kind character =
  match character with
  | 'a' | 'e' | 'i' | 'o' | 'u' -> "vowel"
  | 'a' .. 'z' -> "consonant"
  | '0' .. '9' -> "digit"
  | _ -> "something else"
```

```ocaml
kind 'e' (* => "vowel" *)
kind 'x' (* => "consonant" *)
kind '!' (* => "something else" *)
```

Only characters can form a range; there is no such pattern for integers.

## Strings and characters

A string is a sequence of characters.
`.[ ]` gives the character at a position, counting from 0:

```ocaml
"hello".[1] (* => 'e' *)
```

If there is no such position, it raises the [exception][concept-exceptions] `Invalid_argument`.

Strings cannot be changed.
To get another string, use a [higher-order function][concept-higher-order-functions] from the module `String`.
They are like those for lists, but the function gets a character:

| Call                                                       | Result      |
| ---------------------------------------------------------- | ----------- |
| `String.map "hello" ~f:Char.uppercase`                     | `"HELLO"`   |
| `String.filter "a1b2" ~f:Char.is_alpha`                    | `"ab"`      |
| `String.exists "a1b2" ~f:Char.is_digit`                    | `true`      |
| `String.for_all "a1b2" ~f:Char.is_digit`                   | `false`     |
| `String.count "a1b2" ~f:Char.is_digit`                     | `2`         |

`String.map` replaces each character with exactly one other.
When the replacement can be longer or shorter, use `String.concat_map`, whose function returns a string:

```ocaml
let spell_out character =
  match character with
  | '&' -> " and "
  | '#' -> ""
  | _ -> Char.to_string character
```

```ocaml
String.concat_map "salt&pepper#1" ~f:spell_out (* => "salt and pepper1" *)
```

For anything else, turn the string into a [list][concept-lists], and back again:

```ocaml
String.to_list "abc" (* => ['a'; 'b'; 'c'] *)
String.of_char_list ['a'; 'b'; 'c'] (* => "abc" *)
String.make 3 '*' (* => "***" *)
```

Do not build a long string by adding one character at a time with `^`, since each step copies the whole string.

## Letters of other languages

A `char` is one *byte*, with room for only 256 values.
That is enough for English, but not for most other writing systems, let alone emoji.

OCaml programs usually store text as [UTF-8][wiki-utf-8], where a character can take up several bytes:

```ocaml
String.length "é" (* => 2 *)
String.length "日本" (* => 6 *)
```

So `'é'` is a syntax error, and the functions on this page see `"é"` as two strange characters.
They leave such text undamaged as long as you do not cut it up or replace its bytes.
For example, `String.uppercase` changes the letters from `a` to `z`, and nothing else.

Recent versions of `Base` have a module `String.Utf8`, and there are libraries for more demanding work with [Unicode][wiki-unicode] text.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-higher-order-functions]: https://exercism.org/tracks/ocaml/concepts/higher-order-functions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[ref-base-char]: https://ocaml.org/p/base/latest/doc/base/Base/Char/index.html
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
[wiki-utf-8]: https://en.wikipedia.org/wiki/UTF-8
