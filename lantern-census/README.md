# Lantern Census

An eighty-six-floor Godot 4 slice.  The guild pays for the map you carry out. Oil is the turn budget. The cellar is the first floor. The cistern is the next one. The cloister is the third. The crypt is the fourth. The ossuary is the fifth. The reliquary is the sixth. The undercroft is the seventh. The well house is the eighth. The scriptorium is the ninth. The binding is the tenth. The chart room is the eleventh. The bell loft is the twelfth. The clock room is the thirteenth. The font is the fourteenth. The apse is the fifteenth. The choir is the sixteenth. The rood is the seventeenth. The crossing is the eighteenth. The transept is the nineteenth. The ambulatory is the twentieth. The chevet is the twenty-first. The retrochoir is the twenty-second. The lady chapel is the twenty-third. The feretory is the twenty-fourth. The chantry is the twenty-fifth. The sacristy is the twenty-sixth. The pyx chamber is the twenty-seventh. The aumbry is the twenty-eighth. The piscina is the twenty-ninth. The sedilia is the thirtieth. The credence is the thirty-first. The reredos is the thirty-second. The predella is the thirty-third. The dossal is the thirty-fourth. The retable is the thirty-fifth. The tester is the thirty-sixth. The riddel is the thirty-seventh. The frontal is the thirty-eighth. The pall is the thirty-ninth. The herse is the fortieth. The catafalque is the forty-first. The bier is the forty-second. The cerecloth is the forty-third. The hearse is the forty-fourth. The shroud is the forty-fifth. The pyre is the forty-sixth. The cenotaph is the forty-seventh. The winding is the forty-eighth. The charnel is the forty-ninth. The sepulchre is the fiftieth. The vault is the fifty-first, with its own layout and its own census. The cairn is the fifty-second, with its own layout and its own census. The columbarium is the fifty-third, with its own layout and its own census. The loculus is the fifty-fourth, with its own layout and its own census. The arcosolium is the fifty-fifth, with its own layout and its own census. The cubiculum is the fifty-sixth, with its own layout and its own census. The hypogeum is the fifty-seventh, with its own layout and its own census. The catacomb is the fifty-eighth, with its own layout and its own census. The mausoleum is the fifty-ninth, with its own layout and its own census. The tumulus is the sixtieth, with its own layout and its own census. The barrow is the sixty-first, with its own layout and its own census. The dolmen is the sixty-second, with its own layout and its own census. The cromlech is the sixty-third, with its own layout and its own census. The menhir is the sixty-fourth, with its own layout and its own census. The trilithon is the sixty-fifth, with its own layout and its own census. The monolith is the sixty-sixth, with its own layout and its own census. The orthostat is the sixty-seventh, with its own layout and its own census. The cist is the sixty-eighth, with its own layout and its own census. The kistvaen is the sixty-ninth, with its own layout and its own census. The peristalith is the seventieth, with its own layout and its own census. The gallerygrave is the seventy-first, with its own layout and its own census. The passagegrave is the seventy-second, with its own layout and its own census. The longbarrow is the seventy-third, with its own layout and its own census. The courtcairn is the seventy-fourth, with its own layout and its own census. The wedgegrave is the seventy-fifth, with its own layout and its own census. The portaltomb is the seventy-sixth, with its own layout and its own census. The hunebed is the seventy-seventh, with its own layout and its own census. The chamberedcairn is the seventy-eighth, with its own layout and its own census. The stalledcairn is the seventy-ninth, with its own layout and its own census. The heelcairn is the eightieth, with its own layout and its own census. The ringcairn is the eighty-first, with its own layout and its own census. The boulderburial is the eighty-second, with its own layout and its own census. The entrancegrave is the eighty-third, with its own layout and its own census. The courtgrave is the eighty-fourth, with its own layout and its own census. The quoit is the eighty-fifth, with its own layout and its own census. The clava is the eighty-sixth, with its own layout and its own census.

## Play

Requires Godot 4.7 (the `godot` binary on `PATH`). From the repository root:

```
godot --path lantern-census
```

## Tests

Headless, and the process exits non-zero if a check fails. From the repository root:

```
godot --headless --path lantern-census -s res://tests/run_tests.gd
```

## Town

Two stops sit on one street.

- The outfitter sells one larger oil flask. The purse starts at 0, so the first descent cannot buy it and is played on the small flask.
- The guild clerk turns in the sheet from a lift extract and shows the payout split into corridors, hazards, and that floor's ring.

Restart, on the town screen, clears the purse, every census, and puts the small flask back.

The single instruction line in town is:

> Arrows turn and step, Q and E strafe, M marks the tile you face, and Space waits out the warden's swing.

Town opens the floor select. It does not drop you straight down a shaft.

## Floor select

The Cellar, the Cistern, the Cloister, the Crypt, the Ossuary, the Reliquary, the Undercroft, the Well House, the Scriptorium, the Binding, the Chart Room, the Bell Loft, the Clock Room, the Font, the Apse, the Choir, the Rood, the Crossing, the Transept, the Ambulatory, the Chevet, the Retrochoir, the Lady Chapel, the Feretory, the Chantry, the Sacristy, the Pyx Chamber, the Aumbry, the Piscina, the Sedilia, the Credence, the Reredos, the Predella, the Dossal, the Retable, the Tester, the Riddel, the Frontal, the Pall, the Herse, the Catafalque, the Bier, the Cerecloth, the Hearse, the Shroud, the Pyre, the Cenotaph, the Winding, the Charnel, the Sepulchre, the Vault, the Cairn, the Columbarium, the Loculus, the Arcosolium, the Cubiculum, the Hypogeum, the Catacomb, the Mausoleum, the Tumulus, the Barrow, the Dolmen, the Cromlech, the Menhir, the Trilithon, the Monolith, the Orthostat, the Cist, the Kistvaen, the Peristalith, the Gallerygrave, the Passagegrave, the Longbarrow, the Courtcairn, the Wedgegrave, the Portaltomb, the Hunebed, the Chamberedcairn, the Stalledcairn, the Heelcairn, the Ringcairn, the Boulderburial, the Entrancegrave, the Courtgrave, the Quoit, and the Clava are listed separately. Each card says what that floor asks you to record, and whether its census is still open.

The small flask can reach every lift. A finished census on any floor needs the large flask.

A finished census — every payable tile marked truly, and no tile marked as something it is not — leaves the descent on **Return to floor select**. The select then says that floor's census is complete, shows the payout, and offers the other floors. **Back to town** returns to the street.

A lift extract that is not a finished census, a lamp-out, or an abandon uses **Return to town**. The clerk still pays a true partial sheet, and says the census is not finished.

## Controls

| Key | Action | Oil |
| --- | --- | --- |
| Left / A | Turn left | free |
| Right / D | Turn right | free |
| Up / W | Step forward | 1 |
| Down / S | Step back | 1 |
| Q | Strafe left | 1 |
| E | Strafe right | 1 |
| Space | Wait | 1 |
| M | Cycle the faced tile: wall, hazard, corridor, clear | free |
| Esc | Leave the floor with no payout | free |
| Hold right mouse and move | Turn (optional) | free |

Enter, Space, or Esc on the closing banner returns you. The field sheet beside the view is the census you are filling in. Blank squares are uninked. The swing ring and the hood are live overlays, not ink, and they are not paid.

Walking onto a blank floor inks it as a corridor. Walking onto a blank hazard inks it as a hazard. Bumping a blank wall inks the wall. A mark you set with M is kept if you step on that tile later. Walls can be inked, and the clerk does not pay for them. A true wall mark does not spoil a finished census. A mark that disagrees with the tile does.

## Oil, the warden, and the lamp

Every step, strafe, or wait drinks 1 oil. Turns and marks do not, and they do not move the warden's swing.

The warden stands on one tile and never moves. It telegraphs the tile it will hit, alternating between the open tile to its east and the open tile to its west, starting with the east tile. At the end of an oil-spending action, if you are standing on the telegraphed tile, the swing hits.

A hit burns 3 oil on top of the action's 1 oil. The hit does not end the descent while any oil remains. Oil at 0 puts the lamp out, ends the descent, and the sheet pays nothing. Stepping onto the lift extracts you even when that step spends your last oil.

Hazards do not burn extra oil. They are census tiles. Stepping on a blank one inks it. On the cistern those cracks are called seeps, on the cloister they are called cinders, on the crypt they are called ash cracks, on the ossuary they are called chalk cracks, on the reliquary they are called nail cracks, on the undercroft they are called salt cracks, on the well house they are called well cracks, on the scriptorium they are called ink cracks, on the binding they are called glue cracks, on the chart room they are called chart cracks, on the bell loft they are called bell cracks, on the clock room they are called clock cracks, on the font they are called font cracks, on the apse they are called apse cracks, on the choir they are called choir cracks, on the rood they are called rood cracks, on the crossing they are called crossing cracks, on the transept they are called transept cracks, on the ambulatory they are called ambulatory cracks, on the chevet they are called chevet cracks, on the retrochoir they are called retrochoir cracks, on the lady chapel they are called lady-chapel cracks, on the feretory they are called feretory cracks, and on the chantry they are called chantry cracks; they use the same hazard rule.

## Payout

Paid only when you ride the lift. Abandoning or running the lamp out pays 0. The rates do not change between floors.

```
corridor_pay = 3 × (true corridor tiles marked corridor)
hazard_pay   = 8 × (true hazard tiles marked hazard)
loop_pay     = 15 if every tile of that floor's ring is marked corridor, else 0
total        = corridor_pay + hazard_pay + loop_pay
```

Corridor tiles are the open floors and the lift. The warden's own tile is not a corridor. A mark that does not match the floor adds nothing. A false hazard mark does not increase hazard pay or the total.

The census is accepted only when every corridor is marked corridor, every hazard is marked hazard, and every inked tile matches what is really there. Blank walls are allowed. The warden's tile stays blank. An accepted sheet is the finished census. Anything else is rejected, even when the lift still pays the true marks on it.

The small flask is 24 oil. The large flask is 120 oil and costs 40 coin.

## The Cellar

Hand-authored, 13 by 11. `S` start, `L` lift, `H` hazard, `E` warden.

```
#############
#S...#......#
#.##.#.####.#
#.#H...#..#.#
#.####.#..#.#
#...E..#....#
###.##.######
#...#......H#
#.###.#####.#
#.........L.#
#############
```

Record every corridor, both hazard cracks, and the east square. The east square is the 2×2 ring at `(8,3)`, `(9,3)`, `(9,4)`, and `(8,4)`, with the origin at the top-left of the sheet and `y` increasing south.

The full sheet is `60 × 3 + 2 × 8 + 15 = 211` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 101 oil.

## The Cistern

Hand-authored, 15 by 11. `S` start, `L` lift, `H` seep, `E` warden, `*` the pit. The pit is wall for the sheet and is drawn as cistern stone. Bumping it inks a wall.

```
###############
#S............#
#.###########.#
#.#.........#.#
#.#.***.....#.#
#.#.***.....#.#
#.#.***.....#.#
#.#.........#.#
#............L#
#..E..H..H.H..#
###############
```

Record every corridor, the three seep cracks, and the cistern ring around the pit. The seeps are `(6,9)`, `(9,9)`, and `(11,9)`. The warden stands at `(3,9)`. The ring is the 16-tile corridor cycle around the 3×3 pit at columns 4–6 and rows 4–6: the row `(3,3)`–`(7,3)`, the sides `(3,4)` `(7,4)` `(3,5)` `(7,5)` `(3,6)` `(7,6)`, and the row `(3,7)`–`(7,7)`.

The full sheet is `83 × 3 + 3 × 8 + 15 = 288` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 106 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Cloister

Hand-authored, 16 by 10. `S` start, `L` lift, `H` cinder, `E` warden, `+` the garth. The garth is wall for the sheet and is drawn as a closed garden. Bumping it inks a wall.

```
################
#S.............#
#.############.#
#.#.......####.#
#.#.+++++.####.#
#.#.+++++.####.#
#.#.......####.#
#..E..........L#
#.H.H.H.H......#
################
```

Record every corridor, the four cinder cracks, and the cloister walk around the garth. The cinders are `(2,8)`, `(4,8)`, `(6,8)`, and `(8,8)`. The warden stands at `(3,7)`. The walk is the 18-tile corridor cycle around the 5×2 garth at columns 4–8 and rows 4–5: the row `(3,3)`–`(9,3)`, the sides `(3,4)` `(9,4)` `(3,5)` `(9,5)`, and the row `(3,6)`–`(9,6)`.

The full sheet is `65 × 3 + 4 × 8 + 15 = 242` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 88 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Crypt

Hand-authored, 15 by 11. `S` start, `L` lift, `H` ash, `E` warden, `=` the tomb. The tomb is wall for the sheet and is drawn as a pale slab. Bumping it inks a wall. The piers beside the tomb are ordinary walls.

```
###############
#S............#
#.............#
#.#.====..#...#
#.#.====..#...#
#.#.====..#...#
#.#.====..#...#
#.............#
#............L#
#H.H.H..E..H.H#
###############
```

Record every corridor, the five ash cracks, and the crypt ring around the tomb. The ashes are `(1,9)`, `(3,9)`, `(5,9)`, `(11,9)`, and `(13,9)`. The warden stands at `(8,9)`. The ring is the 20-tile corridor cycle around the 4×4 tomb at columns 4–7 and rows 3–6: the row `(3,2)`–`(8,2)`, the sides `(3,3)` `(8,3)` `(3,4)` `(8,4)` `(3,5)` `(8,5)` `(3,6)` `(8,6)`, and the row `(3,7)`–`(8,7)`.

The full sheet is `87 × 3 + 5 × 8 + 15 = 316` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 112 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Ossuary

Hand-authored, 17 by 10. `S` start, `L` lift, `H` chalk, `E` warden, `x` the stack. The stack is wall for the sheet and is drawn as aged bone. Bumping it inks a wall. The piers beside the stack are ordinary walls.

```
#################
#S..............#
###........####.#
###.xxxxxx.####.#
###.xxxxxx.####.#
###.xxxxxx.####.#
###........####L#
###........####.#
#H.H.H..E..H.H.H#
#################
```

Record every corridor, the six chalk cracks, and the ossuary ring around the stack. The chalk cracks are `(1,8)`, `(3,8)`, `(5,8)`, `(11,8)`, `(13,8)`, and `(15,8)`. The warden stands at `(8,8)`. The ring is the 22-tile corridor cycle around the 6×3 stack at columns 4–9 and rows 3–5: the row `(3,2)`–`(10,2)`, the sides `(3,3)` `(10,3)` `(3,4)` `(10,4)` `(3,5)` `(10,5)`, and the row `(3,6)`–`(10,6)`.

The full sheet is `59 × 3 + 6 × 8 + 15 = 240` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 82 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Reliquary

Hand-authored, 16 by 12. `S` start, `L` lift, `H` nail, `E` warden, `R` the case. The case is wall for the sheet and is drawn as gilt wood. Bumping it inks a wall. The piers beside the case and the lift shaft are ordinary walls. The landing is one tile; it opens south into the nave.

```
################
#S##############
#..............#
##.#.RRR.#####.#
##...RRR.###H..#
##H#.RRR.###...#
##.#.RRR.###H..#
##.#.RRR.#####L#
##H......#######
##.......#######
##.H..E.H..H..##
################
```

Record every corridor, the seven nail cracks, and the reliquary ring around the case. The nail cracks are `(12,4)`, `(2,5)`, `(12,6)`, `(2,8)`, `(3,10)`, `(8,10)`, and `(11,10)`. The warden stands at `(6,10)`. The ring is the 20-tile corridor cycle around the 3×5 case at columns 5–7 and rows 3–7: the row `(4,2)`–`(8,2)`, the sides `(4,3)` `(8,3)` `(4,4)` `(8,4)` `(4,5)` `(8,5)` `(4,6)` `(8,6)` `(4,7)` `(8,7)`, and the row `(4,8)`–`(8,8)`.

The full sheet is `60 × 3 + 7 × 8 + 15 = 251` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 114 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Undercroft

Hand-authored, 15 by 13. `S` start, `L` lift, `H` salt, `E` warden, `B` the trough. The trough is wall for the sheet and is drawn as a brine trough. Bumping it inks a wall. The ribs beside the trough and the south drain are ordinary walls. The north gallery is one tile deep. Three salt cracks sit in the west niche, three on the east stair, and two in the drain.

```
###############
#S............#
#####.....###.#
#####.BBB.###H#
#.H.#.BBB.###.#
#H....BBB.###H#
#.H.#.BBB.###.#
#####.BBB.###H#
#####.BBB....L#
#####.BBB.#####
#####.....#####
#####H.E.H#####
###############
```

Record every corridor, the eight salt cracks, and the undercroft ring around the trough. The salt cracks are `(13,3)`, `(2,4)`, `(1,5)`, `(13,5)`, `(2,6)`, `(13,7)`, `(5,11)`, and `(9,11)`. The warden stands at `(7,11)`. The ring is the 24-tile corridor cycle around the 3×7 trough at columns 6–8 and rows 3–9: the row `(5,2)`–`(9,2)`, the sides `(5,3)` `(9,3)` `(5,4)` `(9,4)` `(5,5)` `(9,5)` `(5,6)` `(9,6)` `(5,7)` `(9,7)` `(5,8)` `(9,8)` `(5,9)` `(9,9)`, and the row `(5,10)`–`(9,10)`.

The full sheet is `53 × 3 + 8 × 8 + 15 = 238` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 95 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Well House

Hand-authored, 17 by 12. `S` start, `L` lift, `H` well crack, `E` warden, `W` the shaft. The shaft is wall for the sheet and is drawn as dark water. Bumping it inks a wall. The north gallery and the east stair are open floor. The piers beside the shaft are ordinary walls.

```
#################
#S..............#
####.......####.#
####.WWWWW.H###.#
###H.WWWWW.####.#
####.WWWWW.H###.#
###H.WWWWW.####L#
####.WWWWW.H#####
###H.WWWWW.######
####.......H#####
######HEH########
#################
```

Record every corridor, the nine well cracks, and the well ring around the shaft. The well cracks are `(11,3)`, `(3,4)`, `(11,5)`, `(3,6)`, `(11,7)`, `(3,8)`, `(11,9)`, `(6,10)`, and `(8,10)`. The warden stands at `(7,10)`. The ring is the 26-tile corridor cycle around the 5×6 shaft at columns 5–9 and rows 3–8: the row `(4,2)`–`(10,2)`, the sides `(4,3)` `(10,3)` `(4,4)` `(10,4)` `(4,5)` `(10,5)` `(4,6)` `(10,6)` `(4,7)` `(10,7)` `(4,8)` `(10,8)`, and the row `(4,9)`–`(10,9)`.

The full sheet is `46 × 3 + 9 × 8 + 15 = 225` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 110 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Scriptorium

Hand-authored, 18 by 14. `S` start, `L` lift, `H` ink crack, `E` warden, `D` the desk. The desk is wall for the sheet and is drawn as pale vellum. Bumping it inks a wall. The west aisle and the east run are open floor. The piers are ordinary walls.

```
##################
#S....############
#####......#######
##..H.DDDD.H######
#...#.DDDD.#######
##..H.DDDD......L#
##..H.DDDD.#######
##..#.DD...#######
##..H.DD.H########
##..#.DD.#########
##..H.DD.H########
#####....#########
#####HEH##########
##################
```

Record every corridor, the ten ink cracks, and the scriptorium ring around the desk. The ink cracks are `(4,3)`, `(11,3)`, `(4,5)`, `(4,6)`, `(4,8)`, `(9,8)`, `(4,10)`, `(9,10)`, `(5,12)`, and `(7,12)`. The warden stands at `(6,12)`. The desk is an L: a 4×4 head at columns 6–9 and rows 3–6, and a 2×4 stem at columns 6–7 and rows 7–10. The ring is the 28-tile corridor cycle around that desk: the row `(5,2)`–`(10,2)`, the head's east side `(10,3)` `(10,4)` `(10,5)` `(10,6)` `(10,7)`, the inner corner `(9,7)`, the stem's east side `(8,7)` `(8,8)` `(8,9)` `(8,10)`, the row `(5,11)`–`(8,11)`, and the west side `(5,3)` `(5,4)` `(5,5)` `(5,6)` `(5,7)` `(5,8)` `(5,9)` `(5,10)`.

The full sheet is `56 × 3 + 10 × 8 + 15 = 263` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 108 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Binding

Hand-authored, 16 by 13. `S` start, `L` lift, `H` glue crack, `E` warden, `P` the press. The press is wall for the sheet and is drawn as dark iron. Bumping it inks a wall. The west aisle and the south landing are open floor. The piers are ordinary walls.

```
################
#S.............#
#.#......#####.#
#.#..PPP.#####.#
#.#..PPP.#####.#
#....PPP.#####.#
#.#..PPP.#####.#
#.#..PPP.#####L#
#.#......#####.#
#.#..H..H..###.#
#..E..H..H..#..#
#H.H.H.H.H.H.H##
################
```

Record every corridor, the eleven glue cracks, and the binding ring around the press. The glue cracks are `(5,9)`, `(8,9)`, `(6,10)`, `(9,10)`, `(1,11)`, `(3,11)`, `(5,11)`, `(7,11)`, `(9,11)`, `(11,11)`, and `(13,11)`. The warden stands at `(3,10)`. The press is one solid 3×5 rectangle at columns 5–7 and rows 3–7. The ring is the 20-tile corridor cycle around that press: the row `(4,2)`–`(8,2)`, the sides `(4,3)` `(8,3)` `(4,4)` `(8,4)` `(4,5)` `(8,5)` `(4,6)` `(8,6)` `(4,7)` `(8,7)`, and the row `(4,8)`–`(8,8)`.

The full sheet is `80 × 3 + 11 × 8 + 15 = 343` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 114 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Chart Room

Hand-authored, 17 by 11. `S` start, `L` lift, `H` chart crack, `E` warden, `T` the table. The table is wall for the sheet and is drawn as pale chart paper. Bumping it inks a wall. The west aisle and the south landing are open floor. The piers are ordinary walls.

```
#################
#S..............#
#.######.TT.##..#
#H######.TT.##H.#
#.######.TT.##..#
#H######.TT.##..#
#.######.TT.##HL#
#H######.TT.##..#
#.######.TT.##H.#
#H.......TT.....#
#..HEH.H....H.H.#
```

Record every corridor, the twelve chart cracks, and the chart room ring around the table. The chart cracks are `(1,3)`, `(14,3)`, `(1,5)`, `(14,6)`, `(1,7)`, `(14,8)`, `(1,9)`, `(3,10)`, `(5,10)`, `(7,10)`, `(12,10)`, and `(14,10)`. The warden stands at `(4,10)`. The table is one solid 2×8 bar at columns 9–10 and rows 2–9. The ring is the 24-tile corridor cycle around that table: `(8,1)`, `(9,1)`, `(10,1)`, `(11,1)`, `(8,2)`, `(11,2)`, `(8,3)`, `(11,3)`, `(8,4)`, `(11,4)`, `(8,5)`, `(11,5)`, `(8,6)`, `(11,6)`, `(8,7)`, `(11,7)`, `(8,8)`, `(11,8)`, `(8,9)`, `(11,9)`, `(8,10)`, `(9,10)`, `(10,10)`, and `(11,10)`.

The full sheet is `65 × 3 + 12 × 8 + 15 = 306` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 114 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Bell Loft

Hand-authored, 15 by 14. `S` start, `L` lift, `H` bell crack, `E` warden, `Y` the bell. The bell is wall for the sheet and is drawn as bronze. Bumping it inks a wall. The west aisle and the north landing are open floor. The piers are ordinary walls.

```
###############
#S............#
#.###########.#
#H###......##.#
#.###.YYYY.##.#
#H###.YYYY.##.#
#.###.YYYY.##.#
#H###.YYYY.##.#
#.###........L#
#H###........H#
#.###.......H.#
#H.H.H.HEH.H.H#
#.#############
###############
```

Record every corridor, the thirteen bell cracks, and the bell loft ring around the bell. The bell cracks are `(1,3)`, `(1,5)`, `(1,7)`, `(1,9)`, `(13,9)`, `(12,10)`, `(1,11)`, `(3,11)`, `(5,11)`, `(7,11)`, `(9,11)`, `(11,11)`, and `(13,11)`. The warden stands at `(8,11)`. The bell is one solid 4×4 square at columns 6–9 and rows 4–7. The ring is the 20-tile corridor cycle around that bell: `(5,3)`, `(6,3)`, `(7,3)`, `(8,3)`, `(9,3)`, `(10,3)`, `(5,4)`, `(10,4)`, `(5,5)`, `(10,5)`, `(5,6)`, `(10,6)`, `(5,7)`, `(10,7)`, `(5,8)`, `(6,8)`, `(7,8)`, `(8,8)`, `(9,8)`, and `(10,8)`.

The full sheet is `69 × 3 + 13 × 8 + 15 = 326` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 108 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Clock Room

Hand-authored, 16 by 15. `S` start, `L` lift, `H` clock crack, `E` warden, `K` the clock. The clock is wall for the sheet and is drawn as a pale clock face. Bumping it inks a wall. Walls are dark timber. Clock cracks read as brass seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

```
################
#S.............#
#.############.#
#H###.......##.#
#.###.KKKKK.##.#
#H###.KKKKK.##.#
#.###.KKKKK.##.#
#H###.KKKKK.##.#
#.###.........H#
#H###.........H#
#.###....L...HH#
#H.H.H.H..E.H.H#
#.##############
#.##############
################
```

Record every corridor, the fourteen clock cracks, and the ring around the clock. The clock cracks are `(1,3)`, `(1,5)`, `(1,7)`, `(14,8)`, `(1,9)`, `(14,9)`, `(13,10)`, `(14,10)`, `(1,11)`, `(3,11)`, `(5,11)`, `(7,11)`, `(12,11)`, and `(14,11)`. The warden stands at `(10,11)`, with open corridor immediately west at `(9,11)` and east at `(11,11)`. The clock is one solid 5×4 rectangle at columns 6–10 and rows 4–7. The ring is the 22-tile corridor cycle around that clock: `(5,3)` through `(11,3)`, the sides `(5,4)` `(11,4)` `(5,5)` `(11,5)` `(5,6)` `(11,6)` `(5,7)` `(11,7)`, and `(5,8)` through `(11,8)`.

The full sheet is `75 × 3 + 14 × 8 + 15 = 352` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 110 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Font

Hand-authored, 17 by 16. `S` start, `L` lift, `H` font crack, `E` warden, `N` the font. The font is wall for the sheet and is drawn as a dark stone basin. Bumping it inks a wall. Walls are damp plaster. Font cracks read as pale lime seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

```
#################
#S..............#
#.#############.#
#H####......###.#
#.####.NNNN.###.#
#H####.NNNN.###.#
#.####.NNNN.###.#
#H####.NNNN.###.#
#.####.NNNN.###H#
#H####.NNNN.###H#
#.####......###.#
#H........L...HH#
#..H.H.H.E...H.H#
#H###############
#.###############
#################
```

Record every corridor, the fifteen font cracks, and the ring around the font. The font cracks are `(1,3)`, `(1,5)`, `(1,7)`, `(15,8)`, `(1,9)`, `(15,9)`, `(1,11)`, `(14,11)`, `(15,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(13,12)`, `(15,12)`, and `(1,13)`. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The font is one solid 4×6 rectangle at columns 7–10 and rows 4–9. The ring is the 24-tile corridor cycle around that font: `(6,3)` through `(11,3)`, the sides `(6,4)` `(11,4)` `(6,5)` `(11,5)` `(6,6)` `(11,6)` `(6,7)` `(11,7)` `(6,8)` `(11,8)` `(6,9)` `(11,9)`, and `(6,10)` through `(11,10)`.

The full sheet is `73 × 3 + 15 × 8 + 15 = 354` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 110 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Apse

Hand-authored, 18 by 17. `S` start, `L` lift, `H` apse crack, `E` warden, `A` the apse. The apse is wall for the sheet and is drawn as pale cut stone, distinct from the font's dark basin. Bumping it inks a wall. Walls are cut limestone. Apse cracks read as gilt seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

```
##################
#S...............#
#.##############.#
#H####.......###.#
#.####.AAAAA.###.#
#H####.AAAAA.###H#
#.####.AAAAA.###.#
#H####.AAAAA.###.#
#.####.AAAAA.###H#
#H####.AAAAA.###H#
#.####.......###.#
#H........L....HH#
#..H.H.H.E....H.H#
#H################
#.################
##################
##################
```

Record every corridor, the sixteen apse cracks, and the ring around the apse. The apse cracks are `(1,3)`, `(1,5)`, `(16,5)`, `(1,7)`, `(16,8)`, `(1,9)`, `(16,9)`, `(1,11)`, `(15,11)`, `(16,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(14,12)`, `(16,12)`, and `(1,13)`. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The apse is one solid 5×6 rectangle at columns 7–11 and rows 4–9. The ring is the 26-tile corridor cycle around that apse: `(6,3)` through `(12,3)`, the sides `(6,4)` `(12,4)` `(6,5)` `(12,5)` `(6,6)` `(12,6)` `(6,7)` `(12,7)` `(6,8)` `(12,8)` `(6,9)` `(12,9)`, and `(6,10)` through `(12,10)`. Every ring tile is ordinary floor.

The full sheet is `77 × 3 + 16 × 8 + 15 = 374` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 114 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Choir

Hand-authored, 19 by 18. `S` start, `L` lift, `H` choir crack, `E` warden, `C` the choir. The choir is wall for the sheet and is drawn as pale timber stalls, distinct from the apse's cut stone and the font's dark basin. Bumping it inks a wall. Walls are dark oak. Choir cracks read as wax seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

```
###################
#S................#
#.###############.#
#H####........###H#
#.####.CCCCCC.###.#
#H####.CCCCCC.###H#
#.####.CCCCCC.###H#
#H####.CCCCCC.###.#
#.####.CCCCCC.###H#
#H####.CCCCCC.###H#
#.####........###.#
#H........L......H#
#..H.H.H.E.....H.H#
#H#################
#.#################
###################
###################
###################
```

Record every corridor, the seventeen choir cracks, and the ring around the choir. The choir cracks are `(1,3)`, `(17,3)`, `(1,5)`, `(17,5)`, `(17,6)`, `(1,7)`, `(17,8)`, `(1,9)`, `(17,9)`, `(1,11)`, `(17,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(15,12)`, `(17,12)`, and `(1,13)`. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The choir is one solid 6×6 rectangle at columns 7–12 and rows 4–9. The ring is the 28-tile corridor cycle around that choir: `(6,3)` through `(13,3)`, the sides `(6,4)` `(13,4)` `(6,5)` `(13,5)` `(6,6)` `(13,6)` `(6,7)` `(13,7)` `(6,8)` `(13,8)` `(6,9)` `(13,9)`, and `(6,10)` through `(13,10)`. Every ring tile is ordinary floor.

The full sheet is `81 × 3 + 17 × 8 + 15 = 394` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Rood

Hand-authored, 20 by 19. `S` start, `L` lift, `H` rood crack, `E` warden, `R` the rood. The rood is wall for the sheet and is drawn as a dark timber screen, distinct from the choir's pale stalls, the apse's cut stone, and the font's dark basin. Bumping it inks a wall. Walls are soot stone. Rood cracks read as iron seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

The landing east of the lift was open through column 17. Those three floor tiles, `(15,11)`, `(16,11)`, and `(17,11)`, are closed into the east pier so a swing-free survey fits in the large flask. The rood, the ring, the eighteen cracks, the warden, the lift, the start, and the 19-step path are unchanged.

```
####################
#S.................#
#.################.#
#H####.........###H#
#.####.RRRRRRR.###.#
#H####.RRRRRRR.###H#
#.####.RRRRRRR.###H#
#H####.RRRRRRR.###H#
#.####.RRRRRRR.###H#
#H####.RRRRRRR.###H#
#.####.........###.#
#H........L....###H#
#..H.H.H.E......H.H#
#H##################
#.##################
####################
####################
####################
####################
```

Record every corridor, the eighteen rood cracks, and the ring around the rood. The rood cracks are `(1,3)`, `(18,3)`, `(1,5)`, `(18,5)`, `(18,6)`, `(1,7)`, `(18,7)`, `(18,8)`, `(1,9)`, `(18,9)`, `(1,11)`, `(18,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(16,12)`, `(18,12)`, and `(1,13)`. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The rood is one solid 7×6 rectangle at columns 7–13 and rows 4–9. The ring is the 30-tile corridor cycle around that rood: `(6,3)` through `(14,3)`, the sides `(6,4)` `(14,4)` `(6,5)` `(14,5)` `(6,6)` `(14,6)` `(6,7)` `(14,7)` `(6,8)` `(14,8)` `(6,9)` `(14,9)`, and `(6,10)` through `(14,10)`. Every ring tile is ordinary floor.

The full sheet is `82 × 3 + 18 × 8 + 15 = 405` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Crossing

Hand-authored, 21 by 20. `S` start, `L` lift, `H` crossing crack, `E` warden, `X` the crossing. The crossing is wall for the sheet and is drawn as a dark stone crossing, distinct from the rood's timber screen, the choir's pale stalls, and the apse's cut stone. Bumping it inks a wall. Walls are soot limestone. Crossing cracks read as iron seams. The west aisle and the north landing are open floor. The piers are ordinary walls.

The landing east of the lift was open through column 18. Those eight floor tiles, `(11,11)`, `(12,11)`, `(13,11)`, `(14,11)`, `(15,11)`, `(16,11)`, `(17,11)`, and `(18,11)`, are closed into the east pier so a swing-free survey fits in the large flask. Left open, that landing surveyed at 130 oil. The crossing, the ring, the nineteen cracks, the warden, the lift, the start, and the 19-step path are unchanged.

```
#####################
#S..................#
#.#################.#
#H####..........###H#
#.####.XXXXXXXX.###H#
#H####.XXXXXXXX.###H#
#.####.XXXXXXXX.###H#
#H####.XXXXXXXX.###H#
#.####.XXXXXXXX.###H#
#H####.XXXXXXXX.###H#
#.####..........###.#
#H........L########H#
#..H.H.H.E.......H.H#
#H###################
#.###################
#####################
#####################
#####################
#####################
#####################
```

Record every corridor, the nineteen crossing cracks, and the ring around the crossing. The crossing cracks are `(1,3)`, `(19,3)`, `(19,4)`, `(1,5)`, `(19,5)`, `(19,6)`, `(1,7)`, `(19,7)`, `(19,8)`, `(1,9)`, `(19,9)`, `(1,11)`, `(19,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(17,12)`, `(19,12)`, and `(1,13)`. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The crossing is one solid 8×6 rectangle at columns 7–14 and rows 4–9. The ring is the 32-tile corridor cycle around that crossing: `(6,3)` through `(15,3)`, the sides `(6,4)` `(15,4)` `(6,5)` `(15,5)` `(6,6)` `(15,6)` `(6,7)` `(15,7)` `(6,8)` `(15,8)` `(6,9)` `(15,9)`, and `(6,10)` through `(15,10)`. Every ring tile is ordinary floor.

The full sheet is `81 × 3 + 19 × 8 + 15 = 410` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out.

## The Transept

Hand-authored, 22 by 21. `S` start, `L` lift, `H` transept crack, `E` warden, `V` the transept. `V` was an unused letter. The transept is wall for the sheet and is drawn as pale ashlar, distinct from the crossing's dark stone, the rood's timber screen, and the choir's pale stalls. Bumping it inks a wall. Walls are warm limestone. Transept cracks read as gilt seams, distinct from the crossing's iron seams. The west aisle down to the lift path, and the north landing, are open floor. The piers are ordinary walls.

The landing east of the lift was open through column 19. Those nine floor tiles, `(11,11)`, `(12,11)`, `(13,11)`, `(14,11)`, `(15,11)`, `(16,11)`, `(17,11)`, `(18,11)`, and `(19,11)`, are closed into the east pier. Left open, that landing surveyed at 134 oil. The ordinary floors `(1,12)` and `(1,14)`, and the former crack `(1,13)`, are ordinary walls. `(1,13)` is no longer a crack. `(20,10)` stays a crack. With those three walls, a swing-free survey costs 120 oil. The large flask holds 120, so a careful survey fits. The transept, the ring, the other nineteen cracks, the warden, the lift, the start, and the 19-step path are unchanged.

```
######################
#S...................#
#.##################.#
#H####...........###H#
#.####.VVVVVVVVV.###H#
#H####.VVVVVVVVV.###H#
#.####.VVVVVVVVV.###H#
#H####.VVVVVVVVV.###H#
#.####.VVVVVVVVV.###H#
#H####.VVVVVVVVV.###H#
#.####...........###H#
#H........L#########H#
##.H.H.H.E........H.H#
######################
######################
######################
######################
######################
######################
######################
######################
```

Record every corridor, the nineteen transept cracks, and the ring around the transept. The transept cracks are `(1,3)`, `(20,3)`, `(20,4)`, `(1,5)`, `(20,5)`, `(20,6)`, `(1,7)`, `(20,7)`, `(20,8)`, `(1,9)`, `(20,9)`, `(20,10)`, `(1,11)`, `(20,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(18,12)`, and `(20,12)`. `(20,10)` stays the crack on the new east wall. `(1,13)` is an ordinary wall. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The transept is one solid 9×6 rectangle at columns 7–15 and rows 4–9. The ring is the 34-tile corridor cycle around that transept: `(6,3)` through `(16,3)`, the sides `(6,4)` `(16,4)` `(6,5)` `(16,5)` `(6,6)` `(16,6)` `(6,7)` `(16,7)` `(6,8)` `(16,8)` `(6,9)` `(16,9)`, and `(6,10)` through `(16,10)`. Every ring tile is ordinary floor.

The full sheet is `82 × 3 + 19 × 8 + 15 = 413` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out. The Transept card sits beside the Crossing card and does not cover it.

## The Ambulatory

Hand-authored, 23 by 21. `S` start, `L` lift, `H` ambulatory crack, `E` warden, `U` the ambulatory. `U` was an unused letter. The ambulatory is wall for the sheet and is drawn as pale vaulting, distinct from the transept's pale ashlar, the crossing's dark stone, and the rood's timber screen. Bumping it inks a wall. Walls stay warm limestone. Ambulatory cracks read as chalk ribs, distinct from the transept's gilt seams. The west aisle down to the lift path is open floor. The piers are ordinary walls.

The sheet grows the transept one column to the east. The landing east of the lift, `(11,11)` through `(20,11)`, is closed into the east pier. With that pier closed and the north landing still open, a swing-free survey costs 124 oil. The ordinary floors `(4,1)` through `(21,1)` are closed as well. Those eighteen tiles are not ring tiles, cracks, the warden, the lift, the start, or cells on the 19-step path. `(2,1)` and `(3,1)` stay open floor. `(20,10)` is no longer the outer wall, so that crack moves to `(21,10)`. The new crack is `(21,2)`, on the new east wall. `(1,12)`, `(1,13)`, and `(1,14)` stay ordinary walls and are not cracks. With those closures, a swing-free survey costs 120 oil. The large flask holds 120, so a careful survey fits.

```
#######################
#S..###################
#.###################H#
#H####............###H#
#.####.UUUUUUUUUU.###H#
#H####.UUUUUUUUUU.###H#
#.####.UUUUUUUUUU.###H#
#H####.UUUUUUUUUU.###H#
#.####.UUUUUUUUUU.###H#
#H####.UUUUUUUUUU.###H#
#.####............###H#
#H........L##########H#
##.H.H.H.E.........H.H#
#######################
#######################
#######################
#######################
#######################
#######################
#######################
#######################
```

Record every corridor, the twenty ambulatory cracks, and the ring around the ambulatory. The ambulatory cracks are `(21,2)`, `(1,3)`, `(21,3)`, `(21,4)`, `(1,5)`, `(21,5)`, `(21,6)`, `(1,7)`, `(21,7)`, `(21,8)`, `(1,9)`, `(21,9)`, `(21,10)`, `(1,11)`, `(21,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, and `(21,12)`. `(21,10)` is the crack moved from `(20,10)`. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The ambulatory is one solid 10×6 rectangle at columns 7–16 and rows 4–9. The ring is the 36-tile corridor cycle around that ambulatory: `(6,3)` through `(17,3)`, the sides `(6,4)` `(17,4)` `(6,5)` `(17,5)` `(6,6)` `(17,6)` `(6,7)` `(17,7)` `(6,8)` `(17,8)` `(6,9)` `(17,9)`, and `(6,10)` through `(17,10)`. Every ring tile is ordinary floor.

The full sheet is `67 × 3 + 20 × 8 + 15 = 376` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out. The floor select was 1366 by 720. The Scriptorium title was clipped at 1280, so the window was wider by that title only. The Ambulatory card sits beside the Transept card and does not cover it.

## The Chevet

Hand-authored, 24 by 21. `S` start, `L` lift, `H` chevet crack, `E` warden, `Q` the chevet. `Q` was an unused letter. The chevet is wall for the sheet and is drawn as dark leaded glass, distinct from the ambulatory's pale vaulting, the transept's pale ashlar, and the crossing's dark stone. Bumping it inks a wall. Walls stay warm limestone. Chevet cracks read as violet cames, distinct from the ambulatory's chalk ribs. The west aisle down to the lift path is open floor. The piers are ordinary walls.

The sheet grows the ambulatory one column to the east. Every ambulatory crack whose x was 21 moves one column east, to x 22. `(19,12)` stays where it was. The new crack is `(22,13)`, on the new east wall. The landing east of the lift, `(11,11)` through `(21,11)`, is closed into the east pier. The north landing `(4,1)` through `(22,1)` is closed as well. `(2,1)` and `(3,1)` stay open floor. `(1,12)`, `(1,13)`, and `(1,14)` stay ordinary walls and are not cracks. With those closures and the east pier solid beside the chevet, a swing-free survey costs 126 oil. The three ordinary floors `(19,3)`, `(20,3)`, and `(21,3)` stay open as a north passage from the ring to the east cracks. They are not ring tiles, cracks, the warden, the lift, the start, or cells on the 19-step path. No further ordinary floor is closed: the pockets that can be closed without cutting off a crack do not bring the survey to 120, and walling the passage puts it back at 126. With the passage open, a swing-free survey costs 120 oil. The large flask holds 120, so a careful survey fits.

```
########################
#S..####################
#.####################H#
#H####................H#
#.####.QQQQQQQQQQQ.###H#
#H####.QQQQQQQQQQQ.###H#
#.####.QQQQQQQQQQQ.###H#
#H####.QQQQQQQQQQQ.###H#
#.####.QQQQQQQQQQQ.###H#
#H####.QQQQQQQQQQQ.###H#
#.####.............###H#
#H........L###########H#
##.H.H.H.E.........H..H#
######################H#
########################
########################
########################
########################
########################
########################
########################
```

Record every corridor, the twenty-one chevet cracks, and the ring around the chevet. The chevet cracks are `(22,2)`, `(1,3)`, `(22,3)`, `(22,4)`, `(1,5)`, `(22,5)`, `(22,6)`, `(1,7)`, `(22,7)`, `(22,8)`, `(1,9)`, `(22,9)`, `(22,10)`, `(1,11)`, `(22,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, `(22,12)`, and `(22,13)`. `(22,10)` is the crack moved from `(21,10)`. `(22,13)` is the new crack. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The chevet is one solid 11×6 rectangle at columns 7–17 and rows 4–9. The ring is the 38-tile corridor cycle around that chevet: `(6,3)` through `(18,3)`, the sides `(6,4)` `(18,4)` `(6,5)` `(18,5)` `(6,6)` `(18,6)` `(6,7)` `(18,7)` `(6,8)` `(18,8)` `(6,9)` `(18,9)`, and `(6,10)` through `(18,10)`. Every ring tile is ordinary floor.

The full sheet is `73 × 3 + 21 × 8 + 15 = 402` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out. The Chevet title fits on a 1366-wide card, but that width clips The Scriptorium and The Ambulatory once the Chevet card is added. The floor select is 1434 by 720, the smallest width that shows those titles. The Chevet card sits beside the Ambulatory card and does not cover it.

## The Retrochoir

Hand-authored, 25 by 21. `S` start, `L` lift, `H` retrochoir crack, `E` warden, `O` the retrochoir. `O` was an unused letter. `P` is the binding press, so it stays unused. The retrochoir is wall for the sheet and is drawn as pale gilt timber, distinct from the chevet's dark leaded glass, the ambulatory's pale vaulting, and the transept's pale ashlar. Bumping it inks a wall. Walls stay warm limestone. Retrochoir cracks read as copper nails, distinct from the chevet's violet cames. The west aisle down to the lift path is open floor. The piers are ordinary walls.

The sheet grows the chevet one column to the east. Every chevet crack whose x was 22 moves one column east, to x 23. `(19,12)` stays where it was. The new crack is `(23,14)`, on the new east wall. The landing east of the lift, `(11,11)` through `(22,11)`, is closed into the east pier. The north landing `(4,1)` through `(23,1)` is closed as well. `(2,1)` and `(3,1)` stay open floor. `(1,12)`, `(1,13)`, and `(1,14)` stay ordinary walls and are not cracks. `(19,3)`, `(20,3)`, and `(21,3)` stay open. On the chevet, closing that north passage put the survey at 126 oil, and the open passage is what made it 120. Here, with the east pier and the north landing closed and with those three cells still open, leaving the new cell `(22,3)` walled surveys at 136 oil. `(22,3)` is left open as one more passage cell from the ring to the east cracks. It is not a ring tile, a crack, the warden, the lift, the start, or a cell on the 19-step path. That open passage brings the survey to 126 oil. The ordinary floors `(2,12)` and `(11,12)` through `(18,12)` are closed as well. They are not ring tiles, cracks, the warden, the lift, the start, or cells on the 19-step path. With those closures, a swing-free survey costs 120 oil. The large flask holds 120, so a careful survey fits.

```
#########################
#S..#####################
#.#####################H#
#H####.................H#
#.####.OOOOOOOOOOOO.###H#
#H####.OOOOOOOOOOOO.###H#
#.####.OOOOOOOOOOOO.###H#
#H####.OOOOOOOOOOOO.###H#
#.####.OOOOOOOOOOOO.###H#
#H####.OOOOOOOOOOOO.###H#
#.####..............###H#
#H........L############H#
###H.H.H.E.########H...H#
#######################H#
#######################H#
#########################
#########################
#########################
#########################
#########################
#########################
```

Record every corridor, the twenty-two retrochoir cracks, and the ring around the retrochoir. The retrochoir cracks are `(23,2)`, `(1,3)`, `(23,3)`, `(23,4)`, `(1,5)`, `(23,5)`, `(23,6)`, `(1,7)`, `(23,7)`, `(23,8)`, `(1,9)`, `(23,9)`, `(23,10)`, `(1,11)`, `(23,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, `(23,12)`, `(23,13)`, and `(23,14)`. `(23,13)` is the crack moved from `(22,13)`. `(23,14)` is the new crack. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. The retrochoir is one solid 12×6 rectangle at columns 7–18 and rows 4–9. The ring is the 40-tile corridor cycle around that retrochoir: `(6,3)` through `(19,3)`, the sides `(6,4)` `(19,4)` `(6,5)` `(19,5)` `(6,6)` `(19,6)` `(6,7)` `(19,7)` `(6,8)` `(19,8)` `(6,9)` `(19,9)`, and `(6,10)` through `(19,10)`. Every ring tile is ordinary floor.

The full sheet is `67 × 3 + 22 × 8 + 15 = 392` coin. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The large flask holds 120, so a careful survey fits and a wandering one can still run the lamp out. The Chevet window was 1434 by 720. Adding the Retrochoir card makes each card narrower, and 1500 clips The Scriptorium and The Ambulatory. The floor select is 1501 by 720, the smallest width that shows every title, including The Scriptorium, The Ambulatory, and The Chevet. The Retrochoir card sits beside the Chevet card and does not cover it.

## The Lady Chapel

Hand-authored, 26 by 21. `S` start, `L` lift, `H` lady-chapel crack, `E` warden, `M` the lady chapel. `M` is the next unused letter. The church floors have been walking backward through unused letters, `X`, `V`, `U`, `Q`, then `O`. `N` is the font, so `M` is next. `O` is the retrochoir, `P` is the binding press, and `Q` is the chevet. The lady chapel is wall for the sheet and is drawn as a blue starred vault, distinct from the retrochoir's pale gilt timber, the chevet's dark leaded glass, and the ambulatory's pale vaulting. Bumping it inks a wall. Walls stay warm limestone. Lady-chapel cracks read as lapis seams, distinct from the retrochoir's copper nails and the chevet's violet cames. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which is open floor so the survey fits in 120 oil.

```
##########################
#S..######################
#.######################H#
#H####..................H#
#.####.MMMMMMMMMMMMM.###H#
#H####.MMMMMMMMMMMMM.###H#
#.####.MMMMMMMMMMMMM.###H#
#H####.MMMMMMMMMMMMM.###H#
#.####.MMMMMMMMMMMMM.###H#
#H####.MMMMMMMMMMMMM.###H#
#.####...............###H#
#H........L########.####H#
###H#H.H.E.########H....H#
########################H#
########################H#
########################H#
##########################
##########################
##########################
##########################
##########################
```

Record every corridor, the twenty-three lady-chapel cracks, and the ring around the lady chapel. The lady-chapel cracks are `(24,2)`, `(1,3)`, `(24,3)`, `(24,4)`, `(1,5)`, `(24,5)`, `(24,6)`, `(1,7)`, `(24,7)`, `(24,8)`, `(1,9)`, `(24,9)`, `(24,10)`, `(1,11)`, `(24,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, `(24,12)`, `(24,13)`, `(24,14)`, and `(24,15)`. Every retrochoir crack whose x was 23 moved to x 24. `(19,12)` stayed. `(24,15)` is the new crack. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The lady chapel is one solid 13×6 rectangle at columns 7–19 and rows 4–9. The ring is the 42-tile corridor cycle around that chapel: `(6,3)` through `(20,3)`, the sides `(6,4)` `(20,4)` `(6,5)` `(20,5)` `(6,6)` `(20,6)` `(6,7)` `(20,7)` `(6,8)` `(20,8)` `(6,9)` `(20,9)`, and `(6,10)` through `(20,10)`. Every ring tile is ordinary floor.

The full sheet is `70 × 3 + 23 × 8 + 15 = 409` coin. There are 70 corridors. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Before the last closures, with `(23,3)` still wall and the south gallery open, that survey was 142 oil. Opening `(23,3)` brought it to 132. Closing `(2,12)` and `(11,12)` through `(18,12)` brought it to 126. Opening `(19,11)` brought it to 116, and closing `(4,12)` brought it to 120. The large flask holds 120. The Retrochoir window was 1501 by 720. Adding the Lady Chapel card makes each card narrower. At 1569 the measured line for The Scriptorium is still wider than its heading, and the last letter is clipped. 1579 is still short of that line. The floor select is 1580 by 720, the smallest width that shows every title inside its heading, including The Scriptorium, The Ambulatory, The Chevet, and The Retrochoir. The Lady Chapel card sits immediately to the right of the Retrochoir card and does not cover it.

## The Feretory

Hand-authored, 27 by 21. `S` start, `L` lift, `H` feretory crack, `E` warden, `J` the feretory. `J` is the next unused letter walking backward from `M`. `L` is the lift, so it is not free. `K` is the clock. `M` stays the lady chapel. `O` is the retrochoir, `P` is the binding press, `Q` is the chevet, and `N` is the font. The feretory is wall for the sheet and is drawn as a pale stone shrine chest, distinct from the lady chapel's blue starred vault, the retrochoir's pale gilt timber, and the chevet's dark leaded glass. Bumping it inks a wall. Walls stay warm limestone. Feretory cracks read as silver mounts, distinct from the lady chapel's lapis seams and the retrochoir's copper nails. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
###########################
#S.########################
#.#######################H#
#H####...................H#
#.####.JJJJJJJJJJJJJJ.###H#
#H####.JJJJJJJJJJJJJJ.###H#
#.####.JJJJJJJJJJJJJJ.###H#
#H####.JJJJJJJJJJJJJJ.###H#
#.####.JJJJJJJJJJJJJJ.###H#
#H####.JJJJJJJJJJJJJJ.###H#
#.####................###H#
#H........L########.#####H#
###H.H.H.E.########H.....H#
#########################H#
#########################H#
#########################H#
#########################H#
###########################
###########################
###########################
###########################
```

Record every corridor, the twenty-four feretory cracks, and the ring around the feretory. The feretory cracks are `(25,2)`, `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, and `(25,16)`. Every lady-chapel crack whose x was 24 moved to x 25. `(19,12)` stayed. `(25,16)` is the new crack, on the new east wall, one row south of `(24,15)`. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The feretory is one solid 14×6 rectangle at columns 7–20 and rows 4–9. The ring is the 44-tile corridor cycle around that feretory: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(19,3)` through `(23,3)` stay open, and `(24,3)` is the new open passage from the ring to the east cracks. `(2,1)` stays open. `(4,1)` through `(25,1)` are closed on the north landing.

The full sheet is `73 × 3 + 24 × 8 + 15 = 426` coin. There are 73 corridors. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. After the one-column growth, with the lady chapel's south-gallery closures carried forward and `(3,1)` still open, that survey was 126 oil. Closing the next unused south-gallery cell `(6,12)` brought it to 128, so `(6,12)` stays open. Opening `(4,12)` brought it to 122. Closing `(3,1)` brought it to 120. `(2,1)` stays open. The large flask holds 120. The Lady Chapel window was 1580 by 720. Adding the Feretory card makes each card narrower. At 1635 the measured lines for The Scriptorium and The Ambulatory are still wider than their headings. The floor select is 1636 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, and The Lady Chapel sit inside their headings. The Feretory card sits immediately to the right of the Lady Chapel card, with an 8-pixel gap, and does not cover it.

## The Chantry

Hand-authored, 28 by 21. `S` start, `L` lift, `H` chantry crack, `E` warden, `I` the chantry. `I` is the next unused letter walking backward from `J`. `H` is a crack, so it is not free. `J` stays the feretory. `L` is the lift, `K` is the clock, `M` stays the lady chapel, `O` is the retrochoir, `P` is the binding press, `Q` is the chevet, and `N` is the font. The chantry is wall for the sheet and is drawn as a painted altar screen, distinct from the feretory's pale stone shrine chest, the lady chapel's blue starred vault, and the retrochoir's pale gilt timber. Bumping it inks a wall. Walls stay warm limestone. Chantry cracks read as candle-gilt pricks, distinct from the feretory's silver mounts and the lady chapel's lapis seams. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
############################
#S##########################
#.#######################H##
#H####...................H##
#.####.IIIIIIIIIIIIII.###H##
#H####.IIIIIIIIIIIIII.###H##
#.####.IIIIIIIIIIIIII.###H##
#H####.IIIIIIIIIIIIII.###H##
#.####.IIIIIIIIIIIIII.###H##
#H####.IIIIIIIIIIIIII.###H##
#.####................###H##
#H........L########.#####H##
###H.H.H.E.########H.....H##
#########################H##
#########################H##
#########################H##
#########################HH#
############################
############################
############################
############################
```

Record every corridor, the twenty-five chantry cracks, and the ring around the chantry. The chantry cracks are `(25,2)`, `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(3,12)`, `(5,12)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(25,16)`, and `(26,16)`. The feretory cracks stay on their cells. `(26,16)` is the new crack, on the new column, immediately east of `(25,16)`. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The chantry is the same solid 14×6 rectangle the feretory used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the feretory put it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(4,12)` stays open. `(6,12)` stays open. `(3,1)` stays closed.

The full sheet is `72 × 3 + 25 × 8 + 15 = 431` coin. There are 72 corridors. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the feretory's closures carried forward, including `(6,12)` open, `(4,12)` open, `(3,1)` closed, and `(2,1)` still open, surveys at 122 oil. Closing `(6,12)` raises that survey to 126, so `(6,12)` stays open. No new cell brings the survey to 120 without closing a ring tile or the warden's east swing. `(2,1)` is closed so the survey costs 120. The large flask holds 120. The Feretory window was 1636 by 720. Adding the Chantry card makes each card narrower. At 1715 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 1716 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, and The Feretory sit inside their headings. The Chantry card sits immediately to the right of the Feretory card, with an 8-pixel gap, and does not cover it.

## The Sacristy

Hand-authored, 29 by 21. `S` start, `L` lift, `H` sacristy crack, `E` warden, `G` the sacristy. `G` is the next unused letter walking backward from `I`. `H` is a crack, so it is not free. `I` stays the chantry. `J` stays the feretory. `L` is the lift, `K` is the clock, `M` stays the lady chapel, `O` is the retrochoir, `P` is the binding press, `Q` is the chevet, and `N` is the font. The sacristy is wall for the sheet and is drawn as a dark oak vestment press, distinct from the chantry's painted altar screen and the feretory's pale stone shrine chest. Bumping it inks a wall. Walls stay warm limestone. Sacristy cracks read as linen seams, distinct from the chantry's candle-gilt pricks and the feretory's silver mounts. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
#############################
#S###########################
#.#######################H###
#H####...................H###
#.####.GGGGGGGGGGGGGG.###H###
#H####.GGGGGGGGGGGGGG.###H###
#.####.GGGGGGGGGGGGGG.###H###
#H####.GGGGGGGGGGGGGG.###H###
#.####.GGGGGGGGGGGGGG.###H###
#H####.GGGGGGGGGGGGGG.###H###
#.####................###H###
#H........L########.#####H###
####.H.H.E.########H.....H###
#########################H###
#########################H###
#########################HH##
#########################HHH#
#############################
#############################
#############################
#############################
```

Record every corridor, the twenty-six sacristy cracks, and the ring around the sacristy. The sacristy cracks are `(25,2)`, `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(5,12)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(25,16)`, `(26,16)`, and `(27,16)`. The chantry cracks stay on their cells, except `(3,12)`, which is closed. `(27,16)` is the new crack, on the new column, immediately east of `(26,16)`. `(26,15)` is the seam opened so the crack count stays twenty-six. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The sacristy is the same solid 14×6 rectangle the chantry used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the chantry left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(4,12)` stays open. `(6,12)` stays open. `(3,1)` stays closed. `(2,1)` stays closed.

The full sheet is `72 × 3 + 26 × 8 + 15 = 439` coin. There are 72 corridors. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the chantry's closures carried forward and only the new crack `(27,16)` added, surveys at 122 oil. No cell on the new column brings that survey to 120. Closing `(6,12)` raises it to 126, and closing `(4,12)` raises it to 126, so both stay open. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing a ring tile or the warden's east swing would bring the survey to 120 and would break the sheet. Closing the dead-end crack `(3,12)` returns the survey to 120 and drops the count to 25 cracks. Opening `(26,15)` as a crack puts the count back to 26 without adding oil, so `(3,12)` is closed and `(26,15)` is the seam. The large flask holds 120. The Chantry window was 1716 by 720. Adding the Sacristy card makes each card narrower. At 1783 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 1784 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, and The Chantry sit inside their headings. The Sacristy card sits immediately to the right of the Chantry card, with an 8-pixel gap, and does not cover it.

## The Pyx Chamber

Hand-authored, 30 by 21. `S` start, `L` lift, `H` pyx crack, `E` warden, `F` the pyx. `F` is the next unused letter walking backward from `G`. `H` is a crack, so it is not free. `G` stays the sacristy. `I` stays the chantry. `J` stays the feretory. `L` is the lift, `K` is the clock, `M` stays the lady chapel, `O` is the retrochoir, `P` is the binding press, `Q` is the chevet, and `N` is the font. The pyx is wall for the sheet and is drawn as a gilt iron pyx hanging in a dark grille, distinct from the chantry's painted altar screen, the feretory's pale stone shrine chest, and the sacristy's dark oak vestment press. Bumping it inks a wall. Walls stay warm limestone. Pyx cracks read as iron soot links, distinct from the sacristy's linen seams. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
##############################
#S############################
#.############################
#H####...................H####
#.####.FFFFFFFFFFFFFF.###H####
#H####.FFFFFFFFFFFFFF.###H####
#.####.FFFFFFFFFFFFFF.###H####
#H####.FFFFFFFFFFFFFF.###H####
#.####.FFFFFFFFFFFFFF.###H####
#H####.FFFFFFFFFFFFFF.###H####
#.####................###H####
#H........L########.#####H####
####.H.H.E.########H.....H####
#########################H####
#########################H####
#########################HHH##
#########################HHHH#
##############################
##############################
##############################
##############################
```

Record every corridor, the twenty-seven pyx cracks, and the ring around the pyx. The pyx cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(5,12)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(25,16)`, `(26,16)`, `(27,16)`, and `(28,16)`. The sacristy cracks stay on their cells, except `(25,2)`, which is closed. `(28,16)` is the new crack, on the new column, immediately east of `(27,16)`. `(27,15)` is the seam opened so the crack count stays twenty-seven. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The pyx is the same solid 14×6 rectangle the sacristy used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the sacristy left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(4,12)` stays open. `(6,12)` stays open. `(3,1)` stays closed. `(2,1)` stays closed. `(3,12)` stays closed. `(26,15)` stays a crack.

The full sheet is `72 × 3 + 27 × 8 + 15 = 447` coin. There are 72 corridors. The shortest path to the lift is 19 steps, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the sacristy's closures carried forward and only the new crack `(28,16)` added, surveys at 122 oil. No new cell brings that survey to 120. Closing `(6,12)` raises it to 126, so `(6,12)` stays open. Closing `(4,12)` would bring that survey to 120, and so would closing a ring tile or the warden's east swing. Those stay open, because another way reaches 120. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing the dead-end crack `(25,2)` returns the survey to 120 and drops the count to 26 cracks. Opening `(27,15)` as a crack puts the count back to 27 without adding oil, so `(25,2)` is closed and `(27,15)` is the seam. The large flask holds 120. The Sacristy window was 1784 by 720. Adding the Pyx Chamber card makes each card narrower. At 1851 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 1852 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, and The Sacristy sit inside their headings. The Pyx Chamber card sits immediately to the right of the Sacristy card, with an 8-pixel gap, and does not cover it.


## The Aumbry

Hand-authored, 31 by 21. `S` start, `L` lift, `H` aumbry crack, `E` warden, `Z` the aumbry. `Z` is the next unused letter walking backward from `F`. `H` is a crack, so it is not free. `E` is the warden. `D` is the scriptorium desk, `C` is the choir, `B` is the undercroft trough, and `A` is the apse, so none of those is free. `F` stays the pyx. `G` stays the sacristy. `I` stays the chantry. `J` stays the feretory. `L` is the lift, `K` is the clock, `M` stays the lady chapel, `O` is the retrochoir, `P` is the binding press, `Q` is the chevet, and `N` is the font. The aumbry is wall for the sheet and is drawn as a recessed stone cupboard, distinct from the pyx's gilt iron vessel in its grille, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. Bumping it inks a wall. Walls stay warm limestone. Aumbry cracks read as pale mortar seams, distinct from the pyx's iron soot links. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
###############################
#S#############################
#.#############################
#H####...................H#####
#.####.ZZZZZZZZZZZZZZ.###H#####
#H####.ZZZZZZZZZZZZZZ.###H#####
#.####.ZZZZZZZZZZZZZZ.###H#####
#H####.ZZZZZZZZZZZZZZ.###H#####
#.####.ZZZZZZZZZZZZZZ.###H#####
#H####.ZZZZZZZZZZZZZZ.###H#####
#.####................###H#####
#H........L########.#####H#####
#####H.H.E.########H.....H#####
#########################H#####
#########################H#####
#########################HHH###
#########################HHHHH#
###############################
###############################
###############################
###############################
```

Record every corridor, the twenty-eight aumbry cracks, and the ring around the aumbry. The aumbry cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(5,12)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, and `(29,16)`. The pyx cracks stay on their cells. `(29,16)` is the new crack, on the new column, immediately east of `(28,16)`. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The aumbry is the same solid 14×6 rectangle the pyx used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the pyx left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(6,12)` stays open. `(3,1)` stays closed. `(2,1)` stays closed. `(3,12)` stays closed. `(25,2)` stays closed. `(26,15)`, `(27,15)`, and `(28,16)` stay cracks. `(4,12)` is closed.

The full sheet is `71 × 3 + 28 × 8 + 15 = 452` coin. There are 71 corridors. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, and the pyx use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the pyx's closures carried forward and only the new crack `(29,16)` added, surveys at 122 oil. No new cell brings that survey to 120. Closing `(6,12)` raises it to 126, so `(6,12)` stays open. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing a ring tile or the warden's east swing would bring the survey to 120 and would break the sheet. Every other legal cell fails, so `(4,12)` is closed and the survey is 120. The large flask holds 120. The Pyx Chamber window was 1852 by 720. Adding the Aumbry card makes each card narrower. At 1919 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 1920 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, and The Pyx Chamber sit inside their headings. The Aumbry card sits immediately to the right of the Pyx Chamber card, with an 8-pixel gap, and does not cover it.


## The Piscina

Hand-authored, 32 by 21. `S` start, `L` lift, `H` piscina crack, `E` warden, `@` the piscina. `Y` is the bell, so it is not free. Walking backward from `Z`, every letter is already bound. `Z` stays the aumbry. `X` is the crossing, `W` the well, `V` the transept, `U` the ambulatory, `T` the chart, `S` the start, `R` the reliquary and the rood, `Q` the chevet, `P` the binding press, `O` the retrochoir, `N` the font, `M` the lady chapel, `L` the lift, `K` the clock, `J` the feretory, `I` the chantry, `H` a crack, `G` the sacristy, `F` the pyx, `E` the warden, `D` the scriptorium desk, `C` the choir, `B` the undercroft trough, and `A` the apse. The next free single survey glyph, walking backward past `A`, is `@`. The piscina is wall for the sheet and is drawn as a stone drain basin, distinct from the aumbry's recessed stone cupboard, the pyx's gilt iron vessel in its grille, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. Bumping it inks a wall. Walls stay warm limestone. Piscina cracks read as wet drain seams, distinct from the aumbry's pale mortar. The west aisle down to the lift path is open floor. The piers are ordinary walls, except `(19,11)`, which stays the open door.

```
################################
#S##############################
#.##############################
#H####...................H######
#.####.@@@@@@@@@@@@@@.###H######
#H####.@@@@@@@@@@@@@@.###H######
#.####.@@@@@@@@@@@@@@.###H######
#H####.@@@@@@@@@@@@@@.###H######
#.####.@@@@@@@@@@@@@@.###H######
#H####.@@@@@@@@@@@@@@.###H######
#.####................###H######
#H........L########.#####H######
######.H.E.########H.....H######
#########################H######
#########################H######
#########################HHHH###
#########################HHHHHH#
################################
################################
################################
################################
```

Record every corridor, the twenty-nine piscina cracks, and the ring around the piscina. The piscina cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, and `(30,16)`. `(30,16)` is the new crack, on the new column, immediately east of `(29,16)`. `(28,15)` is the seam opened so the crack count stays twenty-nine. `(5,12)` is closed. `(29,16)`, `(28,16)`, `(27,15)`, and `(26,15)` stay cracks. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The piscina is the same solid 14×6 rectangle the aumbry used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the aumbry left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor. `(6,12)` stays open. `(4,12)` stays closed. `(3,1)` stays closed. `(2,1)` stays closed. `(3,12)` stays closed. `(25,2)` stays closed.

The full sheet is `71 × 3 + 29 × 8 + 15 = 460` coin. There are 71 corridors. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, and the aumbry use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the aumbry's closures carried forward and only the new crack `(30,16)` added, surveys at 122 oil. No new cell brings that survey to 120. Closing `(6,12)` raises it to 126, so `(6,12)` stays open. Reopening `(2,1)` or `(4,12)` raises the survey, so both stay closed. Closing a ring tile or the warden's east swing would bring the survey to 120 and would break the sheet. Every other previously open cell surveys at 132 or more. The west swing surveys at 121. Closing the dead-end crack `(5,12)` returns the survey to 120 and drops the count to 28 cracks. Opening `(28,15)` as a crack puts the count back to 29 without adding oil, so `(5,12)` is closed and `(28,15)` is the seam. The large flask holds 120. The Aumbry window was 1920 by 720. Adding the Piscina card makes each card narrower. At 1987 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 1988 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, and The Aumbry sit inside their headings. The Piscina card sits immediately to the right of the Aumbry card, with an 8-pixel gap, and does not cover it.


## The Sedilia

Hand-authored, 33 by 21. `S` start, `L` lift, `H` sedilia crack, `E` warden, `?` the sedilia. `@` is the piscina, so it is not free. Walking backward from `@` the same way the piscina walked past `A` lands on `?`. `?` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The sedilia is wall for the sheet and is drawn as three stone seats cut into the wall, distinct from the piscina's stone drain basin, the aumbry's recessed stone cupboard, the pyx's gilt iron vessel, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. `H` remains the crack mark. The sedilia cracks read as worn seat joints, not the piscina's wet drain seams, the aumbry's pale mortar, the pyx's iron soot, the sacristy's linen, the feretory's silver mounts, or the chantry's candle-gilt pricks.

```
#################################
#S###############################
#.###############################
#H####...................H#######
#.####.??????????????.###H#######
#H####.??????????????.###H#######
#.####.??????????????.###H#######
#H####.??????????????.###H#######
#.####.??????????????.###H#######
#H####.??????????????.###H#######
#.####................###H#######
#H........L########.#####H#######
#######H.E.########H.....H#######
#########################H#######
#########################H#######
#########################HHHH####
#########################HHHHHHH#
#################################
#################################
#################################
#################################
```

Record every corridor, the thirty sedilia cracks, and the ring around the sedilia. The sedilia cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, and `(31,16)`. `(31,16)` is the new crack, on the new column, immediately east of `(30,16)`. `(30,16)`, `(29,16)`, `(28,16)`, `(28,15)`, `(27,15)`, and `(26,15)` stay cracks. `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, and `(3,1)` stay closed. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`, with open corridor immediately west at `(8,12)` and east at `(10,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The sedilia is the same solid 14×6 rectangle the piscina used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the piscina left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor.

The full sheet is `70 × 3 + 30 × 8 + 15 = 465` coin. There are 70 corridors. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, and the piscina use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the piscina's closures carried forward and only the new crack `(31,16)` added, surveys at 122 oil: 71 corridors and 30 cracks. No new cell brings that survey to 120. Reopening `(2,1)` or `(5,12)` surveys at 124. Reopening `(4,12)` surveys at 132. Closing a ring tile or the warden's east swing would bring the survey to 120 and would break the sheet. The west swing surveys at 121. Every other previously open cell surveys at 132. Closing `(6,12)` is the only remaining cell that returns the survey to 120, and it keeps all thirty cracks, so `(6,12)` is closed. The large flask holds 120. The Piscina window was 1988 by 720. Adding the Sedilia card makes each card narrower. At 2055 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2056 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, and The Piscina sit inside their headings. The Sedilia card sits immediately to the right of the Piscina card, with an 8-pixel gap, and does not cover it.


## The Credence

Hand-authored, 34 by 21. `S` start, `L` lift, `H` credence crack, `E` warden, `>` the credence. `?` is the sedilia and `@` is the piscina, so neither is free. Walking backward from `?` lands on `>`. `>` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. `=` is the crypt. The credence is wall for the sheet and is drawn as a stone shelf on two legs, with one small vessel on top, distinct from the sedilia's three stone seats, the piscina's stone drain basin, the aumbry's recessed stone cupboard, the pyx's gilt iron vessel, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. `H` remains the crack mark. The credence cracks read as pale shelf dust, not the sedilia's worn seat joints, the piscina's wet drain seams, the aumbry's pale mortar, the pyx's iron soot, the sacristy's linen, the feretory's silver mounts, or the chantry's candle-gilt pricks.

```
##################################
#S################################
#.################################
#H####...................H########
#.####.>>>>>>>>>>>>>>.###H########
#H####.>>>>>>>>>>>>>>.###H########
#.####.>>>>>>>>>>>>>>.###H########
#H####.>>>>>>>>>>>>>>.###H########
#.####.>>>>>>>>>>>>>>.###H########
#H####.>>>>>>>>>>>>>>.###H########
#.####................###H########
#H........L########.#####H########
#######H.E#########H.....H########
#########################H########
#########################H########
#########################HHHH#####
#########################HHHHHHHH#
##################################
##################################
##################################
##################################
```

Record every corridor, the thirty-one credence cracks, and the ring around the credence. The credence cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, and `(32,16)`. `(32,16)` is the new crack, on the new column, immediately east of `(31,16)`. `(31,16)`, `(30,16)`, `(29,16)`, `(28,16)`, `(28,15)`, `(27,15)`, and `(26,15)` stay cracks. No crack is closed. `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, and `(3,1)` stay closed. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` is closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The credence is the same solid 14×6 rectangle the sedilia used, at columns 7–20 and rows 4–9. The ring is the same 44-tile corridor cycle, left where the sedilia left it: `(6,3)` through `(21,3)`, the sides `(6,4)` `(21,4)` `(6,5)` `(21,5)` `(6,6)` `(21,6)` `(6,7)` `(21,7)` `(6,8)` `(21,8)` `(6,9)` `(21,9)`, and `(6,10)` through `(21,10)`. Every ring tile is ordinary floor.

The full sheet is `69 × 3 + 31 × 8 + 15 = 470` coin. There are 69 corridors and 31 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, and the sedilia use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the sedilia's closures carried forward and only the new crack `(32,16)` added, surveys at 122 oil: 70 corridors and 31 cracks. No other previously open cell brings that survey to 120. Reopening `(2,1)` or `(6,12)` surveys at 124. Reopening `(5,12)` surveys at 130. Reopening `(4,12)` surveys at 132. The west swing surveys at 121. Closing `(22,3)` surveys at 132. Closing a ring tile would bring the survey to 120 and would break the paid ring, so the ring stays open. The east swing `(10,12)` is the remaining cell that returns the survey to 120 and keeps every crack, so `(10,12)` is closed. The large flask holds 120. The Sedilia window was 2056 by 720. Adding the Credence card makes each card narrower. At 2123 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2124 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, and The Sedilia sit inside their headings. The Credence card sits immediately to the right of the Sedilia card, with an 8-pixel gap, and does not cover it.

## The Reredos

Hand-authored, 35 by 21. `S` start, `L` lift, `H` reredos crack, `E` warden, `<` the reredos. `>` is the credence, `?` is the sedilia, and `@` is the piscina, so none of those is free. Walking backward from `>` skips `=`, which is the crypt, and lands on `<`. `<` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The reredos is wall for the sheet and is drawn as a carved stone screen behind the altar, with a dark central cross, distinct from the credence's stone shelf, the sedilia's three stone seats, the piscina's stone drain basin, the aumbry's recessed stone cupboard, the pyx's gilt iron vessel, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. `H` remains the crack mark. The reredos cracks read as carved plaster, not the credence's pale shelf dust, the sedilia's worn seat joints, the piscina's wet drain seams, the aumbry's pale mortar, the pyx's iron soot, the sacristy's linen, the feretory's silver mounts, or the chantry's candle-gilt pricks.

```
###################################
#S#################################
#.#################################
#H####...................H#########
#.####.<<<<<<<<<<<<<<.###H#########
#H####.<<<<<<<<<<<<<<.###H#########
#.####.<<<<<<<<<<<<<<.###H#########
#H####.<<<<<<<<<<<<<<.###H#########
#.####.<<<<<<<<<<<<<<.###H#########
#H####.<<<<<<<<<<<<<<.###H#########
#.####...#............###H#########
#H........L########.#####H#########
#######H.E#########H.....H#########
#########################H#########
#########################H#########
#########################HHHH######
#########################HHHHHHHHH#
###################################
###################################
###################################
###################################
```

Record every corridor, the thirty-two reredos cracks, and the ring around the reredos. The reredos cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(33,16)` is the new crack, on the new column, immediately east of `(32,16)`. `(32,16)`, `(31,16)`, `(30,16)`, `(29,16)`, `(28,16)`, `(28,15)`, `(27,15)`, and `(26,15)` stay cracks. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, and `(3,1)` stay closed. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The reredos is the same solid 14×6 rectangle the credence used, at columns 7–20 and rows 4–9. The ring keeps the credence's 44-tile cycle except at `(9,10)`, which is closed. From `(8,10)` it steps through `(8,11)`, `(9,11)`, and the lift `(10,11)`, then rejoins at `(10,10)`. That is 46 tiles, and every one is a corridor, so the ring still pays. `(21,4)` and `(7,10)` stay open.

The full sheet is `68 × 3 + 32 × 8 + 15 = 475` coin. There are 68 corridors and 32 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, and the credence use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. The one-column growth, with the credence's closures carried forward and only the new crack `(33,16)` added, surveys at 122 oil: 69 corridors and 32 cracks. No new cell brings that survey to 120. Reopening `(2,1)`, `(6,12)`, or `(10,12)` surveys at 124. Reopening `(5,12)` surveys at 130. Reopening `(4,12)` surveys at 132. The west swing surveys at 121. Closing `(22,3)` surveys at 132. Closing `(21,4)`, `(7,10)`, or `(9,10)` surveys at 120. `(21,4)` and `(7,10)` stay open. `(9,10)` is the closure that returns the survey to 120 and keeps every crack. The ring steps around that cell through `(8,11)`, `(9,11)`, and the lift, so it still pays. The large flask holds 120. The Credence window was 2124 by 720. Adding the Reredos card makes each card narrower. At 2191 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2192 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, and The Credence sit inside their headings. The Reredos card sits immediately to the right of the Credence card, with an 8-pixel gap, and does not cover it.

## The Predella

Hand-authored, 36 by 21. `S` start, `L` lift, `H` predella crack, `E` warden, `[` the predella. `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `[` is the next free glyph after `<`. `[` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The predella is wall for the sheet and is drawn as a painted step under the altarpiece, distinct from the reredos's carved stone screen, the credence's stone shelf, the sedilia's three stone seats, the piscina's stone drain basin, the aumbry's recessed stone cupboard, the pyx's gilt iron vessel, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. `H` remains the crack mark. The predella cracks read as flaked gesso, not the reredos's carved plaster, the credence's pale shelf dust, the sedilia's worn seat joints, the piscina's wet drain seams, the aumbry's pale mortar, the pyx's iron soot, the sacristy's linen, the feretory's silver mounts, or the chantry's candle-gilt pricks.

```
####################################
#S##################################
#.##################################
#H####...................H##########
#.####.[[[[[[[[[[[[[[.###H##########
#H####.[[[[[[[[[[[[[[.###H##########
#.####.[[[[[[[[[[[[[[.###H##########
#H####.[[[[[[[[[[[[[[.###H##########
#.####.[[[[[[[[[[[[[[.###H##########
#H####.[[[[[[[[[[[[[[.###H##########
#.####..##............###H##########
#H........L########.#####H##########
#######H.E#########H.....H##########
#########################H##########
#########################H##########
#########################HHHHH######
#########################HHHHHHHHH##
####################################
####################################
####################################
####################################
```

Record every corridor, the thirty-three predella cracks, and the ring around the predella. The predella cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(29,15)` is the new crack, immediately east of `(28,15)`. `(33,16)` stays a crack. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, and `(9,10)` stay closed. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The predella is the same solid 14×6 rectangle the reredos used, at columns 7–20 and rows 4–9. The ring keeps the reredos walk and also steps around `(8,10)` through `(7,11)`. `(9,10)` stays closed and is still stepped around through `(8,11)`, `(9,11)`, and the lift. `(21,4)` and `(7,10)` stay open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `67 × 3 + 33 × 8 + 15 = 480` coin. There are 67 corridors and 33 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, and the reredos use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(29,15)` surveys at 120 oil: 68 corridors and 33 cracks. `(24,13)` and `(26,14)` do the same and stay walls. A new-column crack such as `(34,16)` surveys at 122, and closing `(8,10)` leaves that survey at 122. `(21,4)` would return that survey to 120, and `(21,4)` stays open. `(7,10)` stays open. `(10,10)` and `(20,10)` return particular cracks to 120 and break the surrounding cycle, so neither is closed. `(8,10)` is the closure. The ring steps around it through `(7,11)`. The large flask holds 120. The Reredos window was 2192 by 720. Adding the Predella card makes each card narrower. At 2259 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2260 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, and The Reredos sit inside their headings. The Predella card sits immediately to the right of the Reredos card, with an 8-pixel gap, and does not cover it.

## The Dossal

Hand-authored, 37 by 21. `S` start, `L` lift, `H` dossal crack, `E` warden, `{` the dossal. `[` is the predella, `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `{` is the next free glyph after `[`. `{` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The dossal is wall for the sheet and is drawn as a hanging cloth behind the altar, distinct from the predella's painted step, the reredos's carved stone screen, the credence's stone shelf, the sedilia's three stone seats, the piscina's stone drain basin, the aumbry's recessed stone cupboard, the pyx's gilt iron vessel, the sacristy's dark oak vestment press, the feretory's pale stone shrine chest, and the chantry's painted altar screen. `H` remains the crack mark. The dossal cracks read as frayed warp, not the predella's flaked gesso, the reredos's carved plaster, the credence's pale shelf dust, the sedilia's worn seat joints, the piscina's wet drain seams, the aumbry's pale mortar, the pyx's iron soot, the sacristy's linen, the feretory's silver mounts, or the chantry's candle-gilt pricks.

```
#####################################
#S###################################
#.###################################
#H####...................H###########
#.####.{{{{{{{{{{{{{{.###H###########
#H####.{{{{{{{{{{{{{{.###H###########
#.####.{{{{{{{{{{{{{{.###H###########
#H####.{{{{{{{{{{{{{{.###H###########
#.####.{{{{{{{{{{{{{{.###H###########
#H####.{{{{{{{{{{{{{{.###H###########
#.####..###...........###H###########
#H........L.#######.#####H###########
#######H.E#########H.....H###########
#########################H###########
#########################H###########
#########################HHHHHH######
#########################HHHHHHHHH###
#####################################
#####################################
#####################################
#####################################
```

Record every corridor, the thirty-four dossal cracks, and the ring around the dossal. The dossal cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(30,15)` is the new crack, immediately east of `(29,15)`. `(29,15)` and `(33,16)` stay cracks. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, `(9,10)`, and `(8,10)` stay closed. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The dossal is the same solid 14×6 rectangle the predella used, at columns 7–20 and rows 4–9. The ring keeps the predella walk and also steps around `(10,10)` through `(11,11)` and the lift. `(11,11)` is opened so that step is a corridor. `(8,10)` and `(9,10)` stay closed and are still stepped around, `(8,10)` through `(7,11)` and `(9,10)` through `(8,11)`, `(9,11)`, and the lift. `(21,4)` and `(7,10)` stay open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `67 × 3 + 34 × 8 + 15 = 488` coin. There are 67 corridors and 34 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, the reredos, and the predella use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(30,15)` surveys at 120 oil: 67 corridors and 34 cracks. The existing tour already visits it, the way the predella's `(29,15)` was already on the tour. `(24,13)` and `(26,14)` do the same and stay walls. No off-tour crack returns to 120 through a ring closure the ring can step around while `(21,4)` and `(7,10)` stay open. `(7,10)` is the only ring tile with a corridor detour already open, through `(6,11)`. Closing it on a new-column crack such as `(34,16)` surveys at 120, and `(7,10)` stays open. `(21,4)` would also return that crack to 120, and it stays open. Closing `(10,10)` and opening `(11,11)` lets the ring step around `(10,10)`. That pair does not change the oil, so an off-tour crack such as `(34,16)` stays at 122. `(30,15)` keeps the survey at 120. The closure removes one corridor and the opening adds one, so the corridor count stays 67 rather than falling to 66, and the coin is 488 rather than 485. The large flask holds 120. The Predella window was 2260 by 720. Adding the Dossal card makes each card narrower. At 2327 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2328 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, The Reredos, and The Predella sit inside their headings. The Dossal card sits immediately to the right of the Predella card, with an 8-pixel gap, and does not cover it.

## The Retable

Hand-authored, 38 by 21. `S` start, `L` lift, `H` retable crack, `E` warden, `]` the retable. `{` is the dossal, `[` is the predella, `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `]` is the next free glyph after `{`. `]` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The retable is wall for the sheet and is drawn as a framed panel above the altar, distinct from the dossal's hanging cloth, the predella's painted step, and the reredos's carved stone screen. `H` remains the crack mark. The retable cracks read as split gilding, not the dossal's frayed warp, the predella's flaked gesso, or the reredos's carved plaster.

```
######################################
#S####################################
#.####################################
#H####...................H############
#.####.]]]]]]]]]]]]]].###H############
#H####.]]]]]]]]]]]]]].###H############
#.####.]]]]]]]]]]]]]].###H############
#H####.]]]]]]]]]]]]]].###H############
#.####.]]]]]]]]]]]]]].###H############
#H####.]]]]]]]]]]]]]].###H############
#.####..###...........###H############
#H........L.#######.#####H############
#######H.E#########H.....H############
#########################H############
#########################H############
#########################HHHHHHH######
#########################HHHHHHHHH####
######################################
######################################
######################################
######################################
```

Record every corridor, the thirty-five retable cracks, and the ring around the retable. The retable cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(31,15)` is the new crack, the wall immediately east of `(30,15)`. `(30,15)` and `(33,16)` stay cracks. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, `(9,10)`, `(8,10)`, and `(10,10)` stay closed. `(11,11)` stays open. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The retable is the same solid 14×6 rectangle the dossal used, at columns 7–20 and rows 4–9. The ring keeps the dossal walk. It still steps around `(10,10)` through `(11,11)` and the lift, and it still steps around `(8,10)` through `(7,11)` and around `(9,10)` through `(8,11)`, `(9,11)`, and the lift. `(21,4)` and `(7,10)` stay open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `67 × 3 + 35 × 8 + 15 = 496` coin. There are 67 corridors and 35 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, the reredos, the predella, and the dossal use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(31,15)` surveys at 120 oil: 67 corridors and 35 cracks. The existing tour already visits it, the way the dossal's `(30,15)` was already on the tour. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. The dossal closure stays in place: `(10,10)` closed and `(11,11)` open. The large flask holds 120. The Dossal window was 2328 by 720. Adding the Retable card makes each card narrower. At 2395 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2396 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, The Reredos, The Predella, and The Dossal sit inside their headings. The Retable card sits immediately to the right of the Dossal card, with an 8-pixel gap, and does not cover it.

## The Tester

Hand-authored, 39 by 21. `S` start, `L` lift, `H` tester crack, `E` warden, `}` the tester. `]` is the retable, `{` is the dossal, `[` is the predella, `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `}` is the next free glyph after `]`. `}` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The tester is wall for the sheet and is drawn as a canopy over the altar, distinct from the retable's framed panel, the dossal's hanging cloth, the predella's painted step, and the reredos's carved stone screen. `H` remains the crack mark. The tester cracks read as worn gilt nails, not the retable's split gilding, the dossal's frayed warp, the predella's flaked gesso, or the reredos's carved plaster.

```
#######################################
#S#####################################
#.#####################################
#H####...................H#############
#.####.}}}}}}}}}}}}}}.###H#############
#H####.}}}}}}}}}}}}}}.###H#############
#.####.}}}}}}}}}}}}}}.###H#############
#H####.}}}}}}}}}}}}}}.###H#############
#.####.}}}}}}}}}}}}}}.###H#############
#H####.}}}}}}}}}}}}}}.###H#############
#.####..###...........###H#############
#H........L.#######.#####H#############
#######H.E#########H.....H#############
#########################H#############
#########################H#############
#########################HHHHHHHH######
#########################HHHHHHHHH#####
#######################################
#######################################
#######################################
#######################################
```

Record every corridor, the thirty-six tester cracks, and the ring around the tester. The tester cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(32,15)` is the new crack, the wall immediately east of `(31,15)`. `(31,15)` and `(33,16)` stay cracks. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, `(9,10)`, `(8,10)`, and `(10,10)` stay closed. `(11,11)` stays open. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The tester is the same solid 14×6 rectangle the retable used, at columns 7–20 and rows 4–9. The ring keeps the retable walk. There is no new closure. It still steps around `(10,10)` through `(11,11)` and the lift, and it still steps around `(8,10)` through `(7,11)` and around `(9,10)` through `(8,11)`, `(9,11)`, and the lift. `(21,4)` and `(7,10)` stay open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `67 × 3 + 36 × 8 + 15 = 504` coin. There are 67 corridors and 36 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, the reredos, the predella, the dossal, and the retable use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(32,15)` surveys at 120 oil: 67 corridors and 36 cracks. The existing tour already visits it, the way the retable's `(31,15)` was already on the tour. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. `(10,10)` stays closed and `(11,11)` stays open. The large flask holds 120. The Retable window was 2396 by 720. Adding the Tester card makes each card narrower. At 2463 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2464 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, The Reredos, The Predella, The Dossal, and The Retable sit inside their headings. The Tester card sits immediately to the right of the Retable card, with an 8-pixel gap, and does not cover it.

## The Riddel

Hand-authored, 40 by 21. `S` start, `L` lift, `H` riddel crack, `E` warden, `~` the riddel. `}` is the tester, `]` is the retable, `{` is the dossal, `[` is the predella, `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `~` is the next free glyph after `}`. `~` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The riddel is wall for the sheet and is drawn as side curtains beside the altar, distinct from the tester's canopy, the retable's framed panel, the dossal's hanging cloth, and the reredos's carved stone screen. `H` remains the crack mark. The riddel cracks read as faded dye, not the tester's worn gilt nails, the retable's split gilding, the dossal's frayed warp, or the reredos's carved plaster.

```
########################################
#S######################################
#.######################################
#H####...................H##############
#.####.~~~~~~~~~~~~~~.###H##############
#H####.~~~~~~~~~~~~~~.###H##############
#.####.~~~~~~~~~~~~~~.###H##############
#H####.~~~~~~~~~~~~~~.###H##############
#.####.~~~~~~~~~~~~~~.###H##############
#H####.~~~~~~~~~~~~~~.###H##############
#.####..###...........###H##############
#H........L.#######.#####H##############
#######H.E#########H.....H##############
#########################H##############
#########################H##############
#########################HHHHHHHHH######
#########################HHHHHHHHH######
########################################
########################################
########################################
########################################
```

Record every corridor, the thirty-seven riddel cracks, and the ring around the riddel. The riddel cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(33,15)` is the new crack, the wall immediately east of `(32,15)`. `(32,15)` and `(33,16)` stay cracks. No crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, `(9,10)`, `(8,10)`, and `(10,10)` stay closed. `(11,11)` stays open. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The riddel is the same solid 14×6 rectangle the tester used, at columns 7–20 and rows 4–9. The ring keeps the tester walk. There is no new closure. It still steps around `(10,10)` through `(11,11)` and the lift, and it still steps around `(8,10)` through `(7,11)` and around `(9,10)` through `(8,11)`, `(9,11)`, and the lift. `(21,4)` and `(7,10)` stay open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `67 × 3 + 37 × 8 + 15 = 512` coin. There are 67 corridors and 37 cracks. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, the reredos, the predella, the dossal, the retable, and the tester use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(33,15)` surveys at 120 oil: 67 corridors and 37 cracks. The existing tour already visits it, the way the tester's `(32,15)` was already on the tour. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. `(10,10)` stays closed and `(11,11)` stays open. The large flask holds 120. The Tester window was 2464 by 720. Adding the Riddel card makes each card narrower. At 2531 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2532 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, The Reredos, The Predella, The Dossal, The Retable, and The Tester sit inside their headings. The Riddel card sits immediately to the right of the Tester card, with an 8-pixel gap, and does not cover it.

## The Frontal

Hand-authored, 41 by 21. `S` start, `L` lift, `H` frontal crack, `E` warden, `!` the frontal. `~` is the riddel, `}` is the tester, `]` is the retable, `{` is the dossal, `[` is the predella, `<` is the reredos, `>` is the credence, `?` is the sedilia, and `=` is the crypt, so none of those is free. `!` is the next free glyph after `~`. Space is the next code point and it is unused, but it is not a distinct mark. `!` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. The frontal is wall for the sheet and is drawn as a cloth hung on the front of the altar, distinct from the riddel's side curtains, the tester's canopy, the retable's framed panel, and the dossal's hanging cloth. `H` remains the crack mark. The frontal cracks read as worn fringe, not the riddel's faded dye, the tester's worn gilt nails, the retable's split gilding, or the dossal's frayed warp.

```
#########################################
#S#######################################
#.#######################################
#H####...................H###############
#.####.!!!!!!!!!!!!!!.###H###############
#H####.!!!!!!!!!!!!!!.###H###############
#.####.!!!!!!!!!!!!!!.###H###############
#H####.!!!!!!!!!!!!!!.###H###############
#.####.!!!!!!!!!!!!!!.###H###############
#H####.!!!!!!!!!!!!!!.###H###############
#.####.####...........###H###############
#H........L.#######.#####H###############
#######H.E#########H.....H###############
#########################H###############
#########################H###############
#########################HHHHHHHHHH######
#########################HHHHHHHHH#######
#########################################
#########################################
#########################################
#########################################
```

Record every corridor, the thirty-eight frontal cracks, and the ring around the frontal. The frontal cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(34,15)` is the wall immediately east of `(33,15)`. It is not on the existing tour: adding only that crack surveys at 122 oil. There is no on-tour wall east of `(33,15)`. `(33,15)` and `(33,16)` stay cracks. No carried crack is closed. `(10,12)`, `(6,12)`, `(5,12)`, `(4,12)`, `(25,2)`, `(3,12)`, `(2,1)`, `(3,1)`, `(9,10)`, `(8,10)`, `(10,10)`, and `(7,10)` stay closed. `(11,11)` and `(6,11)` stay open. `(1,12)`, `(1,13)`, and `(1,14)` are ordinary walls. The warden stands at `(9,12)`. The west swing `(8,12)` stays open. The east swing `(10,12)` stays closed. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. The frontal is the same solid 14×6 rectangle the riddel used, at columns 7–20 and rows 4–9. The ring keeps the riddel walk except at `(7,10)`. `(7,10)` is closed, and the ring steps around it through `(6,11)`, which was already open. It still steps around `(10,10)` through `(11,11)` and the lift, and it still steps around `(8,10)` through `(7,11)` and around `(9,10)` through `(8,11)`, `(9,11)`, and the lift. `(21,4)` stays open. Every ring tile is a corridor, so the ring still pays.

The full sheet is `66 × 3 + 38 × 8 + 15 = 517` coin. There are 66 corridors and 38 cracks. Closing `(7,10)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the chantry, the sacristy, the pyx, the aumbry, the piscina, the sedilia, the credence, the reredos, the predella, the dossal, the retable, the tester, and the riddel use, so the small flask has a margin of 5. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(34,15)` surveys at 122 oil. `(24,13)`, `(26,14)`, and `(8,10)` do survey at 120 and stay walls. Closing `(7,10)` returns the `(34,15)` survey to 120, with 66 corridors and 38 cracks. Closing `(21,4)` would do the same and would break the ring, because that tile has no corridor detour, so `(21,4)` stays open. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. `(10,10)` stays closed and `(11,11)` stays open. The large flask holds 120. The Riddel window was 2532 by 720. Adding the Frontal card makes each card narrower. At 2599 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2600 by 720, the smallest width at which The Scriptorium, The Ambulatory, The Chevet, The Retrochoir, The Lady Chapel, The Feretory, The Chantry, The Sacristy, The Pyx Chamber, The Aumbry, The Piscina, The Sedilia, The Credence, The Reredos, The Predella, The Dossal, The Retable, The Tester, and The Riddel sit inside their headings. The Frontal card sits immediately to the right of the Riddel card, with an 8-pixel gap, and does not cover it.

## The Pall

Hand-authored, 42 by 21. `S` start, `L` lift, `H` pall crack, `E` warden, `"` the pall. `"` is the next mark after `!`. Space was the code point before `!` and was skipped because it is not a distinct mark. `"` is unused, and an unknown glyph inks as a wall, so the survey binds it as one glyph. `!` is the frontal. The pall is wall for the sheet and is drawn as a linen square laid over the altar, distinct from the frontal's cloth on the front of the altar. `H` remains the crack mark.

```
##########################################
#S########################################
#.########################################
#H####...................H################
#.####.""""""""""""""####H################
#H####."""""""""""""".###H################
#.####."""""""""""""".###H################
#H####."""""""""""""".###H################
#.####."""""""""""""".###H################
#H####."""""""""""""".###H################
#.####.####...........###H################
#H........L.#######.#####H################
#######H.E#########H.....H################
#########################H################
#########################H################
#########################HHHHHHHHHHH######
#########################HHHHHHHHH########
##########################################
##########################################
##########################################
##########################################
```

Record every corridor, the thirty-nine pall cracks, and the ring around the pall. The pall cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(35,15)` is the wall immediately east of `(34,15)`. It is not on the tour: adding only that crack surveys at 122 oil. Closing `(21,4)` returns that survey to 120 oil and the same 19 steps. It is the only such cell, so `(21,4)` cannot stay open. `(20,4)` is the pall and `(22,4)` is a wall, so there is no already-open corridor detour. The recorded walk is the frontal ring without `(21,4)`, open between `(21,3)` and `(21,5)`. `(6,11)` stays open, and the walk still steps around `(7,10)` through `(6,11)`. `(10,10)` stays closed and `(11,11)` stays open. `(8,10)` and `(9,10)` stay closed. `(8,12)` stays open. `(10,12)` stays closed. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `65 × 3 + 39 × 8 + 15 = 522` coin. There are 65 corridors and 39 cracks. Closing `(21,4)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the frontal uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(35,15)` surveys at 122 oil while `(21,4)` stays open. The large flask holds 120. The Frontal window was 2600 by 720. Adding the Pall card makes each card narrower. At 2667 the last letters of The Scriptorium and The Ambulatory are still clipped. The floor select is 2668 by 720. The Pall card sits immediately to the right of the Frontal card, with an 8-pixel gap, and does not cover it.

## The Herse

Hand-authored, 43 by 21. `S` start, `L` lift, `H` herse crack, `E` warden, `$` the herse. `#` is the wall mark and is already used, so `$` is the glyph. `$` is unused, and an unknown glyph inks as a wall. `"` is the pall. The herse is wall for the sheet and is drawn as an iron candle frame set over the altar, distinct from the pall's linen square. `H` remains the crack mark.

```
###########################################
#S#########################################
#.#########################################
#H####...................H#################
#.####.$$$$$$$$$$$$$$####H#################
#H####.$$$$$$$$$$$$$$####H#################
#.####.$$$$$$$$$$$$$$.###H#################
#H####.$$$$$$$$$$$$$$.###H#################
#.####.$$$$$$$$$$$$$$.###H#################
#H####.$$$$$$$$$$$$$$.###H#################
#.####.####...........###H#################
#H........L.#######.#####H#################
#######H.E#########H.....H#################
#########################H#################
#########################H#################
#########################HHHHHHHHHHHH######
#########################HHHHHHHHH#########
###########################################
###########################################
###########################################
###########################################
```

Record every corridor, the forty herse cracks, and the ring around the herse. The herse cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(36,15)` is the wall immediately east of `(35,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,4)` stays closed. Closing `(21,5)` returns that survey to 120 oil and the same 19 steps. It is the only such cell. `(21,4)` and `(22,5)` are walls and `(20,5)` is the pall, so there is no already-open corridor detour. The recorded walk drops `(21,5)` and is open between `(21,3)` and `(21,6)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `64 × 3 + 40 × 8 + 15 = 527` coin. There are 64 corridors and 40 cracks. Closing `(21,5)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the pall uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(36,15)` surveys at 122 oil while `(21,5)` stays open. The large flask holds 120. The Pall window was 2668 by 720. The floor select is 2736 by 720, sixty-eight pixels wider. The Herse card sits immediately to the right of the Pall card, with an 8-pixel gap, and does not cover it.

## The Catafalque

Hand-authored, 44 by 21. `S` start, `L` lift, `H` catafalque crack, `E` warden, `%` the catafalque. `%` is unused, and an unknown glyph inks as a wall. `$` is the herse. The catafalque is wall for the sheet and is drawn as a draped stand set over the altar, distinct from the herse's iron candle frame. `H` remains the crack mark.

```
############################################
#S##########################################
#.##########################################
#H####...................H##################
#.####.%%%%%%%%%%%%%%####H##################
#H####.%%%%%%%%%%%%%%####H##################
#.####.%%%%%%%%%%%%%%####H##################
#H####.%%%%%%%%%%%%%%.###H##################
#.####.%%%%%%%%%%%%%%.###H##################
#H####.%%%%%%%%%%%%%%.###H##################
#.####.####...........###H##################
#H........L.#######.#####H##################
#######H.E#########H.....H##################
#########################H##################
#########################H##################
#########################HHHHHHHHHHHHH######
#########################HHHHHHHHH##########
############################################
############################################
############################################
############################################
```

Record every corridor, the forty-one catafalque cracks, and the ring around the catafalque. The catafalque cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(37,15)` is the wall immediately east of `(36,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,5)` and `(21,4)` stay closed. Closing `(21,6)` returns that survey to 120 oil and the same 19 steps. It is the only such cell. `(21,5)` and `(22,6)` are walls and `(20,6)` is the herse, so there is no already-open corridor detour. The recorded walk drops `(21,6)` and is open between `(21,3)` and `(21,7)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `63 × 3 + 41 × 8 + 15 = 532` coin. There are 63 corridors and 41 cracks. Closing `(21,6)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the herse uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(37,15)` surveys at 122 oil while `(21,6)` stays open. The large flask holds 120. The Herse window was 2736 by 720. The floor select is 2804 by 720, sixty-eight pixels wider. The Catafalque card sits immediately to the right of the Herse card, with an 8-pixel gap, and does not cover it.

## The Bier

Hand-authored, 45 by 21. `S` start, `L` lift, `H` bier crack, `E` warden, `&` the bier. `&` is unused, and an unknown glyph inks as a wall. `%` is the catafalque. The bier is wall for the sheet and is drawn as a timber stretcher set over the altar, distinct from the catafalque's draped stand. `H` remains the crack mark.

```
#############################################
#S###########################################
#.###########################################
#H####...................H###################
#.####.&&&&&&&&&&&&&&####H###################
#H####.&&&&&&&&&&&&&&####H###################
#.####.&&&&&&&&&&&&&&####H###################
#H####.&&&&&&&&&&&&&&####H###################
#.####.&&&&&&&&&&&&&&.###H###################
#H####.&&&&&&&&&&&&&&.###H###################
#.####.####...........###H###################
#H........L.#######.#####H###################
#######H.E#########H.....H###################
#########################H###################
#########################H###################
#########################HHHHHHHHHHHHHH######
#########################HHHHHHHHH###########
#############################################
#############################################
#############################################
#############################################
```

Record every corridor, the forty-two bier cracks, and the ring around the bier. The bier cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(38,15)` is the wall immediately east of `(37,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,7)` returns that survey to 120 oil and the same 19 steps. It is the only such cell. `(21,6)` and `(22,7)` are walls and `(20,7)` is the catafalque, so there is no already-open corridor detour. The recorded walk drops `(21,7)` and is open between `(21,3)` and `(21,8)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `62 × 3 + 42 × 8 + 15 = 537` coin. There are 62 corridors and 42 cracks. Closing `(21,7)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the catafalque uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(38,15)` surveys at 122 oil while `(21,7)` stays open. The large flask holds 120. The Catafalque window was 2804 by 720. The floor select is 2872 by 720, sixty-eight pixels wider. The Bier card sits immediately to the right of the Catafalque card, with an 8-pixel gap, and does not cover it.

## The Cerecloth

Hand-authored, 46 by 21. `S` start, `L` lift, `H` cerecloth crack, `E` warden, `'` the cerecloth. `'` is unused, and an unknown glyph inks as a wall. `&` is the bier. The cerecloth is wall for the sheet and is drawn as a waxed winding cloth set over the altar, distinct from the bier's timber stretcher. `H` remains the crack mark.

```
##############################################
#S############################################
#.############################################
#H####...................H####################
#.####.''''''''''''''####H####################
#H####.''''''''''''''####H####################
#.####.''''''''''''''####H####################
#H####.''''''''''''''####H####################
#.####.''''''''''''''####H####################
#H####.''''''''''''''.###H####################
#.####.####...........###H####################
#H........L.#######.#####H####################
#######H.E#########H.....H####################
#########################H####################
#########################H####################
#########################HHHHHHHHHHHHHHH######
#########################HHHHHHHHH############
##############################################
##############################################
##############################################
##############################################
```

Record every corridor, the forty-three cerecloth cracks, and the ring around the cerecloth. The cerecloth cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(39,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(39,15)` is the wall immediately east of `(38,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,7)`, `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,8)` returns that survey to 120 oil and the same 19 steps. It is the only such cell. `(21,7)` and `(22,8)` are walls and `(20,8)` is the bier, so there is no already-open corridor detour. The recorded walk drops `(21,8)` and is open between `(21,3)` and `(21,9)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `61 × 3 + 43 × 8 + 15 = 542` coin. There are 61 corridors and 43 cracks. Closing `(21,8)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the bier uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(39,15)` surveys at 122 oil while `(21,8)` stays open. The large flask holds 120. The Bier window was 2872 by 720. The floor select is 2940 by 720, sixty-eight pixels wider. The Cerecloth card sits immediately to the right of the Bier card, with an 8-pixel gap, and does not cover it.

## The Hearse

Hand-authored, 47 by 21. `S` start, `L` lift, `H` hearse crack, `E` warden, `(` the hearse. `(` is unused, and an unknown glyph inks as a wall. `'` is the cerecloth. The hearse is wall for the sheet and is drawn as a black carriage set over the altar, distinct from the cerecloth's waxed winding cloth. `H` remains the crack mark.

```
###############################################
#S#############################################
#.#############################################
#H####...................H#####################
#.####.((((((((((((((####H#####################
#H####.((((((((((((((####H#####################
#.####.((((((((((((((####H#####################
#H####.((((((((((((((####H#####################
#.####.((((((((((((((####H#####################
#H####.((((((((((((((####H#####################
#.####.####...........###H#####################
#H........L.#######.#####H#####################
#######H.E#########H.....H#####################
#########################H#####################
#########################H#####################
#########################HHHHHHHHHHHHHHHH######
#########################HHHHHHHHH#############
###############################################
###############################################
###############################################
###############################################
```

Record every corridor, the forty-four hearse cracks, and the ring around the hearse. The hearse cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(39,15)`, `(40,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(40,15)` is the wall immediately east of `(39,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,8)`, `(21,7)`, `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,9)` returns that survey to 120 oil and the same 19 steps. It is the only such cell. `(21,8)` and `(22,9)` are walls and `(20,9)` is the cerecloth, so there is no already-open corridor detour. The recorded walk drops `(21,9)` and is open between `(21,3)` and `(21,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `60 × 3 + 44 × 8 + 15 = 547` coin. There are 60 corridors and 44 cracks. Closing `(21,9)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the cerecloth uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(40,15)` surveys at 122 oil while `(21,9)` stays open. The large flask holds 120. The Cerecloth window was 2940 by 720. The floor select is 3008 by 720, sixty-eight pixels wider. The Hearse card sits immediately to the right of the Cerecloth card, with an 8-pixel gap, and does not cover it.

## The Shroud

Hand-authored, 48 by 21. `S` start, `L` lift, `H` shroud crack, `E` warden, `)` the shroud. `)` is unused, and an unknown glyph inks as a wall. `(` is the hearse. The shroud is wall for the sheet and is drawn as a grey burial cloth set over the altar, distinct from the hearse's black carriage. `H` remains the crack mark.

```
################################################
#S##############################################
#.##############################################
#H####...................H######################
#.####.))))))))))))))####H######################
#H####.))))))))))))))####H######################
#.####.))))))))))))))####H######################
#H####.))))))))))))))####H######################
#.####.))))))))))))))####H######################
#H####.))))))))))))))####H######################
#.####.####..........####H######################
#H........L.#######.#####H######################
#######H.E#########H.....H######################
#########################H######################
#########################H######################
#########################HHHHHHHHHHHHHHHHH######
#########################HHHHHHHHH##############
################################################
################################################
################################################
################################################
```

Record every corridor, the forty-five shroud cracks, and the ring around the shroud. The shroud cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(39,15)`, `(40,15)`, `(41,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(41,15)` is the wall immediately east of `(40,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,9)` through `(21,4)` stay closed. Closing `(21,10)` returns that survey to 120 oil and the same 19 steps. No new cell is opened. `(22,10)`, `(21,11)`, and `(21,9)` are walls. The recorded walk drops `(21,10)` and continues through the already-open `(20,10)`. It is open between `(21,3)` and `(20,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `59 × 3 + 45 × 8 + 15 = 552` coin. There are 59 corridors and 45 cracks. Closing `(21,10)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the hearse uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(41,15)` surveys at 122 oil while `(21,10)` stays open. The large flask holds 120. The Hearse window was 3008 by 720. At that width the new card's heading clips. The floor select is 3076 by 720, sixty-eight pixels wider. The Shroud card sits immediately to the right of the Hearse card, with an 8-pixel gap, and does not cover it.

## The Pyre

Hand-authored, 49 by 21. `S` start, `L` lift, `H` pyre crack, `E` warden, `,` the pyre. `*` is the cistern pit and `+` is the cloister garth, so both are taken. `,` is unused, and an unknown glyph inks as one wall. `)` is the shroud. `(` is the hearse. The pyre is wall for the sheet and is drawn as a stacked fire over the altar, distinct from the shroud's grey burial cloth. `H` remains the crack mark.

```
#################################################
#S###############################################
#.###############################################
#H####...................H#######################
#.####.,,,,,,,,,,,,,,####H#######################
#H####.,,,,,,,,,,,,,,####H#######################
#.####.,,,,,,,,,,,,,,####H#######################
#H####.,,,,,,,,,,,,,,####H#######################
#.####.,,,,,,,,,,,,,,####H#######################
#H####.,,,,,,,,,,,,,,####H#######################
#.####.####.........#####H#######################
#H........L.#######.#####H#######################
#######H.E#########H.....H#######################
#########################H#######################
#########################H#######################
#########################HHHHHHHHHHHHHHHHHH######
#########################HHHHHHHHH###############
#################################################
#################################################
#################################################
#################################################
```

Record every corridor, the forty-six pyre cracks, and the ring around the pyre. The pyre cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(39,15)`, `(40,15)`, `(41,15)`, `(42,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`.`(42,15)` is the wall immediately east of `(41,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,10)` through `(21,4)` stay closed. `(21,11)` and `(22,10)` stay walls. Closing `(20,10)` returns that survey to 120 oil and the same 19 steps. No new cell is opened. `(21,10)`, `(20,11)`, and `(20,9)` are walls. The recorded walk drops `(20,10)` and continues through the already-open `(19,10)`. It is open between `(21,3)` and `(19,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `58 × 3 + 46 × 8 + 15 = 557` coin. There are 58 corridors and 46 cracks. Closing `(20,10)` removes one corridor. The shortest path to the lift is 19 steps, the same cells the shroud uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 120 oil. Adding only `(42,15)` surveys at 122 oil while `(20,10)` stays open. The large flask holds 120. The Shroud window was 3076 by 720. At that width the new card's heading clips. The floor select is 3144 by 720, sixty-eight pixels wider. The Pyre card sits immediately to the right of the Shroud card, with an 8-pixel gap, and does not cover it.

## The Cenotaph

Hand-authored, 50 by 21. `S` start, `L` lift, `H` cenotaph crack, `E` warden, `;` the cenotaph. `.` is the corridor mark, so it cannot ink a wall. `;` is unused, and an unknown glyph inks as one wall. `,` stays the pyre. `*` stays the cistern pit. `+` stays the cloister garth. `)` stays the shroud. `(` stays the hearse. The cenotaph is wall for the sheet and is drawn as a pale stone monument over the altar, distinct from the pyre's stacked fire. `H` remains the crack mark.

```
##################################################
#S################################################
#.################################################
#H####...................H########################
#.####.;;;;;;;;;;;;;;####H########################
#H####.;;;;;;;;;;;;;;####H########################
#.####.;;;;;;;;;;;;;;####H########################
#H####.;;;;;;;;;;;;;;####H########################
#.####.;;;;;;;;;;;;;;####H########################
#H####.;;;;;;;;;;;;;;####H########################
#.####.####........######H########################
#H........L.######..#####H########################
#######H.E#########H.....H########################
#########################H########################
#########################H########################
#########################HHHHHHHHHHHHHHHHHHH######
#########################HHHHHHHHH################
##################################################
##################################################
##################################################
##################################################
```

Record every corridor, the forty-seven cenotaph cracks, and the ring around the cenotaph. The cenotaph cracks are `(1,3)`, `(25,3)`, `(25,4)`, `(1,5)`, `(25,5)`, `(25,6)`, `(1,7)`, `(25,7)`, `(25,8)`, `(1,9)`, `(25,9)`, `(25,10)`, `(1,11)`, `(25,11)`, `(7,12)`, `(19,12)`, `(25,12)`, `(25,13)`, `(25,14)`, `(25,15)`, `(26,15)`, `(27,15)`, `(28,15)`, `(29,15)`, `(30,15)`, `(31,15)`, `(32,15)`, `(33,15)`, `(34,15)`, `(35,15)`, `(36,15)`, `(37,15)`, `(38,15)`, `(39,15)`, `(40,15)`, `(41,15)`, `(42,15)`, `(43,15)`, `(25,16)`, `(26,16)`, `(27,16)`, `(28,16)`, `(29,16)`, `(30,16)`, `(31,16)`, `(32,16)`, and `(33,16)`. `(43,15)` is the wall immediately east of `(42,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)` stays closed. `(21,11)` and `(22,10)` stay walls. `(20,11)` and `(20,9)` are already walls. Closing `(19,10)` alone surveys at 176 oil, because `(19,11)` is open floor and `(19,12)` is a crack, so `(19,10)` is a pass-through. Opening `(18,11)` is the smallest detour that restores the same 19 steps. The survey returns to 122 oil, not 120, because the new crack is still a leaf and the detour is the same length as the closed cell. The recorded walk drops `(19,10)` and is open between `(21,3)` and `(18,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. The warden stands at `(9,12)`. The lift is at `(10,11)`. The start is at `(1,1)`. None of those three moved. Every recorded ring tile is a corridor, so the ring still pays.

The full sheet is `58 × 3 + 47 × 8 + 15 = 565` coin. There are 58 corridors and 47 cracks. Closing `(19,10)` and opening `(18,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the pyre uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 122 oil. Adding only `(43,15)` surveys at 122 oil while `(19,10)` stays open. Closing `(19,10)` without the detour surveys at 176 oil. The sheet without the new crack, with `(19,10)` closed and `(18,11)` open, surveys at 120 oil. The large flask holds 120, so this checked route is two oil above the flask. The Pyre window was 3144 by 720. At that width the new card's heading clips. The floor select is 3212 by 720, sixty-eight pixels wider. The Cenotaph card sits immediately to the right of the Pyre card, with an 8-pixel gap, and does not cover it.

## The Winding

The winding is the forty-eighth floor. `;` stays the cenotaph. `.` stays the corridor mark and inks as floor. `:` is unused and inks as one wall, so the winding is a colon. `#` stays the wall mark. `,` stays the pyre. `*` stays the cistern pit. `+` stays the cloister garth. `)` stays the shroud. `(` stays the hearse.

The sheet grows one cell east of the cenotaph. That new column stays wall. The 14 by 6 cenotaph block becomes the winding. The warden, the lift, the start, and the 19-step path stay where the cenotaph put them. `(44,15)` is the wall immediately east of the cenotaph crack at `(43,15)`. It is not on the tour. Adding only that crack surveys at 124 oil. `(21,4)` through `(21,10)` stay closed. `(20,10)` and `(19,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(18,11)` stays open. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open.

`(18,10)` is the open cell the cenotaph walk uses after the detour. Its north neighbor is the winding and its east neighbor is the closed `(19,10)`. `(18,11)` and `(17,10)` are both open, so `(18,10)` is a pass-through. Closing it alone keeps the 19-step path and surveys at 178 oil. Opening `(17,11)` is the smallest detour that restores those same 19 steps. The new crack stays a leaf. No one-cell, two-cell, or three-cell opening cancels that extra oil while the path stays 19 steps, so the survey is 124 oil, not 122. The recorded walk drops `(18,10)` and is open between `(21,3)` and `(17,10)`.

The full sheet is `58 × 3 + 48 × 8 + 15 = 573` coin. There are 58 corridors and 48 cracks. Closing `(18,10)` and opening `(17,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the cenotaph uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 124 oil. Adding only `(44,15)` surveys at 124 oil while `(18,10)` stays open. Closing `(18,10)` without the detour surveys at 178 oil. The sheet without the new crack, with `(18,10)` closed and `(17,11)` open, surveys at 122 oil. The large flask holds 120, so this checked route is four oil above the flask. The Cenotaph window was 3212 by 720. At that width the new card's heading clips. The floor select is 3280 by 720, sixty-eight pixels wider. The Winding card sits immediately to the right of the Cenotaph card, with an 8-pixel gap, and does not cover it.

## The Charnel

The charnel is the forty-ninth floor. `'` stays the cerecloth. `"` stays the pall. `:` stays the winding. `-` is unused and inks as one wall, so the charnel is a hyphen. `#` stays the wall mark. `;` stays the cenotaph. `.` stays the corridor mark. `,` stays the pyre. `?` stays the sedilia. `!` stays the frontal.

The sheet grows one cell east of the winding. That new column stays wall. The 14 by 6 winding block becomes the charnel. The warden, the lift, the start, and the 19-step path stay where the winding put them. `(45,15)` is the wall immediately east of the winding crack at `(44,15)`. It is not on the tour. Adding only that crack surveys at 126 oil. `(21,4)` through `(21,10)` stay closed. `(20,10)`, `(19,10)`, and `(18,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(17,11)` and `(18,11)` stay open. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open.

`(17,10)` is the open end of the winding walk. Its north neighbor is the charnel and its east neighbor is the closed `(18,10)`. `(17,11)` and `(16,10)` are both open, so `(17,10)` is a pass-through. Closing it alone keeps the 19-step path and surveys at 180 oil. Opening `(16,11)` restores those same 19 steps. The new crack stays a leaf. No one-cell, two-cell, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey is 126 oil. The recorded walk drops `(17,10)` and is open between `(21,3)` and `(16,10)`.

The full sheet is `58 × 3 + 49 × 8 + 15 = 581` coin. There are 58 corridors and 49 cracks. Closing `(17,10)` and opening `(16,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the winding uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 126 oil. Adding only `(45,15)` surveys at 126 oil while `(17,10)` stays open. Closing `(17,10)` without the detour surveys at 180 oil. The sheet without the new crack, with `(17,10)` closed and `(16,11)` open, surveys at 124 oil. The large flask holds 120, so this checked route is six oil above the flask. The Winding window was 3280 by 720. At that width the new card's heading clips. The floor select is 3348 by 720, sixty-eight pixels wider. The Charnel card sits immediately to the right of the Winding card, with an 8-pixel gap, and does not cover it.

## The Sepulchre

The sepulchre is the fiftieth floor. `.` is the corridor mark and inks as floor, so it cannot be the sepulchre. `_` is unused and inks as one wall, so the sepulchre is an underscore. `-` stays the charnel. `+` stays the cloister garth. `'` stays the cerecloth. `"` stays the pall. `#` stays the wall mark.

The sheet grows one cell east of the charnel. That new column stays wall. The 14 by 6 charnel block becomes the sepulchre. The warden, the lift, the start, and the 19-step path stay where the charnel put them. `(46,15)` is the wall immediately east of the charnel crack at `(45,15)`. It is not on the tour. Adding only that crack surveys at 128 oil. `(21,4)` through `(21,10)` stay closed. `(20,10)`, `(19,10)`, `(18,10)`, and `(17,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(16,11)`, `(17,11)`, and `(18,11)` stay open. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open.

`(16,10)` is the open end of the charnel walk. Its north neighbor is the sepulchre and its east neighbor is the closed `(17,10)`. `(16,11)` and `(15,10)` are both open, so `(16,10)` is a pass-through. Closing it alone keeps the 19-step path and surveys at 182 oil. Opening `(15,11)` restores those same 19 steps. The new crack stays a leaf. No one-cell, two-cell, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey is 128 oil. The recorded walk drops `(16,10)` and is open between `(21,3)` and `(15,10)`.

The full sheet is `58 × 3 + 50 × 8 + 15 = 589` coin. There are 58 corridors and 50 cracks. Closing `(16,10)` and opening `(15,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the charnel uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 128 oil. Adding only `(46,15)` surveys at 128 oil while `(16,10)` stays open. Closing `(16,10)` without the detour surveys at 182 oil. The sheet without the new crack, with `(16,10)` closed and `(15,11)` open, surveys at 126 oil. The large flask holds 120, so this checked route is eight oil above the flask. The Charnel window was 3348 by 720. At that width the new card's heading clips. The floor select is 3416 by 720, sixty-eight pixels wider. The Sepulchre card sits immediately to the right of the Charnel card, with an 8-pixel gap, and does not cover it.

## The Vault

The vault is the fifty-first floor. `=` stays the crypt. `~` stays the riddel. `^` is unused and inks as one wall, so the vault is a caret. `_` stays the sepulchre. `-` stays the charnel. `.` stays the corridor mark. `#` stays the wall mark.

The sheet grows one cell east of the sepulchre. That new column stays wall. The 14 by 6 sepulchre block becomes the vault. The warden, the lift, the start, and the 19-step path stay where the sepulchre put them. `(47,15)` is the wall immediately east of the sepulchre crack at `(46,15)`. It is not on the tour. Adding only that crack surveys at 130 oil. `(21,4)` through `(21,10)` stay closed. `(20,10)`, `(19,10)`, `(18,10)`, `(17,10)`, and `(16,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(15,11)`, `(16,11)`, `(17,11)`, and `(18,11)` stay open. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open.

`(15,10)` is the open end of the sepulchre walk. Its north neighbor is the vault and its east neighbor is the closed `(16,10)`. `(15,11)` and `(14,10)` are both open, so `(15,10)` is a pass-through. Closing it alone keeps the 19-step path and surveys at 184 oil. Opening `(14,11)` restores those same 19 steps. The new crack stays a leaf. No one-cell, two-cell, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey is 130 oil. The recorded walk drops `(15,10)` and is open between `(21,3)` and `(14,10)`.

The full sheet is `58 × 3 + 51 × 8 + 15 = 597` coin. There are 58 corridors and 51 cracks. Closing `(15,10)` and opening `(14,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the sepulchre uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 130 oil. Adding only `(47,15)` surveys at 130 oil while `(15,10)` stays open. Closing `(15,10)` without the detour surveys at 184 oil. The sheet without the new crack, with `(15,10)` closed and `(14,11)` open, surveys at 128 oil. The large flask holds 120, so this checked route is ten oil above the flask. The Sepulchre window was 3416 by 720. At that width the new card's heading clips. The floor select is 3484 by 720, sixty-eight pixels wider. The Vault card sits immediately to the right of the Sepulchre card, with an 8-pixel gap, and does not cover it.

## The Cairn

The cairn is the fifty-second floor. `*` stays the cistern pit. `&` stays the bier. `%` stays the catafalque. `/` is the next unused glyph and inks as one wall, so the cairn is a slash. `^` stays the vault. `_` stays the sepulchre. `=` stays the crypt. `~` stays the riddel.

The cairn is a 14 by 6 block of slashes where the vault's caret stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the vault and that column stays wall. `(48,15)` is the wall immediately east of the vault crack at `(47,15)`. It is not on the tour. Adding only that crack surveys at 132 oil. Closing `(14,10)` alone surveys at 186 oil, because `(14,11)` and `(13,10)` are both open, so `(14,10)` is a pass-through. Opening `(13,11)` restores the same 19 steps. No one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps.

The full sheet is `58 × 3 + 52 × 8 + 15 = 605` coin. There are 58 corridors and 52 cracks. Closing `(14,10)` and opening `(13,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the vault uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 132 oil. Adding only `(48,15)` surveys at 132 oil while `(14,10)` stays open. Closing `(14,10)` without the detour surveys at 186 oil. The sheet without the new crack, with `(14,10)` closed and `(13,11)` open, surveys at 130 oil. The large flask holds 120, so this checked route is twelve oil above the flask. The Vault window was 3484 by 720. At that width the new card's heading clips. The floor select is 3552 by 720, sixty-eight pixels wider. The Cairn card sits immediately to the right of the Vault card, with an 8-pixel gap, and does not cover it.

## The Columbarium

The columbarium is the fifty-third floor. Ossuary and reliquary are already floors. `/` stays the cairn. `+` stays the cloister garth. The backslash selects nothing elsewhere and inks as one wall, so the columbarium is a backslash. `*` stays the cistern pit. `&` stays the bier. `%` stays the catafalque. `^` stays the vault. `_` stays the sepulchre. `=` stays the crypt. `~` stays the riddel.

The columbarium is a 14 by 6 block of backslashes where the cairn's slash stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the cairn and that column stays wall. `(49,15)` is the wall immediately east of the cairn crack at `(48,15)`. It is not on the tour. Adding only that crack surveys at 134 oil. Closing `(13,10)` alone surveys at 188 oil, because `(13,11)` and `(12,10)` are both open, so `(13,10)` is a pass-through. Opening `(12,11)` restores the same 19 steps. No one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps.

The full sheet is `58 × 3 + 53 × 8 + 15 = 613` coin. There are 58 corridors and 53 cracks. Closing `(13,10)` and opening `(12,11)` keeps the corridor count. The shortest path to the lift is 19 steps, the same cells the cairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 134 oil. Adding only `(49,15)` surveys at 134 oil while `(13,10)` stays open. Closing `(13,10)` without the detour surveys at 188 oil. The sheet without the new crack, with `(13,10)` closed and `(12,11)` open, surveys at 132 oil. The large flask holds 120, so this checked route is fourteen oil above the flask. The Cairn window was 3552 by 720. The Scriptorium and the Ambulatory clear at 3620, and the last letter of The Columbarium still clips there. The floor select is 4044 by 720. At 4043 that last letter still clips. The Columbarium card sits immediately to the right of the Cairn card, with an 8-pixel gap, and does not cover it.

## The Loculus

The loculus is the fifty-fourth floor. Ossuary, reliquary, and columbarium are already floors. The backslash stays the columbarium. `/` stays the cairn. `+` stays the cloister garth. The vertical bar selects nothing elsewhere and inks as one wall, so the loculus is a vertical bar. `*` stays the cistern pit. `&` stays the bier. `%` stays the catafalque. `^` stays the vault. `_` stays the sepulchre. `=` stays the crypt. `~` stays the riddel.

The loculus is a 14 by 6 block of vertical bars where the columbarium's backslash stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the columbarium and that column stays wall. `(50,15)` is the wall immediately east of the columbarium crack at `(49,15)`. It is not on the tour. Adding only that crack surveys at 136 oil. `(11,11)` is already open, so closing `(12,10)` does not need a new detour. Closing `(12,10)` alone surveys at 136 oil, the same 19 steps, because the tour steps through `(12,11)` and `(11,11)`. No one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring.

The full sheet is `57 × 3 + 54 × 8 + 15 = 618` coin. There are 57 corridors and 54 cracks. Closing `(12,10)` removes one corridor and opens none. The shortest path to the lift is 19 steps, the same cells the columbarium uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 136 oil. Adding only `(50,15)` surveys at 136 oil while `(12,10)` stays open. Closing `(12,10)` keeps that survey at 136 oil. The sheet without the new crack, with `(12,10)` closed, surveys at 134 oil. The large flask holds 120, so this checked route is sixteen oil above the flask. The Loculus last letter fits in a heading of 34. The Columbarium still needs a heading of 60. With fifty-four cards that heading is first reached at 4120 by 720. At 4119 the Columbarium's last letter still clips. The Loculus card sits immediately to the right of the Columbarium card, with an 8-pixel gap, and does not cover it.

## The Arcosolium

The arcosolium is the fifty-fifth floor. Loculus, columbarium, and cairn are already floors. The colon selects the winding. The semicolon selects the cenotaph. The equals sign selects the tomb. The backtick selects nothing elsewhere and inks as one wall, so the arcosolium is a backtick. `|` stays the loculus. The backslash stays the columbarium. `/` stays the cairn. `+` stays the cloister garth. `*` stays the cistern pit.

The arcosolium is a 14 by 6 block of backticks where the loculus's vertical bar stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the loculus and that column stays wall. `(51,15)` is the wall immediately east of the loculus crack at `(50,15)`. It is not on the tour. Adding only that crack surveys at 138 oil. `(11,10)` is open on the loculus and is a dead end off `(11,11)`. Closing it keeps the 19-step path and does not need a new detour. Closing `(11,10)` surveys at 136 oil. No one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring.

The full sheet is `56 × 3 + 55 × 8 + 15 = 623` coin. There are 56 corridors and 55 cracks. Closing `(11,10)` removes one corridor and opens none. The shortest path to the lift is 19 steps, the same cells the loculus uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 136 oil. Adding only `(51,15)` surveys at 138 oil while `(11,10)` stays open. Closing `(11,10)` brings that survey to 136 oil. The sheet without the new crack, with `(11,10)` closed, surveys at 134 oil. The large flask holds 120, so this checked route is sixteen oil above the flask. The Arcosolium last letter fits in a heading of 50. The Columbarium still needs a heading of 60. With fifty-five cards that heading is first reached at 4196 by 720. At 4195 the Columbarium's last letter still clips. The Arcosolium card sits immediately to the right of the Loculus card, with an 8-pixel gap, and does not cover it.

## The Cubiculum

The cubiculum is the fifty-sixth floor. Arcosolium, loculus, columbarium, and cairn are already floors. The tilde selects the riddel. The exclamation mark selects the frontal. The question mark selects the sedilia. `a` is the next mark after the backtick. It selects nothing elsewhere and inks as one wall, so the cubiculum is an `a`. `` ` `` stays the arcosolium. `|` stays the loculus. The backslash stays the columbarium. `/` stays the cairn. `+` stays the cloister garth.

The cubiculum is a 14 by 6 block of `a` where the arcosolium's backtick stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the arcosolium and that column stays wall. `(52,15)` is the wall immediately east of the arcosolium crack and is not on the tour. Adding only that crack surveys at 138 oil. `(11,10)` and `(10,10)` are already closed. No open cell west of `(11,11)` has only one walkable neighbor except the start. `(8,12)` is the open pocket west of `(11,11)`, beside the warden. Closing it keeps the 19-step path and opens no new cell. The survey falls from 138 oil to 137 oil because that pocket no longer needs its step, and the route no longer waits. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. The recorded walk still drops `(11,10)`. The paid ring also includes `(22,3)`, which was already open east of `(21,3)`, so the ring is not the arcosolium ring. It is open between `(22,3)` and `(11,11)`.

The full sheet is `55 × 3 + 56 × 8 + 15 = 628` coin. There are 55 corridors and 56 cracks. The Arcosolium stays `56 × 3 + 55 × 8 + 15 = 623`. The Loculus stays 618. The Columbarium stays 613. The Cairn stays 605. The shortest path to the lift is 19 steps. The sheet without the new crack, with `(8,12)` closed, surveys at 135 oil. The Cubiculum last letter fits in a heading of 47. The Columbarium still needs a heading of 60. With fifty-six cards that heading is first reached at 4272 by 720. At 4271 the Columbarium's last letter still clips. The Cubiculum card sits immediately to the right of the Arcosolium card, with an 8-pixel gap, and does not cover it.

## The Hypogeum

The hypogeum is the fifty-seventh floor. Cubiculum, arcosolium, loculus, and columbarium are already floors. `a` stays the cubiculum. `b` is the next letter after `a`. It selects nothing elsewhere and inks as one wall, so the hypogeum is a `b`. Uppercase `B` stays the undercroft trough.

The hypogeum is a 14 by 6 block of `b` where the cubiculum's `a` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the cubiculum and that column stays wall. `(53,15)` is the wall immediately east of the cubiculum crack at `(52,15)`. It is not on the tour. Adding only that crack surveys at 139 oil. `(8,12)` is already closed. No open corridor west of `(11,11)` is a one-neighbor dead end except the start. `(7,12)` is the one-neighbor crack pocket west of `(8,12)`. Closing it keeps the 19-step path and opens no new cell. The survey falls from 139 oil to 137 oil. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)` stays open and stays on the paid ring. The paid ring also includes `(23,3)`, which was already open east of `(22,3)`. It is open between `(23,3)` and `(11,11)`. `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, and `(11,11)` stay open. The new east column stays wall, and `(54,15)` stays wall. `(7,12)` is now a wall.

The full sheet is `55 × 3 + 56 × 8 + 15 = 628` coin. There are 55 corridors and 56 cracks. Closing `(7,12)` removes one crack and opens none, and the new crack puts that count back. The Cubiculum stays `55 × 3 + 56 × 8 + 15 = 628`. The shortest path to the lift is 19 steps, the same cells the cubiculum uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 137 oil. Adding only `(53,15)` surveys at 139 oil while `(7,12)` stays open. Closing `(7,12)` brings that survey to 137 oil. The sheet without the new crack, with `(7,12)` closed, surveys at 135 oil. The Hypogeum last letter fits in a heading of 48. The Columbarium still needs a heading of 60. With fifty-seven cards that heading is first reached at 4348 by 720. At 4347 the Columbarium's last letter still clips. The Hypogeum card sits immediately to the right of the Cubiculum card, with an 8-pixel gap, and does not cover it.

## The Catacomb

The catacomb is the fifty-eighth floor. Hypogeum, cubiculum, arcosolium, and ossuary are already floors. `b` stays the hypogeum. `c` is the next letter after `b`. It selects nothing elsewhere and inks as one wall, so the catacomb is a `c`. Uppercase `C` stays the choir.

The catacomb is a 14 by 6 block of `c` where the hypogeum's `b` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the hypogeum and that column stays wall. `(54,15)` is the wall immediately east of the hypogeum crack at `(53,15)`. It is not on the tour. Adding only that crack surveys at 139 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 137 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)` and `(23,3)` stay open and stay on the paid ring. The paid ring also includes `(24,3)`, which was already open east of `(23,3)`. It is open between `(24,3)` and `(11,11)`. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, and `(11,11)` stay open. The new east column stays wall, and `(55,15)` stays wall.

The full sheet is `55 × 3 + 57 × 8 + 15 = 636` coin. There are 55 corridors and 57 cracks. The new crack adds one hazard and no corridor is opened or closed. The Hypogeum stays `55 × 3 + 56 × 8 + 15 = 628`. The shortest path to the lift is 19 steps, the same cells the hypogeum uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 139 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 139 oil before and after the search for a close. The sheet without the new crack surveys at 137 oil. The Catacomb last letter fits in a heading of 44. The Columbarium still needs a heading of 60. With fifty-eight cards that heading is first reached at 4424 by 720. At 4423 the Columbarium's last letter still clips. The Catacomb card sits immediately to the right of the Hypogeum card, with an 8-pixel gap, and does not cover it.

## The Mausoleum

The mausoleum is the fifty-ninth floor. Catacomb, hypogeum, cubiculum, and ossuary are already floors. `c` stays the catacomb. `d` is the next letter after `c`. It selects nothing elsewhere and inks as one wall, so the mausoleum is a `d`. Uppercase `D` stays the copying desk.

The mausoleum is a 14 by 6 block of `d` where the catacomb's `c` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the catacomb and that column stays wall. `(55,15)` is the wall immediately east of the catacomb crack at `(54,15)`. It is not on the tour. Adding only that crack surveys at 141 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 139 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. The paid ring also includes `(5,11)`, which was already open west of `(6,11)`. `(6,11)` is the branch, with the spur ending at `(5,11)` and the carried walk still open between `(24,3)` and `(11,11)`. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, and `(11,11)` stay open. The new east column stays wall, and `(56,15)` stays wall.

The full sheet is `55 × 3 + 58 × 8 + 15 = 644` coin. There are 55 corridors and 58 cracks. The new crack adds one hazard and no corridor is opened or closed. The Catacomb stays `55 × 3 + 57 × 8 + 15 = 636`. The Hypogeum stays `55 × 3 + 56 × 8 + 15 = 628`. The shortest path to the lift is 19 steps, the same cells the catacomb uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 141 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 141 oil before and after the search for a close. The sheet without the new crack surveys at 139 oil. The Mausoleum last letter fits in a heading of 52. The Columbarium still needs a heading of 60. With fifty-nine cards that heading is first reached at 4500 by 720. At 4499 the Columbarium's last letter still clips. The Mausoleum card sits immediately to the right of the Catacomb card, with an 8-pixel gap, and does not cover it.

## The Tumulus

The tumulus is the sixtieth floor. Ossuary, undercroft, crypt, mausoleum, catacomb, hypogeum, and cubiculum are already floors. `d` stays the mausoleum. `e` is the next letter after `d`. It selects nothing elsewhere and inks as one wall, so the tumulus is an `e`. Uppercase `E` stays the warden.

The tumulus is a 14 by 6 block of `e` where the mausoleum's `d` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the mausoleum and that column stays wall. `(56,15)` is the wall immediately east of the mausoleum crack at `(55,15)`. It is not on the tour. Adding only that crack surveys at 143 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 141 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. The paid ring also includes `(4,11)`, which was already open west of `(5,11)`. `(5,11)` stays on the spur. `(6,11)` is the branch, with the spur ending at `(4,11)` and the carried walk still open between `(24,3)` and `(11,11)`. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, and `(11,11)` stay open. `(3,11)` stays open and stays off the ring. The new east column stays wall, and `(57,15)` stays wall. The mausoleum sheet does not gain this crack: `(56,15)` stays a wall there.

The full sheet is `55 × 3 + 59 × 8 + 15 = 652` coin. There are 55 corridors and 59 cracks. The new crack adds one hazard and no corridor is opened or closed. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The Catacomb stays `55 × 3 + 57 × 8 + 15 = 636`. The Hypogeum stays `55 × 3 + 56 × 8 + 15 = 628`. The shortest path to the lift is 19 steps, the same cells the mausoleum uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 143 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 143 oil before and after the search for a close. The sheet without the new crack surveys at 141 oil. The Tumulus last letter fits in a heading of 38. The Columbarium still needs a heading of 60. With sixty cards that heading is first reached at 4576 by 720. At 4575 the Columbarium's last letter still clips. The Tumulus card sits immediately to the right of the Mausoleum card, with an 8-pixel gap, and does not cover it.

## The Barrow

The barrow is the sixty-first floor. Tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `e` stays the tumulus. `d` stays the mausoleum. `f` is the next letter after `e`. It selects nothing elsewhere and inks as one wall, so the barrow is an `f`. Uppercase `F` stays the pyx.

The barrow is a 14 by 6 block of `f` where the tumulus's `e` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the tumulus and that column stays wall. `(57,15)` is the wall immediately east of the tumulus crack at `(56,15)`. It is not on the tour. Adding only that crack surveys at 145 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 143 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. The paid ring also includes `(3,11)`, which was already open west of `(4,11)`. `(4,11)` stays on the spur. `(6,11)` is the branch, with the spur ending at `(3,11)` and the carried walk still open between `(24,3)` and `(11,11)`. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, and `(11,11)` stay open. `(2,11)` stays open and stays off the ring. The new east column stays wall, and `(58,15)` stays wall. The tumulus sheet does not gain this crack: `(57,15)` stays a wall there.

The full sheet is `55 × 3 + 60 × 8 + 15 = 660` coin. There are 55 corridors and 60 cracks. The new crack adds one hazard and no corridor is opened or closed. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the tumulus uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 145 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 145 oil before and after the search for a close. The sheet without the new crack surveys at 143 oil. The Barrow last letter fits in a heading of 32. The Columbarium still needs a heading of 60. With sixty-one cards the same 76-pixel step past the tumulus, 4576 to 4652, first reaches that heading. At 4651 the Columbarium's last letter still clips. The Tumulus last letter still fits in the old 4576 by 720 window with sixty-one cards. The Barrow card sits immediately to the right of the Tumulus card, with an 8-pixel gap, and does not cover it.

## The Dolmen

The dolmen is the sixty-second floor. Barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `g` is the next letter after `f`. It selects nothing elsewhere and inks as one wall, so the dolmen is a `g`. Uppercase `G` stays the sacristy.

The dolmen is a 14 by 6 block of `g` where the barrow's `f` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the barrow and that column stays wall. `(58,15)` is the wall immediately east of the barrow crack at `(57,15)`. It is not on the tour. Adding only that crack surveys at 147 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 145 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(12,11)` stays the one-cell detour and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. The paid ring also includes `(2,11)`, which was already open west of `(3,11)`. `(3,11)` stays on the spur. `(6,11)` is the branch, with the spur ending at `(2,11)` and the carried walk still open between `(24,3)` and `(11,11)`. `(1,11)` stays a crack, so the ring cannot step west of `(2,11)`. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, and `(11,11)` stay open. The new east column stays wall, and `(59,15)` stays wall. The barrow sheet does not gain this crack or glyph `g`: `(58,15)` stays a wall there.

The full sheet is `55 × 3 + 61 × 8 + 15 = 668` coin. There are 55 corridors and 61 cracks. The new crack adds one hazard and no corridor is opened or closed. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the barrow uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 147 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 147 oil before and after the search for a close. The sheet without the new crack surveys at 145 oil. The Dolmen last letter fits in a heading of 35. The Columbarium still needs a heading of 60. With sixty-two cards the same 76-pixel step past the barrow, 4652 to 4728, first reaches that heading. At 4727 the Columbarium's last letter still clips. The Barrow last letter still fits in the old 4652 by 720 window with sixty-two cards. The Dolmen card sits immediately to the right of the Barrow card, with an 8-pixel gap, and does not cover it.

## The Cromlech

The cromlech is the sixty-third floor. Dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `h` is the next letter after `g`. It selects nothing elsewhere and inks as one wall, so the cromlech is an `h`. Uppercase `H` stays a crack.

The cromlech is a 14 by 6 block of `h` where the dolmen's `g` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the dolmen and that column stays wall. `(59,15)` is the wall immediately east of the dolmen crack at `(58,15)`. It is not on the tour. Adding only that crack surveys at 149 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 147 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(12,11)` was already open east of `(11,11)`, and it is the only open corridor touching the dolmen ring, so the paid ring includes it. `(13,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(13,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, and `(11,11)` stay open. The new east column stays wall, and `(60,15)` stays wall. The dolmen sheet does not gain this crack or glyph `h`: `(59,15)` stays a wall there.

The full sheet is `55 × 3 + 62 × 8 + 15 = 676` coin. There are 55 corridors and 62 cracks. The new crack adds one hazard and no corridor is opened or closed. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the dolmen uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 149 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 149 oil before and after the search for a close. The sheet without the new crack surveys at 147 oil. The Cromlech last letter fits in a heading of 42. The Columbarium still needs a heading of 60. With sixty-three cards the same 76-pixel step past the dolmen, 4728 to 4804, first reaches that heading. At 4803 the Columbarium's last letter still clips. The Dolmen last letter still fits in the old 4728 by 720 window with sixty-three cards. The Cromlech card sits immediately to the right of the Dolmen card, with an 8-pixel gap, and does not cover it.

## The Menhir

The menhir is the sixty-fourth floor. Cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `i` is the next letter after `h`. It selects nothing elsewhere and inks as one wall, so the menhir is an `i`. Uppercase `I` stays the chantry. Uppercase `H` stays a crack.

The menhir is a 14 by 6 block of `i` where the cromlech's `h` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the cromlech and that column stays wall. `(60,15)` is the wall immediately east of the cromlech crack at `(59,15)`. It is not on the tour. Adding only that crack surveys at 151 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 149 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(13,11)` was already open east of `(12,11)`, and it is the only open corridor touching the cromlech ring, so the paid ring includes it. `(14,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(14,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(61,15)` stays wall. The cromlech sheet does not gain this crack or glyph `i`: `(60,15)` stays a wall there.

The full sheet is `55 × 3 + 63 × 8 + 15 = 684` coin. There are 55 corridors and 63 cracks. The new crack adds one hazard and no corridor is opened or closed. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the cromlech uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 151 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 151 oil before and after the search for a close. The sheet without the new crack surveys at 149 oil. The Menhir last letter fits in a heading of 32. The Columbarium still needs a heading of 60. With sixty-four cards the same 76-pixel step past the cromlech, 4804 to 4880, first reaches that heading. At 4879 the Columbarium's last letter still clips. The Cromlech last letter still fits in the old 4804 by 720 window with sixty-four cards. The Menhir card sits immediately to the right of the Cromlech card, with an 8-pixel gap, and does not cover it.

## The Trilithon

The trilithon is the sixty-fifth floor. Menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `j` is the next letter after `i`. It selects nothing elsewhere and inks as one wall, so the trilithon is a `j`. Uppercase `J` stays the feretory. Uppercase `H` stays a crack.

The trilithon is a 14 by 6 block of `j` where the menhir's `i` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the menhir and that column stays wall. `(61,15)` is the wall immediately east of the menhir crack at `(60,15)`. It is not on the tour. Adding only that crack surveys at 153 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 151 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(14,11)` was already open east of `(13,11)`, and it is the only open corridor touching the menhir ring, so the paid ring includes it. `(15,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(15,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(62,15)` stays wall. The menhir sheet does not gain this crack or glyph `j`: `(61,15)` stays a wall there.

The full sheet is `55 × 3 + 64 × 8 + 15 = 692` coin. There are 55 corridors and 64 cracks. The new crack adds one hazard and no corridor is opened or closed. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the menhir uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 153 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 153 oil before and after the search for a close. The sheet without the new crack surveys at 151 oil. The Trilithon last letter fits in a heading of 38. The Columbarium still needs a heading of 60. With sixty-five cards the same 76-pixel step past the menhir, 4880 to 4956, first reaches that heading. At 4955 the Columbarium's last letter still clips. The Menhir last letter still fits in the old 4880 by 720 window with sixty-five cards. The Cromlech last letter still fits in the old 4804 by 720 window with sixty-five cards. The Trilithon card sits immediately to the right of the Menhir card, with an 8-pixel gap, and does not cover it.

## The Monolith

The monolith is the sixty-sixth floor. Trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `k` is the next letter after `j`. It selects nothing elsewhere and inks as one wall, so the monolith is a `k`. Uppercase `K` stays the clock. Uppercase `H` stays a crack.

The monolith is a 14 by 6 block of `k` where the trilithon's `j` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the trilithon and that column stays wall. `(62,15)` is the wall immediately east of the trilithon crack at `(61,15)`. It is not on the tour. Adding only that crack surveys at 155 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 153 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(15,11)` was already open east of `(14,11)`, and it is the only open corridor touching the trilithon ring, so the paid ring includes it. `(16,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(16,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(14,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(63,15)` stays wall. The trilithon sheet does not gain this crack or glyph `k`: `(62,15)` stays a wall there.

The full sheet is `55 × 3 + 65 × 8 + 15 = 700` coin. There are 55 corridors and 65 cracks. The new crack adds one hazard and no corridor is opened or closed. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the trilithon uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 155 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 155 oil before and after the search for a close. The sheet without the new crack surveys at 153 oil. The Monolith last letter fits in a heading of 40. The Columbarium still needs a heading of 60. With sixty-six cards the same 76-pixel step past the trilithon, 4956 to 5032, first reaches that heading. At 5031 the Columbarium's last letter still clips. The Trilithon last letter still fits in the old 4956 by 720 window with sixty-six cards. The Menhir last letter still fits in the old 4880 by 720 window with sixty-six cards. The Monolith card sits immediately to the right of the Trilithon card, with an 8-pixel gap, and does not cover it.

## The Orthostat

The orthostat is the sixty-seventh floor. Monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `k` stays the monolith. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `l` is the next letter after `k`. It selects nothing elsewhere and inks as one wall, so the orthostat is an `l`. Uppercase `L` stays the lift. Uppercase `H` stays a crack.

The orthostat is a 14 by 6 block of `l` where the monolith's `k` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the monolith and that column stays wall. `(63,15)` is the wall immediately east of the monolith crack at `(62,15)`. It is not on the tour. Adding only that crack surveys at 157 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 155 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(16,11)` was already open east of `(15,11)`, and it is the only open corridor touching the monolith ring, so the paid ring includes it. `(17,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(17,11)` through `(18,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(15,11)`, `(14,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(64,15)` stays wall. The monolith sheet does not gain this crack or glyph `l`: `(63,15)` stays a wall there.

The full sheet is `55 × 3 + 66 × 8 + 15 = 708` coin. There are 55 corridors and 66 cracks. The new crack adds one hazard and no corridor is opened or closed. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the monolith uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 157 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 157 oil before and after the search for a close. The sheet without the new crack surveys at 155 oil. The Orthostat last letter fits in a heading of 43. The Columbarium still needs a heading of 60. With sixty-seven cards the same 76-pixel step past the monolith, 5032 to 5108, first reaches that heading. At 5107 the Columbarium's last letter still clips. The Monolith last letter still fits in the old 5032 by 720 window with sixty-seven cards. The Trilithon last letter still fits in the old 4956 by 720 window with sixty-seven cards. The Orthostat card sits immediately to the right of the Monolith card, with an 8-pixel gap, and does not cover it.

## The Cist

The cist is the sixty-eighth floor. Orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `l` stays the orthostat. `k` stays the monolith. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `m` is the next letter after `l`. It selects nothing elsewhere and inks as one wall, so the cist is an `m`. Uppercase `M` stays the lady chapel. Uppercase `H` stays a crack.

The cist is a 14 by 6 block of `m` where the orthostat's `l` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the orthostat and that column stays wall. `(64,15)` is the wall immediately east of the orthostat crack at `(63,15)`. It is not on the tour. Adding only that crack surveys at 159 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 157 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(17,11)` was already open east of `(16,11)`, and it is the only open corridor touching the orthostat ring, so the paid ring includes it. `(18,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(18,11)` through `(19,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(16,11)`, `(15,11)`, `(14,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(65,15)` stays wall. The orthostat sheet does not gain this crack or glyph `m`: `(64,15)` stays a wall there.

The full sheet is `55 × 3 + 67 × 8 + 15 = 716` coin. There are 55 corridors and 67 cracks. The new crack adds one hazard and no corridor is opened or closed. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the orthostat uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 159 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 159 oil before and after the search for a close. The sheet without the new crack surveys at 157 oil. The Cist last letter fits in a heading of 17. The Columbarium still needs a heading of 60. With sixty-eight cards the same 76-pixel step past the orthostat, 5108 to 5184, first reaches that heading. At 5183 the Columbarium's last letter still clips. The Orthostat last letter still fits in the old 5108 by 720 window with sixty-eight cards. The Monolith last letter still fits in the old 5032 by 720 window with sixty-eight cards. The Cist card sits immediately to the right of the Orthostat card, with an 8-pixel gap, and does not cover it.

## The Kistvaen

The kistvaen is the sixty-ninth floor. Cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `m` stays the cist. `l` stays the orthostat. `k` stays the monolith. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `n` is the next letter after `m`. It selects nothing elsewhere and inks as one wall, so the kistvaen is an `n`. Uppercase `N` stays the font. Uppercase `H` stays a crack.

The kistvaen is a 14 by 6 block of `n` where the cist's `m` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the cist and that column stays wall. `(65,15)` is the wall immediately east of the cist crack at `(64,15)`. It is not on the tour. Adding only that crack surveys at 161 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 159 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(18,11)` was already open east of `(17,11)`, and it is the only open corridor touching the cist ring, so the paid ring includes it. `(19,11)` stays open and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(19,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(17,11)`, `(16,11)`, `(15,11)`, `(14,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(66,15)` stays wall. The cist sheet does not gain this crack or glyph `n`: `(65,15)` stays a wall there.

The full sheet is `55 × 3 + 68 × 8 + 15 = 724` coin. There are 55 corridors and 68 cracks. The new crack adds one hazard and no corridor is opened or closed. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the cist uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 161 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 161 oil before and after the search for a close. The sheet without the new crack surveys at 159 oil. The Kistvaen last letter fits in a heading of 38. The Columbarium still needs a heading of 60. With sixty-nine cards the same 76-pixel step past the cist, 5184 to 5260, first reaches that heading. At 5259 the Columbarium's last letter still clips. The Cist last letter still fits in the old 5184 by 720 window with sixty-nine cards. The Orthostat last letter still fits in the old 5108 by 720 window with sixty-nine cards. The Kistvaen card sits immediately to the right of the Cist card, with an 8-pixel gap, and does not cover it.

## The Peristalith

The peristalith is the seventieth floor. Kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `n` stays the kistvaen. `m` stays the cist. `l` stays the orthostat. `k` stays the monolith. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `o` is the next letter after `n`. It selects nothing elsewhere and inks as one wall, so the peristalith is an `o`. Uppercase `O` stays the retrochoir. Uppercase `H` stays a crack.

The peristalith is a 14 by 6 block of `o` where the kistvaen's `n` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the kistvaen and that column stays wall. `(66,15)` is the wall immediately east of the kistvaen crack at `(65,15)`. It is not on the tour. Adding only that crack surveys at 163 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 161 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(19,11)` was already open east of `(18,11)`, and it is the only open corridor touching the kistvaen ring, so the paid ring includes it. `(20,11)` stays wall and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay on the paid ring. `(25,3)` is a crack, so the ring cannot step east of `(24,3)`. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(19,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(18,11)`, `(17,11)`, `(16,11)`, `(15,11)`, `(14,11)`, `(13,11)`, `(12,11)`, and `(11,11)` stay open. The new east column stays wall, and `(67,15)` stays wall. The kistvaen sheet does not gain this crack or glyph `o`: `(66,15)` stays a wall there.

The full sheet is `55 × 3 + 69 × 8 + 15 = 732` coin. There are 55 corridors and 69 cracks. The new crack adds one hazard and no corridor is opened or closed. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the kistvaen uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 163 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 163 oil before and after the search for a close. The sheet without the new crack surveys at 161 oil. The Peristalith last letter fits in a heading of 45. The Columbarium still needs a heading of 60. With seventy cards the same 76-pixel step past the kistvaen, 5260 to 5336, first reaches that heading. At 5335 the Columbarium's last letter still clips. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy cards. The Cist last letter still fits in the old 5184 by 720 window with seventy cards. The Peristalith card sits immediately to the right of the Kistvaen card, with an 8-pixel gap, and does not cover it.

## The Gallerygrave

The gallerygrave is the seventy-first floor. Peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, mausoleum, catacomb, hypogeum, ossuary, undercroft, crypt, and cairn are already floors. `o` stays the peristalith. `n` stays the kistvaen. `m` stays the cist. `l` stays the orthostat. `k` stays the monolith. `j` stays the trilithon. `i` stays the menhir. `h` stays the cromlech. `g` stays the dolmen. `f` stays the barrow. `e` stays the tumulus. `d` stays the mausoleum. `p` is the next letter after `o`. It selects nothing elsewhere and inks as one wall, so the gallerygrave is a `p`. Uppercase `P` stays the press. Uppercase `H` stays a crack.

The gallerygrave is a 14 by 6 block of `p` where the peristalith's `o` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the peristalith and that column stays wall. `(67,15)` is the wall immediately east of the peristalith crack at `(66,15)`. It is not on the tour. Adding only that crack surveys at 165 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 163 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. No open corridor touches the peristalith ring that is not already on it, so the row-11 end stays `(19,11)`. `(20,11)` stays wall and stays off the ring. `(24,3)` stays open and stays off the paid ring, so the top run ends at `(23,3)`. `(22,3)` and `(23,3)` stay open and stay on the paid ring. `(25,3)` is a crack. `(2,11)` stays the west end. `(6,11)` is the branch. `(7,12)`, `(8,12)`, `(10,10)`, `(10,12)`, `(11,10)` through `(21,10)`, and `(21,4)` through `(21,10)` stay closed. `(19,11)`, `(6,11)`, `(5,11)`, `(4,11)`, `(3,11)`, `(2,11)`, `(18,11)`, `(17,11)`, `(16,11)`, `(15,11)`, `(14,11)`, `(13,11)`, `(12,11)`, `(11,11)`, and `(24,3)` stay open. The new east column stays wall, and `(68,15)` stays wall. The peristalith sheet does not gain this crack or glyph `p`: `(67,15)` stays a wall there.

The full sheet is `55 × 3 + 70 × 8 + 15 = 740` coin. There are 55 corridors and 70 cracks. The new crack adds one hazard and no corridor is opened or closed. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the peristalith uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 165 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 165 oil before and after the search for a close. The sheet without the new crack surveys at 163 oil. The Gallerygrave last letter fits in a heading of 55. The Columbarium still needs a heading of 60. With seventy-one cards the same 76-pixel step past the peristalith, 5336 to 5412, first reaches that heading. At 5411 the Columbarium's last letter still clips. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-one cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-one cards. The Gallerygrave card sits immediately to the right of the Peristalith card, with an 8-pixel gap, and does not cover it.

## The Passagegrave

The passagegrave is the seventy-second floor. Gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `p` stays the gallerygrave. `o` stays the peristalith. `q` is the next letter after `p`. It selects nothing elsewhere and inks as one wall, so the passagegrave is a `q`. Uppercase `Q` stays the chevet. Uppercase `H` stays a crack.

The passagegrave is a 14 by 6 block of `q` where the gallerygrave's `p` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the gallerygrave and that column stays wall. `(68,15)` is the wall immediately east of the gallerygrave crack at `(67,15)`. It is not on the tour. Adding only that crack surveys at 167 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 165 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. No open corridor touches the gallerygrave ring that is not already on it. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(24,3)` stays open and stays off the ring. `(23,3)` stays open and stays off the paid ring, so the top run ends at `(22,3)`. `(22,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(69,15)` stays wall. The gallerygrave sheet does not gain this crack or glyph `q`: `(68,15)` stays a wall there.

The full sheet is `55 × 3 + 71 × 8 + 15 = 748` coin. There are 55 corridors and 71 cracks. The new crack adds one hazard and no corridor is opened or closed. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the gallerygrave uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 167 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 167 oil before and after the search for a close. The sheet without the new crack surveys at 165 oil. The Passagegrave last letter fits in a heading of 59. The Columbarium still needs a heading of 60. With seventy-two cards the same 76-pixel step past the gallerygrave, 5412 to 5488, first reaches that heading. At 5487 the Columbarium's last letter still clips. The Gallerygrave last letter still fits in the old 5412 by 720 window with seventy-two cards. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-two cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-two cards. The Passagegrave card sits immediately to the right of the Gallerygrave card, with an 8-pixel gap, and does not cover it.

## The Longbarrow

The longbarrow is the seventy-third floor. Passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `q` stays the passagegrave. `r` is the next letter after `q`. It selects nothing elsewhere and inks as one wall, so the longbarrow is an `r`. Uppercase `R` stays the rood. Uppercase `H` stays a crack.

The longbarrow is a 14 by 6 block of `r` where the passagegrave's `q` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the passagegrave and that column stays wall. `(69,15)` is the wall immediately east of the passagegrave crack at `(68,15)`. It is not on the tour. Adding only that crack surveys at 169 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 167 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. No open corridor touches the passagegrave ring that is not already on it. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay off the paid ring, so the top run ends at `(21,3)`. `(21,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(70,15)` stays wall. The passagegrave sheet does not gain this crack or glyph `r`: `(69,15)` stays a wall there.

The full sheet is `55 × 3 + 72 × 8 + 15 = 756` coin. There are 55 corridors and 72 cracks. The new crack adds one hazard and no corridor is opened or closed. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the passagegrave uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 169 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 169 oil before and after the search for a close. The sheet without the new crack surveys at 167 oil. The Longbarrow last letter fits in a heading of 53. The Columbarium still needs a heading of 60. With seventy-three cards the same 76-pixel step past the passagegrave, 5488 to 5564, first reaches that heading. At 5563 the Columbarium's last letter still clips. The Passagegrave last letter needs a heading of 59. With seventy-three cards the old 5488 window's heading is 58.96, so that last letter clips. The Gallerygrave last letter still fits in the old 5412 by 720 window with seventy-three cards. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-three cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-three cards. The Longbarrow card sits immediately to the right of the Passagegrave card, with an 8-pixel gap, and does not cover it.

## The Courtcairn

The courtcairn is the seventy-fourth floor. Longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `r` stays the longbarrow. `s` is the next letter after `r`. It selects nothing elsewhere and inks as one wall, so the courtcairn is an `s`. Uppercase `S` stays the start. Uppercase `R` stays the rood. Uppercase `H` stays a crack.

The courtcairn is a 14 by 6 block of `s` where the longbarrow's `r` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the longbarrow and that column stays wall. `(70,15)` is the wall immediately east of the longbarrow crack at `(69,15)`. It is not on the tour. Adding only that crack surveys at 171 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 169 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(22,3)` is the open corridor beside the longbarrow end at `(21,3)`, and it stays off the paid ring, with `(23,3)` and `(24,3)`. `(21,3)` stays open and stays off the paid ring, so the top run ends at `(20,3)`. `(20,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(71,15)` stays wall. The longbarrow sheet does not gain this crack or glyph `s`: `(70,15)` stays a wall there.

The full sheet is `55 × 3 + 73 × 8 + 15 = 764` coin. There are 55 corridors and 73 cracks. The new crack adds one hazard and no corridor is opened or closed. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the longbarrow uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 171 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 171 oil before and after the search for a close. The sheet without the new crack surveys at 169 oil. The Courtcairn last letter fits in a heading of 47. The Longbarrow last letter needs a heading of 53. With seventy-four cards the old 5564 window's heading is 58.97, so the Longbarrow still fits there and the window grows by the same 76 pixels, 5564 to 5640. The Columbarium still needs a heading of 60. At 5639 its last letter still clips, and 5640 is the first width in that step where it fits. The Passagegrave last letter needs a heading of 59. With seventy-four cards the 5488 heading is 57.95 and the 5564 heading is 58.97, so that last letter clips in both. It fits in the live 5640 by 720 window. The Gallerygrave last letter still fits in the old 5412 by 720 window with seventy-four cards. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-four cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-four cards. The Courtcairn card sits immediately to the right of the Longbarrow card, with an 8-pixel gap, and does not cover it.

## The Wedgegrave

The wedgegrave is the seventy-fifth floor. Courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `s` stays the courtcairn. `t` is the next letter after `s`. It selects nothing elsewhere and inks as one wall, so the wedgegrave is a `t`. Uppercase `T` stays the chart table. Uppercase `S` stays the start. Uppercase `H` stays a crack.

The wedgegrave is a 14 by 6 block of `t` where the courtcairn's `s` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the courtcairn and that column stays wall. `(71,15)` is the wall immediately east of the courtcairn crack at `(70,15)`. It is not on the tour. Adding only that crack surveys at 173 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 171 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(21,3)` is the open corridor beside the courtcairn end at `(20,3)`, and it stays off the paid ring, with `(22,3)`, `(23,3)`, and `(24,3)`. `(20,3)` stays open and stays off the paid ring, so the top run ends at `(19,3)`. `(19,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(72,15)` stays wall. The courtcairn sheet does not gain this crack or glyph `t`: `(71,15)` stays a wall there.

The full sheet is `55 × 3 + 74 × 8 + 15 = 772` coin. There are 55 corridors and 74 cracks. The new crack adds one hazard and no corridor is opened or closed. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the courtcairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 173 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 173 oil before and after the search for a close. The sheet without the new crack surveys at 171 oil. The Wedgegrave last letter fits in a heading of 54. The Courtcairn last letter needs a heading of 47. With seventy-five cards the old 5640 window's heading is 58.99, so the Courtcairn still fits there. The Passagegrave last letter needs a heading of 59. With seventy-five cards it still clips in 5488 and in 5564, and the 5640 heading of 58.99 also clips it. The same 76-pixel step, 5640 to 5716, reaches a heading of 60. Passagegrave fits there, and the Columbarium still needs a heading of 60. At 5715 the Columbarium's last letter still clips. The Longbarrow last letter needs a heading of 53 and still fits in the old 5564 by 720 window with seventy-five cards. The Gallerygrave last letter still fits in the old 5412 by 720 window with seventy-five cards. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-five cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-five cards. The Wedgegrave card sits immediately to the right of the Courtcairn card, with an 8-pixel gap, and does not cover it.

## The Portaltomb

The portaltomb is the seventy-sixth floor. Wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `t` stays the wedgegrave. `u` is the next letter after `t`. It selects nothing elsewhere and inks as one wall, so the portaltomb is a `u`. Uppercase `U` stays the ambulatory. Uppercase `T` stays the chart table. Uppercase `H` stays a crack.

The portaltomb is a 14 by 6 block of `u` where the wedgegrave's `t` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the wedgegrave and that column stays wall. `(72,15)` is the wall immediately east of the wedgegrave crack at `(71,15)`. It is not on the tour. Adding only that crack surveys at 175 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 173 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(20,3)` is the open corridor beside the wedgegrave end at `(19,3)`, and it stays off the paid ring, with `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(19,3)` stays open and stays off the paid ring, so the top run ends at `(18,3)`. `(18,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(73,15)` stays wall. The wedgegrave sheet does not gain this crack or glyph `u`: `(72,15)` stays a wall there.

The full sheet is `55 × 3 + 75 × 8 + 15 = 780` coin. There are 55 corridors and 75 cracks. The new crack adds one hazard and no corridor is opened or closed. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the wedgegrave uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 175 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 175 oil before and after the search for a close. The sheet without the new crack surveys at 173 oil. The Portaltomb last letter fits in a heading of 50. The Wedgegrave last letter needs a heading of 54. With seventy-six cards the old 5716 window's heading is 59, so the Wedgegrave still fits there. The Courtcairn last letter needs a heading of 47 and still fits in the old 5640 by 720 window with seventy-six cards. The Passagegrave last letter needs a heading of 59. With seventy-six cards it still clips in 5488, in 5564, and in 5640. The 5716 heading is exactly 59, so the Passagegrave fits there, and it fits in the live window. The Columbarium last letter needs a heading of 60. With seventy-six cards it clips in 5716, where the heading is 59, and it still clips in 5715. The same 76-pixel step, 5716 to 5792, reaches a heading of 60. The Columbarium, the Passagegrave, and the Wedgegrave all fit there. At 5791 the Columbarium's last letter still clips. The Longbarrow last letter needs a heading of 53 and still fits in the old 5564 by 720 window with seventy-six cards. The Gallerygrave last letter still fits in the old 5412 by 720 window with seventy-six cards. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-six cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-six cards. The Portaltomb card sits immediately to the right of the Wedgegrave card, with an 8-pixel gap, and does not cover it.

## The Hunebed

The hunebed is the seventy-seventh floor. Portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `u` stays the portaltomb. `v` is the next letter after `u`. It selects nothing elsewhere and inks as one wall, so the hunebed is a `v`. Uppercase `V` stays the transept. Uppercase `U` stays the ambulatory. Uppercase `H` stays a crack.

The hunebed is a 14 by 6 block of `v` where the portaltomb's `u` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the portaltomb and that column stays wall. `(73,15)` is the wall immediately east of the portaltomb crack at `(72,15)`. It is not on the tour. Adding only that crack surveys at 177 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 175 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(19,3)` is the open corridor beside the portaltomb end at `(18,3)`, and it stays off the paid ring, with `(20,3)`, `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(18,3)` stays open and stays off the paid ring, so the top run ends at `(17,3)`. `(17,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(74,15)` stays wall. The portaltomb sheet does not gain this crack or glyph `v`: `(73,15)` stays a wall there.

The full sheet is `55 × 3 + 76 × 8 + 15 = 788` coin. There are 55 corridors and 76 cracks. The new crack adds one hazard and no corridor is opened or closed. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the portaltomb uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 177 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 177 oil before and after the search for a close. The sheet without the new crack surveys at 175 oil. The Hunebed last letter fits in a heading of 40. The Portaltomb last letter needs a heading of 50. With seventy-seven cards the old 5792 window's heading is 59.01, so the Portaltomb still fits there. The Wedgegrave last letter needs a heading of 54 and still fits in the old 5716 by 720 window with seventy-seven cards. The Courtcairn last letter needs a heading of 47 and still fits in the old 5640 by 720 window with seventy-seven cards. The Passagegrave last letter needs a heading of 59. With seventy-seven cards it still clips in 5488, in 5564, and in 5640. The 5716 heading is 58.03, so it also clips there. It fits in 5792, where the heading is 59.01, and it fits in the live window. The Columbarium last letter needs a heading of 60. With seventy-seven cards it clips in 5792, where the heading is 59.01, and it still clips in 5791 and in 5867. The same 76-pixel step, 5792 to 5868, reaches a heading of 60. The Columbarium, the Passagegrave, the Portaltomb, and the Hunebed all fit there. The Longbarrow last letter needs a heading of 53 and still fits in the old 5564 by 720 window with seventy-seven cards. The Gallerygrave last letter needs a heading of 55. With seventy-seven cards the 5412 heading is 54.08, so the last letter clips. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-seven cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-seven cards. The Hunebed card sits immediately to the right of the Portaltomb card, with an 8-pixel gap, and does not cover it.

## The Chamberedcairn

The chamberedcairn is the seventy-eighth floor. Hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `v` stays the hunebed. `w` is the next letter after `v`. It selects nothing elsewhere and inks as one wall, so the chamberedcairn is a `w`. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The chamberedcairn is a 14 by 6 block of `w` where the hunebed's `v` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the hunebed and that column stays wall. `(74,15)` is the wall immediately east of the hunebed crack at `(73,15)`. It is not on the tour. Adding only that crack surveys at 179 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 177 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(18,3)` is the open corridor beside the hunebed end at `(17,3)`, and it stays off the paid ring, with `(19,3)`, `(20,3)`, `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(17,3)` stays open and stays off the paid ring, so the top run ends at `(16,3)`. `(16,3)` stays open and stays on the paid ring. `(25,3)` is a crack. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(75,15)` stays wall. The hunebed sheet does not gain this crack or glyph `w`: `(74,15)` stays a wall there.

The full sheet is `55 × 3 + 77 × 8 + 15 = 796` coin. There are 55 corridors and 77 cracks. The new crack adds one hazard and no corridor is opened or closed. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the hunebed uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 179 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 179 oil before and after the search for a close. The sheet without the new crack surveys at 177 oil. The Chamberedcairn last letter needs a heading of 73. The Hunebed last letter needs a heading of 40 and still fits in the old 5868 by 720 window. The Portaltomb last letter needs a heading of 50 and still fits in the old 5792 by 720 window. The Passagegrave last letter needs a heading of 59. With seventy-eight cards it still clips in 5488, in 5564, in 5640, and in 5716. The 5792 heading is 58.05, so it also clips there. It fits in 5868, where the heading is 59.03, and it fits in the live window. The Columbarium last letter needs a heading of 60. With seventy-eight cards it clips in 5868, where the heading is 59.03, and it still clips in 5943, where the heading is 59.99. It fits in 5944, where the heading is 60. The same growth continues until the Chamberedcairn fits. 6957 clips it. 6958 is a heading of 73, so the Columbarium, the Passagegrave, the Hunebed, the Portaltomb, and the Chamberedcairn all fit there. The Wedgegrave last letter needs a heading of 54 and still fits in the old 5716 by 720 window with seventy-eight cards. The Courtcairn last letter needs a heading of 47 and still fits in the old 5640 by 720 window with seventy-eight cards. The Longbarrow last letter needs a heading of 53 and still fits in the old 5564 by 720 window with seventy-eight cards. The Gallerygrave last letter needs a heading of 55. With seventy-eight cards the 5412 heading is 53.18, so the last letter still clips. The Peristalith last letter still fits in the old 5336 by 720 window with seventy-eight cards. The Kistvaen last letter still fits in the old 5260 by 720 window with seventy-eight cards. The Chamberedcairn card sits immediately to the right of the Hunebed card, with an 8-pixel gap, and does not cover it.

## The Stalledcairn

The stalledcairn is the seventy-ninth floor. Chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `w` stays the chamberedcairn. Lowercase `x` is the bone stack, and uppercase `X` stays the crossing, so `x` is not free. `y` is the next free letter. It selects nothing elsewhere and inks as one wall, so the stalledcairn is a `y`. Uppercase `Y` stays the bell. Uppercase `Z` stays the aumbry. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The stalledcairn is a 14 by 6 block of `y` where the chamberedcairn's `w` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the chamberedcairn and that column stays wall. `(75,15)` is the wall immediately east of the chamberedcairn crack at `(74,15)`. It is not on the tour. Adding only that crack surveys at 181 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 179 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(17,3)` is open beside the chamberedcairn end at `(16,3)`, so the paid ring takes that cell. The top run ends at `(17,3)`. `(18,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. `(18,3)` stays open beside the hunebed end. The paid ring's cells are the hunebed ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(76,15)` stays wall. The chamberedcairn sheet does not gain this crack or glyph `y`: `(75,15)` stays a wall there.

The full sheet is `55 × 3 + 78 × 8 + 15 = 804` coin. There are 55 corridors and 78 cracks. The new crack adds one hazard and no corridor is opened or closed. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the chamberedcairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 181 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 181 oil before and after the search for a close. The sheet without the new crack surveys at 179 oil. The Stalledcairn last letter needs a heading of 52. It is hidden at 51 and visible at 52. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards the 6958 heading is 71.87 and the 7046 heading is 72.99, so it clips in both, and it fits in 7047, where the heading is 73. That is the live window. The Passagegrave last letter needs a heading of 59. With seventy-nine cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 58.08. It fits in 5941, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With seventy-nine cards it clips in 6019, where the heading is 59.99, and it fits in 6020, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868. The Portaltomb last letter needs a heading of 50 and still fits in 5792. The Wedgegrave last letter needs a heading of 54 and still fits in 5716. The Courtcairn last letter needs a heading of 47 and still fits in 5640. The Longbarrow last letter needs a heading of 53 and still fits in 5564. The Gallerygrave last letter needs a heading of 55. With seventy-nine cards the 5412 heading is 52.30, so it still clips. The Peristalith still fits in 5336. The Kistvaen still fits in 5260. The Stalledcairn card sits immediately to the right of the Chamberedcairn card, with an 8-pixel gap, and does not cover it.

## The Heelcairn

The heelcairn is the eightieth floor. Stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `y` stays the stalledcairn. Lowercase `z` is the next letter after `y`. Uppercase `Z` is the aumbry, a room and a sheet, so `z` is skipped the way `x` was skipped. Every other letter is already a room, a stack, or a sheet. `0` is the next free single survey glyph. It selects nothing elsewhere and inks as one wall, so the heelcairn is a `0`. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The heelcairn is a 14 by 6 block of `0` where the stalledcairn's `y` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the stalledcairn and that column stays wall. `(76,15)` is the wall immediately east of the stalledcairn crack at `(75,15)`. It is not on the tour. Adding only that crack surveys at 183 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 181 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(18,3)` is open beside the stalledcairn end at `(17,3)`, so the paid ring takes that cell. The top run ends at `(18,3)`. `(19,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the portaltomb ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(77,15)` stays wall. The stalledcairn sheet does not gain this crack or glyph `0`: `(76,15)` stays a wall there.

The full sheet is `55 × 3 + 79 × 8 + 15 = 812` coin. There are 55 corridors and 79 cracks. The new crack adds one hazard and no corridor is opened or closed. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the stalledcairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 183 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 183 oil before and after the search for a close. The sheet without the new crack surveys at 181 oil. The Heelcairn last letter needs a heading of 42. It is hidden at 41 and visible at 42. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards the 7047 heading is 71.89 and the 7135 heading is 72.99, so it clips in both, and it fits in 7136, where the heading is 73. That is the live window. The Stalledcairn last letter still needs a heading of 52. With eighty cards it clips in 5455, where the heading is 51.99, and it fits in 5456, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 57.15. It also clips in 6015, where the heading is 58.99. It fits in 6016, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty cards it clips in 6095, where the heading is 59.99, and it fits in 6096, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868. The Portaltomb last letter needs a heading of 50 and still fits in 5792. The Wedgegrave last letter needs a heading of 54 and still fits in 5640. The Courtcairn last letter needs a heading of 47 and still fits in 5640. The Longbarrow last letter needs a heading of 53 and still fits in 5564. The Gallerygrave last letter needs a heading of 55. With eighty cards the 5412 heading is 51.45 and the 5695 heading is 54.99, so it still clips in both. It fits in 5696, where the heading is 55. The Peristalith still fits in 5336. The Kistvaen still fits in 5260. The Heelcairn card sits immediately to the right of the Stalledcairn card, with an 8-pixel gap, and does not cover it.

## The Ringcairn

The ringcairn is the eighty-first floor. Heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `0` stays the heelcairn. `1` is the next glyph after `0`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the ringcairn is a `1`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The ringcairn is a 14 by 6 block of `1` where the heelcairn's `0` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the heelcairn and that column stays wall. `(77,15)` is the wall immediately east of the heelcairn crack at `(76,15)`. It is not on the tour. Adding only that crack surveys at 185 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 183 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(19,3)` is open beside the heelcairn end at `(18,3)`, so the paid ring takes that cell. The top run ends at `(19,3)`. `(20,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the wedgegrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(78,15)` stays wall. The heelcairn sheet does not gain this crack or glyph `1`: `(77,15)` stays a wall there.

The full sheet is `55 × 3 + 80 × 8 + 15 = 820` coin. There are 55 corridors and 80 cracks. The new crack adds one hazard and no corridor is opened or closed. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the heelcairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 185 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 185 oil before and after the search for a close. The sheet without the new crack surveys at 183 oil. The Ringcairn last letter needs a heading of 41. It is hidden at 40 and visible at 41. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards the 7136 heading is 71.90 and the 7224 heading is 72.99, so it clips in both, and it fits in 7225, where the heading is 73. That is the live window. The Heelcairn last letter still needs a heading of 42. With eighty-one cards it clips in 4713, where the heading is 41.99, and it fits in 4714, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-one cards it clips in 5456 and in 5523, where the heading is 51.99, and it fits in 5524, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-one cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 56.25. It also clips in 6016, where the heading is 58.07, and in 6090, where the heading is 58.99. It fits in 6091, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-one cards it clips in 6096, where the heading is 59.06, and in 6171, where the heading is 59.99. It fits in 6172, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868. The Portaltomb last letter needs a heading of 50 and still fits in 5792. The Wedgegrave last letter needs a heading of 54. With eighty-one cards it clips in 5640, where the heading is 53.43, and it fits in 5686, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640. The Longbarrow last letter needs a heading of 53. With eighty-one cards it clips in 5564, where the heading is 52.49, and it fits in 5605, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-one cards the 5412 heading is 50.62, the 5696 heading is 54.12, and the 5766 heading is 54.99, so it clips in all three. It fits in 5767, where the heading is 55. The Peristalith still fits in 5336. The Kistvaen still fits in 5260. The Ringcairn card sits immediately to the right of the Heelcairn card, with an 8-pixel gap, and does not cover it.

## The Boulderburial

The boulderburial is the eighty-second floor. Ringcairn, heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `1` stays the ringcairn. `2` is the next glyph after `1`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the boulderburial is a `2`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The boulderburial is a 14 by 6 block of `2` where the ringcairn's `1` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the ringcairn and that column stays wall. `(78,15)` is the wall immediately east of the ringcairn crack at `(77,15)`. It is not on the tour. Adding only that crack surveys at 187 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 185 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(20,3)` is open beside the ringcairn end at `(19,3)`, so the paid ring takes that cell. The top run ends at `(20,3)`. `(21,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the courtcairn ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(79,15)` stays wall. The ringcairn sheet does not gain this crack or glyph `2`: `(78,15)` stays a wall there.

The full sheet is `55 × 3 + 81 × 8 + 15 = 828` coin. There are 55 corridors and 81 cracks. The new crack adds one hazard and no corridor is opened or closed. The Ringcairn stays `55 × 3 + 80 × 8 + 15 = 820`. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the ringcairn uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 187 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 187 oil before and after the search for a close. The sheet without the new crack surveys at 185 oil. The Boulderburial last letter needs a heading of 60. It is hidden at 59 and visible at 60. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards it still clips in 7224 and fits in 7225. With eighty-two cards the 7225 heading is 71.91 and the 7313 heading is 72.99, so it clips in both, and it fits in 7314, where the heading is 73. That is the live window. The Ringcairn last letter still needs a heading of 41. With eighty-two cards it clips in 4689, where the heading is 40.99, and it fits in 4690, where the heading is 41. The Heelcairn last letter still needs a heading of 42. With eighty-two cards it clips in 4714 and in 4771, where the heading is 41.99, and it fits in 4772, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-two cards it clips in 5524 and in 5591, where the heading is 51.99, and it fits in 5592, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-two cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 55.37. It also clips in 6016, in 6090, in 6091, and in 6165, where the heading is 58.99. It fits in 6166, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-two cards it clips in 6172, where the heading is 59.07, and in 6247, where the heading is 59.99. It fits in 6248, where the heading is 60. The Boulderburial last letter needs the same heading of 60, so it clips and fits at those same widths. The Hunebed last letter needs a heading of 40 and still fits in 5868. The Portaltomb last letter needs a heading of 50 and still fits in 5792. The Wedgegrave last letter needs a heading of 54. With eighty-two cards it clips in 5686, where the heading is 53.15, and it fits in 5756, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640. The Longbarrow last letter needs a heading of 53. With eighty-two cards it clips in 5605, where the heading is 52.16, and it fits in 5674, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-two cards the 5412 heading is 49.80, the 5696 heading is 53.27, the 5767 heading is 54.13, and the 5837 heading is 54.99, so it clips in all four. It fits in 5838, where the heading is 55. The Peristalith still fits in 5336. The Kistvaen still fits in 5260. The Boulderburial card sits immediately to the right of the Ringcairn card, with an 8-pixel gap, and does not cover it.

## The Entrancegrave

The entrancegrave is the eighty-third floor. Boulderburial, ringcairn, heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `2` stays the boulderburial. `3` is the next glyph after `2`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the entrancegrave is a `3`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The entrancegrave is a 14 by 6 block of `3` where the boulderburial's `2` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the boulderburial and that column stays wall. `(79,15)` is the wall immediately east of the boulderburial crack at `(78,15)`. It is not on the tour. Adding only that crack surveys at 189 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 187 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(21,3)` is open beside the boulderburial end at `(20,3)`, so the paid ring takes that cell. The top run ends at `(21,3)`. `(22,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the longbarrow ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(80,15)` stays wall. The boulderburial sheet does not gain this crack or glyph `3`: `(79,15)` stays a wall there.

The full sheet is `55 × 3 + 82 × 8 + 15 = 836` coin. There are 55 corridors and 82 cracks. The new crack adds one hazard and no corridor is opened or closed. The Boulderburial stays `55 × 3 + 81 × 8 + 15 = 828`. The Ringcairn stays `55 × 3 + 80 × 8 + 15 = 820`. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the boulderburial uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 189 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 189 oil before and after the search for a close. The sheet without the new crack surveys at 187 oil. The Entrancegrave last letter needs a heading of 63. It is hidden at 62 and visible at 63. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards it still clips in 7224 and fits in 7225. With eighty-two cards it still clips in 7313 and fits in 7314. With eighty-three cards the 7314 heading is 71.93 and the 7402 heading is 72.99, so it clips in both, and it fits in 7403, where the heading is 73. That is the live window. The Boulderburial last letter still needs a heading of 60. With eighty-three cards it clips in 6248 and in 6323, where the heading is 59.99, and it fits in 6324, where the heading is 60. The Entrancegrave last letter needs a heading of 63. It clips in 6572, where the heading is 62.99, and it fits in 6573, where the heading is 63. The Ringcairn last letter still needs a heading of 41. With eighty-three cards it clips in 4690 and in 4746, where the heading is 40.99, and it fits in 4747, where the heading is 41. The Heelcairn last letter still needs a heading of 42. With eighty-three cards it clips in 4772 and in 4829, where the heading is 41.99, and it fits in 4830, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-three cards it clips in 5592 and in 5659, where the heading is 51.99, and it fits in 5660, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-three cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 54.51. It also clips in 6016, in 6090, in 6091, in 6165, in 6166, and in 6240, where the heading is 58.99. It fits in 6241, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-three cards it clips in 6248 and in 6323, where the heading is 59.99. It fits in 6324, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868. The Portaltomb last letter needs a heading of 50 and still fits in 5792. The Wedgegrave last letter needs a heading of 54. With eighty-three cards it clips in 5640, in 5686, in 5756, and in 5825, where the heading is 53.99. It fits in 5826, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640. The Longbarrow last letter needs a heading of 53. With eighty-three cards it clips in 5605, in 5674, and in 5742, where the heading is 52.99. It fits in 5743, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-three cards it clips in 5412, in 5696, in 5767, in 5838, and in 5908, where the heading is 54.99. It fits in 5909, where the heading is 55. The Peristalith still fits in 5336. The Kistvaen still fits in 5260. The Entrancegrave card sits immediately to the right of the Boulderburial card, with an 8-pixel gap, and does not cover it.

## The Courtgrave

The courtgrave is the eighty-fourth floor. Entrancegrave, boulderburial, ringcairn, heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `3` stays the entrancegrave. `4` is the next glyph after `3`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the courtgrave is a `4`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The courtgrave is a 14 by 6 block of `4` where the entrancegrave's `3` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the entrancegrave and that column stays wall. `(80,15)` is the wall immediately east of the entrancegrave crack at `(79,15)`. It is not on the tour. Adding only that crack surveys at 191 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 189 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(22,3)` is open beside the entrancegrave end at `(21,3)`. North and south of `(22,3)` are walls, so the paid ring takes that cell. The top run ends at `(22,3)`. `(23,3)` and `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the passagegrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(81,15)` stays wall. The entrancegrave sheet does not gain this crack or glyph `4`: `(80,15)` stays a wall there.

The full sheet is `55 × 3 + 83 × 8 + 15 = 844` coin. There are 55 corridors and 83 cracks. The new crack adds one hazard and no corridor is opened or closed. The Entrancegrave stays `55 × 3 + 82 × 8 + 15 = 836`. The Boulderburial stays `55 × 3 + 81 × 8 + 15 = 828`. The Ringcairn stays `55 × 3 + 80 × 8 + 15 = 820`. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the entrancegrave uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 191 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 191 oil before and after the search for a close. The sheet without the new crack surveys at 189 oil. The Courtgrave last letter needs a heading of 49. It is hidden at 48 and visible at 49. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards it still clips in 7224 and fits in 7225. With eighty-two cards it still clips in 7313 and fits in 7314. With eighty-three cards it still clips in 7402 and fits in 7403. With eighty-four cards the 7403 heading is 71.94 and the 7491 heading is 72.99, so it clips in both, and it fits in 7492, where the heading is 73. That is the live window. The Entrancegrave last letter still needs a heading of 63. With eighty-four cards it clips in 6573 and in 6651, where the heading is 62.99, and it fits in 6652, where the heading is 63. The Boulderburial last letter still needs a heading of 60. With eighty-four cards it clips in 6324 and in 6399, where the heading is 59.99, and it fits in 6400, where the heading is 60. The Courtgrave last letter needs a heading of 49. It clips in 5475, where the heading is 48.99, and it fits in 5476, where the heading is 49. The Ringcairn last letter still needs a heading of 41. With eighty-four cards it clips in 4747 and in 4803, where the heading is 40.99, and it fits in 4804, where the heading is 41. The Heelcairn last letter still needs a heading of 42. With eighty-four cards it clips in 4830 and in 4887, where the heading is 41.99, and it fits in 4888, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-four cards it clips in 5660 and in 5727, where the heading is 51.99, and it fits in 5728, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-four cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868, where the heading is 53.67. It also clips in 6016, in 6090, in 6091, in 6165, in 6166, in 6240, in 6241, and in 6315, where the heading is 58.99. It fits in 6316, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-four cards it clips in 6324 and in 6399, where the heading is 59.99. It fits in 6400, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868, where the heading is 53.67. The Portaltomb last letter needs a heading of 50 and still fits in 5792, where the heading is 52.76. The Wedgegrave last letter needs a heading of 54. With eighty-four cards it clips in 5640, in 5686, in 5756, in 5826, and in 5895, where the heading is 53.99. It fits in 5896, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640, where the heading is 50.95. The Longbarrow last letter needs a heading of 53. With eighty-four cards it clips in 5605, in 5674, in 5743, and in 5811, where the heading is 52.99. It fits in 5812, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-four cards it clips in 5412, in 5696, in 5767, in 5838, in 5909, and in 5979, where the heading is 54.99. It fits in 5980, where the heading is 55. The Peristalith still fits in 5336, where the heading is 47.33. The Kistvaen still fits in 5260, where the heading is 46.43. The Courtgrave card sits immediately to the right of the Entrancegrave card, with an 8-pixel gap, and does not cover it.

## The Quoit

The quoit is the eighty-fifth floor. Courtgrave, entrancegrave, boulderburial, ringcairn, heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `4` stays the courtgrave. `5` is the next glyph after `4`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the quoit is a `5`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The quoit is a 14 by 6 block of `5` where the courtgrave's `4` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the courtgrave and that column stays wall. `(81,15)` is the wall immediately east of the courtgrave crack at `(80,15)`. It is not on the tour. Adding only that crack surveys at 193 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 191 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(23,3)` is open beside the courtgrave end at `(22,3)`. North and south of `(23,3)` are walls, so the paid ring takes that cell. The top run ends at `(23,3)`. `(24,3)` stays open and stays off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the gallerygrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(82,15)` stays wall. The courtgrave sheet does not gain this crack or glyph `5`: `(81,15)` stays a wall there.

The full sheet is `55 × 3 + 84 × 8 + 15 = 852` coin. There are 55 corridors and 84 cracks. The new crack adds one hazard and no corridor is opened or closed. The Courtgrave stays `55 × 3 + 83 × 8 + 15 = 844`. The Entrancegrave stays `55 × 3 + 82 × 8 + 15 = 836`. The Boulderburial stays `55 × 3 + 81 × 8 + 15 = 828`. The Ringcairn stays `55 × 3 + 80 × 8 + 15 = 820`. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the courtgrave uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 193 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 193 oil before and after the search for a close. The sheet without the new crack surveys at 191 oil. The Quoit last letter needs a heading of 25. It is hidden at 24 and visible at 25. With eighty-five cards it clips in 3500, where the heading is 24.99, and it fits in 3501, where the heading is 25. The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards it still clips in 7224 and fits in 7225. With eighty-two cards it still clips in 7313 and fits in 7314. With eighty-three cards it still clips in 7402 and fits in 7403. With eighty-four cards it still clips in 7403 and in 7491 and still fits in 7492. With eighty-five cards it clips in 7492, where the heading is 71.95, and in 7580, where the heading is 72.99, and it fits in 7581, where the heading is 73. That is the live window. The Entrancegrave last letter still needs a heading of 63. With eighty-five cards it clips in 6652 and in 6730, where the heading is 62.99, and it fits in 6731, where the heading is 63, and in 7581. The Boulderburial last letter still needs a heading of 60. With eighty-five cards it clips in 6400 and in 6475, where the heading is 59.99, and it fits in 6476, where the heading is 60. The Courtgrave last letter still needs a heading of 49. It is hidden at 48 and visible at 49. With eighty-five cards it clips in 5476 and in 5540, where the heading is 48.99, and it fits in 5541, where the heading is 49, and in 7492. The Ringcairn last letter still needs a heading of 41. With eighty-five cards it clips in 4804 and in 4860, where the heading is 40.99, and it fits in 4861, where the heading is 41. The Heelcairn last letter still needs a heading of 42. With eighty-five cards it clips in 4888 and in 4945, where the heading is 41.99, and it fits in 4946, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-five cards it clips in 5728 and in 5795, where the heading is 51.99, and it fits in 5796, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-five cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868. It also clips in 6016, in 6090, in 6091, in 6165, in 6166, in 6240, in 6241, in 6315, in 6316, and in 6390, where the heading is 58.99. It fits in 6391, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-five cards it clips in 6400 and in 6475, where the heading is 59.99. It fits in 6476, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868, where the heading is 52.85. The Portaltomb last letter needs a heading of 50 and still fits in 5792, where the heading is 51.95. The Wedgegrave last letter needs a heading of 54. With eighty-five cards it clips in 5640, in 5686, in 5756, in 5826, in 5895, in 5896, and in 5965, where the heading is 53.99. It fits in 5966, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640, where the heading is 50.16. The Longbarrow last letter needs a heading of 53. With eighty-five cards it clips in 5605, in 5674, in 5743, in 5811, in 5812, and in 5880, where the heading is 52.99. It fits in 5881, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-five cards it clips in 5412, in 5696, in 5767, in 5838, in 5909, in 5979, in 5980, and in 6050, where the heading is 54.99. It fits in 6051, where the heading is 55. The Peristalith still fits in 5336, where the heading is 46.59. The Kistvaen still fits in 5260, where the heading is 45.69. The Quoit card sits immediately to the right of the Courtgrave card, with an 8-pixel gap, and does not cover it.

## The Clava

The clava is the eighty-sixth floor. Quoit, courtgrave, entrancegrave, boulderburial, ringcairn, heelcairn, stalledcairn, chamberedcairn, hunebed, portaltomb, wedgegrave, courtcairn, longbarrow, passagegrave, gallerygrave, peristalith, kistvaen, cist, orthostat, monolith, trilithon, menhir, cromlech, dolmen, barrow, tumulus, and mausoleum are already floors. `5` stays the quoit. `6` is the next glyph after `5`. It is not a letter, so it has no uppercase, and it is not already a room, a stack, or a sheet. It selects nothing elsewhere and inks as one wall, so the clava is a `6`. Uppercase `Z` stays the aumbry. Uppercase `Y` stays the bell. Uppercase `X` stays the crossing. Lowercase `x` stays the bone stack. Uppercase `W` stays the well. Uppercase `V` stays the transept. Uppercase `H` stays a crack.

The clava is a 14 by 6 block of `6` where the quoit's `5` stood, columns 7 through 20 and rows 4 through 9. The sheet grows one cell east of the quoit and that column stays wall. `(82,15)` is the wall immediately east of the quoit crack at `(81,15)`. It is not on the tour. Adding only that crack surveys at 195 oil. `(7,12)` is already closed. The only one-neighbor dead ends are the start and that new crack. No other open cell can be closed while the path stays 19 steps and the survey falls. Closing `(7,11)` surveys at 193 oil and stretches the path to 67 steps, so it stays open. No one-, two-, or three-cell opening is cheaper while the path stays 19 steps. `(1,11)` stays a crack, so it is not opened and the west spur stops at `(2,11)`. `(24,3)` is open beside the quoit end at `(23,3)`. North and south of `(24,3)` are walls, so the paid ring takes that cell. The top run ends at `(24,3)`. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the peristalith ring again, 44 cells. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(2,11)` stays the west end. `(6,11)` is the branch. The carried closures stay closed. The new east column stays wall, and `(83,15)` stays wall. The quoit sheet does not gain this crack or glyph `6`: `(82,15)` stays a wall there.

The full sheet is `55 × 3 + 85 × 8 + 15 = 860` coin. There are 55 corridors and 85 cracks. The new crack adds one hazard and no corridor is opened or closed. The Quoit stays `55 × 3 + 84 × 8 + 15 = 852`. The Courtgrave stays `55 × 3 + 83 × 8 + 15 = 844`. The Entrancegrave stays `55 × 3 + 82 × 8 + 15 = 836`. The Boulderburial stays `55 × 3 + 81 × 8 + 15 = 828`. The Ringcairn stays `55 × 3 + 80 × 8 + 15 = 820`. The Heelcairn stays `55 × 3 + 79 × 8 + 15 = 812`. The Stalledcairn stays `55 × 3 + 78 × 8 + 15 = 804`. The Chamberedcairn stays `55 × 3 + 77 × 8 + 15 = 796`. The Hunebed stays `55 × 3 + 76 × 8 + 15 = 788`. The Portaltomb stays `55 × 3 + 75 × 8 + 15 = 780`. The Wedgegrave stays `55 × 3 + 74 × 8 + 15 = 772`. The Courtcairn stays `55 × 3 + 73 × 8 + 15 = 764`. The Longbarrow stays `55 × 3 + 72 × 8 + 15 = 756`. The Passagegrave stays `55 × 3 + 71 × 8 + 15 = 748`. The Gallerygrave stays `55 × 3 + 70 × 8 + 15 = 740`. The Peristalith stays `55 × 3 + 69 × 8 + 15 = 732`. The Kistvaen stays `55 × 3 + 68 × 8 + 15 = 724`. The Cist stays `55 × 3 + 67 × 8 + 15 = 716`. The Orthostat stays `55 × 3 + 66 × 8 + 15 = 708`. The Monolith stays `55 × 3 + 65 × 8 + 15 = 700`. The Trilithon stays `55 × 3 + 64 × 8 + 15 = 692`. The Menhir stays `55 × 3 + 63 × 8 + 15 = 684`. The Cromlech stays `55 × 3 + 62 × 8 + 15 = 676`. The Dolmen stays `55 × 3 + 61 × 8 + 15 = 668`. The Barrow stays `55 × 3 + 60 × 8 + 15 = 660`. The Tumulus stays `55 × 3 + 59 × 8 + 15 = 652`. The Mausoleum stays `55 × 3 + 58 × 8 + 15 = 644`. The shortest path to the lift is 19 steps, the same cells the quoit uses. A checked route that steps on every payable tile without taking a swing, then reaches the lift, costs 195 oil. No open cell besides the new crack itself can be closed while the path stays 19 steps and the survey falls, so the survey stays 195 oil before and after the search for a close. The sheet without the new crack surveys at 193 oil. The Clava last letter needs a heading of 24. It is hidden at 23 and visible at 24. With eighty-six cards it clips in 3455, where the heading is 23.99, and it fits in 3456, where the heading is 24. From eighty-five cards to eighty-six, each tight fit width moved by the measured step (need + 16). The Chamberedcairn last letter still needs a heading of 73. With seventy-eight cards it still clips in 6957 and fits in 6958. With seventy-nine cards it still clips in 7046 and fits in 7047. With eighty cards it still clips in 7135 and fits in 7136. With eighty-one cards it still clips in 7224 and fits in 7225. With eighty-two cards it still clips in 7313 and fits in 7314. With eighty-three cards it still clips in 7402 and fits in 7403. With eighty-four cards it still clips in 7403 and in 7491 and still fits in 7492. With eighty-five cards it still clips in 7492 and in 7580 and still fits in 7581. With eighty-six cards it clips in 7581, where the heading is 71.97, and in 7669, where the heading is 72.99, and it fits in 7670, where the heading is 73. That is the live window. The Quoit last letter still needs a heading of 25. It is hidden at 24 and visible at 25. With eighty-six cards it clips in 3501 and in 3541, where the heading is 24.99, and it fits in 3542, where the heading is 25. The Entrancegrave last letter still needs a heading of 63. With eighty-six cards it clips in 6731 and in 6809, where the heading is 62.99, and it fits in 6810, where the heading is 63, and in 7670. The Boulderburial last letter still needs a heading of 60. With eighty-six cards it clips in 6476 and in 6551, where the heading is 59.99, and it fits in 6552, where the heading is 60. The Courtgrave last letter still needs a heading of 49. It is hidden at 48 and visible at 49. With eighty-six cards it clips in 5541 and in 5605, where the heading is 48.99, and it fits in 5606, where the heading is 49, and it still fits in 7492, where the heading is 70.93. The Ringcairn last letter still needs a heading of 41. With eighty-six cards it clips in 4861 and in 4917, where the heading is 40.99, and it fits in 4918, where the heading is 41. The Heelcairn last letter still needs a heading of 42. With eighty-six cards it clips in 4946 and in 5003, where the heading is 41.99, and it fits in 5004, where the heading is 42. The Stalledcairn last letter still needs a heading of 52. With eighty-six cards it clips in 5796 and in 5863, where the heading is 51.99, and it fits in 5864, where the heading is 52. The Passagegrave last letter needs a heading of 59. With eighty-six cards it still clips in 5488, in 5564, in 5640, in 5716, in 5792, and in 5868. It also clips in 6016, in 6090, in 6091, in 6165, in 6166, in 6240, in 6241, in 6315, in 6316, in 6390, in 6391, and in 6465, where the heading is 58.99. It fits in 6466, where the heading is 59, and it fits in the live window. The Columbarium last letter needs a heading of 60. With eighty-six cards it clips in 6476 and in 6551, where the heading is 59.99. It fits in 6552, where the heading is 60. The Hunebed last letter needs a heading of 40 and still fits in 5868, where the heading is 52.05. The Portaltomb last letter needs a heading of 50 and still fits in 5792, where the heading is 51.16. The Wedgegrave last letter needs a heading of 54. With eighty-six cards it clips in 5640, in 5686, in 5756, in 5826, in 5895, in 5896, in 5965, in 5966, and in 6035, where the heading is 53.99. It fits in 6036, where the heading is 54. The Courtcairn last letter needs a heading of 47 and still fits in 5640, where the heading is 49.40. The Longbarrow last letter needs a heading of 53. With eighty-six cards it clips in 5605, in 5674, in 5743, in 5811, in 5812, in 5880, in 5881, and in 5949, where the heading is 52.99. It fits in 5950, where the heading is 53. The Gallerygrave last letter needs a heading of 55. With eighty-six cards it clips in 5412, in 5696, in 5767, in 5838, in 5909, in 5979, in 5980, in 6050, in 6051, and in 6121, where the heading is 54.99. It fits in 6122, where the heading is 55. The Peristalith still fits in 5336, where the heading is 45.86. The Kistvaen still fits in 5260, where the heading is 44.98. The Clava card sits immediately to the right of the Quoit card, with an 8-pixel gap, and does not cover it.

## Presentation

All eighty-six floors use the same code-drawn raycaster, with billboards for the warden, the swing, the hazards, and the lift. There are no imported textures. Cistern walls are cooler, the pit is teal, and the seeps read as green cracks. Cloister walls are warm limestone, the garth is a dark garden, and the cinders read as ember cracks. Crypt walls are violet stone, the tomb is a pale slab, and the ash reads as gray cracks. Ossuary walls are dry bone-stone, the stack is aged ivory, and the chalk reads as pale cracks. Reliquary walls are lacquered timber, the case is gilt wood, and the nails read as copper cracks. Undercroft walls are damp stone, the trough is dark brine, and the salt reads as pale crystals. Well house walls are dry yard stone, the shaft is dark water, and the well cracks read as wet blue seams. Scriptorium walls are lamp-lit oak, the desk is pale vellum, and the ink cracks read as blue-black seams. Binding walls are laid paper, the press is dark iron, and the glue cracks read as amber seams. Chart room walls are ink blue, the table is pale chart paper, and the chart cracks read as rust-red seams. Bell loft walls are soot, the bell is bronze, and the bell cracks read as amber seams. Clock room walls are dark timber, the clock is a pale clock face, and the clock cracks read as brass seams. Font walls are damp plaster, the font is a dark stone basin, and the font cracks read as pale lime seams. Apse walls are cut limestone, the apse is pale cut stone, and the apse cracks read as gilt seams. Choir walls are dark oak, the choir is pale timber stalls, and the choir cracks read as wax seams. Rood walls are soot stone, the rood is a dark timber screen, and the rood cracks read as iron seams. Crossing walls are soot limestone, the crossing is dark stone, and the crossing cracks read as iron seams. Transept walls are warm limestone, the transept is pale ashlar, and the transept cracks read as gilt seams. Ambulatory walls are warm limestone, the ambulatory is pale vaulting, and the ambulatory cracks read as chalk ribs. Chevet walls are warm limestone, the chevet is dark leaded glass, and the chevet cracks read as violet cames. Retrochoir walls are warm limestone, the retrochoir is pale gilt timber, and the retrochoir cracks read as copper nails. Lady chapel walls are warm limestone, the lady chapel is a blue starred vault, and the lady-chapel cracks read as lapis seams. Feretory walls are warm limestone, the feretory is a pale stone shrine chest, and the feretory cracks read as silver mounts. Chantry walls are warm limestone, the chantry is a painted altar screen, and the chantry cracks read as candle-gilt pricks. Sacristy walls are warm limestone, the sacristy is a dark oak vestment press, and the sacristy cracks read as linen seams. Pyx walls are warm limestone, the pyx is a gilt iron vessel in a dark grille, and the pyx cracks read as iron soot links. Aumbry walls are warm limestone, the aumbry is a recessed stone cupboard, and the aumbry cracks read as pale mortar seams. Piscina walls are warm limestone, the piscina is a stone drain basin, and the piscina cracks read as wet drain seams. Sedilia walls are warm limestone, the sedilia is three stone seats cut into the wall, and the sedilia cracks read as worn seat joints. Credence walls are warm limestone, the credence is a stone shelf on two legs, and the credence cracks read as pale shelf dust. Reredos walls are warm limestone, the reredos is a carved stone screen behind the altar, and the reredos cracks read as carved plaster. Predella walls are warm limestone, the predella is a painted step under the altarpiece, and the predella cracks read as flaked gesso. Dossal walls are warm limestone, the dossal is a hanging cloth behind the altar, and the dossal cracks read as frayed warp. Retable walls are warm limestone, the retable is a framed panel above the altar, and the retable cracks read as split gilding. Tester walls are warm limestone, the tester is a canopy over the altar, and the tester cracks read as worn gilt nails. Riddel walls are warm limestone, the riddel is side curtains beside the altar, and the riddel cracks read as faded dye. Frontal walls are warm limestone, the frontal is a cloth hung on the front of the altar, and the frontal cracks read as worn fringe. Pall walls are warm limestone, and the pall is a linen square laid over the altar. Herse walls are warm limestone, and the herse is an iron candle frame. Catafalque walls are warm limestone, and the catafalque is a draped stand. Bier walls are warm limestone, and the bier is a timber stretcher. Cerecloth walls are warm limestone, and the cerecloth is a waxed winding cloth. Hearse walls are warm limestone, and the hearse is a black carriage. Shroud walls are warm limestone, and the shroud is a grey burial cloth. Pyre walls are warm limestone, and the pyre is a stacked fire. Cenotaph walls are warm limestone, and the cenotaph is a pale stone monument. Winding walls are warm limestone, and the winding is a linen strip. Charnel walls are warm limestone, and the charnel is a stack of ribs. Sepulchre walls are warm limestone, and the sepulchre is a stone tomb. Vault walls are warm limestone, and the vault is a stone arch. Cairn walls are dry fieldstone, and the cairn is a stacked pile. Columbarium walls are pale niche stone, and the columbarium is a wall of niches. Loculus walls are cool slot stone, and the loculus is a cut burial slot. Arcosolium walls are warm arch stone, and the arcosolium is an arched recess. Cubiculum walls are pale plaster, and the cubiculum is a recessed burial chamber. Hypogeum walls are damp rock, and the hypogeum is an underground chamber. Catacomb walls are cut tufa, and the catacomb is a buried gallery of niches. Mausoleum walls are pale ashlar, and the mausoleum is a stone tomb house. Tumulus walls are packed earth, and the tumulus is an earth mound. Barrow walls are turf, and the barrow is a grassed mound. Dolmen walls are grey stone, and the dolmen is two uprights under a lintel. Cromlech walls are mossed stone, and the cromlech is a ring of uprights. Menhir walls are lichen stone, and the menhir is one standing stone. Trilithon walls are ochre stone, and the trilithon is two uprights under a lintel. Monolith walls are grey stone, and the monolith is one slab. Orthostat walls are sandstone, and the orthostat is a row of uprights. Cist walls are green stone, and the cist is a stone box. Kistvaen walls are ochre stone, and the kistvaen is a stone chest. Peristalith walls are slate, and the peristalith is a ring of standing stones. Gallerygrave walls are green stone, and the gallerygrave is a passage of side stones. Passagegrave walls are earthen stone, and the passagegrave is a long earth passage. Longbarrow walls are chalk turf, and the longbarrow is a low mound. Courtcairn walls are lichen stone, and the courtcairn is a stone court. Wedgegrave walls are warm wedge stone, and the wedgegrave is a stone wedge. Portaltomb walls are cool portal stone, and the portaltomb is a stone portal. Hunebed walls are dry granite, and the hunebed is a capstone. Chamberedcairn walls are mossy passage stone, and the chamberedcairn is a chamber under a cairn. Stalledcairn walls are settled ironstone, and the stalledcairn is a cairn whose cap has slumped. Heelcairn walls are cool slate, and the heelcairn is a cairn with a heel-shaped forecourt. Ringcairn walls are warm sandstone, and the ringcairn is a cairn ringed by standing stones. Boulderburial walls are grey granite, and the boulderburial is a burial under a single boulder. Entrancegrave walls are mossed stone, and the entrancegrave is a grave with a marked entrance. Courtgrave walls are russet stone, and the courtgrave is a grave set in a stone court. Quoit walls are blue slate, and the quoit is a capstone on uprights. Clava walls are heather stone, and the clava is a ring of standing stones. The sheet, the town, and the floor select are drawn in code.

## Limitations

- Eighty-six floors, one warden on each. The warden does not patrol or chase.
- The same floor can be turned in again on a later extract. A finished census stays finished.
- Mouse look is optional and snaps by quarter turns. There is no sound.
- Walls are for the sheet, not for the payout.
- The automated checks cover the rules and all thirty-three floors, including that the chevet's, the retrochoir's, the lady chapel's, the feretory's, the chantry's, the sacristy's, the pyx's, the aumbry's, the piscina's, the sedilia's, the credence's, the reredos's, the predella's, the dossal's, the retable's, the tester's, the riddel's, the frontal's, the pall's, the herse's, the catafalque's, the bier's, the cerecloth's, the hearse's, the shroud's, the pyre's, the cenotaph's, the winding's, the charnel's, the sepulchre's, the vault's, the cairn's, the columbarium's, the loculus's, the arcosolium's, the cubiculum's, the hypogeum's, the catacomb's, the mausoleum's, the tumulus's, the barrow's, the dolmen's, the cromlech's, the menhir's, the trilithon's, the monolith's, the orthostat's, the cist's, the kistvaen's, the peristalith's, the gallerygrave's, the passagegrave's, the longbarrow's, the courtcairn's, the wedgegrave's, the portaltomb's, the hunebed's, the chamberedcairn's, the stalledcairn's, the heelcairn's, the ringcairn's, the boulderburial's, the entrancegrave's, the courtgrave's, the quoit's, and the clava's true censuses are accepted and a wrong, short, or swapped sheet is rejected. They do not play the window, and this slice was not given a human playtest here. The chevet's swing-free survey costs 120 oil with the north passage `(19,3)`, `(20,3)`, and `(21,3)` left open. Walling that passage, after `(11,11)` through `(21,11)` were closed into the east pier and `(4,1)` through `(22,1)` were closed on the north landing, surveys at 126 oil. No further ordinary floor is closed. `(1,12)`, `(1,13)`, and `(1,14)` stay ordinary walls. The retrochoir's swing-free survey costs 120 oil. With the east pier `(11,11)` through `(22,11)` and the north landing `(4,1)` through `(23,1)` closed, and with `(19,3)`, `(20,3)`, and `(21,3)` left open, leaving `(22,3)` walled surveys at 136 oil. Leaving `(22,3)` open brings that survey to 126. Closing the ordinary floors `(2,12)` and `(11,12)` through `(18,12)` brings it to 120. The ring stays open. The lady chapel's swing-free survey costs 120 oil. With the east pier `(11,11)` through `(23,11)` and the north landing `(4,1)` through `(24,1)` closed, and with `(19,3)` through `(22,3)` left open, leaving `(23,3)` walled and the south gallery open surveys at 142 oil. Leaving `(23,3)` open brings that survey to 132. Closing `(2,12)` and `(11,12)` through `(18,12)` brings it to 126. Opening `(19,11)` brings it to 116, and closing `(4,12)` brings it to 120. `(2,1)` and `(3,1)` stay open. The ring stays open. The feretory's swing-free survey costs 120 oil. After the sheet grows one column east, with the lady chapel's south-gallery closures carried forward and `(3,1)` still open, the survey is 126 oil. Closing the next unused south-gallery cell `(6,12)` surveys at 128, so `(6,12)` stays open. Opening `(4,12)` brings the survey to 122. Closing `(3,1)` brings it to 120. `(2,1)` stays open. The ring stays open. `(24,3)` stays open. The chantry's swing-free survey costs 120 oil. The sheet grows one column east and leaves the feretory, the ring, the warden, the lift, the start, and the 19-step path where they are. With `(6,12)` open, `(4,12)` open, `(3,1)` closed, and `(2,1)` still open, that survey is 122 oil. Closing `(6,12)` surveys at 126, so `(6,12)` stays open. No new cell brings the survey to 120 without closing a ring tile or the warden's east swing. `(2,1)` is closed so the survey costs 120. The new crack is `(26,16)`. The ring stays open. The sacristy's swing-free survey costs 120 oil. The sheet grows one column east and leaves the chantry, the ring, the warden, the lift, the start, and the 19-step path where they are. With the chantry's closures carried forward and only `(27,16)` added, that survey is 122 oil. No cell on the new column brings it to 120. Closing `(6,12)` surveys at 126, and closing `(4,12)` surveys at 126, so both stay open. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing a ring tile or the warden's east swing would bring the survey to 120 and would break the sheet. Closing `(3,12)` returns the survey to 120 with 25 cracks. Opening `(26,15)` as a crack keeps 26 cracks and the survey at 120, so `(3,12)` is closed and `(26,15)` is the seam. The new crack is `(27,16)`. The ring stays open. The pyx's swing-free survey costs 120 oil. The sheet grows one column east and leaves the sacristy, the ring, the warden, the lift, the start, and the 19-step path where they are. With the sacristy's closures carried forward and only `(28,16)` added, that survey is 122 oil. No new cell brings it to 120. Closing `(6,12)` surveys at 126, so `(6,12)` stays open. Closing `(4,12)` would survey at 120, and so would closing a ring tile or the warden's east swing. Those stay open, because another way reaches 120. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing `(25,2)` returns the survey to 120 with 26 cracks. Opening `(27,15)` as a crack keeps 27 cracks and the survey at 120, so `(25,2)` is closed and `(27,15)` is the seam. The new crack is `(28,16)`. The ring stays open. The aumbry's swing-free survey costs 120 oil. The sheet grows one column east and leaves the pyx, the ring, the warden, the lift, the start, and the 19-step path where they are. With the pyx's closures carried forward and only `(29,16)` added, that survey is 122 oil. No new cell brings it to 120. Closing `(6,12)` surveys at 126, so `(6,12)` stays open. Reopening `(2,1)` raises the survey, so `(2,1)` stays closed. Closing a ring tile or the warden's east swing would survey at 120 and would break the sheet. Every other legal cell fails, so `(4,12)` is closed and the survey is 120. The new crack is `(29,16)`. The ring stays open. The piscina's swing-free survey costs 120 oil. The sheet grows one column east and leaves the aumbry, the ring, the warden, the lift, the start, and the 19-step path where they are. With the aumbry's closures carried forward and only `(30,16)` added, that survey is 122 oil. No new cell brings it to 120. Closing `(6,12)` surveys at 126, so `(6,12)` stays open. Reopening `(2,1)` or `(4,12)` raises the survey, so both stay closed. Closing a ring tile or the warden's east swing would survey at 120 and would break the sheet. Every other previously open cell surveys at 132 or more. The west swing surveys at 121. Closing `(5,12)` returns the survey to 120 with 28 cracks. Opening `(28,15)` as a crack keeps 29 cracks and the survey at 120, so `(5,12)` is closed and `(28,15)` is the seam. The new crack is `(30,16)`. The ring stays open. The reredos's swing-free survey costs 120 oil. The sheet grows one column east and leaves the credence, the ring coordinates, the warden, the lift, the start, and the 19-step path where they are. With the credence's closures carried forward and only `(33,16)` added, that survey is 122 oil, with 69 corridors and 32 cracks. No new cell brings it to 120. Reopening `(2,1)`, `(6,12)`, or `(10,12)` surveys at 124. Reopening `(5,12)` surveys at 130. Reopening `(4,12)` surveys at 132. The west swing surveys at 121. Closing `(22,3)` surveys at 132. The only cells that return the survey to 120 are the ring tiles `(21,4)`, `(7,10)`, and `(9,10)`. `(21,4)` and `(7,10)` stay open. `(9,10)` is closed. The ring steps around that cell through `(8,11)`, `(9,11)`, and the lift, so it still pays. The new crack is `(33,16)`. The predella's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(29,15)` is the new crack, immediately east of `(28,15)`. Adding only that crack surveys at 120 oil, with 68 corridors and 33 cracks, because the existing tour already visits it. `(24,13)` and `(26,14)` do the same and stay walls. A crack on the new column, such as `(34,16)`, surveys at 122. Closing `(8,10)` leaves that 122 survey at 122. `(21,4)` would return it to 120, and `(21,4)` stays open. `(7,10)` stays open. `(10,10)` and `(20,10)` also return particular cracks to 120, and each of those closures breaks the surrounding cycle. `(8,10)` is closed. The ring steps around it through `(7,11)`, and it still steps around `(9,10)`. The survey stays 120. There are 67 corridors and 33 cracks. The full sheet is `67 × 3 + 33 × 8 + 15 = 480` coin. The dossal's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(30,15)` is the new crack, immediately east of `(29,15)`. It is on the existing tour, the way `(29,15)` was: adding only that crack surveys at 120 oil, with 67 corridors and 34 cracks. `(24,13)` and `(26,14)` do the same and stay walls. No off-tour crack returns to 120 through a ring closure the ring can step around while `(21,4)` and `(7,10)` stay open. `(7,10)` is the only ring tile with a corridor detour already open, through `(6,11)`. Closing it on a new-column crack such as `(34,16)` surveys at 120, and `(7,10)` stays open. `(21,4)` would also return that crack to 120, and it stays open. Closing `(10,10)` and opening `(11,11)` lets the ring step around `(10,10)`. That pair does not change the oil, so an off-tour crack such as `(34,16)` stays at 122. `(30,15)` keeps the survey at 120. The ring still steps around `(8,10)` and `(9,10)`. There are 67 corridors and 34 cracks. The full sheet is `67 × 3 + 34 × 8 + 15 = 488` coin. The retable's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(31,15)` is the new crack, the wall immediately east of `(30,15)`. The existing tour already visits it, so adding only that crack surveys at 120 oil, with 67 corridors and 35 cracks. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. `(10,10)` stays closed and `(11,11)` stays open, so the ring still steps around `(10,10)`, and it still steps around `(8,10)` and `(9,10)`. There are 67 corridors and 35 cracks. The full sheet is `67 × 3 + 35 × 8 + 15 = 496` coin. The tester's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(32,15)` is the new crack, the wall immediately east of `(31,15)`. The existing tour already visits it, so adding only that crack surveys at 120 oil, with 67 corridors and 36 cracks. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. There is no new closure. `(10,10)` stays closed and `(11,11)` stays open, so the ring still steps around `(10,10)`, and it still steps around `(8,10)` and `(9,10)`. There are 67 corridors and 36 cracks. The full sheet is `67 × 3 + 36 × 8 + 15 = 504` coin. The riddel's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(33,15)` is the new crack, the wall immediately east of `(32,15)`. The existing tour already visits it, so adding only that crack surveys at 120 oil, with 67 corridors and 37 cracks. `(24,13)` and `(26,14)` do the same and stay walls. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. Closing either of those would return that survey to 120, and both stay open. There is no new closure. `(10,10)` stays closed and `(11,11)` stays open, so the ring still steps around `(10,10)`, and it still steps around `(8,10)` and `(9,10)`. There are 67 corridors and 37 cracks. The full sheet is `67 × 3 + 37 × 8 + 15 = 512` coin. The frontal's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(34,15)` is the wall immediately east of `(33,15)`. It is not on the existing tour: adding only that crack surveys at 122 oil. There is no on-tour wall east of `(33,15)`. `(24,13)`, `(26,14)`, and `(8,10)` survey at 120 and stay walls. Closing `(7,10)` returns the survey to 120. `(6,11)` is already open, so the ring steps around `(7,10)` through `(6,11)`. `(21,4)` stays open. Closing it would also return the survey to 120, and it has no corridor detour. An off-tour crack such as `(34,16)` surveys at 122 while `(21,4)` and `(7,10)` stay open. `(10,10)` stays closed and `(11,11)` stays open, so the ring still steps around `(10,10)`, and it still steps around `(8,10)` and `(9,10)`. There are 66 corridors and 38 cracks. The full sheet is `66 × 3 + 38 × 8 + 15 = 517` coin. The pall's swing-free survey costs 120 oil. The sheet grows one column east and that column stays wall. `(35,15)` is the wall immediately east of `(34,15)`. It is not on the tour: adding only that crack surveys at 122 oil. Closing `(21,4)` returns the survey to 120 oil and the same 19 steps. It is the only such cell, so `(21,4)` cannot stay open. `(20,4)` is the pall and `(22,4)` is a wall, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 65 corridors and 39 cracks. The full sheet is `65 × 3 + 39 × 8 + 15 = 522` coin. The herse's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `#` is already the wall mark, so the glyph is `$`. `(36,15)` is the wall immediately east of `(35,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,4)` stays closed. Closing `(21,5)` returns the survey to 120 oil and the same 19 steps. It is the only such cell. `(21,4)` and `(22,5)` are walls and `(20,5)` is the pall, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 64 corridors and 40 cracks. The full sheet is `64 × 3 + 40 × 8 + 15 = 527` coin. The catafalque's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `%` is unused and inks as one wall. `(37,15)` is the wall immediately east of `(36,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,5)` and `(21,4)` stay closed. Closing `(21,6)` returns the survey to 120 oil and the same 19 steps. It is the only such cell. `(21,5)` and `(22,6)` are walls and `(20,6)` is the herse, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 63 corridors and 41 cracks. The full sheet is `63 × 3 + 41 × 8 + 15 = 532` coin. The bier's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `&` is unused and inks as one wall. `(38,15)` is the wall immediately east of `(37,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,7)` returns the survey to 120 oil and the same 19 steps. It is the only such cell. `(21,6)` and `(22,7)` are walls and `(20,7)` is the catafalque, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 62 corridors and 42 cracks. The full sheet is `62 × 3 + 42 × 8 + 15 = 537` coin. The cerecloth's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `'` is unused and inks as one wall. `(39,15)` is the wall immediately east of `(38,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,7)`, `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,8)` returns the survey to 120 oil and the same 19 steps. It is the only such cell. `(21,7)` and `(22,8)` are walls and `(20,8)` is the bier, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 61 corridors and 43 cracks. The full sheet is `61 × 3 + 43 × 8 + 15 = 542` coin. The hearse's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `(` is unused and inks as one wall. `(40,15)` is the wall immediately east of `(39,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,8)`, `(21,7)`, `(21,6)`, `(21,5)`, and `(21,4)` stay closed. Closing `(21,9)` returns the survey to 120 oil and the same 19 steps. It is the only such cell. `(21,8)` and `(22,9)` are walls and `(20,9)` is the cerecloth, so there is no already-open corridor detour. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 60 corridors and 44 cracks. The full sheet is `60 × 3 + 44 × 8 + 15 = 547` coin. The shroud's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `)` is unused and inks as one wall. `(41,15)` is the wall immediately east of `(40,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,9)` through `(21,4)` stay closed. Closing `(21,10)` returns the survey to 120 oil and the same 19 steps. No new cell is opened. `(22,10)`, `(21,11)`, and `(21,9)` are walls, and the walk continues through `(20,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 59 corridors and 45 cracks. The full sheet is `59 × 3 + 45 × 8 + 15 = 552` coin. The pyre's swing-free survey costs 120 oil. The sheet grows one cell east and that new column stays wall. `*` is the cistern pit and `+` is the cloister garth, so the glyph is `,`. `,` is unused and inks as one wall. `(42,15)` is the wall immediately east of `(41,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,10)` through `(21,4)` stay closed. `(21,11)` and `(22,10)` stay walls. Closing `(20,10)` returns the survey to 120 oil and the same 19 steps. No new cell is opened. `(21,10)`, `(20,11)`, and `(20,9)` are walls, and the walk continues through `(19,10)`. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 46 cracks. The full sheet is `58 × 3 + 46 × 8 + 15 = 557` coin. The cenotaph's swing-free survey costs 122 oil. The sheet grows one cell east and that new column stays wall. `.` is the corridor mark, so the glyph is `;`. `;` is unused and inks as one wall. `,` stays the pyre. `(43,15)` is the wall immediately east of `(42,15)`. It is not on the tour: adding only that crack surveys at 122 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)` stays closed. `(21,11)` and `(22,10)` stay walls. `(20,11)` and `(20,9)` are already walls. Closing `(19,10)` alone surveys at 176 oil, because `(19,11)` is open and `(19,12)` is a crack. Opening `(18,11)` restores the same 19 steps and returns the survey to 122 oil, not 120, because the new crack is still a leaf. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 47 cracks. The full sheet is `58 × 3 + 47 × 8 + 15 = 565` coin. The winding's swing-free survey costs 124 oil. The sheet grows one cell east and that new column stays wall. `:` is unused and inks as one wall. `;` stays the cenotaph. `(44,15)` is the wall immediately east of `(43,15)`. It is not on the tour: adding only that crack surveys at 124 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)` and `(19,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(18,11)` stays open. Closing `(18,10)` alone surveys at 178 oil, because `(18,11)` and `(17,10)` are open. Opening `(17,11)` restores the same 19 steps. The new crack stays a leaf, and no one-, two-, or three-cell opening returns the survey to 122 while the path stays 19 steps, so the survey stays 124 oil. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 48 cracks. The full sheet is `58 × 3 + 48 × 8 + 15 = 573` coin. The charnel's swing-free survey costs 126 oil. The sheet grows one cell east and that new column stays wall. `'` is the cerecloth and `"` is the pall, so the glyph is `-`. `-` is unused and inks as one wall. `:` stays the winding. `(45,15)` is the wall immediately east of `(44,15)`. It is not on the tour: adding only that crack surveys at 126 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)`, `(19,10)`, and `(18,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(17,11)` and `(18,11)` stay open. Closing `(17,10)` alone surveys at 180 oil, because `(17,11)` and `(16,10)` are open. Opening `(16,11)` restores the same 19 steps. The new crack stays a leaf, and no one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey stays 126 oil. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 49 cracks. The full sheet is `58 × 3 + 49 × 8 + 15 = 581` coin. The sepulchre's swing-free survey costs 128 oil. The sheet grows one cell east and that new column stays wall. `.` is the corridor mark and inks as floor, so the glyph is `_`. `_` is unused and inks as one wall. `-` stays the charnel. `(46,15)` is the wall immediately east of `(45,15)`. It is not on the tour: adding only that crack surveys at 128 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)`, `(19,10)`, `(18,10)`, and `(17,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(16,11)`, `(17,11)`, and `(18,11)` stay open. Closing `(16,10)` alone surveys at 182 oil, because `(16,11)` and `(15,10)` are open. Opening `(15,11)` restores the same 19 steps. The new crack stays a leaf, and no one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey stays 128 oil. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 50 cracks. The full sheet is `58 × 3 + 50 × 8 + 15 = 589` coin. The vault's swing-free survey costs 130 oil. The sheet grows one cell east and that new column stays wall. `=` is the crypt and `~` is the riddel, so the glyph is `^`. `^` is unused and inks as one wall. `_` stays the sepulchre. `(47,15)` is the wall immediately east of `(46,15)`. It is not on the tour: adding only that crack surveys at 130 oil. `(21,10)` through `(21,4)` stay closed. `(20,10)`, `(19,10)`, `(18,10)`, `(17,10)`, and `(16,10)` stay closed. `(21,11)` and `(22,10)` stay walls. `(15,11)`, `(16,11)`, `(17,11)`, and `(18,11)` stay open. Closing `(15,10)` alone surveys at 184 oil, because `(15,11)` and `(14,10)` are open. Opening `(14,11)` restores the same 19 steps. The new crack stays a leaf, and no one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps, so the survey stays 130 oil. `(6,11)` stays open. `(10,10)` stays closed and `(11,11)` stays open. There are 58 corridors and 51 cracks. The full sheet is `58 × 3 + 51 × 8 + 15 = 597` coin. The cairn closes `(14,10)` and opens `(13,11)`. Adding only `(48,15)` surveys at 132 oil. Closing `(14,10)` without that opening surveys at 186 oil. The one-cell detour restores 19 steps at 132 oil, and no one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 58 corridors and 52 cracks. The full sheet is `58 × 3 + 52 × 8 + 15 = 605` coin. The columbarium closes `(13,10)` and opens `(12,11)`. Adding only `(49,15)` surveys at 134 oil. Closing `(13,10)` without that opening surveys at 188 oil. The one-cell detour restores 19 steps at 134 oil, and no one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 58 corridors and 53 cracks. The full sheet is `58 × 3 + 53 × 8 + 15 = 613` coin. The loculus closes `(12,10)` and opens no new cell, because `(11,11)` is already open. Adding only `(50,15)` surveys at 136 oil. Closing `(12,10)` stays at 136 oil and the same 19 steps. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 57 corridors and 54 cracks. The full sheet is `57 × 3 + 54 × 8 + 15 = 618` coin. The arcosolium closes `(11,10)` and opens no new cell. Adding only `(51,15)` surveys at 138 oil. Closing `(11,10)` brings the survey to 136 oil and the same 19 steps. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 56 corridors and 55 cracks. The full sheet is `56 × 3 + 55 × 8 + 15 = 623` coin. The cubiculum closes `(8,12)` and opens no new cell. Adding only `(52,15)` surveys at 138 oil. Closing `(8,12)` brings the survey to 137 oil and the same 19 steps. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 56 cracks. The full sheet is `55 × 3 + 56 × 8 + 15 = 628` coin. The hypogeum closes `(7,12)` and opens no new cell. Adding only `(53,15)` surveys at 139 oil. Closing `(7,12)` brings the survey to 137 oil and the same 19 steps. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 56 cracks. The full sheet is `55 × 3 + 56 × 8 + 15 = 628` coin. The paid ring includes `(23,3)`, which was already open. The catacomb closes no cell and opens no new cell. Adding `(54,15)` surveys at 139 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 57 cracks. The full sheet is `55 × 3 + 57 × 8 + 15 = 636` coin. The paid ring includes `(24,3)`, which was already open. The mausoleum closes no cell and opens no new cell. Adding `(55,15)` surveys at 141 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 58 cracks. The full sheet is `55 × 3 + 58 × 8 + 15 = 644` coin. `(25,3)` is a crack, so the paid ring includes `(5,11)`, which was already open. The tumulus closes no cell and opens no new cell. Adding `(56,15)` surveys at 143 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 59 cracks. The full sheet is `55 × 3 + 59 × 8 + 15 = 652` coin. The paid ring includes `(4,11)`, which was already open, because `(25,3)` is a crack. The barrow closes no cell and opens no new cell. Adding `(57,15)` surveys at 145 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 60 cracks. The full sheet is `55 × 3 + 60 × 8 + 15 = 660` coin. The paid ring includes `(3,11)`, which was already open, because `(25,3)` is a crack. The dolmen closes no cell and opens no new cell. Adding `(58,15)` surveys at 147 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 61 cracks. The full sheet is `55 × 3 + 61 × 8 + 15 = 668` coin. The paid ring includes `(2,11)`, which was already open, because `(25,3)` is a crack. The cromlech closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(59,15)` surveys at 149 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 62 cracks. The full sheet is `55 × 3 + 62 × 8 + 15 = 676` coin. The paid ring includes `(12,11)`, which was already open, because `(1,11)` is a crack. The menhir closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(60,15)` surveys at 151 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 63 cracks. The full sheet is `55 × 3 + 63 × 8 + 15 = 684` coin. The paid ring includes `(13,11)`, which was already open, because `(1,11)` is a crack. The trilithon closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(61,15)` surveys at 153 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 64 cracks. The full sheet is `55 × 3 + 64 × 8 + 15 = 692` coin. The paid ring includes `(14,11)`, which was already open, because `(1,11)` is a crack. The monolith closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(62,15)` surveys at 155 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 65 cracks. The full sheet is `55 × 3 + 65 × 8 + 15 = 700` coin. The paid ring includes `(15,11)`, which was already open, because `(1,11)` is a crack. The orthostat closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(63,15)` surveys at 157 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 66 cracks. The full sheet is `55 × 3 + 66 × 8 + 15 = 708` coin. The paid ring includes `(16,11)`, which was already open, because `(1,11)` is a crack. The cist closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(64,15)` surveys at 159 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 67 cracks. The full sheet is `55 × 3 + 67 × 8 + 15 = 716` coin. The paid ring includes `(17,11)`, which was already open, because `(1,11)` is a crack. The kistvaen closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(65,15)` surveys at 161 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 68 cracks. The full sheet is `55 × 3 + 68 × 8 + 15 = 724` coin. The paid ring includes `(18,11)`, which was already open, because `(1,11)` is a crack. The peristalith closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(66,15)` surveys at 163 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 69 cracks. The full sheet is `55 × 3 + 69 × 8 + 15 = 732` coin. The paid ring includes `(19,11)`, which was already open, because `(1,11)` is a crack. `(20,11)` stays wall and stays off the ring. The gallerygrave closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(67,15)` surveys at 165 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 70 cracks. The full sheet is `55 × 3 + 70 × 8 + 15 = 740` coin. No open corridor touches the peristalith ring that is not already on it. `(19,11)` stays the row-11 end. `(20,11)` stays wall and stays off the ring. `(24,3)` stays open and stays off the paid ring, so the top run ends at `(23,3)`. The passagegrave closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(68,15)` surveys at 167 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 71 cracks. The full sheet is `55 × 3 + 71 × 8 + 15 = 748` coin. No open corridor touches the gallerygrave ring that is not already on it. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(24,3)` stays open and stays off the ring. `(23,3)` stays open and stays off the paid ring, so the top run ends at `(22,3)`. The longbarrow closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(69,15)` surveys at 169 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 72 cracks. The full sheet is `55 × 3 + 72 × 8 + 15 = 756` coin. No open corridor touches the passagegrave ring that is not already on it. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. `(22,3)`, `(23,3)`, and `(24,3)` stay open and stay off the paid ring, so the top run ends at `(21,3)`. The courtcairn closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(70,15)` surveys at 171 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 73 cracks. The full sheet is `55 × 3 + 73 × 8 + 15 = 764` coin. `(22,3)` stays open beside the longbarrow end and stays off the paid ring, with `(23,3)` and `(24,3)`. `(21,3)` stays open and stays off the paid ring, so the top run ends at `(20,3)`. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The wedgegrave closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(71,15)` surveys at 173 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 74 cracks. The full sheet is `55 × 3 + 74 × 8 + 15 = 772` coin. `(21,3)` stays open beside the courtcairn end and stays off the paid ring, with `(22,3)`, `(23,3)`, and `(24,3)`. `(20,3)` stays open and stays off the paid ring, so the top run ends at `(19,3)`. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The portaltomb closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(72,15)` surveys at 175 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 75 cracks. The full sheet is `55 × 3 + 75 × 8 + 15 = 780` coin. `(20,3)` stays open beside the wedgegrave end and stays off the paid ring, with `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(19,3)` stays open and stays off the paid ring, so the top run ends at `(18,3)`. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The hunebed closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(73,15)` surveys at 177 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 76 cracks. The full sheet is `55 × 3 + 76 × 8 + 15 = 788` coin. `(19,3)` stays open beside the portaltomb end and stays off the paid ring, with `(20,3)`, `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(18,3)` stays open and stays off the paid ring, so the top run ends at `(17,3)`. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The chamberedcairn closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(74,15)` surveys at 179 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 77 cracks. The full sheet is `55 × 3 + 77 × 8 + 15 = 796` coin. `(18,3)` stays open beside the hunebed end and stays off the paid ring, with `(19,3)`, `(20,3)`, `(21,3)`, `(22,3)`, `(23,3)`, and `(24,3)`. `(17,3)` stays open and stays off the paid ring, so the top run ends at `(16,3)`. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The stalledcairn closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(75,15)` surveys at 181 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 78 cracks. The full sheet is `55 × 3 + 78 × 8 + 15 = 804` coin. `(17,3)` is taken back onto the paid ring, so the top run ends at `(17,3)`. `(18,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the hunebed ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The heelcairn closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(76,15)` surveys at 183 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 79 cracks. The full sheet is `55 × 3 + 79 × 8 + 15 = 812` coin. `(18,3)` is taken back onto the paid ring, so the top run ends at `(18,3)`. `(19,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the portaltomb ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The ringcairn closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(77,15)` surveys at 185 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 80 cracks. The full sheet is `55 × 3 + 80 × 8 + 15 = 820` coin. `(19,3)` is taken back onto the paid ring, so the top run ends at `(19,3)`. `(20,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the wedgegrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The boulderburial closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(78,15)` surveys at 187 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 81 cracks. The full sheet is `55 × 3 + 81 × 8 + 15 = 828` coin. `(20,3)` is taken back onto the paid ring, so the top run ends at `(20,3)`. `(21,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the courtcairn ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The entrancegrave closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(79,15)` surveys at 189 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 82 cracks. The full sheet is `55 × 3 + 82 × 8 + 15 = 836` coin. `(21,3)` is taken back onto the paid ring, so the top run ends at `(21,3)`. `(22,3)` through `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the longbarrow ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The courtgrave closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(80,15)` surveys at 191 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 83 cracks. The full sheet is `55 × 3 + 83 × 8 + 15 = 844` coin. `(22,3)` is taken back onto the paid ring. North and south of `(22,3)` are walls, so the top run ends at `(22,3)`. `(23,3)` and `(24,3)` stay open and stay off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the passagegrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The quoit closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(81,15)` surveys at 193 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 84 cracks. The full sheet is `55 × 3 + 84 × 8 + 15 = 852` coin. `(23,3)` is taken back onto the paid ring. North and south of `(23,3)` are walls, so the top run ends at `(23,3)`. `(24,3)` stays open and stays off the paid ring. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the gallerygrave ring again. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring. The clava closes no cell and opens no new cell. `(1,11)` stays a crack. Adding `(82,15)` surveys at 195 oil. No other open cell can be closed while the path stays 19 steps and the survey falls. No one-, two-, or three-cell opening is lower while the path stays 19 steps. There are 55 corridors and 85 cracks. The full sheet is `55 × 3 + 85 × 8 + 15 = 860` coin. `(24,3)` is taken back onto the paid ring. North and south of `(24,3)` are walls, so the top run ends at `(24,3)`. `(25,3)` stays a crack and stays off the paid ring. The paid ring's cells are the peristalith ring again, 44 cells. `(19,11)` stays on the ring. `(20,11)` stays a wall and stays off the ring.
