open Base

let total_bird_count birds =
  let total = ref 0 in
  for day = 0 to Array.length birds - 1 do
    total := !total + birds.(day)
  done;
  !total

let birds_in_week birds week =
  let first = 7 * (week - 1) in
  let total = ref 0 in
  for day = first to first + 6 do
    total := !total + birds.(day)
  done;
  !total

let fix_bird_count_log birds =
  for day = 0 to Array.length birds - 1 do
    if day % 2 = 0 then birds.(day) <- birds.(day) + 1
  done

let days_to_reach birds goal =
  let days = ref 0 in
  let total = ref 0 in
  while !total < goal && !days < Array.length birds do
    total := !total + birds.(!days);
    Int.incr days
  done;
  if !total >= goal then Some !days else None

let last_day_without_birds birds =
  let day = ref (Array.length birds - 1) in
  while !day >= 0 && birds.(!day) <> 0 do
    Int.decr day
  done;
  if !day >= 0 then Some !day else None
