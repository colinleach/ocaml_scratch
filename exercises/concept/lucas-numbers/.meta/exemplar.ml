open Base

let make_sequence first second =
  Sequence.unfold ~init:(first, second) ~f:(fun (a, b) ->
    Some (a, (b, a + b)))

let lucas_numbers = make_sequence 2 1

let first_lucas_numbers count =
  Sequence.to_list (Sequence.take lucas_numbers count)

let lucas_number position = Sequence.nth_exn lucas_numbers position

let lucas_numbers_below limit =
  Sequence.to_list (Sequence.take_while lucas_numbers ~f:(fun n -> n < limit))

let even_lucas_numbers count =
  let even = Sequence.filter lucas_numbers ~f:(fun n -> n % 2 = 0) in
  Sequence.to_list (Sequence.take even count)
