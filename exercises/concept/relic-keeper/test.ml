open OUnit2
open Relic_keeper

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let quote = Printf.sprintf "%S"

let assert_string = assert_equal ~printer:quote

let assert_int = assert_equal ~printer:string_of_int

let assert_option =
  assert_equal ~printer:(function
    | None -> "None"
    | Some text -> "Some " ^ quote text)

(* A kind of relic that only the tests know: its name and its sparks. *)
module Mirror = struct
  type t = string * int

  let label (name, _) = name ^ " mirror"
  let draw (_, sparks) = sparks
end

module Mirror_keeper = Make_keeper (Mirror)

module Lantern_keeper = Make_keeper (Lantern)

let lantern lit : Lantern.t = { maker = "Sola"; facets = 50; lit }

let chime room volume : Chime.t = { room; volume }

let tests = [
  test "label of a lantern @ task 1" (fun () ->
    assert_string "Sola lantern" (Lantern.label (lantern true)));
  test "draw of a lantern that is lit @ task 1" (fun () ->
    assert_int 100 (Lantern.draw (lantern true)));
  test "draw of a lantern that is dark @ task 1" (fun () ->
    assert_int 1 (Lantern.draw (lantern false)));

  test "label of a chime @ task 2" (fun () ->
    assert_string "Gate chime" (Chime.label (chime "Gate" 25)));
  test "draw of a chime @ task 2" (fun () ->
    assert_int 7 (Chime.draw (chime "Gate" 25)));
  test "draw of a silent chime @ task 2" (fun () ->
    assert_int 5 (Chime.draw (chime "Hall" 0)));

  test "total draw of three mirrors @ task 3" (fun () ->
    assert_int 42
      (Mirror_keeper.total_draw [("Round", 30); ("Dark", 0); ("Tall", 12)]));
  test "total draw of no mirrors @ task 3" (fun () ->
    assert_int 0 (Mirror_keeper.total_draw []));
  test "total draw of two lanterns @ task 3" (fun () ->
    assert_int 101 (Lantern_keeper.total_draw [lantern true; lantern false]));

  test "status line of a mirror @ task 4" (fun () ->
    assert_string "Round mirror: 30 sparks"
      (Mirror_keeper.status_line ("Round", 30)));
  test "status line of a lantern that is dark @ task 4" (fun () ->
    assert_string "Sola lantern: 1 sparks"
      (Lantern_keeper.status_line (lantern false)));

  test "most draw of three mirrors @ task 5" (fun () ->
    assert_option (Some "Tall mirror")
      (Mirror_keeper.most_draw [("Round", 30); ("Tall", 42); ("Dark", 0)]));
  test "most draw of two equal mirrors @ task 5" (fun () ->
    assert_option (Some "Round mirror")
      (Mirror_keeper.most_draw [("Dark", 0); ("Round", 30); ("Tall", 30)]));
  test "most draw of mirrors without sparks @ task 5" (fun () ->
    assert_option (Some "Dark mirror")
      (Mirror_keeper.most_draw [("Dark", 0)]));
  test "most draw of no mirrors @ task 5" (fun () ->
    assert_option None (Mirror_keeper.most_draw []));

  test "total draw of chimes @ task 6" (fun () ->
    assert_int 21
      (Chime_keeper.total_draw [chime "Gate" 25; chime "Hall" 90]));
  test "status line of a chime @ task 6" (fun () ->
    assert_string "Hall chime: 14 sparks"
      (Chime_keeper.status_line (chime "Hall" 90)));
  test "most draw of chimes @ task 6" (fun () ->
    assert_option (Some "Hall chime")
      (Chime_keeper.most_draw [chime "Gate" 25; chime "Hall" 90]));
]

let () =
  run_test_tt_main ("relic keeper tests" >::: tests)
