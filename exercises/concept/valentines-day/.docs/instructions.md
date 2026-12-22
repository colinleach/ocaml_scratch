# Instructions

It is Valentine's Day, and you and your partner want to do something nice together.
Your partner has many ideas, and is waiting to hear what you think of them.

These types are already defined for you, in both files of the exercise:

```ocaml
type approval =
  | Yes
  | No
  | Maybe

type cuisine =
  | Korean
  | Turkish

type genre =
  | Crime
  | Horror
  | Romance
  | Thriller

type activity =
  | Board_game
  | Chill
  | Movie of genre
  | Restaurant of cuisine
  | Walk of int
```

An `activity` is one of your partner's ideas.
The number that belongs to a `Walk` is its distance in kilometers.

## 1. Answer your partner

Define the function `answer`, of type `approval -> string`.
It takes what you think of an idea, and returns what you say:

| Approval | Answer                     |
| -------- | -------------------------- |
| `Yes`    | `"Yes, please!"`           |
| `No`     | `"No, thank you."`         |
| `Maybe`  | `"Let me think about it."` |

```ocaml
answer Maybe (* => "Let me think about it." *)
```

## 2. Rate an activity

Define the function `rate_activity`, of type `activity -> approval`.
It takes one of your partner's ideas, and returns what you think of it:

- playing a board game: no;
- chilling out: no;
- watching a movie: yes if it is a romance, otherwise no;
- going to a restaurant: yes if the food is Korean, maybe if it is Turkish;
- taking a walk: yes if it is less than 3 kilometers, maybe if it is less than 5 kilometers, otherwise no.

```ocaml
rate_activity (Restaurant Turkish) (* => Maybe *)
rate_activity (Walk 2) (* => Yes *)
```

## 3. Describe an activity

To remember all the ideas, you want to write them down.

Define the function `describe_activity`, of type `activity -> string`.
It takes an activity, and returns a description like one of these:

| Activity            | Description              |
| ------------------- | ------------------------ |
| `Board_game`        | `"Play a board game"`    |
| `Chill`             | `"Chill out"`            |
| `Movie Horror`      | `"Watch a horror movie"` |
| `Restaurant Korean` | `"Eat Korean food"`      |
| `Walk 4`            | `"Walk 4 km"`            |

The genre is in lower case, and the cuisine starts with a capital letter.

```ocaml
describe_activity (Movie Crime) (* => "Watch a crime movie" *)
describe_activity (Restaurant Turkish) (* => "Eat Turkish food" *)
```

## 4. Suggest something else

When you do not like an idea, you can suggest something similar that you like better:

- instead of a board game or chilling out, a walk of 2 kilometers;
- instead of any movie, a romance;
- instead of any restaurant, one with Korean food;
- instead of a walk, a walk of half the distance, in whole kilometers, rounded down.

Define the function `suggest_instead`, of type `activity -> activity`.
It takes an activity, and returns the one to suggest instead.

```ocaml
suggest_instead (Movie Horror) (* => Movie Romance *)
suggest_instead (Walk 7) (* => Walk 3 *)
```
