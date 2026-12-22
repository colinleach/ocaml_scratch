# About

To *fold* a [list][concept-lists] is to combine all its elements into one result, step by step.
The sum of a list is the classic example.

Compare these two functions, written with an accumulator, as in the [Tail Recursion concept][concept-tail-recursion]:

```ocaml
let sum numbers =
  let rec loop total remaining =
    match remaining with
    | [] -> total
    | first :: rest -> loop (total + first) rest
  in
  loop 0 numbers

let join strings =
  let rec loop text remaining =
    match remaining with
    | [] -> text
    | first :: rest -> loop (text ^ first) rest
  in
  loop "" strings
```

Only two things are different: the start value, and what happens to the accumulator at each element.
`List.fold` does everything else, and takes these two as arguments:

```ocaml
let sum numbers = List.fold numbers ~init:0 ~f:(fun total n -> total + n)
let join strings = List.fold strings ~init:"" ~f:(fun text s -> text ^ s)
```

```ocaml
sum [3; 4; 5] (* => 12 *)
join ["a"; "b"; "c"] (* => "abc" *)
```

## How it works

`~init` is the first value of the accumulator.
`~f` takes the accumulator and one element, in this order, and returns the new accumulator.
After the last element, the accumulator is the result.

```text
List.fold [3; 4; 5] ~init:0 ~f:(fun total n -> total + n)

total = 0   n = 3   gives 3
total = 3   n = 4   gives 7
total = 7   n = 5   gives 12
```

The result for an empty list is `~init`.

An operator can take the place of the function, so the sum is also `List.fold numbers ~init:0 ~f:( + )`.

## Choosing the accumulator

The type of the accumulator can be different from that of the elements.
This one counts letters in a list of strings:

```ocaml
let count_letters words =
  List.fold words ~init:0 ~f:(fun count word -> count + String.length word)
```

```ocaml
count_letters ["to"; "be"; "or"; "not"] (* => 9 *)
```

It can be a list, which comes out backwards, as it does with recursion:

```ocaml
List.fold [1; 2; 3] ~init:[] ~f:(fun reversed n -> n :: reversed) (* => [3; 2; 1] *)
```

To write a fold, ask what you have to know after each element to be able to go on.
That is the accumulator.

### More than one thing to remember

If you need to know several things, use a [tuple][concept-tuples].
A function can take it apart in its parameter, and often the final result is only one part:

```ocaml
let longest_run numbers =
  let (_, longest) =
    List.fold numbers ~init:(0, 0) ~f:(fun (current, longest) n ->
      let current = if n > 0 then current + 1 else 0 in
      (current, Int.max longest current))
  in
  longest
```

```ocaml
longest_run [5; 0; 2; 7; 1; 0; 4] (* => 3 *)
```

This finds the longest series of positive numbers.
`current` is the length of the series that is going on, and `longest` the best so far.

## Folding without a start value

Sometimes there is no good start value, as for the largest number in a list.
`List.reduce` starts with the first element instead:

```ocaml
List.reduce [3; 9; 4] ~f:Int.max (* => Some 9 *)
List.reduce [] ~f:Int.max (* => None *)
```

It returns an [option][concept-options], since an empty list has no first element.
The result has the same type as the elements.

## Keeping the steps

`List.folding_map` returns a list with a result for each element, as `List.map` does, but it also carries an accumulator.
Its function returns a tuple: the new accumulator, and the element of the result.

```ocaml
let number_lines lines =
  List.folding_map lines ~init:1 ~f:(fun number line ->
    (number + 1, Int.to_string number ^ ". " ^ line))
```

```ocaml
number_lines ["Milk"; "Eggs"] (* => ["1. Milk"; "2. Eggs"] *)
```

For running totals, the two parts of the tuple are the same:

```ocaml
List.folding_map [3; 4; 5] ~init:0 ~f:(fun total n -> (total + n, total + n)) (* => [3; 7; 12] *)
```

`List.fold_map` returns the last accumulator too.

## Special folds

Many functions are folds with a name of their own, such as `List.count`, `List.exists`, `List.length` and `String.concat`.
Use them where they fit, since the name tells the reader what happens.

`List.sum` adds up the results of a function.
Its first argument says which kind of number to add:

```ocaml
List.sum (module Int) ["to"; "be"] ~f:String.length (* => 4 *)
List.sum (module Float) [1.5; 2.] ~f:Fn.id (* => 3.5 *)
```

`(module Int)` gives the module `Int` itself as an argument.
`Fn.id` returns its argument unchanged.

## From the other end

`List.fold` goes from left to right.
`List.fold_right` goes from right to left, and its function takes the element first and the accumulator second:

```ocaml
List.fold_right [1; 2; 3] ~init:[] ~f:(fun n rest -> (10 * n) :: rest) (* => [10; 20; 30] *)
```

It is handy for building a list in the right order, but `List.map` is usually better still.

## Stopping early

`List.fold` always goes through the whole list.
`List.fold_result` stops when its function returns an `Error`, from the [Results concept][concept-results]:

```ocaml
let add_positive total n = if n < 0 then Error "negative" else Ok (total + n)
```

```ocaml
List.fold_result [1; 2; 3] ~init:0 ~f:add_positive (* => Ok 6 *)
List.fold_result [1; -2; 3] ~init:0 ~f:add_positive (* => Error "negative" *)
```

`List.fold_until` is a more general version.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
[concept-tail-recursion]: https://exercism.org/tracks/ocaml/concepts/tail-recursion
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
