# Instructions

You are writing a password checker for a website.
Every new password has to follow these rules:

- it has at least 12 characters;
- it has at least one uppercase letter;
- it has at least one lowercase letter;
- it has at least one digit;
- it has at least one of the symbols `!`, `@`, `#`, `$`, `%`, `^`, `&` and `*`.

This type is already defined for you, in both files of the exercise.
Its constructors stand for the rules that a password can break, in the same order:

```ocaml
type rule =
  | Too_short
  | No_uppercase_letter
  | No_lowercase_letter
  | No_digit
  | No_symbol
```

## 1. Check the length

Define the function `check_length`, of type `string -> (string, rule) Result.t`.
It takes a password.
If the password is long enough, it returns `Ok` with the password, and otherwise `Error Too_short`.

```ocaml
check_length "abcdefghijkl" (* => Ok "abcdefghijkl" *)
check_length "secret" (* => Error Too_short *)
```

## 2. Check all the rules

Define the function `check_password`, of type `string -> (string, rule) Result.t`.
It takes a password.
If the password follows all the rules, it returns `Ok` with the password.
Otherwise it returns `Error` with the broken rule.
If the password breaks several rules, it returns the one that comes first in the list above.

```ocaml
check_password "Abcdefghij5#" (* => Ok "Abcdefghij5#" *)
check_password "abcdefghij5#" (* => Error No_uppercase_letter *)
```

## 3. Hide the password

A password should not be visible on the screen.

Define the function `hide_password`, of type `(string, rule) Result.t -> (string, rule) Result.t`.
It takes the result of a check, and returns it with an asterisk in place of each character of the password.
An error stays the same.

```ocaml
hide_password (Ok "Secret") (* => Ok "******" *)
hide_password (Error No_digit) (* => Error No_digit *)
```

## 4. Explain the broken rule

Define the function `explain_rule`, of type `(string, rule) Result.t -> (string, string) Result.t`.
It takes the result of a check, and returns it with a text in place of the broken rule.
A password stays the same.

| Rule                  | Text                             |
| --------------------- | -------------------------------- |
| `Too_short`           | `"needs at least 12 characters"` |
| `No_uppercase_letter` | `"needs an uppercase letter"`    |
| `No_lowercase_letter` | `"needs a lowercase letter"`     |
| `No_digit`            | `"needs a digit"`                |
| `No_symbol`           | `"needs a symbol"`               |

```ocaml
explain_rule (Error No_digit) (* => Error "needs a digit" *)
explain_rule (Ok "******") (* => Ok "******" *)
```

## 5. Tell the user

Define the function `status_message`, of type `string -> string`.
It takes a password, checks it, and returns a message:

- for a good password, `"Accepted: "` and the hidden password;
- for any other, `"Rejected: "` and the text for the broken rule.

```ocaml
status_message "Abcdefghij5#" (* => "Accepted: ************" *)
status_message "Abcdefghijk#" (* => "Rejected: needs a digit" *)
```
