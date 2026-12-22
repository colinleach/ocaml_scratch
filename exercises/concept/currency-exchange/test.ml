open OUnit2
open Currency_exchange

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_int = assert_equal ~printer:string_of_int

let assert_float =
  assert_equal ~cmp:(cmp_float ~epsilon:1e-9) ~printer:string_of_float

let tests = [
  test "exchange at a rate above one @ task 1" (fun () ->
    assert_float 83333.33333333333 (exchange_money 100000. 1.2));
  test "exchange at a high rate @ task 1" (fun () ->
    assert_float 70000. (exchange_money 700000. 10.));
  test "exchange at a rate below one @ task 1" (fun () ->
    assert_float 400. (exchange_money 100. 0.25));
  test "exchange an amount with a fraction @ task 1" (fun () ->
    assert_float 106.25 (exchange_money 127.5 1.2));

  test "change after spending a little @ task 2" (fun () ->
    assert_float 458000. (get_change 463000. 5000.));
  test "change with a fraction @ task 2" (fun () ->
    assert_float 7.5 (get_change 127.5 120.));
  test "no change after spending everything @ task 2" (fun () ->
    assert_float 0. (get_change 1250. 1250.));

  test "value of many large bills @ task 3" (fun () ->
    assert_int 1280000 (get_value_of_bills 10000 128));
  test "value of small bills @ task 3" (fun () ->
    assert_int 640 (get_value_of_bills 5 128));
  test "value of no bills @ task 3" (fun () ->
    assert_int 0 (get_value_of_bills 50 0));

  test "number of bills in an exact amount @ task 4" (fun () ->
    assert_int 3 (get_number_of_bills 60. 20));
  test "number of bills when some money is left @ task 4" (fun () ->
    assert_int 25 (get_number_of_bills 127.5 5));
  test "number of bills just below a whole number of them @ task 4" (fun () ->
    assert_int 1 (get_number_of_bills 99.9 50));
  test "number of bills in too small an amount @ task 4" (fun () ->
    assert_int 0 (get_number_of_bills 4.99 5));

  test "leftover smaller than one @ task 5" (fun () ->
    assert_float 0.1 (get_leftover_of_bills 10.1 10));
  test "leftover larger than one @ task 5" (fun () ->
    assert_float 7.5 (get_leftover_of_bills 127.5 20));
  test "no leftover @ task 5" (fun () ->
    assert_float 0. (get_leftover_of_bills 60. 20));
  test "everything left over @ task 5" (fun () ->
    assert_float 4.5 (get_leftover_of_bills 4.5 5));

  test "exchangeable value with large bills @ task 6" (fun () ->
    assert_int 80 (exchangeable_value 127.25 1.2 10 20));
  test "exchangeable value with small bills @ task 6" (fun () ->
    assert_int 95 (exchangeable_value 127.25 1.2 10 5));
  test "exchangeable value too small for one bill @ task 6" (fun () ->
    assert_int 0 (exchangeable_value 100000. 10.61 10 1000000));
  test "exchangeable value at a rate below one @ task 6" (fun () ->
    assert_int 13600 (exchangeable_value 1500. 0.1 10 100));
]

let () =
  run_test_tt_main ("currency exchange tests" >::: tests)
