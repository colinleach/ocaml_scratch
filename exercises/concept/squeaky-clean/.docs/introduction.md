# Introduction

## Chars

A `char` is a single character.
It is written in single quotes, while a string is written in double quotes:

```ocaml
let letter = 'a'
let digit = '7'
```

`'a'` and `"a"` have different types, and one cannot be used in place of the other.

### Functions for characters

The module `Char` has functions to ask about a character, and to change it:

```ocaml
Char.is_alpha 'a' (* => true *)
Char.is_digit '7' (* => true *)
Char.is_whitespace ' ' (* => true *)
Char.is_uppercase 'a' (* => false *)
Char.uppercase 'a' (* => 'A' *)
Char.lowercase 'A' (* => 'a' *)
Char.to_string 'a' (* => "a" *)
```

Whitespace means spaces, tabs and new lines.

`=` works only on integers, so compare characters with `Char.equal`:

```ocaml
Char.equal 'a' 'A' (* => false *)
```

### Patterns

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
```

### Strings and characters

A string is a sequence of characters.
`.[ ]` gives the character at a position, counting from 0:

```ocaml
"hello".[1] (* => 'e' *)
```

The module `String` has higher-order functions like those for lists, but the function gets a character:

```ocaml
String.map "hello" ~f:Char.uppercase (* => "HELLO" *)
String.filter "a1b2" ~f:Char.is_alpha (* => "ab" *)
String.exists "a1b2" ~f:Char.is_digit (* => true *)
String.for_all "a1b2" ~f:Char.is_digit (* => false *)
```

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

You can also turn a string into a [list][concept-lists] of characters, and back again:

```ocaml
String.to_list "abc" (* => ['a'; 'b'; 'c'] *)
String.of_char_list ['a'; 'b'; 'c'] (* => "abc" *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
