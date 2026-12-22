# Instructions

You have taken over a large program from a developer who has left the company.
The names in it are a mess: some have hyphens, some have capital letters, and some even have spaces.

You are going to write some functions to clean up the names.
A clean name has only small letters from `a` to `z`, underscores and question marks.

## 1. Replace the hyphens

Define the function `replace_hyphens`, of type `string -> string`.
It takes a name, and returns it with an underscore in place of each hyphen:

```ocaml
replace_hyphens "user-name" (* => "user_name" *)
```

## 2. Remove the whitespace

Define the function `remove_whitespace`, of type `string -> string`.
It takes a name, and returns it without any spaces, tabs or new lines:

```ocaml
remove_whitespace "  user name " (* => "username" *)
```

## 3. Convert camel case to snake case

Some names are in *camel case*, where each new word starts with a capital letter, as in `userName`.
You prefer *snake case*, with underscores between the words, as in `user_name`.

Define the function `camel_to_snake`, of type `string -> string`.
It takes a name, and returns it with each capital letter replaced by an underscore and the small letter:

```ocaml
camel_to_snake "firstUserName" (* => "first_user_name" *)
camel_to_snake "UserName" (* => "_user_name" *)
```

## 4. Check if a character is allowed

Define the function `is_allowed`, of type `char -> bool`.
It takes a character, and returns `true` if a clean name can contain it: a small letter from `a` to `z`, an underscore or a question mark.
For any other character, it returns `false`.

```ocaml
is_allowed 'm' (* => true *)
is_allowed '7' (* => false *)
```

## 5. Clean a name

Define the function `clean`, of type `string -> string`.
It takes a name, and does these things in this order:

1. remove the whitespace;
2. replace the hyphens;
3. convert camel case to snake case;
4. remove all characters that are not allowed.

```ocaml
clean "  a2b Cd-! " (* => "ab_cd_" *)
```
