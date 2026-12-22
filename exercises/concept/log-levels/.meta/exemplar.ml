open Base

let log_level line =
  if String.is_prefix line ~prefix:"[INFO]" then "INFO"
  else if String.is_prefix line ~prefix:"[WARNING]" then "WARNING"
  else "ERROR"

let message line =
  (* The level is followed by "]: ", and comes after "[". *)
  String.drop_prefix line (String.length (log_level line) + 4)

let reformat line =
  message line ^ " (" ^ String.lowercase (log_level line) ^ ")"

let short_format line =
  let level = log_level line in
  let number =
    if String.equal level "INFO" then 1
    else if String.equal level "WARNING" then 2
    else 3
  in
  Int.to_string number ^ ":" ^ message line

let long_format short_line =
  let number = String.prefix short_line 1 in
  let level =
    if String.equal number "1" then "INFO"
    else if String.equal number "2" then "WARNING"
    else "ERROR"
  in
  "[" ^ level ^ "]: " ^ String.drop_prefix short_line 2
