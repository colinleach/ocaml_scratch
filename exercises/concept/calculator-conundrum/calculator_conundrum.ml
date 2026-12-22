open Base

exception Missing_operation
exception Unknown_operation of string

let average _ = failwith "'average' is missing"

let evaluate _ _ _ = failwith "'evaluate' is missing"

let calculate _ _ _ = failwith "'calculate' is missing"

let try_calculate _ _ _ = failwith "'try_calculate' is missing"
