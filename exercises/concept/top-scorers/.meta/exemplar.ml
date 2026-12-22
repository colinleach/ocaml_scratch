open Base

type goals = int Map.M(String).t

let add_goal goals player =
  Map.update goals player ~f:(function
    | None -> 1
    | Some count -> count + 1)

let count_goals scorers =
  List.fold scorers ~init:(Map.empty (module String)) ~f:add_goal

let top_scorers goals threshold =
  Map.filter goals ~f:(fun count -> count >= threshold)

let format_line (player, count) = player ^ ": " ^ Int.to_string count

let format_player goals player =
  let count = Option.value (Map.find goals player) ~default:0 in
  format_line (player, count)

let format_players goals =
  String.concat ~sep:", " (List.map (Map.to_alist goals) ~f:format_line)

let combine_games goals1 goals2 =
  Map.merge_skewed goals1 goals2 ~combine:(fun ~key:_ count1 count2 ->
    count1 + count2)
