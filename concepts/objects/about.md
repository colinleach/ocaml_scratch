# About

OCaml has objects and classes: the "O" in its name stands for "objective".
But most OCaml programs use [records][concept-records] and [modules][concept-modules] instead, and you may never need objects.
This page helps you to read code that has them.

## An object

An object is made with `object` and `end`, and no class is needed:

```ocaml
let counter =
  object
    val mutable count = 0
    method increment = count <- count + 1
    method count = count
  end
```

```ocaml
counter#increment;
counter#increment;
counter#count
(* => 2 *)
```

- `val` defines a field.
  It can be used only inside the object, and `mutable` allows it to change.
- `method` defines a method, which is called with `#`, and not with a dot.
- A method without parameters is written without `()`, but its body runs again with each call.

## Types of objects

The type of an object lists its methods: `counter` has the type `< count : int; increment : unit >`.
The name of a class does not matter, only the methods do.

A function can take any object that has the methods it uses:

```ocaml
let double_area shape = 2 * shape#area

let square =
  object
    method area = 9
    method name = "square"
  end

let circle =
  object
    method area = 28
  end
```

```ocaml
double_area square (* => 18 *)
double_area circle (* => 56 *)
```

The type of `double_area` is `< area : int; .. > -> int`.
The two dots mean "and maybe more methods".
This is similar to "duck typing" in Python, but the compiler checks it.

A [list][concept-lists] needs elements of one type, so objects with different methods do not fit at once.
A *coercion* with `:>` hides the methods that are too many:

```ocaml
let shapes = [(square :> < area : int >); circle]
```

```ocaml
List.map shapes ~f:double_area (* => [18; 56] *)
```

## Classes

A class describes many objects of the same kind, and `new` makes one:

```ocaml
class account owner =
  object (self)
    val mutable balance = 0
    method balance = balance
    method deposit amount = balance <- balance + amount
    method describe = owner ^ ": " ^ Int.to_string self#balance
  end
```

```ocaml
let account = new account "Ada"
```

```ocaml
account#deposit 50;
account#describe
(* => "Ada: 50" *)
```

- `owner` is a parameter of the class, which all its methods can use.
- `(self)` gives the object a name, so that a method can call another one.

## Inheritance

`inherit` takes everything from another class, and `method!` replaces a method:

```ocaml
class bonus_account owner bonus =
  object
    inherit account owner as super
    method! deposit amount = super#deposit (amount + bonus)
  end
```

```ocaml
let bonus_account = new bonus_account "Grace" 5
```

```ocaml
bonus_account#deposit 50;
bonus_account#describe
(* => "Grace: 55" *)
```

If a method of the old class calls another one through `self`, it gets the new version.
This is called *late binding*, and is an important difference from `include` for modules, where old functions go on using the old ones.

## Why they are rare

What objects offer is there in other forms, which work better with the rest of the language:

| You want to                         | Usual choice in OCaml                                               |
| ----------------------------------- | ------------------------------------------------------------------- |
| keep values together                | a record                                                            |
| change a value                      | a [mutable field][concept-mutable-fields]                           |
| hide how something works            | an [abstract type][concept-abstract-types] in a module              |
| use the same code for several types | a [module type][concept-module-types], or a function as an argument |
| choose between a few known kinds    | a [variant][concept-variants]                                       |

Pattern matching does not work for objects, and error messages about their types can be long.

Objects are a good choice when many kinds of things share a lot of behavior, and others should be able to add more kinds.
Libraries for graphical user interfaces are the best known example.

[concept-abstract-types]: https://exercism.org/tracks/ocaml/concepts/abstract-types
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[concept-mutable-fields]: https://exercism.org/tracks/ocaml/concepts/mutable-fields
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
