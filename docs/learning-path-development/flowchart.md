# Concept tree for the OCaml syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `polymorphic-variants`, `gadts`, `objects`, `effects`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

conditionals -->|strings| strings["log-levels"]
style strings fill:#0f0

strings -->|string-formatting| string-formatting["party-robot"]
style string-formatting fill:#0f0

strings -->|pattern-matching| pattern-matching["blackjack"]
style pattern-matching fill:#0f0

pattern-matching -->|options| options["pizza-slices"]
style options fill:#0f0

pattern-matching -->|tuples| tuples["tisbury-treasure-hunt"]
style tuples fill:#0f0

pattern-matching -->|variants| variants["valentines-day"]
style variants fill:#0f0

options -->|lists| lists["tracks-on-tracks-on-tracks"]
style lists fill:#0f0

lists -->|recursion| recursion["bird-count"]
style recursion fill:#0f0

recursion -->|tail-recursion| tail-recursion["pipers-pie"]
style tail-recursion fill:#0f0

variants -->|recursive-variants| recursive-variants["pizza-pricing"]
recursion -->|recursive-variants| recursive-variants["pizza-pricing"]
style recursive-variants fill:#0f0

lists -->|records| records["bandwagoner"]
tuples -->|records| records["bandwagoner"]
style records fill:#0f0

recursion -->|higher-order-functions| higher-order-functions["cheese-club"]
style higher-order-functions fill:#0f0

higher-order-functions -->|chars| chars["squeaky-clean"]
style chars fill:#0f0

higher-order-functions -->|currying| currying["coordinate-transformation"]
tuples -->|currying| currying["coordinate-transformation"]
style currying fill:#0f0

currying -->|pipelines| pipelines["high-school-sweetheart"]
string-formatting -->|pipelines| pipelines["high-school-sweetheart"]
style pipelines fill:#0f0

currying -->|folds| folds["librarians-ledger"]
style folds fill:#0f0

records -->|comparison| comparison["blorkemon-cards"]
higher-order-functions -->|comparison| comparison["blorkemon-cards"]
style comparison fill:#0f0

records -->|labelled-arguments| labelled-arguments["wine-cellar"]
variants -->|labelled-arguments| labelled-arguments["wine-cellar"]
higher-order-functions -->|labelled-arguments| labelled-arguments["wine-cellar"]
style labelled-arguments fill:#0f0

labelled-arguments -->|optional-arguments| optional-arguments["lillys-lasagna-leftovers"]
style optional-arguments fill:#0f0

variants -->|results| results["password-checker"]
chars -->|results| results["password-checker"]
style results fill:#0f0

results -->|binding-operators| binding-operators["go"]
records -->|binding-operators| binding-operators["go"]
style binding-operators fill:#0f0

results -->|exceptions| exceptions["calculator-conundrum"]
string-formatting -->|exceptions| exceptions["calculator-conundrum"]
style exceptions fill:#0f0

options -->|references| references["election-day"]
tuples -->|references| references["election-day"]
style references fill:#0f0

references -->|mutable-fields| mutable-fields["jedliks-toys"]
records -->|mutable-fields| mutable-fields["jedliks-toys"]
style mutable-fields fill:#0f0

references -->|arrays| arrays["elyses-enchantments"]
folds -->|arrays| arrays["elyses-enchantments"]
style arrays fill:#0f0

arrays -->|loops| loops["bird-watcher"]
style loops fill:#0f0

folds -->|maps| maps["top-scorers"]
style maps fill:#0f0

maps -->|sets| sets["gotta-snatch-em-all"]
style sets fill:#0f0

maps -->|hash-tables| hash-tables["gross-store"]
references -->|hash-tables| hash-tables["gross-store"]
comparison -->|hash-tables| hash-tables["gross-store"]
style hash-tables fill:#0f0

higher-order-functions -->|sequences| sequences["lucas-numbers"]
tuples -->|sequences| sequences["lucas-numbers"]
style sequences fill:#0f0

lists -->|randomness| randomness["captains-log"]
string-formatting -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

records -->|type-parameters| type-parameters["treasure-chest"]
variants -->|type-parameters| type-parameters["treasure-chest"]
higher-order-functions -->|type-parameters| type-parameters["treasure-chest"]
style type-parameters fill:#0f0

records -->|modules| modules["red-vs-blue-darwin-style"]
style modules fill:#0f0

modules -->|abstract-types| abstract-types["secure-treasure-chest"]
type-parameters -->|abstract-types| abstract-types["secure-treasure-chest"]
style abstract-types fill:#0f0

abstract-types -->|module-types| module-types["airport-robot"]
style module-types fill:#0f0

module-types -->|functors| functors["relic-keeper"]
folds -->|functors| functors["relic-keeper"]
style functors fill:#0f0
```
