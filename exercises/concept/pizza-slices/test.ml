open OUnit2
open Pizza_slices

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let print_option print = function
  | None -> "None"
  | Some x -> "Some " ^ print x

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let assert_int_option = assert_equal ~printer:(print_option string_of_int)

let assert_float_option =
  let cmp a b =
    match a, b with
    | Some x, Some y -> cmp_float ~epsilon:1e-9 x y
    | None, None -> true
    | _ -> false
  in
  assert_equal ~cmp ~printer:(print_option string_of_float)

let tests = [
  test "slice of a large pizza @ task 1" (fun () ->
    assert_float_option (Some 16.755160819145562)
      (slice_size (Some 16.) (Some 12)));
  test "whole pizza as one slice @ task 1" (fun () ->
    assert_float_option (Some 3.141592653589793)
      (slice_size (Some 2.) (Some 1)));
  test "pizza with no size @ task 1" (fun () ->
    assert_float_option (Some 0.) (slice_size (Some 0.) (Some 8)));
  test "missing diameter @ task 1" (fun () ->
    assert_float_option None (slice_size None (Some 8)));
  test "missing number of slices @ task 1" (fun () ->
    assert_float_option None (slice_size (Some 16.) None));
  test "both missing @ task 1" (fun () ->
    assert_float_option None (slice_size None None));
  test "negative diameter @ task 1" (fun () ->
    assert_float_option None (slice_size (Some (-16.)) (Some 8)));
  test "no slices @ task 1" (fun () ->
    assert_float_option None (slice_size (Some 16.) (Some 0)));
  test "negative number of slices @ task 1" (fun () ->
    assert_float_option None (slice_size (Some 16.) (Some (-8))));

  test "text with two numbers @ task 2" (fun () ->
    assert_float_option (Some 16.755160819145562)
      (slice_size_from_text "16" "12"));
  test "text for a diameter with a fraction @ task 2" (fun () ->
    assert_float_option (Some 4.908738521234052)
      (slice_size_from_text "12.5" "25"));
  test "text that is not a diameter @ task 2" (fun () ->
    assert_float_option None (slice_size_from_text "Pepperoni" "6"));
  test "text that is not a number of slices @ task 2" (fun () ->
    assert_float_option None (slice_size_from_text "16" "six"));
  test "empty text @ task 2" (fun () ->
    assert_float_option None (slice_size_from_text "" ""));
  test "text for a number of slices with a fraction @ task 2" (fun () ->
    assert_float_option None (slice_size_from_text "16" "7.5"));
  test "text for a negative diameter @ task 2" (fun () ->
    assert_float_option None (slice_size_from_text "-16" "8"));

  test "round a size up @ task 3" (fun () ->
    assert_int_option (Some 17) (rounded_size (Some 16.755)));
  test "round a size down @ task 3" (fun () ->
    assert_int_option (Some 14) (rounded_size (Some 14.25)));
  test "round no size @ task 3" (fun () ->
    assert_int_option None (rounded_size None));

  test "slice A is bigger @ task 4" (fun () ->
    assert_string "Slice A is bigger" (bigger_slice (Some 25.1) (Some 18.8)));
  test "slice B is bigger @ task 4" (fun () ->
    assert_string "Slice B is bigger" (bigger_slice (Some 20.1) (Some 21.2)));
  test "slices of the same size @ task 4" (fun () ->
    assert_string "Neither slice is bigger"
      (bigger_slice (Some 20.1) (Some 20.1)));
  test "only slice A has a size @ task 4" (fun () ->
    assert_string "Slice A is bigger" (bigger_slice (Some 25.1) None));
  test "only slice B has a size @ task 4" (fun () ->
    assert_string "Slice B is bigger" (bigger_slice None (Some 25.1)));
  test "neither slice has a size @ task 4" (fun () ->
    assert_string "Neither slice is bigger" (bigger_slice None None));
  test "a size of zero is bigger than no size @ task 4" (fun () ->
    assert_string "Slice A is bigger" (bigger_slice (Some 0.) None));
]

let () =
  run_test_tt_main ("pizza slices tests" >::: tests)
