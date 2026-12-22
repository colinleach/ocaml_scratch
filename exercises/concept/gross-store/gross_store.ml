open Base

type table = (string, int) Hashtbl.t

(* Replace this empty table with the one from the instructions. *)
let units : table = Hashtbl.create (module String)

let new_bill _ = failwith "'new_bill' is missing"

let add_item _ _ _ = failwith "'add_item' is missing"

let remove_item _ _ _ = failwith "'remove_item' is missing"

let get_quantity _ _ = failwith "'get_quantity' is missing"

let print_bill _ = failwith "'print_bill' is missing"
