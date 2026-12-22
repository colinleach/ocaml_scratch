# Introduction

## Labelled Arguments

When a function has several parameters of the same type, it is easy to mix them up.
A *label* gives an argument a name that the caller writes too:

```ocaml
let ticket_price ~adults ~children = (12 * adults) + (5 * children)
```

```ocaml
ticket_price ~adults:3 ~children:1 (* => 41 *)
```

You have used labels already, such as `~f` in `List.map`.

### Calling

With labels, the order of the arguments does not matter:

```ocaml
ticket_price ~children:1 ~adults:3 (* => 41 *)
```

If a variable has the same name as the label, `~name` alone is enough:

```ocaml
let adults = 2
let children = 3
```

```ocaml
ticket_price ~adults ~children (* => 39 *)
```

Anything longer than a name or a literal needs parentheses after the label, as in `~adults:(2 + 1)`.

### Defining

In a definition, `~adults` makes a parameter whose label and name are both `adults`.
Inside the function, the parameter can have another name, after a colon:

```ocaml
let area ~width:w ~height:h = w * h
```

```ocaml
area ~width:3 ~height:4 (* => 12 *)
```

A function can also have parameters without a label:

```ocaml
let is_between number ~low ~high = low <= number && number <= high
```

```ocaml
is_between 5 ~low:1 ~high:10 (* => true *)
```

### Types

Labels are part of a function's type, where they have no `~`:

```text
val ticket_price : adults:int -> children:int -> int
val is_between : int -> low:int -> high:int -> bool
```

The labels in the `.ml` file have to be the same as in the `.mli` file, and in the same order.

### Functions as labelled arguments

A parameter that is a function can have a label too, and is used in the function like any other:

```ocaml
let sum_if numbers ~condition =
  let rec loop total remaining =
    match remaining with
    | [] -> total
    | first :: rest when condition first -> loop (total + first) rest
    | _ :: rest -> loop total rest
  in
  loop 0 numbers
```

```ocaml
sum_if [1; 5; 10] ~condition:(fun n -> n > 3) (* => 15 *)
```
