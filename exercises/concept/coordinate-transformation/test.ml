open OUnit2
open Coordinate_transformation

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_point (x, y) = Printf.sprintf "(%d, %d)" x y

let print_shape points =
  "[" ^ String.concat "; " (List.map print_point points) ^ "]"

let assert_point = assert_equal ~printer:print_point

let assert_shape = assert_equal ~printer:print_shape

let mirror (x, y) = (y, x)

let tests = [
  test "translate a point @ task 1" (fun () ->
    assert_point (6, 8) (translate 2 0 (4, 8)));
  test "translate by negative distances @ task 1" (fun () ->
    assert_point (1, -2) (translate (-3) (-10) (4, 8)));
  test "use a translation twice @ task 1" (fun () ->
    let move = translate 2 5 in
    assert_point (4, 10) (move (move (0, 0))));

  test "scale a point @ task 2" (fun () ->
    assert_point (12, -6) (scale 2 2 (6, -3)));
  test "scale by different factors @ task 2" (fun () ->
    assert_point (12, -15) (scale 2 5 (6, -3)));
  test "use a scaling twice @ task 2" (fun () ->
    let grow = scale 3 1 in
    assert_point (9, 1) (grow (grow (1, 1))));

  test "transform a triangle @ task 3" (fun () ->
    assert_shape [(0, 0); (0, 4); (3, 0)]
      (transform_shape mirror [(0, 0); (4, 0); (0, 3)]));
  test "transform a shape without points @ task 3" (fun () ->
    assert_shape [] (transform_shape mirror []));
  test "use a transformation for two shapes @ task 3" (fun () ->
    let mirror_shape = transform_shape mirror in
    assert_shape [(2, 1)] (mirror_shape [(1, 2)]);
    assert_shape [(4, 3); (6, 5)] (mirror_shape [(3, 4); (5, 6)]));

  test "combine two transformations @ task 4" (fun () ->
    let move_up (x, y) = (x, y + 10) in
    assert_point (12, 1) (combine move_up mirror (1, 2)));
  test "combine them in the other order @ task 4" (fun () ->
    let move_up (x, y) = (x, y + 10) in
    assert_point (2, 11) (combine mirror move_up (1, 2)));
  test "use a combination twice @ task 4" (fun () ->
    let move_up (x, y) = (x, y + 10) in
    let both = combine move_up mirror in
    assert_point (11, 12) (both (both (1, 2))));

  test "result inside the canvas @ task 5" (fun () ->
    assert_point (4, 3) (keep_on_canvas 10 10 mirror (3, 4)));
  test "result on the edges of the canvas @ task 5" (fun () ->
    assert_point (8, 6) (keep_on_canvas 8 6 mirror (6, 8));
    assert_point (0, 0) (keep_on_canvas 8 6 mirror (0, 0)));
  test "result too far to the right @ task 5" (fun () ->
    assert_point (1, 9) (keep_on_canvas 8 10 mirror (1, 9)));
  test "result too far up @ task 5" (fun () ->
    assert_point (9, 1) (keep_on_canvas 10 8 mirror (9, 1)));
  test "result too far to the left @ task 5" (fun () ->
    assert_point (1, 2)
      (keep_on_canvas 10 10 (fun (x, y) -> (x - 5, y)) (1, 2)));
  test "result too far down @ task 5" (fun () ->
    assert_point (1, 2)
      (keep_on_canvas 10 10 (fun (x, y) -> (x, y - 5)) (1, 2)));
  test "use a transformation until it reaches the edge @ task 5" (fun () ->
    let step = keep_on_canvas 10 10 (fun (x, y) -> (x + 4, y)) in
    assert_point (9, 0) (step (step (step (1, 0)))));
]

let () =
  run_test_tt_main ("coordinate transformation tests" >::: tests)
