open OUnit2
open Bird_watcher

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | OUnitTest.OUnit_failure _ as e -> raise e
    | Failure message -> assert_failure message
    | e -> assert_failure (Base.Exn.to_string e)

let print_option = function
  | None -> "None"
  | Some number -> "Some " ^ string_of_int number

let print_array numbers =
  "[|"
  ^ String.concat "; " (List.map string_of_int (Array.to_list numbers))
  ^ "|]"

let assert_int = assert_equal ~printer:string_of_int

let assert_option = assert_equal ~printer:print_option

let assert_array = assert_equal ~printer:print_array

let two_weeks = [|2; 5; 0; 7; 4; 1; 3; 0; 2; 5; 0; 1; 3; 1|]

let tests = [
  test "total of two weeks @ task 1" (fun () ->
    assert_int 34 (total_bird_count two_weeks));
  test "total of one day @ task 1" (fun () ->
    assert_int 9 (total_bird_count [|9|]));
  test "total of no days @ task 1" (fun () ->
    assert_int 0 (total_bird_count [||]));

  test "birds in the first week @ task 2" (fun () ->
    assert_int 22 (birds_in_week two_weeks 1));
  test "birds in the last week @ task 2" (fun () ->
    assert_int 12 (birds_in_week two_weeks 2));
  test "birds in a week in the middle @ task 2" (fun () ->
    assert_int 28
      (birds_in_week
         [|9; 0; 0; 0; 0; 0; 9; 1; 2; 3; 4; 5; 6; 7; 9; 0; 0; 0; 0; 0; 9|] 2));

  test "fix an even number of days @ task 3" (fun () ->
    let birds = [|2; 5; 0; 7; 4; 1|] in
    fix_bird_count_log birds;
    assert_array [|3; 5; 1; 7; 5; 1|] birds);
  test "fix an odd number of days @ task 3" (fun () ->
    let birds = [|2; 5; 0|] in
    fix_bird_count_log birds;
    assert_array [|3; 5; 1|] birds);
  test "fix no days @ task 3" (fun () ->
    let birds = [||] in
    fix_bird_count_log birds;
    assert_array [||] birds);

  test "days to reach a goal @ task 4" (fun () ->
    assert_option (Some 4) (days_to_reach two_weeks 10));
  test "days to reach a goal exactly @ task 4" (fun () ->
    assert_option (Some 4) (days_to_reach two_weeks 14));
  test "days to reach a goal on the last day @ task 4" (fun () ->
    assert_option (Some 14) (days_to_reach two_weeks 34));
  test "a goal that was not reached @ task 4" (fun () ->
    assert_option None (days_to_reach two_weeks 35));
  test "a goal without any days @ task 4" (fun () ->
    assert_option None (days_to_reach [||] 1));

  test "last day without birds @ task 5" (fun () ->
    assert_option (Some 10) (last_day_without_birds two_weeks));
  test "last day without birds is the first day @ task 5" (fun () ->
    assert_option (Some 0) (last_day_without_birds [|0; 3; 1|]));
  test "last day without birds is the last day @ task 5" (fun () ->
    assert_option (Some 2) (last_day_without_birds [|0; 3; 0|]));
  test "birds on every day @ task 5" (fun () ->
    assert_option None (last_day_without_birds [|1; 3; 1|]));
  test "last day without birds when there are no days @ task 5" (fun () ->
    assert_option None (last_day_without_birds [||]));
]

let () =
  run_test_tt_main ("bird watcher tests" >::: tests)
