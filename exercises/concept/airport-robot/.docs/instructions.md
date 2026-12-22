# Instructions

The new airport in Berlin has hired developers for its robots lab, and you are starting your job there.
The lab has clunky, somewhat humanoid-looking robots, which should improve customer service.

You write the program with which a robot greets visitors in their own language, after they have scanned their passports.
The robot is proud of its abilities, so it always says first which language it can speak.

Other developers will add more languages later.
So there is a module type that says what the module for a language must contain.
It is already defined for you, in both files of the exercise:

```ocaml
module type Greeter = sig
  val language_name : string
  val greet : string -> string
end
```

- `language_name` is the name of the language, in English.
- `greet` takes the name of a visitor, and returns a greeting in the language.

## 1. Say hello

Define the function `say_hello`, of type `(module Greeter) -> string -> string`.
It takes a module for a language and the name of a visitor, and returns what the robot says.

It must work for every language, as for this one, which somebody else has written:

```ocaml
module Swedish = struct
  let language_name = "Swedish"
  let greet visitor = "Hej " ^ visitor ^ "!"
  let say_goodbye visitor = "Hej då " ^ visitor ^ "!"
end
```

```ocaml
say_hello (module Swedish) "Astrid" (* => "I can speak Swedish: Hej Astrid!" *)
```

## 2. Speak Italian

Now make the robot work for people with Italian passports.

Complete the module `Italian`.
The name of the language is `"Italian"`, and the greeting is `Ciao`, the name of the visitor, and an exclamation mark.

```ocaml
Italian.greet "Flora" (* => "Ciao Flora!" *)
say_hello (module Italian) "Flora" (* => "I can speak Italian: Ciao Flora!" *)
```

## 3. Speak Portuguese

Complete the module `Portuguese` in the same way.
The name of the language is `"Portuguese"`, and the greeting starts with `Olá`.

```ocaml
say_hello (module Portuguese) "Ana" (* => "I can speak Portuguese: Olá Ana!" *)
```

## 4. Speak every language

Some visitors do not scan a passport, so the robot tries every language that it knows.

Define the function `say_hello_in_every_language`, of type `(module Greeter) list -> string -> string list`.
It takes a list of modules and the name of a visitor, and returns what the robot says in each of the languages, in the same order.

```ocaml
say_hello_in_every_language [(module Italian); (module Portuguese)] "Ana"
(* => ["I can speak Italian: Ciao Ana!"; "I can speak Portuguese: Olá Ana!"] *)
```

## 5. Speak polite German

In some languages, the robot can also say goodbye.
There is a second module type for them, which is also already defined for you:

```ocaml
module type Polite_greeter = sig
  include Greeter

  val say_goodbye : string -> string
end
```

Complete the module `German`, which is a `Polite_greeter`.
The name of the language is `"German"`, the greeting starts with `Hallo`, and the farewell with `Tschüss`.

```ocaml
German.greet "Dietrich" (* => "Hallo Dietrich!" *)
German.say_goodbye "Dietrich" (* => "Tschüss Dietrich!" *)
```

## 6. Meet and part

Define the function `meet_and_part`, of type `(module Polite_greeter) -> string -> string list`.
It takes a module for a language and the name of a visitor.
It returns a list with two texts: what the robot says first, as in task 1, and the farewell.

```ocaml
meet_and_part (module German) "Dietrich"
(* => ["I can speak German: Hallo Dietrich!"; "Tschüss Dietrich!"] *)
```
