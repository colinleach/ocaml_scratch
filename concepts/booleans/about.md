# About

The type `bool` has two values, `true` and `false`.
Its name comes from [Boolean algebra][wiki-boolean-algebra], the study of such values.

```ocaml
let door_is_open = true
let alarm_is_on = false
```

`true` and `false` are written in lower case, and have nothing to do with numbers: `1` and `0` cannot be used in their place.

## Operators

| Operator | Meaning | Is `true` when                 |
| -------- | ------- | ------------------------------ |
| `not`    | not     | the value is `false`           |
| `&&`     | and     | both sides are `true`          |
| `\|\|`   | or      | at least one side is `true`    |

```ocaml
not true (* => false *)
true && false (* => false *)
true || false (* => true *)
```

`||` is an *inclusive* or: its result is `true` when both sides are.

### `not` is a function

`&&` and `||` are [operators][ref-manual-boolean-operators], but `not` is an ordinary function with one parameter.
Its type is `bool -> bool`.
So the usual rule applies to its argument: anything more than a name or a value needs parentheses.

```ocaml
let is_night hour_is_late sun_is_up = hour_is_late && not sun_is_up
```

```ocaml
not (true && false) (* => true *)
not true && false (* => false *)
not (is_night true false) (* => false *)
```

The second line means `(not true) && false`.
Without its parentheses, the third would pass three arguments to `not`:

```text
Error: The function not has type Base.bool -> Base.bool
       It is applied to too many arguments
```

### Precedence

A function call, including `not`, comes first, then `&&`, then `||`.

```ocaml
true || true && false (* => true *)
(true || true) && false (* => false *)
```

The first line means `true || (true && false)`.
If you have to stop and think about the order, add the parentheses: they cost nothing, and help the next reader.

### Short-circuit evaluation

`&&` and `||` evaluate their left side first, and the right side only if it can still change the result:

- when the left side of `&&` is `false`, the result is `false`, whatever is on the right;
- when the left side of `||` is `true`, the result is `true`, whatever is on the right.

This is called [short-circuit evaluation][wiki-short-circuit].
It matters when the right side is slow, or can fail:

```ocaml
let safe = false
let risky _ = failwith "never called"
```

```ocaml
safe && risky 1 (* => false *)
```

An ordinary function cannot do this, since its arguments are evaluated before it is called.

## Simplifying boolean code

A `bool` is a value like any other, so a function can return the result of an expression directly.
There is no need to test it first.

Two rules, called [De Morgan's laws][wiki-de-morgan], can make an expression easier to read:

- `not (a && b)` is the same as `not a || not b`;
- `not (a || b)` is the same as `not a && not b`.

A function's name can also say which way round a `bool` is.
`is_open` is easier to use than `is_not_open`, which leads to code such as `not is_not_open`.

## Comparing `bool` values

With `Base`, `=` works only on integers, and the [Conditionals concept][concept-conditionals] covers it.
To find out whether two `bool` values are the same, use [`Bool.equal`][ref-base-bool]:

```ocaml
Bool.equal door_is_open alarm_is_on (* => false *)
```

Comparing with `true` or `false` is never needed: instead of `Bool.equal door_is_open true`, write `door_is_open`, and instead of `Bool.equal door_is_open false`, write `not door_is_open`.

There is no separate operator for *exclusive or*, which is `true` when exactly one side is.
`not (Bool.equal a b)` does the same, and so does `Bool.(a <> b)`.

## Old operators

Old code may use `&` for `&&` and `or` for `||`.
Both are no longer part of the language, so use `&&` and `||`.

[concept-conditionals]: https://exercism.org/tracks/ocaml/concepts/conditionals
[ref-base-bool]: https://ocaml.org/p/base/latest/doc/base/Base/Bool/index.html
[ref-manual-boolean-operators]: https://ocaml.org/manual/5.5/expr.html#sss:expr-boolean-operators
[wiki-boolean-algebra]: https://en.wikipedia.org/wiki/Boolean_algebra
[wiki-de-morgan]: https://en.wikipedia.org/wiki/De_Morgan%27s_laws
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
