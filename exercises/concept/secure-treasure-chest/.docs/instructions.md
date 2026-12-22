# Instructions

Your magical chests from the exercise *Treasure Chest* were not very secure.
They asked for a password, but the type of a chest was a record that everybody could see.
Anybody could simply read the field with the treasure, or even the one with the password.

This time, you make chests that really keep their treasures safe.
The `.mli` file contains two abstract types:

```ocaml
type password
type 'a chest
```

Nobody outside of your file can look into them, not even the tests.
So their definitions are up to you: in the `.ml` file, replace the two `unit` types with definitions of your own.
You can leave each one as it is until you need it.

## 1. Create a password

A password must have at least 8 characters.

Choose a definition for the type `password`.
Then define the function `create_password`, of type `string -> password option`.
It takes a text, and returns a password, or `None` if the text is too short.

There is no other way to make a `password`, so every one is long enough.

## 2. Create a chest

Choose a definition for the type `'a chest`, which has to keep a password and a treasure of any type.
Then define the function `create_chest`, of type `password -> 'a -> 'a chest`.
It takes a password and a treasure, and returns a chest with both.

## 3. Get the treasure

Define the function `get_treasure`, of type `'a chest -> string -> 'a option`.
It takes a chest and a text that somebody tries as the password.
If it is the password of the chest, the function returns the treasure, and otherwise `None`.

The examples from here on use this chest:

```ocaml
let make_ruby_chest password = create_chest password "ruby"
let ruby_chest = Option.map (create_password "open sesame") ~f:make_ruby_chest
```

`ruby_chest` is an option, so the examples use [`Option.bind`][ref-base-option-bind].
It is like `Option.map`, but for a function that returns an option itself.
If there is a chest, it calls the function with it, and otherwise the result is `None`:

```ocaml
Option.bind ruby_chest ~f:(fun chest -> get_treasure chest "open sesame") (* => Some "ruby" *)
Option.bind ruby_chest ~f:(fun chest -> get_treasure chest "open sesami") (* => None *)
```

## 4. Replace the treasure

Define the function `replace_treasure`, of type `'a chest -> string -> 'a -> 'a chest option`.
It takes a chest, a text that somebody tries as the password, and another treasure.
If the text is the password, it returns the chest with the new treasure, and otherwise `None`.

```ocaml
let opal_chest =
  Option.bind ruby_chest ~f:(fun chest ->
    replace_treasure chest "open sesame" "opal")
```

```ocaml
Option.bind opal_chest ~f:(fun chest -> get_treasure chest "open sesame") (* => Some "opal" *)
```

## 5. Change the password

Define the function `change_password`, of type `'a chest -> string -> string -> 'a chest option`.
It takes a chest, a text that somebody tries as the old password, and a text for the new password.
It returns the chest with the new password.
If the old password is wrong, or the new one is too short, it returns `None`.

```ocaml
let safer_chest =
  Option.bind ruby_chest ~f:(fun chest ->
    change_password chest "open sesame" "correct horse")
```

```ocaml
Option.bind safer_chest ~f:(fun chest -> get_treasure chest "correct horse") (* => Some "ruby" *)
Option.bind safer_chest ~f:(fun chest -> get_treasure chest "open sesame") (* => None *)
```

[ref-base-option-bind]: https://ocaml.org/p/base/latest/doc/base/Base/Option/index.html#val-bind
