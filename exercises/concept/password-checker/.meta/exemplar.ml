open Base

type rule =
  | Too_short
  | No_uppercase_letter
  | No_lowercase_letter
  | No_digit
  | No_symbol

let check_length password =
  if String.length password < 12 then Error Too_short else Ok password

let is_symbol = function
  | '!' | '@' | '#' | '$' | '%' | '^' | '&' | '*' -> true
  | _ -> false

let check_password password =
  match check_length password with
  | Error rule -> Error rule
  | Ok password ->
    if not (String.exists password ~f:Char.is_uppercase) then
      Error No_uppercase_letter
    else if not (String.exists password ~f:Char.is_lowercase) then
      Error No_lowercase_letter
    else if not (String.exists password ~f:Char.is_digit) then Error No_digit
    else if not (String.exists password ~f:is_symbol) then Error No_symbol
    else Ok password

let hide_password result =
  Result.map result ~f:(fun password -> String.map password ~f:(fun _ -> '*'))

let rule_text = function
  | Too_short -> "needs at least 12 characters"
  | No_uppercase_letter -> "needs an uppercase letter"
  | No_lowercase_letter -> "needs a lowercase letter"
  | No_digit -> "needs a digit"
  | No_symbol -> "needs a symbol"

let explain_rule result = Result.map_error result ~f:rule_text

let status_message password =
  match explain_rule (hide_password (check_password password)) with
  | Ok hidden -> "Accepted: " ^ hidden
  | Error text -> "Rejected: " ^ text
