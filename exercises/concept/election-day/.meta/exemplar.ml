open Base

let new_vote_counter votes = ref votes

let vote_count = function
  | None -> 0
  | Some counter -> !counter

let add_votes counter votes = counter := !counter + votes

let move_vote from into =
  if !from > 0 then begin
    Int.decr from;
    Int.incr into
  end

let display_result name counter =
  name ^ " (" ^ Int.to_string !counter ^ ")"

let close_counter counter =
  let votes = !counter in
  counter := 0;
  votes
