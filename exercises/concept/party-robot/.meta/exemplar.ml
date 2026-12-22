open Base

let welcome name = Printf.sprintf "Welcome to my party, %s!" name

let happy_birthday name age =
  Printf.sprintf "Happy birthday %s! You are now %d years old!" name age

let guest_line name table = Printf.sprintf "%-12s|%4d" name table

let assign_table name table seatmate direction distance =
  Printf.sprintf
    "%s\n\
     You have been assigned to table %03d. \
     Your table is %s, exactly %.1f meters from here.\n\
     You will be sitting next to %s."
    (welcome name) table direction distance seatmate
