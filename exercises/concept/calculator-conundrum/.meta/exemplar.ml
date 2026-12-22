open Base

exception Missing_operation
exception Unknown_operation of string

let rec sum = function
  | [] -> 0
  | first :: rest -> first + sum rest

let average = function
  | [] -> failwith "no numbers"
  | numbers -> sum numbers / List.length numbers

let evaluate a b operation =
  match operation with
  | "+" -> a + b
  | "*" -> a * b
  | "/" -> a / b
  | "" -> raise Missing_operation
  | other -> raise (Unknown_operation other)

let calculate a b operation =
  match evaluate a b operation with
  | result -> Printf.sprintf "%d %s %d = %d" a operation b result
  | exception Division_by_zero -> "Division by zero is not allowed."

let try_calculate a b operation =
  try Ok (calculate a b operation) with
  | Missing_operation -> Error "Which operation?"
  | Unknown_operation other -> Error ("I do not know " ^ other)
