open Base

type coach = { name : string; former_player : bool }
type stats = { wins : int; losses : int }
type team = { name : string; coach : coach; stats : stats }

let create_coach _ _ = failwith "'create_coach' is missing"

let create_stats _ _ = failwith "'create_stats' is missing"

let create_team _ _ _ = failwith "'create_team' is missing"

let replace_coach _ _ = failwith "'replace_coach' is missing"

let add_win _ = failwith "'add_win' is missing"

let is_same_team _ _ = failwith "'is_same_team' is missing"

let root_for_team _ = failwith "'root_for_team' is missing"
