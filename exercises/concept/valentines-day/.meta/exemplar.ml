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

let answer = function
  | Yes -> "Yes, please!"
  | No -> "No, thank you."
  | Maybe -> "Let me think about it."

let rate_activity = function
  | Board_game | Chill -> No
  | Movie Romance -> Yes
  | Movie (Crime | Horror | Thriller) -> No
  | Restaurant Korean -> Yes
  | Restaurant Turkish -> Maybe
  | Walk distance when distance < 3 -> Yes
  | Walk distance when distance < 5 -> Maybe
  | Walk _ -> No

let genre_name = function
  | Crime -> "crime"
  | Horror -> "horror"
  | Romance -> "romance"
  | Thriller -> "thriller"

let cuisine_name = function
  | Korean -> "Korean"
  | Turkish -> "Turkish"

let describe_activity = function
  | Board_game -> "Play a board game"
  | Chill -> "Chill out"
  | Movie genre -> "Watch a " ^ genre_name genre ^ " movie"
  | Restaurant cuisine -> "Eat " ^ cuisine_name cuisine ^ " food"
  | Walk distance -> "Walk " ^ Int.to_string distance ^ " km"

let suggest_instead = function
  | Board_game | Chill -> Walk 2
  | Movie _ -> Movie Romance
  | Restaurant _ -> Restaurant Korean
  | Walk distance -> Walk (distance / 2)
