# Hints

## General

- The CS3110 textbook has a chapter about [hiding definitions][ref-cs3110-encapsulation].
- The [Abstract Types concept][concept-abstract-types] shows how the two files work together.
- Inside your file, the types are not abstract, so your functions can see everything.

## 1. Create a password

- The simplest definition that can hold a text will do.
- The [Strings concept][concept-strings] shows how to find the length of a string.

## 2. Create a chest

- A chest has to keep two things, so think of a record, as in the [Records concept][concept-records].
- The type of the treasure is the parameter `'a`, as in the [Type Parameters concept][concept-type-parameters].

## 3. Get the treasure

- The text is a `string`, and the chest has a `password`.
  How you compare them depends on your definition.

## 4. Replace the treasure

- Check the password in the same way as in the previous task.

## 5. Change the password

- Two of your functions already make the two checks.
- Match both results at the same time, in a tuple, or one after the other.

[concept-abstract-types]: https://exercism.org/tracks/ocaml/concepts/abstract-types
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-strings]: https://exercism.org/tracks/ocaml/concepts/strings
[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[ref-cs3110-encapsulation]: https://cs3110.github.io/textbook/chapters/modules/encapsulation.html
