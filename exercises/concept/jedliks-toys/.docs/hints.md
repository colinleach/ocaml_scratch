# Hints

## General

- The CS3110 textbook has a chapter about [mutable fields][ref-cs3110-mutable-fields].
- The [Mutable Fields concept][concept-mutable-fields] shows how to change a field.

## 1. Make a new car

- The first values of mutable fields are written like those of any other field, as in the [Records concept][concept-records].

## 2. Drive the car

- First check whether there is enough left in the battery.
- There are two fields to change in the branch, and both belong to the `if`.

## 3. Display the distance

- The number has to be [turned into a string][ref-base-int-to-string].

## 4. Display the battery

- This works in the same way as the previous task.

## 5. Check if the car can finish a track

- Do not call `drive`, which would change the car.
- How many times can the car still drive?
  Division of integers leaves out the fraction, which is just what you need here.

## 6. Race two cars

- There are three steps, one after the other.
- `drive` already knows what to do when a battery is too low.

[concept-mutable-fields]: https://exercism.org/tracks/ocaml/concepts/mutable-fields
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[ref-base-int-to-string]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-to_string
[ref-cs3110-mutable-fields]: https://cs3110.github.io/textbook/chapters/mut/mutable_fields.html
