open Base

(* Replace [unit] with a definition of your own. *)
type password = unit

let create_password _ = failwith "'create_password' is missing"

(* Replace [unit] with a definition of your own. *)
type 'a chest = unit

let create_chest _ _ = failwith "'create_chest' is missing"

let get_treasure _ _ = failwith "'get_treasure' is missing"

let replace_treasure _ _ _ = failwith "'replace_treasure' is missing"

let change_password _ _ _ = failwith "'change_password' is missing"
