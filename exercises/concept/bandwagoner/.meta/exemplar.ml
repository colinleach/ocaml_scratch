open Base

type coach = { name : string; former_player : bool }
type stats = { wins : int; losses : int }
type team = { name : string; coach : coach; stats : stats }

let create_coach name former_player = { name; former_player }

let create_stats wins losses = { wins; losses }

let create_team name coach stats = { name; coach; stats }

let replace_coach team coach = { team with coach }

let add_win team =
  { team with stats = { team.stats with wins = team.stats.wins + 1 } }

let is_same_coach (coach1 : coach) (coach2 : coach) =
  String.equal coach1.name coach2.name
  && Bool.equal coach1.former_player coach2.former_player

let is_same_stats stats1 stats2 =
  stats1.wins = stats2.wins && stats1.losses = stats2.losses

let is_same_team team1 team2 =
  String.equal team1.name team2.name
  && is_same_coach team1.coach team2.coach
  && is_same_stats team1.stats team2.stats

let root_for_team { name; coach; stats } =
  String.equal coach.name "Gregg Popovich"
  || coach.former_player
  || String.equal name "Chicago Bulls"
  || stats.wins >= 60
  || stats.losses > stats.wins
