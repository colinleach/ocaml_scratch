# Introduction

OCaml has objects and classes, but most OCaml programs use records and modules instead.
This is how an object looks:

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

`val` defines a field, which only the object itself can use.
`method` defines a method, which is called with `#`.

The type of an object lists its methods, and no class is needed.
A function can take any object that has the methods it uses:

```ocaml
let double_area shape = 2 * shape#area
```

A class describes many objects of the same kind, and `new` makes one:

```ocaml
class account owner =
  object
    val mutable balance = 0
    method deposit amount = balance <- balance + amount
    method describe = owner ^ ": " ^ Int.to_string balance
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

A class can inherit from another one, as in other object-oriented languages.

In OCaml, there are usually better tools: records to keep values together, abstract types to hide how something works, and module types to use the same code for several types.
