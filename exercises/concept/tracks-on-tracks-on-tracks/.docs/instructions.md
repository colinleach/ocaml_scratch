# Instructions

Exercism has tracks for many programming languages, and you would like to learn a lot of them.
To keep track of the tracks, you are going to write some functions for lists of languages.

## 1. List the languages you know

Define `my_languages`, of type `string list`.
It is a plain value, not a function.

You already know Python, Haskell and Elm, so these are the languages in the list, in this order:

```ocaml
my_languages (* => ["Python"; "Haskell"; "Elm"] *)
```

## 2. Add a language

As you find more interesting languages, you want to add them to your list.

Define the function `add_language`, of type `string -> string list -> string list`.
It takes a language and a list of languages, and returns the list with the new language at the front:

```ocaml
add_language "TypeScript" ["JavaScript"; "CoffeeScript"] (* => ["TypeScript"; "JavaScript"; "CoffeeScript"] *)
```

## 3. Count the languages

Define the function `count_languages`, of type `string list -> int`.
It takes a list of languages, and returns how many there are:

```ocaml
count_languages ["C#"; "Racket"; "Rust"; "Ruby"] (* => 4 *)
```

## 4. Reverse the list

Since you add each new language at the front, your list starts with the newest.
You would like to see the oldest first.

Define the function `reverse_list`, of type `string list -> string list`.
It takes a list of languages, and returns it in the opposite order:

```ocaml
reverse_list ["Prolog"; "C"; "Idris"; "Assembly"] (* => ["Assembly"; "Idris"; "C"; "Prolog"] *)
```

## 5. Find the last language

Define the function `last_language`, of type `string list -> string option`.
It takes a list of languages, and returns the last one.
An empty list has no last language, so its result is `None`.

```ocaml
last_language ["Java"; "Lua"; "Ruby"] (* => Some "Ruby" *)
last_language [] (* => None *)
```

## 6. Check if a list is exciting

You like all languages, but OCaml has a special place in your heart.
A list of languages is exciting in either of these cases:

- OCaml is the first language in the list;
- OCaml is the second language in the list, and the list has two or three languages.

Define the function `is_exciting`, of type `string list -> bool`.
It takes a list of languages, and returns whether it is exciting:

```ocaml
is_exciting ["Nim"; "OCaml"] (* => true *)
is_exciting ["Nim"; "OCaml"; "C#"; "Go"] (* => false *)
```
