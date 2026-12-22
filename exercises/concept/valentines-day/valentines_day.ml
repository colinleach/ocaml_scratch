open Base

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

let answer _ = failwith "'answer' is missing"

let rate_activity _ = failwith "'rate_activity' is missing"

let describe_activity _ = failwith "'describe_activity' is missing"

let suggest_instead _ = failwith "'suggest_instead' is missing"
