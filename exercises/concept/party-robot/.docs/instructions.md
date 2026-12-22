# Instructions

Once there was an eccentric programmer living in a strange house with barred windows.
One day the programmer accepted a job from an online job board to build a party robot.
The robot is supposed to greet people, and to help them find their seats.
The first version was very technical, and showed that its programmer did not talk to people very often.
Some of that also made it into the next version, which you are going to write.

## 1. Welcome a new guest to the party

Define the function `welcome`, of type `string -> string`.
It takes a guest's name, and returns a welcome message:

```ocaml
welcome "Christiane" (* => "Welcome to my party, Christiane!" *)
```

## 2. Welcome a guest whose birthday is today

The robot likes to show that it knows every guest's birthday.

Define the function `happy_birthday`, of type `string -> int -> string`.
It takes a guest's name and age, and returns a birthday message:

```ocaml
happy_birthday "Frank" 58 (* => "Happy birthday Frank! You are now 58 years old!" *)
```

## 3. Show a line of the guest list

The robot can show a list of the guests, with their table numbers in a straight column.

Define the function `guest_line`, of type `string -> int -> string`.
It takes a guest's name and a table number, and returns one line of the list:

- the name, with spaces after it to make 12 characters;
- a vertical bar, `|`;
- the table number, with spaces before it to make 4 characters.

```ocaml
guest_line "Frank" 27 (* => "Frank       |  27" *)
```

## 4. Give directions

Define the function `assign_table`, of type `string -> int -> string -> string -> float -> string`.
It takes five arguments:

- the name of the new guest;
- the table number;
- the name of the guest at the next seat;
- the direction in which to find the table;
- the distance to the table, in meters.

It returns a message of three lines, with a line break between them, but not after the last one.
For example, this call:

```ocaml
assign_table "Christiane" 27 "Frank" "on the left" 23.7834298
```

returns this text:

```text
Welcome to my party, Christiane!
You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.
You will be sitting next to Frank.
```

The table number is shown with at least 3 digits, with zeros in front where they are needed.
The distance is shown with 1 digit after the decimal point.
