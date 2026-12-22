type approval =
  | Yes
  | No
  | Maybe

type cuisine =
  | Korean
  | Turkish

type genre =
  | Crime
  | Horror
  | Romance
  | Thriller

type activity =
  | Board_game
  | Chill
  | Movie of genre
  | Restaurant of cuisine
  | Walk of int

val answer : approval -> string
(** [answer approval] is what you say to your partner. *)

val rate_activity : activity -> approval
(** [rate_activity activity] is what you think of the activity. *)

val describe_activity : activity -> string
(** [describe_activity activity] is the activity in words. *)

val suggest_instead : activity -> activity
(** [suggest_instead activity] is a similar activity that you like better. *)
