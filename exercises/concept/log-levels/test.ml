open OUnit2
open Log_levels

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let assert_string = assert_equal ~printer:(Printf.sprintf "%S")

let tests = [
  test "level of an error @ task 1" (fun () ->
    assert_string "ERROR" (log_level "[ERROR]: Disk full"));
  test "level of a warning @ task 1" (fun () ->
    assert_string "WARNING" (log_level "[WARNING]: Unsafe password"));
  test "level of an info line @ task 1" (fun () ->
    assert_string "INFO" (log_level "[INFO]: Timezone changed"));
  test "level when the message names another level @ task 1" (fun () ->
    assert_string "WARNING" (log_level "[WARNING]: Last ERROR not fixed"));

  test "message of an error @ task 2" (fun () ->
    assert_string "Stack overflow" (message "[ERROR]: Stack overflow"));
  test "message of a warning @ task 2" (fun () ->
    assert_string "Unsafe password" (message "[WARNING]: Unsafe password"));
  test "message of an info line @ task 2" (fun () ->
    assert_string "Timezone changed" (message "[INFO]: Timezone changed"));
  test "message with more colons and brackets @ task 2" (fun () ->
    assert_string "Moved [ERROR]: to line 4"
      (message "[INFO]: Moved [ERROR]: to line 4"));

  test "reformat an error @ task 3" (fun () ->
    assert_string "Segmentation fault (error)"
      (reformat "[ERROR]: Segmentation fault"));
  test "reformat a warning @ task 3" (fun () ->
    assert_string "Decreased performance (warning)"
      (reformat "[WARNING]: Decreased performance"));
  test "reformat an info line @ task 3" (fun () ->
    assert_string "Disk defragmented (info)"
      (reformat "[INFO]: Disk defragmented"));

  test "short format of an error @ task 4" (fun () ->
    assert_string "3:Invalid operation"
      (short_format "[ERROR]: Invalid operation"));
  test "short format of a warning @ task 4" (fun () ->
    assert_string "2:Disk almost full"
      (short_format "[WARNING]: Disk almost full"));
  test "short format of an info line @ task 4" (fun () ->
    assert_string "1:Operation completed"
      (short_format "[INFO]: Operation completed"));

  test "long format of an error @ task 5" (fun () ->
    assert_string "[ERROR]: Invalid operation"
      (long_format "3:Invalid operation"));
  test "long format of a warning @ task 5" (fun () ->
    assert_string "[WARNING]: Disk almost full"
      (long_format "2:Disk almost full"));
  test "long format of an info line @ task 5" (fun () ->
    assert_string "[INFO]: Operation completed"
      (long_format "1:Operation completed"));
  test "long format of a message with a colon @ task 5" (fun () ->
    assert_string "[INFO]: Backup: done at 3:15"
      (long_format "1:Backup: done at 3:15"));
]

let () =
  run_test_tt_main ("log levels tests" >::: tests)
