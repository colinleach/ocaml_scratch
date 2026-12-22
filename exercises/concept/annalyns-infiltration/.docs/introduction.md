# Introduction

## Booleans

The type `bool` has two values, `true` and `false`.

```ocaml
let door_is_open = true
let alarm_is_on = false
```

### Operators

Three operations combine them:

- `not a` is `true` when `a` is `false`;
- `a && b` (and) is `true` when both sides are `true`;
- `a || b` (or) is `true` when at least one side is `true`.

```ocaml
not true (* => false *)
true && false (* => false *)
true || false (* => true *)
```

`not` is a function, so its argument needs parentheses if it is more than a name or a value:

```ocaml
not (true && false) (* => true *)
not true && false (* => false *)
```

The second line means `(not true) && false`, since a function call comes first.

After function calls, `&&` comes before `||`:

```ocaml
true || true && false (* => true *)
(true || true) && false (* => false *)
```

The first line means `true || (true && false)`.
Parentheses make the order clear, even where they are not needed.

### Functions that return a `bool`

A function can return the result of a boolean expression directly:

```ocaml
let can_enter door_is_open alarm_is_on = door_is_open && not alarm_is_on
```

```ocaml
can_enter true false (* => true *)
can_enter true true (* => false *)
```

The type of `can_enter` is `bool -> bool -> bool`.
