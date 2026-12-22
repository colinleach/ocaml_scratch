open Base

type password = string

let create_password text = if String.length text >= 8 then Some text else None

type 'a chest = { password : password; treasure : 'a }

let create_chest password treasure = { password; treasure }

let get_treasure chest attempt =
  if String.equal chest.password attempt then Some chest.treasure else None

let replace_treasure chest attempt treasure =
  if String.equal chest.password attempt then Some { chest with treasure }
  else None

let change_password chest attempt text =
  match (get_treasure chest attempt, create_password text) with
  | Some treasure, Some password -> Some (create_chest password treasure)
  | _ -> None
