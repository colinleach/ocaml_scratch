open OUnit2
open Pizza_pricing

(* Turns an exception into a failure of one test, so that the others still
   show their results. *)
let test name f =
  name >:: fun _ ->
    try f () with
    | Failure message -> assert_failure message
    | (Not_found | Invalid_argument _ | Division_by_zero | Stack_overflow
      | Match_failure _ | Assert_failure _) as e ->
      assert_failure (Printexc.to_string e)

let rec pizza_name = function
  | Margherita -> "Margherita"
  | Caprese -> "Caprese"
  | Formaggio -> "Formaggio"
  | Extra_sauce pizza -> "Extra_sauce (" ^ pizza_name pizza ^ ")"
  | Extra_toppings pizza -> "Extra_toppings (" ^ pizza_name pizza ^ ")"

let assert_int = assert_equal ~printer:string_of_int

let assert_pizza = assert_equal ~printer:pizza_name

let tests = [
  test "price of a Margherita @ task 1" (fun () ->
    assert_int 7 (pizza_price Margherita));
  test "price of a Caprese @ task 1" (fun () ->
    assert_int 9 (pizza_price Caprese));
  test "price of a Formaggio @ task 1" (fun () ->
    assert_int 10 (pizza_price Formaggio));
  test "price with extra sauce @ task 1" (fun () ->
    assert_int 10 (pizza_price (Extra_sauce Caprese)));
  test "price with extra toppings @ task 1" (fun () ->
    assert_int 9 (pizza_price (Extra_toppings Margherita)));
  test "price with several extras @ task 1" (fun () ->
    assert_int 15
      (pizza_price
         (Extra_toppings (Extra_sauce (Extra_toppings Formaggio)))));

  test "price of an empty order @ task 2" (fun () ->
    assert_int 0 (order_price []));
  test "price of an order of one pizza @ task 2" (fun () ->
    assert_int 12 (order_price [Extra_toppings Margherita]));
  test "price of an order of two pizzas @ task 2" (fun () ->
    assert_int 19 (order_price [Margherita; Formaggio]));
  test "price of an order of three pizzas @ task 2" (fun () ->
    assert_int 27
      (order_price [Margherita; Extra_sauce Formaggio; Caprese]));
  test "price of a large order @ task 2" (fun () ->
    assert_int 81
      (order_price
         [ Margherita; Caprese; Extra_toppings Caprese; Formaggio;
           Extra_sauce Caprese; Formaggio; Caprese; Margherita;
           Extra_sauce Margherita ]));

  test "toppings on a plain pizza @ task 3" (fun () ->
    assert_int 0 (count_toppings Caprese));
  test "toppings on a pizza with extra sauce @ task 3" (fun () ->
    assert_int 0 (count_toppings (Extra_sauce Margherita)));
  test "extra toppings once @ task 3" (fun () ->
    assert_int 1 (count_toppings (Extra_toppings Formaggio)));
  test "extra toppings three times, with sauce between them @ task 3"
    (fun () ->
    assert_int 3
      (count_toppings
         (Extra_toppings
            (Extra_sauce (Extra_toppings (Extra_toppings Margherita))))));

  test "remove sauce from a plain pizza @ task 4" (fun () ->
    assert_pizza Formaggio (remove_sauce Formaggio));
  test "remove sauce once @ task 4" (fun () ->
    assert_pizza Caprese (remove_sauce (Extra_sauce Caprese)));
  test "remove sauce twice @ task 4" (fun () ->
    assert_pizza Caprese (remove_sauce (Extra_sauce (Extra_sauce Caprese))));
  test "remove sauce under extra toppings @ task 4" (fun () ->
    assert_pizza
      (Extra_toppings (Extra_toppings Margherita))
      (remove_sauce
         (Extra_toppings (Extra_sauce (Extra_toppings Margherita)))));
]

let () =
  run_test_tt_main ("pizza pricing tests" >::: tests)
