# Instructions

You are the manager of a fancy restaurant with a large wine cellar.
Many of your guests know a lot about wine, and finding the right bottle for them is not easy.
You decide to write some functions that help them to choose.

These types are already defined for you, in both files of the exercise:

```ocaml
type color =
  | Red
  | White
  | Rose

type wine = { name : string; year : int; country : string; color : color }
```

The examples below use this small cellar:

```ocaml
let chardonnay = { name = "Chardonnay"; year = 2015; country = "Italy"; color = White }
let pinot_noir = { name = "Pinot noir"; year = 2016; country = "France"; color = Red }
let barolo = { name = "Barolo"; year = 2013; country = "Italy"; color = Red }
let cellar = [chardonnay; pinot_noir; barolo]
```

Each function takes a list of wines first, without a label.
All the other arguments have labels.
The wines in a result are always in the same order as in the list.

## 1. Find the wines of a color

Define the function `wines_of_color`, of type `wine list -> color:color -> wine list`.
It takes a list of wines and a color, and returns the wines of that color.
`=` does not work on colors, so you need a small function that compares two of them.

`wines_of_color cellar ~color:Red` returns `[pinot_noir; barolo]`.

## 2. Find the wines from a country

Define the function `wines_from_country`, of type `wine list -> country:string -> wine list`.
It takes a list of wines and a country, and returns the wines from that country.

`wines_from_country cellar ~country:"Italy"` returns `[chardonnay; barolo]`.

## 3. Find the wines from a range of years

Define the function `wines_from_years`, of type `wine list -> first:int -> last:int -> wine list`.
It takes a list of wines, and the first and the last year of a range.
It returns the wines from those two years, and from the years between them.

`wines_from_years cellar ~first:2013 ~last:2015` returns `[chardonnay; barolo]`.

## 4. Find the wines of a color from a country

Define the function `find_wines`, of type `wine list -> color:color -> country:string -> wine list`.
It takes a list of wines, a color and a country, and returns the wines of that color from that country.

`find_wines cellar ~color:Red ~country:"Italy"` returns `[barolo]`.

## 5. List the names of some wines

Some guests have very special wishes, so you want one function that works for any condition.

Define the function `names_of_wines`, of type `wine list -> condition:(wine -> bool) -> string list`.
It takes a list of wines, and a function that tells whether a wine is wanted.
It returns the names of the wines for which this function returns `true`.

```ocaml
names_of_wines cellar ~condition:(fun wine -> wine.year < 2016) (* => ["Chardonnay"; "Barolo"] *)
```
