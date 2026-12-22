# Introduction

## Optional Arguments

An *optional argument* is a labelled argument that the caller may leave out.
There are two kinds: with a default value, and without.

### With a default value

```ocaml
let join ?(separator = ", ") first second = first ^ separator ^ second
```

```ocaml
join "salt" "pepper" (* => "salt, pepper" *)
join ~separator:" and " "salt" "pepper" (* => "salt and pepper" *)
```

In the definition, `?` takes the place of `~`, and the default follows `=`, with parentheses around both.
In a call, the label is written with `~`, as usual.
Inside the function, `separator` is an ordinary string.

### Without a default value

```ocaml
let full_name ?title name =
  match title with
  | Some title -> title ^ " " ^ name
  | None -> name
```

```ocaml
full_name "Ada Lovelace" (* => "Ada Lovelace" *)
full_name ~title:"Countess" "Ada Lovelace" (* => "Countess Ada Lovelace" *)
```

Here `title` is an [option][concept-options] inside the function: `None` if the caller left it out.
The caller does not write `Some`.

### Types

In a type, both kinds have a `?`:

```text
val join : ?separator:string -> string -> string -> string
val full_name : ?title:string -> string -> string
```

### The argument after it

OCaml decides that an optional argument was left out when the function gets the next argument without a label.
Within one call, the order still does not matter.
So there has to be a parameter without a label after the optional ones.
If there is no natural one, add `()`:

```ocaml
let greeting ?(name = "you") () = "Hello, " ^ name ^ "!"
```

```ocaml
greeting () (* => "Hello, you!" *)
greeting ~name:"Bo" () (* => "Hello, Bo!" *)
```

`()` is the only value of the type `unit`, and holds no information.

### Passing an option on

When a function gets an optional argument, and wants to pass it on to another function, it writes `?` in the call too:

```ocaml
let badge ?title name = "[" ^ full_name ?title name ^ "]"
```

```ocaml
badge "Bo" (* => "[Bo]" *)
badge ~title:"Dr" "Bo" (* => "[Dr Bo]" *)
```

`title` is an [option][concept-options] in `badge`, and `?title` passes this option as it is.
If it is `None`, it is as if the argument had been left out.

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
