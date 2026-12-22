# About

An *optional argument* is a labelled argument that the caller may leave out.
There are two kinds: with a default value, and without.

## With a default value

```ocaml
let join ?(separator = ", ") first second = first ^ separator ^ second
```

```ocaml
join "salt" "pepper" (* => "salt, pepper" *)
join ~separator:" and " "salt" "pepper" (* => "salt and pepper" *)
```

In the definition, `?` takes the place of `~`, and the default follows `=`, with parentheses around both.
In a call, the label is written with `~`, as usual.

Inside the function, `separator` is an ordinary string, which is always there.

The default can be any expression, and can use the parameters before it.
It is worked out at each call that needs it.

## Without a default value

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

Use this kind when leaving out the argument means something different from any value it could have.

## Types

In a type, optional arguments have a `?`:

```text
val join : ?separator:string -> string -> string -> string
val full_name : ?title:string -> string -> string
```

Both kinds look the same.
The default value is not part of the type, so mention it in the documentation of the function.

## When is an argument left out?

OCaml functions can be partially applied, as the [Currying concept][concept-currying] explains, so there has to be a moment when OCaml decides that an optional argument will not come any more.
This happens when the function gets the next *positional* argument, that is, one without a label.

In `full_name "Ada Lovelace"`, the name comes after `?title` in the definition, so once it is given, `title` is `None`.

For this reason, a function needs at least one positional parameter after its optional ones.
Otherwise the compiler warns that the argument can never be left out:

```text
Warning 16 [unerasable-optional-argument]: this optional argument cannot be erased.
```

If there is no natural one, add `()`:

```ocaml
let greeting ?(name = "you") () = "Hello, " ^ name ^ "!"
```

```ocaml
greeting () (* => "Hello, you!" *)
greeting ~name:"Bo" () (* => "Hello, Bo!" *)
```

`()` is the only value of the type `unit`, and holds no information.
Without it, `greeting` is still a function, which waits for its last argument.

It is usual to put the optional parameters first in a definition.

## Passing an option

Sometimes you already have an option, and want to pass it on.
In a call, `?name` takes the option as it is:

```ocaml
let badge ?title name = "[" ^ full_name ?title name ^ "]"
```

```ocaml
badge "Bo" (* => "[Bo]" *)
badge ~title:"Dr" "Bo" (* => "[Dr Bo]" *)
```

`badge` does not look at the title at all.
If it is `None`, then `full_name` gets no title.
This also works when `full_name` has a default value, which is then used.

For an option with another name than the label, or an expression, write `?title:expression`:

```ocaml
full_name ?title:(List.hd ["Sir"; "Dr"]) "Bo" (* => "Sir Bo" *)
```

With `~title`, the compiler would expect a `string`, and report an error:

```text
Error: This expression has type string option
       but an expression was expected of type string
```

## As arguments of other functions

A function with optional arguments can often be given to another function as if it had none:

```ocaml
List.map ["Ada"; "Bo"] ~f:full_name (* => ["Ada"; "Bo"] *)
List.map ["Ada"; "Bo"] ~f:(full_name ~title:"Dr") (* => ["Dr Ada"; "Dr Bo"] *)
```

This works when the type that is expected is known, as it is for `List.map`.
If the compiler complains, an anonymous function always helps, such as `(fun name -> full_name name)`.

## When to use them

Optional arguments are convenient, but every one of them can be forgotten without a word from the compiler.

- Use one when most callers want the same value.
- Use a normal labelled argument when the caller should think about it.

They are also a way to extend a function that is already in use, since the old calls keep working.

[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
