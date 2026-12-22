# Introduction

## Folds

To *fold* a [list][concept-lists] is to combine all its elements into one result, step by step.
`List.fold` does this:

```ocaml
let sum numbers = List.fold numbers ~init:0 ~f:(fun total n -> total + n)
```

```ocaml
sum [3; 4; 5] (* => 12 *)
```

The value that is passed on from step to step is called the *accumulator*.

- `~init` is its first value.
- `~f` takes the accumulator and one element, in this order, and returns the new accumulator.

```text
total = 0   n = 3   gives 3
total = 3   n = 4   gives 7
total = 7   n = 5   gives 12
```

After the last element, the accumulator is the result.
For an empty list, the result is `~init`.

### Choosing the accumulator

The accumulator can have another type than the elements:

```ocaml
let count_letters words =
  List.fold words ~init:0 ~f:(fun count word -> count + String.length word)
```

```ocaml
count_letters ["to"; "be"; "or"; "not"] (* => 9 *)
```

To write a fold, ask what you have to know after each element to be able to go on.
If it is more than one thing, use a [tuple][concept-tuples]:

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
`Int.max` returns the larger of two integers.

### Folding without a start value

`List.reduce` starts with the first element of the list, so it needs no `~init`:

```ocaml
List.reduce [3; 9; 4] ~f:Int.max (* => Some 9 *)
List.reduce [] ~f:Int.max (* => None *)
```

It returns an [option][concept-options], since an empty list has no first element.

### Keeping the steps

`List.folding_map` returns a list with a result for each element.
Its function returns a tuple: the new accumulator, and the element of the result.

```ocaml
let number_lines lines =
  List.folding_map lines ~init:1 ~f:(fun number line ->
    (number + 1, Int.to_string number ^ ". " ^ line))
```

```ocaml
number_lines ["Milk"; "Eggs"] (* => ["1. Milk"; "2. Eggs"] *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
