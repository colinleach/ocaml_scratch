# Instructions

There are many pizza shops in your town, and each cuts its pizzas in its own way.
You want to write a website that compares two pizzas, so that visitors can see which one has the bigger slices.

## 1. Round a size

The web page shows the size of each slice as a whole number.
The size of some slices is not known.

Define the function `rounded_size`, of type `float option -> int option`.
It takes the size of a slice, and returns it rounded to the nearest whole number.
If there is no size, there is no result either.

```ocaml
rounded_size (Some 16.755) (* => Some 17 *)
rounded_size None (* => None *)
```

## 2. Calculate the size of a slice

Define the function `slice_size`, of type `float option -> int option -> float option`.
It takes the diameter of a pizza and the number of slices it is cut into.
Either of them may be missing.

It returns the area of one slice.
The area of a whole pizza is π times the square of its radius, and the radius is half the diameter.
`Float.pi` is the value of π.

The function returns `None` in these cases:

- either argument is `None`;
- the diameter is negative;
- the number of slices is less than 1.

```ocaml
slice_size (Some 2.) (Some 1) (* => Some 3.14159265358979312 *)
slice_size None (Some 8) (* => None *)
slice_size (Some 16.) (Some 0) (* => None *)
```

## 3. Read what a visitor typed

Visitors type the diameter and the number of slices into boxes on the web page, so they arrive as strings.
A visitor can type anything, not only numbers.

Define the function `slice_size_from_text`, of type `string -> string -> float option`.
It takes the diameter and the number of slices, as strings, and returns the area of one slice.
If either string is not a number of the right type, the result is `None`.

```ocaml
slice_size_from_text "2" "1" (* => Some 3.14159265358979312 *)
slice_size_from_text "Pepperoni" "6" (* => None *)
```

## 4. Find the bigger slice

Define the function `bigger_slice`, of type `float option -> float option -> string`.
It takes the sizes of two slices, A and B, and returns one of these strings:

- `"Slice A is bigger"`;
- `"Slice B is bigger"`;
- `"Neither slice is bigger"`, if the sizes are equal, or if both are missing.

A slice with a size is always bigger than one without, even if its size is 0.

```ocaml
bigger_slice (Some 25.1) (Some 18.8) (* => "Slice A is bigger" *)
bigger_slice None (Some 18.8) (* => "Slice B is bigger" *)
bigger_slice None None (* => "Neither slice is bigger" *)
```
