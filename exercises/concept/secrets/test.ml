open OUnit2
open Secrets

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let assert_int = assert_equal ~printer:string_of_int

let assert_bool = assert_equal ~printer:string_of_bool

(* A number that starts with 0x is written in base 16, where each digit stands
   for four bits. *)
let tests = [
  test "shift back by two places @ task 1" (fun () ->
    assert_int 0b0010 (shift_back 0b1001 2));
  test "shift back by no places @ task 1" (fun () ->
    assert_int 0b1001 (shift_back 0b1001 0));
  test "shift back until nothing is left @ task 1" (fun () ->
    assert_int 0 (shift_back 0b1001 4));
  test "shift back a large value @ task 1" (fun () ->
    assert_int 0x23 (shift_back 0x2391 8));
  test "zeros come in on the left of a negative value @ task 1" (fun () ->
    assert_int 1 (shift_back (-1) 62));

  test "set some bits @ task 2" (fun () ->
    assert_int 0b0111 (set_bits 0b0110 0b0101));
  test "set bits that are set already @ task 2" (fun () ->
    assert_int 0b0110 (set_bits 0b0110 0b0010));
  test "set no bits @ task 2" (fun () ->
    assert_int 0b0110 (set_bits 0b0110 0));
  test "set bits of a large value @ task 2" (fun () ->
    assert_int 0xFFF5 (set_bits 0x5555 0xFAA0));

  test "flip some bits @ task 3" (fun () ->
    assert_int 0b1001 (flip_bits 0b1100 0b0101));
  test "flip no bits @ task 3" (fun () ->
    assert_int 0b1100 (flip_bits 0b1100 0));
  test "flip every bit that is set @ task 3" (fun () ->
    assert_int 0 (flip_bits 0b1100 0b1100));
  test "flip bits of a large value @ task 3" (fun () ->
    assert_int 0xAFF5 (flip_bits 0x5555 0xFAA0));

  test "clear some bits @ task 4" (fun () ->
    assert_int 0b0010 (clear_bits 0b0110 0b0101));
  test "clear bits that are clear already @ task 4" (fun () ->
    assert_int 0b0110 (clear_bits 0b0110 0b1001));
  test "clear no bits @ task 4" (fun () ->
    assert_int 0b0110 (clear_bits 0b0110 0));
  test "clear bits of a large value @ task 4" (fun () ->
    assert_int 0x0555 (clear_bits 0x5555 0xFAA0));

  test "bit that is set @ task 5" (fun () ->
    assert_bool true (is_bit_set 0b0101 2));
  test "bit that is not set @ task 5" (fun () ->
    assert_bool false (is_bit_set 0b0101 1));
  test "rightmost bit @ task 5" (fun () ->
    assert_bool true (is_bit_set 0b0101 0));
  test "bit to the left of the whole value @ task 5" (fun () ->
    assert_bool false (is_bit_set 0b0101 10));
  test "leftmost bit of a negative value @ task 5" (fun () ->
    assert_bool true (is_bit_set (-1) 62));
]

let () =
  run_test_tt_main ("secrets tests" >::: tests)
