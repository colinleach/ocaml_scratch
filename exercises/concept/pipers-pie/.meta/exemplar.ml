open Base

let factorial n =
  let rec loop product k =
    if k <= 1 then product else loop (product * k) (k - 1)
  in
  loop 1 n

let double_factorial n =
  let rec loop product k =
    if k <= 1 then product else loop (product * k) (k - 2)
  in
  loop 1 n

let term k =
  Float.of_int (factorial k) /. Float.of_int (double_factorial ((2 * k) + 1))

let pipers_pi limit =
  let rec loop sum k =
    if k > limit then sum else loop (sum +. term k) (k + 1)
  in
  2. *. loop 0. 0

let approximations limit =
  let rec loop results k =
    if k > limit then List.rev results
    else loop (pipers_pi k :: results) (k + 1)
  in
  loop [] 0
