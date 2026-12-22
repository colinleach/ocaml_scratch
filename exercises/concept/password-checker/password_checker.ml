open Base

type rule =
  | Too_short
  | No_uppercase_letter
  | No_lowercase_letter
  | No_digit
  | No_symbol

let check_length _ = failwith "'check_length' is missing"

let check_password _ = failwith "'check_password' is missing"

let hide_password _ = failwith "'hide_password' is missing"

let explain_rule _ = failwith "'explain_rule' is missing"

let status_message _ = failwith "'status_message' is missing"
