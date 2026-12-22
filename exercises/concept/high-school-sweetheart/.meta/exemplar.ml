open Base

let first_letter name =
  name |> String.strip |> (fun stripped -> String.prefix stripped 1)

let initial name =
  name |> first_letter |> String.uppercase |> Printf.sprintf "%s."

let initials full_name =
  full_name
  |> String.split ~on:' '
  |> List.map ~f:initial
  |> String.concat ~sep:" "

let pair full_name1 full_name2 =
  Printf.sprintf
    {|     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     %s  +  %s     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *|}
    (initials full_name1) (initials full_name2)
