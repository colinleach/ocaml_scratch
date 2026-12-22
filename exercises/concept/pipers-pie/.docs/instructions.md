# Instructions

Piper is an avid pie baker.

No one knows whether she took up pie baking because of her name, or changed her name to match her hobby.
The second seems unlikely, but you see, Piper is absolutely fascinated by pies.
She is always tinkering in the kitchen, tweaking her recipes and improving her craft, to the delight of her friends.

Her latest interest is to bake pies as circular as possible, to the point of mathematical perfection, with the help of her favorite number: π.

Piper found a delightful formula that calculates π one term at a time, the [Newton/Euler Convergence Transformation][web-mathworld-pi]:

```text
π / 2 = sum for k from 0 to infinity of k! / (2k + 1)!!
```

Help Piper bake her mathematically perfect pie by calculating π.

Write each function with tail recursion: every call that a function makes to itself should be a tail call.
The tests cannot check this for you.

## 1. Factorial

The first task is a warm-up.
The factorial of `n`, usually written `n!`, is defined like this:

```text
0! = 1
n! = 1 × 2 × 3 × ... × n
```

Define the function `factorial`, of type `int -> int`.
It takes a number that is not negative, and returns its factorial.

```ocaml
factorial 4 (* => 24 *)
```

## 2. Double factorial

The double factorial of `n`, usually written `n!!`, multiplies only every second number:

```text
0!! = 1
n!! = 1 × 3 × 5 × ... × n, for odd n
n!! = 2 × 4 × 6 × ... × n, for even n
```

Define the function `double_factorial`, of type `int -> int`.
It takes a number that is not negative, and returns its double factorial.

```ocaml
double_factorial 5 (* => 15 *)
double_factorial 6 (* => 48 *)
```

## 3. Calculate π

Define the function `pipers_pi`, of type `int -> float`.
It takes a limit, which is not negative, and approximates π.
To do this, it adds up the terms of the formula for `k` from 0 to the limit, in place of infinity, and doubles the total.

With a limit of 0, there is only the term for `k` = 0:

```text
π / 2 ≈ 0! / (2 × 0 + 1)!!
      = 0! / 1!!
      = 1 / 1
      = 1
π     ≈ 2
```

Each extra term improves the approximation.
With a limit of 1, the total is 1 + 1/3, and doubling it gives 8/3.

```ocaml
pipers_pi 0 (* => 2. *)
pipers_pi 1 (* => 2.66666666666666652 *)
```

The tests go up to a limit of 15.
Beyond that, the double factorials are too large for an `int`.

## 4. Show how π gets better

Piper wants to see how the approximation improves with each term.

Define the function `approximations`, of type `int -> float list`.
It takes a limit, which is not negative, and returns the approximation of π for each limit from 0 up to this one, in that order.

```ocaml
approximations 1 (* => [2.; 2.66666666666666652] *)
```

[web-mathworld-pi]: https://mathworld.wolfram.com/PiFormulas.html
