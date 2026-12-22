open Base

type 'a chest = { password : string; treasure : 'a }

let make_chest _ _ = failwith "'make_chest' is missing"

let get_treasure _ _ = failwith "'get_treasure' is missing"

let change_treasure _ _ = failwith "'change_treasure' is missing"

let swap_treasures _ _ = failwith "'swap_treasures' is missing"

let combine_chests _ _ = failwith "'combine_chests' is missing"

let open_all _ _ = failwith "'open_all' is missing"
