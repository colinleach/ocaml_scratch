# Instructions

A school near you elects a new president for its students' association.
This year, the votes will be counted by a computer, and you are going to write the program.

The votes of each candidate are kept in a *counter*, which is an `int ref`.

## 1. Create a vote counter

Define the function `new_vote_counter`, of type `int -> int ref`.
It takes a number of votes, and returns a new counter that starts with it.

```ocaml
let counter = new_vote_counter 2
```

```ocaml
!counter (* => 2 *)
```

## 2. Get the number of votes

Some candidates have no counter yet, because nobody has voted for them.

Define the function `vote_count`, of type `int ref option -> int`.
It takes the counter of a candidate, as an option, and returns the number of votes.
If there is no counter, there are no votes.

```ocaml
vote_count (Some counter) (* => 2 *)
vote_count None (* => 0 *)
```

## 3. Add votes

Define the function `add_votes`, of type `int ref -> int -> unit`.
It takes a counter and a number of votes, and adds the votes to the counter.

```ocaml
add_votes counter 3;
!counter
(* => 5 *)
```

## 4. Move a vote

A second look at the ballots shows that some votes went to the wrong candidate.

Define the function `move_vote`, of type `int ref -> int ref -> unit`.
It takes two counters, and moves one vote from the first into the second.
If the first counter has no votes, nothing changes.

```ocaml
let other_counter = new_vote_counter 10
```

```ocaml
move_vote counter other_counter;
(!counter, !other_counter)
(* => (4, 11) *)
```

## 5. Display the result

Define the function `display_result`, of type `string -> int ref -> string`.
It takes the name of a candidate and their counter, and returns the name, followed by the number of votes in parentheses.

```ocaml
display_result "Peter" counter (* => "Peter (4)" *)
```

## 6. Close a counter

After the election, the counters are used again for the next one.

Define the function `close_counter`, of type `int ref -> int`.
It takes a counter, sets it to 0, and returns the number of votes that it had before.

```ocaml
close_counter counter (* => 4 *)
!counter (* => 0 *)
```
