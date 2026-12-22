# Instructions

In this exercise, you are going to help high school sweethearts to profess their love on social media.
You will write functions that make a heart with their initials:

```text
     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     J. K.  +  M. B.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *
```

Try to write the first three functions as pipelines.

## 1. Get the first letter of a name

Define the function `first_letter`, of type `string -> string`.
It takes a name, and returns its first letter, as a string.
There may be spaces around the name, which do not count.
The name always has at least one letter.

```ocaml
first_letter "Jane" (* => "J" *)
first_letter "  Mary " (* => "M" *)
```

## 2. Turn the letter into an initial

Define the function `initial`, of type `string -> string`.
It takes a name, and returns its first letter as a capital letter, followed by a dot.
Use the function from task 1.

```ocaml
initial "Robert" (* => "R." *)
initial "jane" (* => "J." *)
```

## 3. Find the initials of a full name

Define the function `initials`, of type `string -> string`.
It takes a full name, which is a first name and a last name with a space between them.
It returns both initials, with a space between them.
Use the function from task 2.

```ocaml
initials "Lance Green" (* => "L. G." *)
```

## 4. Put the initials into the heart

Define the function `pair`, of type `string -> string -> string`.
It takes two full names, and returns a heart with the initials of both people.
Use the function from task 3.

`pair "Blake Miller" "Riley Lewis"` returns the string that looks like this:

```text
     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     B. M.  +  R. L.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *
```

There is no new line before the first line of the heart, or after the last one.
All initials take up the same space, so only the letters change.
