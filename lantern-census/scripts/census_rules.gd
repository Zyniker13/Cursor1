class_name CensusRules
extends RefCounted

## Shared rules for the hand-authored floors of Lantern Census.
##
## Oil is the turn budget. A successful step, strafe, or wait drinks MOVE_OIL.
## Turning and marking are free and do not advance the warden.
##
## The warden occupies one tile and telegraphs the tile its swing will hit.
## After any oil-spending action, if the player is standing on that tile the
## swing hits and burns HIT_OIL more. A hit does not end the descent by itself.
## Oil at 0 ends the descent (the lamp goes out) and the sheet pays nothing.
## Stepping onto the lift extracts you even if that step spends the last oil.
##
## Payout, only after a lift extract, is the same on every floor:
##   corridor_pay = CORRIDOR_VALUE * true corridor tiles marked corridor
##   hazard_pay   = HAZARD_VALUE   * true hazard tiles marked hazard
##   loop_pay     = LOOP_VALUE if every tile of that floor's ring is marked corridor, else 0
##   total        = corridor_pay + hazard_pay + loop_pay
## A mark that does not match the floor adds nothing. A false hazard mark
## does not increase hazard pay or the total.
##
## The cellar's ring is the east square. The cistern's ring is the walk
## around the pit. The cloister's ring is the walk around the garth.
## The crypt's ring is the walk around the tomb. The ossuary's ring is
## the walk around the bone stack. The reliquary's ring is the walk
## around the case. The undercroft's ring is the walk around the trough.
## The well house's ring is the walk around the shaft.
## The scriptorium's ring is the walk around the desk.
## The binding's ring is the walk around the press.
## The chart room's ring is the walk around the table.
## The bell loft's ring is the walk around the bell.
## The clock room's ring is the walk around the clock.
## The font's ring is the walk around the font.
## The apse's ring is the walk around the apse.
## The choir's ring is the walk around the choir.
## The rood's ring is the walk around the rood.
## The crossing's ring is the walk around the crossing.
## The transept's ring is the walk around the transept.
## The ambulatory's ring is the walk around the ambulatory.
## The chevet's ring is the walk around the chevet.
## The retrochoir's ring is the walk around the retrochoir.
## The lady chapel's ring is the walk around the lady chapel.
## The feretory's ring is the walk around the feretory.
## The chantry's ring is the same walk, left where the feretory put it.
## The sacristy's ring is that same walk, left where the chantry left it.
## The pyx's ring is that same walk, left where the sacristy left it.
## The aumbry's ring is that same walk, left where the pyx left it.
## The piscina's ring is that same walk, left where the aumbry left it.
## The sedilia's ring is that same walk, left where the piscina left it.
## The credence's ring is that same walk, left where the sedilia left it.
## The reredos leaves that walk except at (9,10), which is closed. The ring
## steps through (8,11), (9,11), and the lift so every ring tile is a corridor.
## The predella also steps around (8,10), through (7,11).
## The dossal also steps around (10,10), through (11,11) and the lift.
## The retable keeps that walk. (10,10), (8,10), and (9,10) stay closed.
## The tester keeps that walk. There is no new closure.
## The riddel keeps that walk. There is no new closure.
## The frontal keeps that walk except at (7,10), which is closed.
## The ring steps through (6,11), which was already open.
## The pall keeps that walk except at (21,4), which is closed.
## (21,4) has no already-open detour, so the recorded walk is open between (21,3) and (21,5).
## The herse keeps that walk except at (21,5), which is closed.
## (21,5) has no already-open detour, so the recorded walk is open between (21,3) and (21,6).
## The catafalque keeps that walk except at (21,6), which is closed.
## (21,6) has no already-open detour, so the recorded walk is open between (21,3) and (21,7).
## The bier keeps that walk except at (21,7), which is closed.
## (21,7) has no already-open detour, so the recorded walk is open between (21,3) and (21,8).
## The cerecloth keeps that walk except at (21,8), which is closed.
## (21,8) has no already-open detour, so the recorded walk is open between (21,3) and (21,9).
## The hearse keeps that walk except at (21,9), which is closed.
## (21,9) has no already-open detour, so the recorded walk is open between (21,3) and (21,10).
## The shroud keeps that walk except at (21,10), which is closed.
## Closing (21,10) keeps the 19-step survey at 120 oil, so no new cell is opened.
## (22,10), (21,11), and (21,9) are walls, and the walk continues through (20,10).
## The recorded walk is open between (21,3) and (20,10).
## The pyre keeps that walk except at (20,10), which is closed.
## Closing (20,10) keeps the 19-step survey at 120 oil, so no new cell is opened.
## (21,10), (20,11), and (20,9) are walls, and the walk continues through (19,10).
## The recorded walk is open between (21,3) and (19,10).
## The cenotaph keeps that walk except at (19,10), which is closed.
## Closing (19,10) alone surveys at 176 oil: (19,11) is open floor and
## (19,12) is a crack, so (19,10) is a pass-through. Opening (18,11)
## restores the same 19 steps. The new crack at (43,15) stays a leaf,
## so the survey is 122 oil. (20,11) and (20,9) stay walls.
## The recorded walk drops (19,10) and is open between (21,3) and (18,10).
## The winding keeps that walk except at (18,10), which is closed.
## Closing (18,10) alone surveys at 178 oil: (18,11) and (17,10) are open,
## so (18,10) is a pass-through. Opening (17,11) restores the same 19 steps.
## The new crack at (44,15) stays a leaf, so the survey is 124 oil.
## No one-, two-, or three-cell opening returns that survey to 122
## while the path stays 19 steps. (18,11) stays open.
## (19,10), (20,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (18,10) and is open between (21,3) and (17,10).
## The charnel keeps that walk except at (17,10), which is closed.
## Closing (17,10) alone surveys at 180 oil: (17,11) and (16,10) are open,
## so (17,10) is a pass-through. Opening (16,11) restores the same 19 steps.
## The new crack at (45,15) stays a leaf, so the survey is 126 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (17,11) and (18,11) stay open.
## (18,10), (19,10), (20,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (17,10) and is open between (21,3) and (16,10).
## The sepulchre keeps that walk except at (16,10), which is closed.
## Closing (16,10) alone surveys at 182 oil: (16,11) and (15,10) are open,
## so (16,10) is a pass-through. Opening (15,11) restores the same 19 steps.
## The new crack at (46,15) stays a leaf, so the survey is 128 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (16,11), (17,11), and (18,11) stay open.
## (17,10), (18,10), (19,10), (20,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (16,10) and is open between (21,3) and (15,10).
## The vault keeps that walk except at (15,10), which is closed.
## Closing (15,10) alone surveys at 184 oil: (15,11) and (14,10) are open,
## so (15,10) is a pass-through. Opening (14,11) restores the same 19 steps.
## The new crack at (47,15) stays a leaf, so the survey is 130 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (15,11), (16,11), (17,11), and (18,11) stay open.
## (16,10), (17,10), (18,10), (19,10), (20,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (15,10) and is open between (21,3) and (14,10).
## The cairn keeps that walk except at (14,10), which is closed.
## Closing (14,10) alone surveys at 186 oil: (14,11) and (13,10) are open,
## so (14,10) is a pass-through. Opening (13,11) restores the same 19 steps.
## The new crack at (48,15) stays a leaf, so the survey is 132 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (14,11), (15,11), (16,11), (17,11), and (18,11) stay open.
## (15,10), (16,10), (17,10), (18,10), (19,10), (20,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (14,10) and is open between (21,3) and (13,10).
## The columbarium keeps that walk except at (13,10), which is closed.
## Closing (13,10) alone surveys at 188 oil: (13,11) and (12,10) are open,
## so (13,10) is a pass-through. Opening (12,11) restores the same 19 steps.
## The new crack at (49,15) stays a leaf, so the survey is 134 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (13,11), (14,11), (15,11), (16,11), (17,11), and (18,11) stay open.
## (14,10) through (21,10) and (21,4) through (21,10) stay closed.
## The recorded walk drops (13,10) and is open between (21,3) and (12,10).
## The loculus keeps that walk except at (12,10), which is closed.
## (11,11) is already open, so the tour steps (12,11), (11,11), (11,10)
## and closing (12,10) does not raise the survey. No new cell is opened.
## The new crack at (50,15) stays a leaf, so the survey is 136 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (13,10) through (21,10) and (21,4) through (21,10) stay closed.
## The recorded walk drops (12,10) and is open between (21,3) and (11,10).
## The arcosolium keeps that walk except at (11,10), which is closed.
## (11,10) is a dead end off (11,11). Closing it keeps the 19-step path
## and lowers the survey from the crack-only 138 to 136. No new cell is opened.
## The new crack at (51,15) stays a leaf. Adding only that crack surveys at 138 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (11,10) through (21,10) and (21,4) through (21,10) stay closed.
## The recorded walk drops (11,10) and is open between (21,3) and (11,11).
## The cubiculum keeps that walk. (11,10) and (10,10) are already closed.
## No open cell west of (11,11) is a one-neighbor dead end except the start.
## (8,12) is the open pocket west of (11,11). Closing it keeps the 19-step path
## and lowers the survey from the crack-only 138 to 137. No new cell is opened.
## The new crack at (52,15) stays a leaf. Adding only that crack surveys at 138 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (11,10) through (21,10) and (21,4) through (21,10) stay closed. (8,12) is closed.
## The recorded walk drops (11,10). The paid ring keeps that walk and also
## includes (22,3), already open east of (21,3), so it is not the arcosolium ring.
## The ring is open between (22,3) and (11,11).
## The hypogeum keeps that walk. (8,12), (11,10), and (10,10) are already closed.
## No open corridor west of (11,11) is a one-neighbor dead end except the start.
## (7,12) is the one-neighbor crack pocket west of (8,12). Closing it keeps the 19-step path
## and lowers the survey from the crack-only 139 to 137. No new cell is opened.
## The new crack at (53,15) stays a leaf. Adding only that crack surveys at 139 oil.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (8,12), (11,10) through (21,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (11,10). The paid ring keeps that walk and also
## includes (23,3), already open east of (22,3).
## The ring is open between (23,3) and (11,11). (7,12) is a wall.
## The catacomb keeps that walk. (7,12), (8,12), (11,10), and (10,10) are already closed.
## The only one-neighbor dead ends are the start and the new crack at (54,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 139 oil. Closing (7,11) surveys at 137
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (7,12), (8,12), (11,10) through (21,10), and (21,4) through (21,10) stay closed.
## The recorded walk drops (11,10). The paid ring keeps that walk and also
## includes (24,3), already open east of (23,3).
## The ring is open between (24,3) and (11,11). (55,15) stays wall.
## The survey stays 139 oil because no legal close lowers it.
## The mausoleum keeps that walk. (7,12) is already a wall.
## The only one-neighbor dead ends are the start and the new crack at (55,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 141 oil. Closing (7,11) surveys at 139
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (22,3), (23,3), and (24,3) stay open. (25,3) is a crack, so the paid ring
## cannot step east. It includes (5,11), already open west of (6,11).
## (6,11) is the branch. (56,15) stays wall.
## The survey stays 141 oil because no legal close lowers it.
## The tumulus keeps that walk. (56,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (56,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 143 oil. Closing (7,11) surveys at 141
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (22,3), (23,3), and (24,3) stay open. (25,3) is a crack, so the paid ring
## cannot step east. It includes (4,11), already open west of (5,11).
## (5,11) stays on the spur. (6,11) stays the branch. (57,15) stays wall.
## The survey stays 143 oil because no legal close lowers it.
## The barrow keeps that walk. (57,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (57,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 145 oil. Closing (7,11) surveys at 143
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (22,3), (23,3), and (24,3) stay open. (25,3) is a crack, so the paid ring
## cannot step east. It includes (3,11), already open west of (4,11).
## (4,11) stays on the spur. (6,11) stays the branch. (58,15) stays wall.
## The survey stays 145 oil because no legal close lowers it.
## The dolmen keeps that walk. (58,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (58,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 147 oil. Closing (7,11) surveys at 145
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (12,11) stays the one-cell detour and stays off the ring.
## (22,3), (23,3), and (24,3) stay open. (25,3) is a crack, so the paid ring
## cannot step east. It includes (2,11), already open west of (3,11).
## (3,11) stays on the spur. (6,11) stays the branch. (1,11) stays a crack.
## (59,15) stays wall.
## The survey stays 147 oil because no legal close lowers it.
## The cromlech keeps that walk. (59,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (59,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 149 oil. Closing (7,11) surveys at 147
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (12,11) was already open east of (11,11), so the paid ring includes it.
## (13,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (60,15) stays wall.
## The survey stays 149 oil because no legal close lowers it.
## The menhir keeps that walk. (60,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (60,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 151 oil. Closing (7,11) surveys at 149
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (13,11) was already open east of (12,11), so the paid ring includes it.
## (14,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (61,15) stays wall.
## The survey stays 151 oil because no legal close lowers it.
## The trilithon keeps that walk. (61,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (61,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 153 oil. Closing (7,11) surveys at 151
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (14,11) was already open east of (13,11), so the paid ring includes it.
## (15,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (62,15) stays wall.
## The survey stays 153 oil because no legal close lowers it.
## The monolith keeps that walk. (62,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (62,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 155 oil. Closing (7,11) surveys at 153
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (15,11) was already open east of (14,11), so the paid ring includes it.
## (16,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (63,15) stays wall.
## The survey stays 155 oil because no legal close lowers it.
## The orthostat keeps that walk. (63,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (63,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 157 oil. Closing (7,11) surveys at 155
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (16,11) was already open east of (15,11), so the paid ring includes it.
## (17,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (64,15) stays wall.
## The survey stays 157 oil because no legal close lowers it.
## The cist keeps that walk. (64,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (64,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 159 oil. Closing (7,11) surveys at 157
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (17,11) was already open east of (16,11), so the paid ring includes it.
## (18,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (65,15) stays wall.
## The survey stays 159 oil because no legal close lowers it.
## The kistvaen keeps that walk. (65,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (65,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 161 oil. Closing (7,11) surveys at 159
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (18,11) was already open east of (17,11), so the paid ring includes it.
## (19,11) stays open and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (66,15) stays wall.
## The survey stays 161 oil because no legal close lowers it.
## The peristalith keeps that walk. (66,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (66,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 163 oil. Closing (7,11) surveys at 161
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (19,11) was already open east of (18,11), so the paid ring includes it.
## (20,11) stays wall and stays off the ring. (25,3) is a crack, so the ring
## cannot step east of (24,3). (6,11) stays the branch. (67,15) stays wall.
## The survey stays 163 oil because no legal close lowers it.
## The gallerygrave keeps that walk. (67,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (67,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 165 oil. Closing (7,11) surveys at 163
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## No open corridor touches the peristalith ring that is not already on it.
## (19,11) stays the row-11 end. (20,11) stays wall and stays off the ring.
## (24,3) stays open and stays off the paid ring, so the top run ends at (23,3).
## (25,3) is a crack. (22,3) and (23,3) stay on the ring. (6,11) stays the branch.
## (68,15) stays wall.
## The survey stays 165 oil because no legal close lowers it.
## The passagegrave keeps that walk. (68,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (68,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 167 oil. Closing (7,11) surveys at 165
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## No open corridor touches the gallerygrave ring that is not already on it.
## (19,11) stays the row-11 end. (20,11) stays wall and stays off the ring.
## (23,3) stays open and stays off the paid ring, so the top run ends at (22,3).
## (24,3) stays open and stays off the ring. (25,3) is a crack.
## (22,3) stays on the ring. (6,11) stays the branch. (69,15) stays wall.
## The survey stays 167 oil because no legal close lowers it.
## The longbarrow keeps that walk. (69,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (69,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 169 oil. Closing (7,11) surveys at 167
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## No open corridor touches the passagegrave ring that is not already on it.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (22,3), (23,3), and (24,3) stay open and stay off the paid ring,
## so the top run ends at (21,3). (25,3) is a crack. (21,3) stays on the ring.
## (6,11) stays the branch. (70,15) stays wall.
## The survey stays 169 oil because no legal close lowers it.
## The courtcairn keeps that walk. (70,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (70,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 171 oil. Closing (7,11) surveys at 169
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (22,3) is open beside the longbarrow end and stays off the paid ring,
## with (23,3) and (24,3). (21,3) stays open and stays off the paid ring,
## so the top run ends at (20,3). (25,3) is a crack. (20,3) stays on the ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (71,15) stays wall.
## The survey stays 171 oil because no legal close lowers it.
## The wedgegrave keeps that walk. (71,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (71,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 173 oil. Closing (7,11) surveys at 171
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (21,3) is open beside the courtcairn end and stays off the paid ring,
## with (22,3), (23,3), and (24,3). (20,3) stays open and stays off the paid ring,
## so the top run ends at (19,3). (25,3) is a crack. (19,3) stays on the ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (72,15) stays wall.
## The survey stays 173 oil because no legal close lowers it.
## The portaltomb keeps that walk. (72,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (72,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 175 oil. Closing (7,11) surveys at 173
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (20,3) is open beside the wedgegrave end and stays off the paid ring,
## with (21,3), (22,3), (23,3), and (24,3). (19,3) stays open and stays off the paid ring,
## so the top run ends at (18,3). (25,3) is a crack. (18,3) stays on the ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (73,15) stays wall.
## The survey stays 175 oil because no legal close lowers it.
## The hunebed keeps that walk. (73,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (73,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 177 oil. Closing (7,11) surveys at 175
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (19,3) is open beside the portaltomb end and stays off the paid ring,
## with (20,3), (21,3), (22,3), (23,3), and (24,3). (18,3) stays open and stays off the paid ring,
## so the top run ends at (17,3). (25,3) is a crack. (17,3) stays on the ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (74,15) stays wall.
## The survey stays 177 oil because no legal close lowers it.
## The chamberedcairn keeps that walk. (74,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (74,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 179 oil. Closing (7,11) surveys at 177
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (18,3) is open beside the hunebed end and stays off the paid ring,
## with (19,3), (20,3), (21,3), (22,3), (23,3), and (24,3). (17,3) stays open and stays off the paid ring,
## so the top run ends at (16,3). (25,3) is a crack. (16,3) stays on the ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (75,15) stays wall.
## The survey stays 179 oil because no legal close lowers it.
## The stalledcairn keeps that walk. (75,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (75,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 181 oil. Closing (7,11) surveys at 179
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (17,3) is the open corridor east of the chamberedcairn end, so the paid ring takes it back.
## The top run ends at (17,3). (18,3) through (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the hunebed ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (76,15) stays wall.
## The survey stays 181 oil because no legal close lowers it.
## The heelcairn keeps that walk. (76,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (76,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 183 oil. Closing (7,11) surveys at 181
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (18,3) is the open corridor east of the stalledcairn end, so the paid ring takes it back.
## The top run ends at (18,3). (19,3) through (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the portaltomb ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (77,15) stays wall.
## The survey stays 183 oil because no legal close lowers it.
## The ringcairn keeps that walk. (77,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (77,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 185 oil. Closing (7,11) surveys at 183
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (19,3) is the open corridor east of the heelcairn end, so the paid ring takes it back.
## The top run ends at (19,3). (20,3) through (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the wedgegrave ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (78,15) stays wall.
## The survey stays 185 oil because no legal close lowers it.
## The boulderburial keeps that walk. (78,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (78,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 187 oil. Closing (7,11) surveys at 185
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (20,3) is the open corridor east of the ringcairn end, so the paid ring takes it back.
## The top run ends at (20,3). (21,3) through (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the courtcairn ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (79,15) stays wall.
## The survey stays 187 oil because no legal close lowers it.
## The entrancegrave keeps that walk. (79,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (79,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 189 oil. Closing (7,11) surveys at 187
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (21,3) is the open corridor east of the boulderburial end, so the paid ring takes it back.
## The top run ends at (21,3). (22,3) through (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the longbarrow ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (80,15) stays wall.
## The survey stays 189 oil because no legal close lowers it.
## The courtgrave keeps that walk. (80,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (80,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 191 oil. Closing (7,11) surveys at 189
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (22,3) is the open corridor east of the entrancegrave end. North and south are walls,
## so the paid ring takes it back. The top run ends at (22,3).
## (23,3) and (24,3) stay open and stay off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the passagegrave ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (81,15) stays wall.
## The survey stays 191 oil because no legal close lowers it.
## The quoit keeps that walk. (81,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (81,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 193 oil. Closing (7,11) surveys at 191
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (23,3) is the open corridor east of the courtgrave end. North and south are walls,
## so the paid ring takes it back. The top run ends at (23,3).
## (24,3) stays open and stays off the ring.
## (25,3) stays a crack and stays off the ring. The cell set is the gallerygrave ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (82,15) stays wall.
## The survey stays 193 oil because no legal close lowers it.
## The clava keeps that walk. (82,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (82,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 195 oil. Closing (7,11) surveys at 193
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (24,3) is the open corridor east of the quoit end. North and south are walls,
## so the paid ring takes it back. The top run ends at (24,3).
## (25,3) stays a crack and stays off the ring. The cell set is the peristalith ring again.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (83,15) stays wall.
## The survey stays 195 oil because no legal close lowers it.
## The souterrain keeps that walk. (83,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (83,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 197 oil. Closing (7,11) surveys at 195
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) is a crack east of the clava end. North is a wall and south is a crack,
## so the top run cannot end there. It stays a crack and stays off the ring.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring. (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (84,15) stays wall.
## The survey stays 197 oil because no legal close lowers it.
## The leacht keeps that walk. (84,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (84,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 199 oil. Closing (7,11) surveys at 197
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring and the souterrain ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (85,15) stays wall.
## The survey stays 199 oil because no legal close lowers it.
## The fulacht keeps that walk. (85,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (85,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 201 oil. Closing (7,11) surveys at 199
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, and the leacht ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (86,15) stays wall.
## The survey stays 201 oil because no legal close lowers it.
## The carnedd keeps that walk. (86,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (86,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 203 oil. Closing (7,11) surveys at 201
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, and the fulacht ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (87,15) stays wall.
## The survey stays 203 oil because no legal close lowers it.
## The henge keeps that walk. (87,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (87,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 205 oil. Closing (7,11) surveys at 203
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, and the carnedd ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (88,15) stays wall.
## The survey stays 205 oil because no legal close lowers it.
## The dysse keeps that walk. (88,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (88,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 207 oil. Closing (7,11) surveys at 205
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, and the henge ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (89,15) stays wall.
## The survey stays 207 oil because no legal close lowers it.
## The gallan keeps that walk. (89,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (89,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 209 oil. Closing (7,11) surveys at 207
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, and the dysse ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (90,15) stays wall.
## The survey stays 209 oil because no legal close lowers it.
## The sarsen keeps that walk. (90,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (90,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 211 oil. Closing (7,11) surveys at 209
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, and the gallan ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (91,15) stays wall.
## The survey stays 211 oil because no legal close lowers it.
## The tolmen keeps that walk. (91,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (91,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 213 oil. Closing (7,11) surveys at 211
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, and the sarsen ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (92,15) stays wall.
## The survey stays 213 oil because no legal close lowers it.
## The talayot keeps that walk. (92,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (92,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 215 oil. Closing (7,11) surveys at 213
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, and the tolmen ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (93,15) stays wall.
## The survey stays 215 oil because no legal close lowers it.
## The naveta keeps that walk. (93,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (93,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 217 oil. Closing (7,11) surveys at 215
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, and the talayot ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (94,15) stays wall.
## The survey stays 217 oil because no legal close lowers it.
## The broch keeps that walk. (94,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (94,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 219 oil. Closing (7,11) surveys at 217
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, and the naveta ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (95,15) stays wall.
## The survey stays 219 oil because no legal close lowers it.
## The nuraghe keeps that walk. (95,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (95,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 221 oil. Closing (7,11) surveys at 219
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, and the broch ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (96,15) stays wall.
## The survey stays 221 oil because no legal close lowers it.
## The tholos keeps that walk. (96,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (96,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 223 oil. Closing (7,11) surveys at 221
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, and the nuraghe ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (97,15) stays wall.
## The survey stays 223 oil because no legal close lowers it.
## The allee keeps that walk. (97,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (97,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 225 oil. Closing (7,11) surveys at 223
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, and the tholos ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (98,15) stays wall.
## The survey stays 225 oil because no legal close lowers it.
## The mastaba keeps that walk. (98,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (98,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 227 oil. Closing (7,11) surveys at 225
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, and the allee ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (99,15) stays wall.
## The survey stays 227 oil because no legal close lowers it.
## The dromos keeps that walk. (99,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (99,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 229 oil. Closing (7,11) surveys at 227
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, and the mastaba ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (100,15) stays wall.
## The survey stays 229 oil because no legal close lowers it.
## The stomion keeps that walk. (100,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (100,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 231 oil. Closing (7,11) surveys at 229
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, and the dromos ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (101,15) stays wall.
## The survey stays 231 oil because no legal close lowers it.
## The bothros keeps that walk. (101,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (101,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 233 oil. Closing (7,11) surveys at 231
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, and the stomion ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (102,15) stays wall.
## The survey stays 233 oil because no legal close lowers it.
## The stela keeps that walk. (102,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (102,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 235 oil. Closing (7,11) surveys at 233
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, and the bothros ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (103,15) stays wall.
## The survey stays 235 oil because no legal close lowers it.
## The baetyl keeps that walk. (103,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (103,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 237 oil. Closing (7,11) surveys at 235
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, and the stela ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (104,15) stays wall.
## The survey stays 237 oil because no legal close lowers it.
## The betyl keeps that walk. (104,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (104,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 239 oil. Closing (7,11) surveys at 237
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, and the baetyl ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (105,15) stays wall.
## The survey stays 239 oil because no legal close lowers it.
## The cippus keeps that walk. (105,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (105,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 241 oil. Closing (7,11) surveys at 239
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, and the betyl ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (106,15) stays wall.
## The survey stays 241 oil because no legal close lowers it.
## The peulvan keeps that walk. (106,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (106,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 243 oil. Closing (7,11) surveys at 241
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, and the cippus ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (107,15) stays wall.
## The survey stays 243 oil because no legal close lowers it.
## The galgal keeps that walk. (107,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (107,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 245 oil. Closing (7,11) surveys at 243
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, and the peulvan ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (108,15) stays wall.
## The survey stays 245 oil because no legal close lowers it.
## The tertre keeps that walk. (108,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (108,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 247 oil. Closing (7,11) surveys at 245
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, and the galgal ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (109,15) stays wall.
## The survey stays 247 oil because no legal close lowers it.
## The recumbent keeps that walk. (109,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (109,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 249 oil. Closing (7,11) surveys at 247
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, and the tertre ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (110,15) stays wall.
## The survey stays 249 oil because no legal close lowers it.
## The avenue keeps that walk. (110,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (110,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 251 oil. Closing (7,11) surveys at 249
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, and the recumbent ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (111,15) stays wall.
## The survey stays 251 oil because no legal close lowers it.
## The obelisk keeps that walk. (111,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (111,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 253 oil. Closing (7,11) surveys at 251
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, and the avenue ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (112,15) stays wall.
## The survey stays 253 oil because no legal close lowers it.
## The ziggurat keeps that walk. (112,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (112,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 255 oil. Closing (7,11) surveys at 253
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, and the obelisk ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (113,15) stays wall.
## The survey stays 255 oil because no legal close lowers it.
## The favissa keeps that walk. (113,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (113,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 257 oil. Closing (7,11) surveys at 255
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, and the ziggurat ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (114,15) stays wall.
## The survey stays 257 oil because no legal close lowers it.
## The heroon keeps that walk. (114,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (114,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 259 oil. Closing (7,11) surveys at 257
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, and the favissa ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (115,15) stays wall.
## The survey stays 259 oil because no legal close lowers it.
## The naos keeps that walk. (115,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (115,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 261 oil. Closing (7,11) surveys at 259
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, and the heroon ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (116,15) stays wall.
## The survey stays 261 oil because no legal close lowers it.
## The serdab keeps that walk. (116,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (116,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 263 oil. Closing (7,11) surveys at 261
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, and the naos ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (117,15) stays wall.
## The survey stays 263 oil because no legal close lowers it.
## The temenos keeps that walk. (117,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (117,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 265 oil. Closing (7,11) surveys at 263
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, and the serdab ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (118,15) stays wall.
## The survey stays 265 oil because no legal close lowers it.
## The crepidoma keeps that walk. (118,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (118,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 267 oil. Closing (7,11) surveys at 265
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, and the temenos ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (119,15) stays wall.
## The survey stays 267 oil because no legal close lowers it.
## The stylobate keeps that walk. (119,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (119,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 269 oil. Closing (7,11) surveys at 267
## and stretches the path to 67 steps, so (7,11) stays open.
## No one-, two-, or three-cell opening returns a lower survey
## while the path stays 19 steps. (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, and the crepidoma ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (120,15) stays wall.
## The survey stays 269 oil because no legal close lowers it.
## The stereobate keeps that walk. (120,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (120,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 271 oil. Closing (7,11) surveys at 269
## and stretches the path to 67 steps, so (7,11) stays open.
## It is the only close that lowers the survey, and no close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, and the stylobate ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (121,15) stays wall.
## The survey stays 271 oil because no legal close lowers it.
## The podium keeps that walk. (121,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (121,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 273 oil. Closing (7,11) surveys at 271
## and stretches the path to 67 steps, so (7,11) stays open.
## It is the only close that lowers the survey, and no close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, and the stereobate ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (122,15) stays wall.
## The survey stays 273 oil because no legal close lowers it.
## The anta keeps that walk. (122,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (122,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 275 oil. Closing (7,11) surveys at 273
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, and the podium ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (123,15) stays wall.
## The survey stays 275 oil because no legal close lowers it.
## The prodomos keeps that walk. (123,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (123,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 277 oil. Closing (7,11) surveys at 275
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, and the anta ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (124,15) stays wall.
## The survey stays 277 oil because no legal close lowers it.
## The thalamos keeps that walk. (124,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (124,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 279 oil. Closing (7,11) surveys at 277
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, and the prodomos ring.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (125,15) stays wall.
## The survey stays 279 oil because no legal close lowers it.
## The solea keeps that walk. (125,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (125,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 281 oil. Closing (7,11) surveys at 279
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, and the thalamos ring.
## The solea is exempted against all forty-four. It is not exempted against itself.
## Forty-four rings and 44 cells are the same count. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (126,15) stays wall.
## The survey stays 281 oil because no legal close lowers it.
## The bema keeps that walk. (126,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (126,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 283 oil. Closing (7,11) surveys at 281
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, and the solea ring.
## The bema is exempted against all forty-five. It is not exempted against itself.
## Forty-five rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (127,15) stays wall.
## The survey stays 283 oil because no legal close lowers it.
## The ciborium keeps that walk. (127,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (127,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 285 oil. Closing (7,11) surveys at 283
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, and the bema ring.
## The ciborium is exempted against all forty-six. It is not exempted against itself.
## Forty-six rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (128,15) stays wall.
## The survey stays 285 oil because no legal close lowers it.
## The baldachin keeps that walk. (128,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (128,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 287 oil. Closing (7,11) surveys at 285
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, and the ciborium ring.
## The baldachin is exempted against all forty-seven. It is not exempted against itself.
## Forty-seven rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (129,15) stays wall.
## The survey stays 287 oil because no legal close lowers it.
## The specus keeps that walk. (129,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (129,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 289 oil. Closing (7,11) surveys at 287
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, and the baldachin ring.
## The specus is exempted against all forty-eight. It is not exempted against itself.
## Forty-eight rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (130,15) stays wall.
## The survey stays 289 oil because no legal close lowers it.
## The mundus keeps that walk. (130,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (130,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 291 oil. Closing (7,11) surveys at 289
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, and the specus ring.
## The mundus is exempted against all forty-nine. It is not exempted against itself.
## Forty-nine rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (131,15) stays wall.
## The survey stays 291 oil because no legal close lowers it.
## The puticuli keep that walk. (131,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (131,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 293 oil. Closing (7,11) surveys at 291
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, the specus ring, and the mundus ring.
## The puticuli are exempted against all fifty. They are not exempted against themselves.
## Fifty rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (132,15) stays wall.
## The survey stays 293 oil because no legal close lowers it.
## The naiskos keeps that walk. (132,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (132,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 295 oil. Closing (7,11) surveys at 293
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, the specus ring, the mundus ring, and the puticuli ring.
## The naiskos is exempted against all fifty-one. It is not exempted against itself.
## Fifty-one rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (133,15) stays wall.
## The survey stays 295 oil because no legal close lowers it.
## The adyton keeps that walk. (133,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (133,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 297 oil. Closing (7,11) surveys at 295
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, the specus ring, the mundus ring, the puticuli ring, and the naiskos ring.
## The adyton is exempted against all fifty-two. It is not exempted against itself.
## Fifty-two rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (134,15) stays wall.
## The survey stays 297 oil because no legal close lowers it.
## The opisthodomos keeps that walk. (134,15) was a wall.
## The only one-neighbor dead ends are the start and the new crack at (134,15).
## No other open cell can be closed while the path stays 19 steps and the survey falls.
## Adding only that crack surveys at 299 oil. Closing (7,11) surveys at 297
## and stretches the path to 67 steps, so (7,11) stays open.
## Closing the new crack keeps 19 steps and lowers the survey, and the close decision skips it.
## The search also skips the start and the lift. No allowed close keeps 19 steps while lowering it.
## (1,11) stays a crack, so the spur stops at (2,11).
## (25,3) stays a crack. North is a wall and south is a crack, so the top run cannot end there.
## No open corridor touches the peristalith ring that is not already on it.
## The paid ring stays the peristalith ring, 44 cells, ending at (24,3).
## It is also the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, the specus ring, the mundus ring, the puticuli ring, the naiskos ring, and the adyton ring.
## The opisthodomos is exempted against all fifty-three. It is not exempted against itself.
## Fifty-three rings and 44 cells are different counts. The exemption keeps the shared ring from being treated as reuse.
## (19,11) stays on the ring. (20,11) stays wall and stays off the ring.
## (6,11) stays the branch. (135,15) stays wall.
## The survey stays 299 oil because no legal close lowers it.
## A census is accepted only when every corridor and hazard is marked truly
## and no tile is marked as something it is not.

const SMALL_FLASK_OIL := 24
const LARGE_FLASK_OIL := 120
const LARGE_FLASK_COST := 40
const MOVE_OIL := 1
const HIT_OIL := 3
const CORRIDOR_VALUE := 3
const HAZARD_VALUE := 8
const LOOP_VALUE := 15

const TOWN_LINE := "Arrows turn and step, Q and E strafe, M marks the tile you face, and Space waits out the warden's swing."
const RATE_CARD := "A true corridor pays 3. A true hazard pays 8. The cellar's east square, the cistern ring, the cloister walk, the crypt ring, the ossuary ring, the reliquary ring, the undercroft ring, the well ring, the scriptorium ring, the binding ring, the chart room ring, the bell loft ring, the clock room ring, the font ring, the apse ring, the choir ring, the rood ring, the crossing ring, the transept ring, the ambulatory ring, the chevet ring, the retrochoir ring, the lady chapel ring, the feretory ring, the chantry ring, the sacristy ring, the pyx ring, the aumbry ring, the piscina ring, the sedilia ring, the credence ring, the reredos ring, the predella ring, the dossal ring, the retable ring, the tester ring, the riddel ring, the frontal ring, the pall ring, the herse ring, the catafalque ring, the bier ring, the cerecloth ring, the hearse ring, the shroud ring, the pyre ring, the cenotaph ring, the winding ring, the charnel ring, the sepulchre ring, the vault ring, the cairn ring, the columbarium ring, the loculus ring, the arcosolium ring, the cubiculum ring, the hypogeum ring, the catacomb ring, the mausoleum ring, the tumulus ring, the barrow ring, the dolmen ring, the cromlech ring, the menhir ring, the trilithon ring, the monolith ring, the orthostat ring, the cist ring, the kistvaen ring, the peristalith ring, the gallerygrave ring, the passagegrave ring, the longbarrow ring, the courtcairn ring, the wedgegrave ring, the portaltomb ring, the hunebed ring, the chamberedcairn ring, the stalledcairn ring, the heelcairn ring, the ringcairn ring, the boulderburial ring, the entrancegrave ring, the courtgrave ring, the quoit ring, the clava ring, the souterrain ring, the leacht ring, the fulacht ring, the carnedd ring, the henge ring, the dysse ring, the gallan ring, the sarsen ring, the tolmen ring, the talayot ring, the naveta ring, the broch ring, the nuraghe ring, the tholos ring, the allee ring, the mastaba ring, the dromos ring, the stomion ring, the bothros ring, the stela ring, the baetyl ring, the betyl ring, the cippus ring, the peulvan ring, the galgal ring, the tertre ring, the recumbent ring, the avenue ring, the obelisk ring, the ziggurat ring, the favissa ring, the heroon ring, the naos ring, the serdab ring, the temenos ring, the crepidoma ring, the stylobate ring, the stereobate ring, the podium ring, the anta ring, the prodomos ring, the thalamos ring, the solea ring, the bema ring, the ciborium ring, the baldachin ring, the specus ring, the mundus ring, the puticuli ring, the naiskos ring, the adyton ring, and the opisthodomos ring each pay 15 only when every tile of that ring is marked corridor. A false mark pays nothing."

const CELLAR_RECORD := "Record every corridor, both hazard cracks, and the east square."
const CISTERN_RECORD := "Record every corridor, the three seep cracks, and the cistern ring around the pit."
const CLOISTER_RECORD := "Record every corridor, the four cinder cracks, and the cloister walk around the garth."
const CRYPT_RECORD := "Record every corridor, the five ash cracks, and the crypt ring around the tomb."
const OSSUARY_RECORD := "Record every corridor, the six chalk cracks, and the ossuary ring around the stack."
const RELIQUARY_RECORD := "Record every corridor, the seven nail cracks, and the reliquary ring around the case."
const UNDERCROFT_RECORD := "Record every corridor, the eight salt cracks, and the undercroft ring around the trough."
const WELL_RECORD := "Record every corridor, the nine well cracks, and the well ring around the shaft."
const SCRIPTORIUM_RECORD := "Record every corridor, the ten ink cracks, and the scriptorium ring around the desk."
const BINDING_RECORD := "Record every corridor, the eleven glue cracks, and the binding ring around the press."
const CHART_RECORD := "Record every corridor, the twelve chart cracks, and the chart room ring around the table."
const BELL_RECORD := "Record every corridor, the thirteen bell cracks, and the bell loft ring around the bell."
const CLOCK_RECORD := "Record every corridor, the fourteen clock cracks, and the ring around the clock."
const FONT_RECORD := "Record every corridor, the fifteen font cracks, and the ring around the font."
const APSE_RECORD := "Record every corridor, the sixteen apse cracks, and the ring around the apse."
const CHOIR_RECORD := "Record every corridor, the seventeen choir cracks, and the ring around the choir."
const ROOD_RECORD := "Record every corridor, the eighteen rood cracks, and the ring around the rood."
const CROSSING_RECORD := "Record every corridor, the nineteen crossing cracks, and the ring around the crossing."
const TRANSEPT_RECORD := "Record every corridor, the nineteen transept cracks, and the ring around the transept."
const AMBULATORY_RECORD := "Record every corridor, the twenty ambulatory cracks, and the ring around the ambulatory."
const CHEVET_RECORD := "Record every corridor, the twenty-one chevet cracks, and the ring around the chevet."
const RETROCHOIR_RECORD := "Record every corridor, the twenty-two retrochoir cracks, and the ring around the retrochoir."
const LADY_CHAPEL_RECORD := "Record every corridor, the twenty-three lady-chapel cracks, and the ring around the lady chapel."
const FERETORY_RECORD := "Record every corridor, the twenty-four feretory cracks, and the ring around the feretory."
const CHANTRY_RECORD := "Record every corridor, the twenty-five chantry cracks, and the ring around the chantry."
const SACRISTY_RECORD := "Record every corridor, the twenty-six sacristy cracks, and the ring around the sacristy."
const PYX_RECORD := "Record every corridor, the twenty-seven pyx cracks, and the ring around the pyx."
const AUMBRY_RECORD := "Record every corridor, the twenty-eight aumbry cracks, and the ring around the aumbry."
const PISCINA_RECORD := "Record every corridor, the twenty-nine piscina cracks, and the ring around the piscina."
const SEDILIA_RECORD := "Record every corridor, the thirty sedilia cracks, and the ring around the sedilia."
const CREDENCE_RECORD := "Record every corridor, the thirty-one credence cracks, and the ring around the credence."
const REREDOS_RECORD := "Record every corridor, the thirty-two reredos cracks, and the ring around the reredos."
const PREDELLA_RECORD := "Record every corridor, the thirty-three predella cracks, and the ring around the predella."
const DOSSAL_RECORD := "Record every corridor, the thirty-four dossal cracks, and the ring around the dossal."
const RETABLE_RECORD := "Record every corridor, the thirty-five retable cracks, and the ring around the retable."
const TESTER_RECORD := "Record every corridor, the thirty-six tester cracks, and the ring around the tester."
const RIDDEL_RECORD := "Record every corridor, the thirty-seven riddel cracks, and the ring around the riddel."
const FRONTAL_RECORD := "Record every corridor, the thirty-eight frontal cracks, and the ring around the frontal."
const PALL_RECORD := "Record every corridor, the thirty-nine pall cracks, and the ring around the pall."
const HERSE_RECORD := "Record every corridor, the forty herse cracks, and the ring around the herse."
const CATAFALQUE_RECORD := "Record every corridor, the forty-one catafalque cracks, and the ring around the catafalque."
const BIER_RECORD := "Record every corridor, the forty-two bier cracks, and the ring around the bier."
const CERECLOTH_RECORD := "Record every corridor, the forty-three cerecloth cracks, and the ring around the cerecloth."
const HEARSE_RECORD := "Record every corridor, the forty-four hearse cracks, and the ring around the hearse."
const SHROUD_RECORD := "Record every corridor, the forty-five shroud cracks, and the ring around the shroud."
const PYRE_RECORD := "Record every corridor, the forty-six pyre cracks, and the ring around the pyre."
const CENOTAPH_RECORD := "Record every corridor, the forty-seven cenotaph cracks, and the ring around the cenotaph."
const WINDING_RECORD := "Record every corridor, the forty-eight winding cracks, and the ring around the winding."
const CHARNEL_RECORD := "Record every corridor, the forty-nine charnel cracks, and the ring around the charnel."
const SEPULCHRE_RECORD := "Record every corridor, the fifty sepulchre cracks, and the ring around the sepulchre."
const VAULT_RECORD := "Record every corridor, the fifty-one vault cracks, and the ring around the vault."
const CAIRN_RECORD := "Record every corridor, the fifty-two cairn cracks, and the ring around the cairn."
const COLUMBARIUM_RECORD := "Record every corridor, the fifty-three columbarium cracks, and the ring around the columbarium."
const LOCULUS_RECORD := "Record every corridor, the fifty-four loculus cracks, and the ring around the loculus."
const ARCOSOLIUM_RECORD := "Record every corridor, the fifty-five arcosolium cracks, and the ring around the arcosolium."
const CUBICULUM_RECORD := "Record every corridor, the fifty-six cubiculum cracks, and the ring around the cubiculum."
const HYPOGEUM_RECORD := "Record every corridor, the fifty-six hypogeum cracks, and the ring around the hypogeum."
const CATACOMB_RECORD := "Record every corridor, the fifty-seven catacomb cracks, and the ring around the catacomb."
const MAUSOLEUM_RECORD := "Record every corridor, the fifty-eight mausoleum cracks, and the ring around the mausoleum."
const TUMULUS_RECORD := "Record every corridor, the fifty-nine tumulus cracks, and the ring around the tumulus."
const BARROW_RECORD := "Record every corridor, the sixty barrow cracks, and the ring around the barrow."
const DOLMEN_RECORD := "Record every corridor, the sixty-one dolmen cracks, and the ring around the dolmen."
const ADYTON_RECORD := "Record every corridor, the one hundred thirty-six adyton cracks, and the ring around the adyton."
const OPISTHODOMOS_RECORD := "Record every corridor, the one hundred thirty-seven opisthodomos cracks, and the ring around the opisthodomos."
const NAISKOS_RECORD := "Record every corridor, the one hundred thirty-five naiskos cracks, and the ring around the naiskos."
const PUTICULI_RECORD := "Record every corridor, the one hundred thirty-four puticuli cracks, and the ring around the puticuli."
const MUNDUS_RECORD := "Record every corridor, the one hundred thirty-three mundus cracks, and the ring around the mundus."
const SPECUS_RECORD := "Record every corridor, the one hundred thirty-two specus cracks, and the ring around the specus."
const BALDACHIN_RECORD := "Record every corridor, the one hundred thirty-one baldachin cracks, and the ring around the baldachin."
const CIBORIUM_RECORD := "Record every corridor, the one hundred thirty ciborium cracks, and the ring around the ciborium."
const BEMA_RECORD := "Record every corridor, the one hundred twenty-nine bema cracks, and the ring around the bema."
const SOLEA_RECORD := "Record every corridor, the one hundred twenty-eight solea cracks, and the ring around the solea."
const THALAMOS_RECORD := "Record every corridor, the one hundred twenty-seven thalamos cracks, and the ring around the thalamos."
const PRODOMOS_RECORD := "Record every corridor, the one hundred twenty-six prodomos cracks, and the ring around the prodomos."
const ANTA_RECORD := "Record every corridor, the one hundred twenty-five anta cracks, and the ring around the anta."
const PODIUM_RECORD := "Record every corridor, the one hundred twenty-four podium cracks, and the ring around the podium."
const STEREOBATE_RECORD := "Record every corridor, the one hundred twenty-three stereobate cracks, and the ring around the stereobate."
const STYLOBATE_RECORD := "Record every corridor, the one hundred twenty-two stylobate cracks, and the ring around the stylobate."
const CREPIDOMA_RECORD := "Record every corridor, the one hundred twenty-one crepidoma cracks, and the ring around the crepidoma."
const TEMENOS_RECORD := "Record every corridor, the one hundred twenty temenos cracks, and the ring around the temenos."
const SERDAB_RECORD := "Record every corridor, the one hundred nineteen serdab cracks, and the ring around the serdab."
const NAOS_RECORD := "Record every corridor, the one hundred eighteen naos cracks, and the ring around the naos."
const HEROON_RECORD := "Record every corridor, the one hundred seventeen heroon cracks, and the ring around the heroon."
const FAVISSA_RECORD := "Record every corridor, the one hundred sixteen favissa cracks, and the ring around the favissa."
const ZIGGURAT_RECORD := "Record every corridor, the one hundred fifteen ziggurat cracks, and the ring around the ziggurat."
const OBELISK_RECORD := "Record every corridor, the one hundred fourteen obelisk cracks, and the ring around the obelisk."
const AVENUE_RECORD := "Record every corridor, the one hundred thirteen avenue cracks, and the ring around the avenue."
const RECUMBENT_RECORD := "Record every corridor, the one hundred twelve recumbent cracks, and the ring around the recumbent."
const TERTRE_RECORD := "Record every corridor, the one hundred eleven tertre cracks, and the ring around the tertre."
const GALGAL_RECORD := "Record every corridor, the one hundred ten galgal cracks, and the ring around the galgal."
const PEULVAN_RECORD := "Record every corridor, the one hundred nine peulvan cracks, and the ring around the peulvan."
const CIPPUS_RECORD := "Record every corridor, the one hundred eight cippus cracks, and the ring around the cippus."
const BETYL_RECORD := "Record every corridor, the one hundred seven betyl cracks, and the ring around the betyl."
const BAETYL_RECORD := "Record every corridor, the one hundred six baetyl cracks, and the ring around the baetyl."
const STELA_RECORD := "Record every corridor, the one hundred five stela cracks, and the ring around the stela."
const BOTHROS_RECORD := "Record every corridor, the one hundred four bothros cracks, and the ring around the bothros."
const STOMION_RECORD := "Record every corridor, the one hundred three stomion cracks, and the ring around the stomion."
const DROMOS_RECORD := "Record every corridor, the one hundred two dromos cracks, and the ring around the dromos."
const MASTABA_RECORD := "Record every corridor, the one hundred one mastaba cracks, and the ring around the mastaba."
const ALLEE_RECORD := "Record every corridor, the one hundred allee cracks, and the ring around the allee."
const THOLOS_RECORD := "Record every corridor, the ninety-nine tholos cracks, and the ring around the tholos."
const NURAGHE_RECORD := "Record every corridor, the ninety-eight nuraghe cracks, and the ring around the nuraghe."
const BROCH_RECORD := "Record every corridor, the ninety-seven broch cracks, and the ring around the broch."
const NAVETA_RECORD := "Record every corridor, the ninety-six naveta cracks, and the ring around the naveta."
const TALAYOT_RECORD := "Record every corridor, the ninety-five talayot cracks, and the ring around the talayot."
const TOLMEN_RECORD := "Record every corridor, the ninety-four tolmen cracks, and the ring around the tolmen."
const SARSEN_RECORD := "Record every corridor, the ninety-three sarsen cracks, and the ring around the sarsen."
const GALLAN_RECORD := "Record every corridor, the ninety-two gallan cracks, and the ring around the gallan."
const DYSSE_RECORD := "Record every corridor, the ninety-one dysse cracks, and the ring around the dysse."
const HENGE_RECORD := "Record every corridor, the ninety henge cracks, and the ring around the henge."
const CARNEDD_RECORD := "Record every corridor, the eighty-nine carnedd cracks, and the ring around the carnedd."
const FULACHT_RECORD := "Record every corridor, the eighty-eight fulacht cracks, and the ring around the fulacht."
const LEACHT_RECORD := "Record every corridor, the eighty-seven leacht cracks, and the ring around the leacht."
const SOUTERRAIN_RECORD := "Record every corridor, the eighty-six souterrain cracks, and the ring around the souterrain."
const CLAVA_RECORD := "Record every corridor, the eighty-five clava cracks, and the ring around the clava."
const QUOIT_RECORD := "Record every corridor, the eighty-four quoit cracks, and the ring around the quoit."
const COURTGRAVE_RECORD := "Record every corridor, the eighty-three courtgrave cracks, and the ring around the courtgrave."
const ENTRANCEGRAVE_RECORD := "Record every corridor, the eighty-two entrancegrave cracks, and the ring around the entrancegrave."
const BOULDERBURIAL_RECORD := "Record every corridor, the eighty-one boulderburial cracks, and the ring around the boulderburial."
const RINGCAIRN_RECORD := "Record every corridor, the eighty ringcairn cracks, and the ring around the ringcairn."
const HEELCAIRN_RECORD := "Record every corridor, the seventy-nine heelcairn cracks, and the ring around the heelcairn."
const STALLEDCAIRN_RECORD := "Record every corridor, the seventy-eight stalledcairn cracks, and the ring around the stalledcairn."
const CHAMBEREDCAIRN_RECORD := "Record every corridor, the seventy-seven chamberedcairn cracks, and the ring around the chamberedcairn."
const HUNEBED_RECORD := "Record every corridor, the seventy-six hunebed cracks, and the ring around the hunebed."
const PORTALTOMB_RECORD := "Record every corridor, the seventy-five portaltomb cracks, and the ring around the portaltomb."
const WEDGEGRAVE_RECORD := "Record every corridor, the seventy-four wedgegrave cracks, and the ring around the wedgegrave."
const COURTCAIRN_RECORD := "Record every corridor, the seventy-three courtcairn cracks, and the ring around the courtcairn."
const LONGBARROW_RECORD := "Record every corridor, the seventy-two longbarrow cracks, and the ring around the longbarrow."
const PASSAGEGRAVE_RECORD := "Record every corridor, the seventy-one passagegrave cracks, and the ring around the passagegrave."
const GALLERYGRAVE_RECORD := "Record every corridor, the seventy gallerygrave cracks, and the ring around the gallerygrave."
const PERISTALITH_RECORD := "Record every corridor, the sixty-nine peristalith cracks, and the ring around the peristalith."
const KISTVAEN_RECORD := "Record every corridor, the sixty-eight kistvaen cracks, and the ring around the kistvaen."
const CIST_RECORD := "Record every corridor, the sixty-seven cist cracks, and the ring around the cist."
const ORTHOSTAT_RECORD := "Record every corridor, the sixty-six orthostat cracks, and the ring around the orthostat."
const MONOLITH_RECORD := "Record every corridor, the sixty-five monolith cracks, and the ring around the monolith."
const TRILITHON_RECORD := "Record every corridor, the sixty-four trilithon cracks, and the ring around the trilithon."
const MENHIR_RECORD := "Record every corridor, the sixty-three menhir cracks, and the ring around the menhir."
const CROMLECH_RECORD := "Record every corridor, the sixty-two cromlech cracks, and the ring around the cromlech."

const CELLAR_ROWS: PackedStringArray = [
	"#############",
	"#S...#......#",
	"#.##.#.####.#",
	"#.#H...#..#.#",
	"#.####.#..#.#",
	"#...E..#....#",
	"###.##.######",
	"#...#......H#",
	"#.###.#####.#",
	"#.........L.#",
	"#############",
]

# The pit is the 3x3 block of '*' at columns 4-6, rows 4-6.
# The paid ring is the 16-tile corridor cycle around that pit.
const CISTERN_ROWS: PackedStringArray = [
	"###############",
	"#S............#",
	"#.###########.#",
	"#.#.........#.#",
	"#.#.***.....#.#",
	"#.#.***.....#.#",
	"#.#.***.....#.#",
	"#.#.........#.#",
	"#............L#",
	"#..E..H..H.H..#",
	"###############",
]

# The garth is the 5x2 block of '+' at columns 4-8, rows 4-5.
# The paid walk is the 18-tile corridor cycle around that garth.
const CLOISTER_ROWS: PackedStringArray = [
	"################",
	"#S.............#",
	"#.############.#",
	"#.#.......####.#",
	"#.#.+++++.####.#",
	"#.#.+++++.####.#",
	"#.#.......####.#",
	"#..E..........L#",
	"#.H.H.H.H......#",
	"################",
]

# The tomb is the 4x4 block of '=' at columns 4-7, rows 3-6.
# The paid ring is the 20-tile corridor cycle around that tomb.
# Columns at x=2 and x=10, rows 3-6, are ordinary walls.
const CRYPT_ROWS: PackedStringArray = [
	"###############",
	"#S............#",
	"#.............#",
	"#.#.====..#...#",
	"#.#.====..#...#",
	"#.#.====..#...#",
	"#.#.====..#...#",
	"#.............#",
	"#............L#",
	"#H.H.H..E..H.H#",
	"###############",
]

# The stack is the 6x3 block of 'x' at columns 4-9, rows 3-5.
# The paid ring is the 22-tile corridor cycle around that stack.
const OSSUARY_ROWS: PackedStringArray = [
	"#################",
	"#S..............#",
	"###........####.#",
	"###.xxxxxx.####.#",
	"###.xxxxxx.####.#",
	"###.xxxxxx.####.#",
	"###........####L#",
	"###........####.#",
	"#H.H.H..E..H.H.H#",
	"#################",
]

# The case is the 3x5 block of 'R' at columns 5-7, rows 3-7.
# The paid ring is the 20-tile corridor cycle around that case.
# The piers beside the case and the lift shaft are ordinary walls.
const RELIQUARY_ROWS: PackedStringArray = [
	"################",
	"#S##############",
	"#..............#",
	"##.#.RRR.#####.#",
	"##...RRR.###H..#",
	"##H#.RRR.###...#",
	"##.#.RRR.###H..#",
	"##.#.RRR.#####L#",
	"##H......#######",
	"##.......#######",
	"##.H..E.H..H..##",
	"################",
]

# The trough is the 3x7 block of 'B' at columns 6-8, rows 3-9.
# The paid ring is the 24-tile corridor cycle around that trough.
# The ribs beside the trough and the south drain are ordinary walls.
const UNDERCROFT_ROWS: PackedStringArray = [
	"###############",
	"#S............#",
	"#####.....###.#",
	"#####.BBB.###H#",
	"#.H.#.BBB.###.#",
	"#H....BBB.###H#",
	"#.H.#.BBB.###.#",
	"#####.BBB.###H#",
	"#####.BBB....L#",
	"#####.BBB.#####",
	"#####.....#####",
	"#####H.E.H#####",
	"###############",
]

# The shaft is the 5x6 block of 'W' at columns 5-9, rows 3-8.
# The paid ring is the 26-tile corridor cycle around that shaft.
# The north gallery and the east stair are ordinary floors. The piers are walls.
const WELL_ROWS: PackedStringArray = [
	"#################",
	"#S..............#",
	"####.......####.#",
	"####.WWWWW.H###.#",
	"###H.WWWWW.####.#",
	"####.WWWWW.H###.#",
	"###H.WWWWW.####L#",
	"####.WWWWW.H#####",
	"###H.WWWWW.######",
	"####.......H#####",
	"######HEH########",
	"#################",
]

# The desk is an L. The head is the 4x4 block of 'D' at columns 6-9, rows 3-6.
# The stem is the 2x4 block of 'D' at columns 6-7, rows 7-10.
# The paid ring is the 28-tile corridor cycle around that desk.
# The west aisle and the east run are ordinary floors. The piers are walls.
const SCRIPTORIUM_ROWS: PackedStringArray = [
	"##################",
	"#S....############",
	"#####......#######",
	"##..H.DDDD.H######",
	"#...#.DDDD.#######",
	"##..H.DDDD......L#",
	"##..H.DDDD.#######",
	"##..#.DD...#######",
	"##..H.DD.H########",
	"##..#.DD.#########",
	"##..H.DD.H########",
	"#####....#########",
	"#####HEH##########",
	"##################",
]

# The press is the 3x5 block of 'P' at columns 5-7, rows 3-7.
# The paid ring is the 20-tile corridor cycle around that press.
# The west aisle and the south landing are ordinary floors. The piers are walls.
const BINDING_ROWS: PackedStringArray = [
	"################",
	"#S.............#",
	"#.#......#####.#",
	"#.#..PPP.#####.#",
	"#.#..PPP.#####.#",
	"#....PPP.#####.#",
	"#.#..PPP.#####.#",
	"#.#..PPP.#####L#",
	"#.#......#####.#",
	"#.#..H..H..###.#",
	"#..E..H..H..#..#",
	"#H.H.H.H.H.H.H##",
	"################",
]

# The table is the 2x8 bar of 'T' at columns 9-10, rows 2-9.
# The paid ring is the 24-tile corridor cycle around that table.
# The west aisle and the south landing are ordinary floors. The piers are walls.
const CHART_ROWS: PackedStringArray = [
	"#################",
	"#S..............#",
	"#.######.TT.##..#",
	"#H######.TT.##H.#",
	"#.######.TT.##..#",
	"#H######.TT.##..#",
	"#.######.TT.##HL#",
	"#H######.TT.##..#",
	"#.######.TT.##H.#",
	"#H.......TT.....#",
	"#..HEH.H....H.H.#",
]

# The bell is the 4x4 block of 'Y' at columns 6-9, rows 4-7.
# The paid ring is the 20-tile corridor cycle around that bell.
# The west aisle and the north landing are ordinary floors. The piers are walls.
const BELL_ROWS: PackedStringArray = [
	"###############",
	"#S............#",
	"#.###########.#",
	"#H###......##.#",
	"#.###.YYYY.##.#",
	"#H###.YYYY.##.#",
	"#.###.YYYY.##.#",
	"#H###.YYYY.##.#",
	"#.###........L#",
	"#H###........H#",
	"#.###.......H.#",
	"#H.H.H.HEH.H.H#",
	"#.#############",
	"###############",
]

# The clock is the 5x4 block of 'K' at columns 6-10, rows 4-7.
# The paid ring is the 22-tile corridor cycle around that clock.
# The west aisle and the north landing are ordinary floors. The piers are walls.
const CLOCK_ROWS: PackedStringArray = [
	"################",
	"#S.............#",
	"#.############.#",
	"#H###.......##.#",
	"#.###.KKKKK.##.#",
	"#H###.KKKKK.##.#",
	"#.###.KKKKK.##.#",
	"#H###.KKKKK.##.#",
	"#.###.........H#",
	"#H###.........H#",
	"#.###....L...HH#",
	"#H.H.H.H..E.H.H#",
	"#.##############",
	"#.##############",
	"################",
]

# The font is the 4x6 block of 'N' at columns 7-10, rows 4-9.
# The paid ring is the 24-tile corridor cycle around that font.
# The west aisle and the north landing are ordinary floors. The piers are walls.
const FONT_ROWS: PackedStringArray = [
	"#################",
	"#S..............#",
	"#.#############.#",
	"#H####......###.#",
	"#.####.NNNN.###.#",
	"#H####.NNNN.###.#",
	"#.####.NNNN.###.#",
	"#H####.NNNN.###.#",
	"#.####.NNNN.###H#",
	"#H####.NNNN.###H#",
	"#.####......###.#",
	"#H........L...HH#",
	"#..H.H.H.E...H.H#",
	"#H###############",
	"#.###############",
	"#################",
]

# The apse is the 5x6 block of 'A' at columns 7-11, rows 4-9.
# The paid ring is the 26-tile corridor cycle around that apse.
# The west aisle and the north landing are ordinary floors. The piers are walls.
const APSE_ROWS: PackedStringArray = [
	"##################",
	"#S...............#",
	"#.##############.#",
	"#H####.......###.#",
	"#.####.AAAAA.###.#",
	"#H####.AAAAA.###H#",
	"#.####.AAAAA.###.#",
	"#H####.AAAAA.###.#",
	"#.####.AAAAA.###H#",
	"#H####.AAAAA.###H#",
	"#.####.......###.#",
	"#H........L....HH#",
	"#..H.H.H.E....H.H#",
	"#H################",
	"#.################",
	"##################",
	"##################",
]

# The choir is the 6x6 block of 'C' at columns 7-12, rows 4-9.
# The paid ring is the 28-tile corridor cycle around that choir.
# The west aisle and the north landing are ordinary floors. The piers are walls.
const CHOIR_ROWS: PackedStringArray = [
	"###################",
	"#S................#",
	"#.###############.#",
	"#H####........###H#",
	"#.####.CCCCCC.###.#",
	"#H####.CCCCCC.###H#",
	"#.####.CCCCCC.###H#",
	"#H####.CCCCCC.###.#",
	"#.####.CCCCCC.###H#",
	"#H####.CCCCCC.###H#",
	"#.####........###.#",
	"#H........L......H#",
	"#..H.H.H.E.....H.H#",
	"#H#################",
	"#.#################",
	"###################",
	"###################",
	"###################",
]

# The rood is the 7x6 block of 'R' at columns 7-13, rows 4-9.
# The paid ring is the 30-tile corridor cycle around that rood.
# The west aisle and the north landing are ordinary floors. The piers are walls.
# (15,11), (16,11), and (17,11) are closed into the east pier so the survey fits in 120 oil.
const ROOD_ROWS: PackedStringArray = [
	"####################",
	"#S.................#",
	"#.################.#",
	"#H####.........###H#",
	"#.####.RRRRRRR.###.#",
	"#H####.RRRRRRR.###H#",
	"#.####.RRRRRRR.###H#",
	"#H####.RRRRRRR.###H#",
	"#.####.RRRRRRR.###H#",
	"#H####.RRRRRRR.###H#",
	"#.####.........###.#",
	"#H........L....###H#",
	"#..H.H.H.E......H.H#",
	"#H##################",
	"#.##################",
	"####################",
	"####################",
	"####################",
	"####################",
]

# The crossing is the 8x6 block of 'X' at columns 7-14, rows 4-9.
# The paid ring is the 32-tile corridor cycle around that crossing.
# The west aisle and the north landing are ordinary floors. The piers are walls.
# (11,11) through (18,11) are closed into the east pier so the survey fits in 120 oil.
const CROSSING_ROWS: PackedStringArray = [
	"#####################",
	"#S..................#",
	"#.#################.#",
	"#H####..........###H#",
	"#.####.XXXXXXXX.###H#",
	"#H####.XXXXXXXX.###H#",
	"#.####.XXXXXXXX.###H#",
	"#H####.XXXXXXXX.###H#",
	"#.####.XXXXXXXX.###H#",
	"#H####.XXXXXXXX.###H#",
	"#.####..........###.#",
	"#H........L########H#",
	"#..H.H.H.E.......H.H#",
	"#H###################",
	"#.###################",
	"#####################",
	"#####################",
	"#####################",
	"#####################",
	"#####################",
]

# The transept is the 9x6 block of 'V' at columns 7-15, rows 4-9.
# The paid ring is the 34-tile corridor cycle around that transept.
# The west aisle down to the lift path, and the north landing, are ordinary floors. The piers are walls.
# (11,11) through (19,11) are closed into the east pier. Left open, that landing
# surveys at 134 oil. (1,12), (1,13), and (1,14) are ordinary walls. (1,13) is
# no longer a crack. The swing-free survey costs 120 oil.
const TRANSEPT_ROWS: PackedStringArray = [
	"######################",
	"#S...................#",
	"#.##################.#",
	"#H####...........###H#",
	"#.####.VVVVVVVVV.###H#",
	"#H####.VVVVVVVVV.###H#",
	"#.####.VVVVVVVVV.###H#",
	"#H####.VVVVVVVVV.###H#",
	"#.####.VVVVVVVVV.###H#",
	"#H####.VVVVVVVVV.###H#",
	"#.####...........###H#",
	"#H........L#########H#",
	"##.H.H.H.E........H.H#",
	"######################",
	"######################",
	"######################",
	"######################",
	"######################",
	"######################",
	"######################",
	"######################",
]

# The ambulatory is the 10x6 block of 'U' at columns 7-16, rows 4-9.
# The paid ring is the 36-tile corridor cycle around that ambulatory.
# The west aisle down to the lift path is ordinary floor. The piers are walls.
# (11,11) through (20,11) are closed into the east pier. The north landing
# from (4,1) through (21,1) is closed as well. Left open, that landing
# surveyed at 124 oil. (1,12), (1,13), and (1,14) stay ordinary walls.
# (20,10) is pier wall; the crack sits on the new east wall at (21,10).
# The swing-free survey costs 120 oil.
const AMBULATORY_ROWS: PackedStringArray = [
	"#######################",
	"#S..###################",
	"#.###################H#",
	"#H####............###H#",
	"#.####.UUUUUUUUUU.###H#",
	"#H####.UUUUUUUUUU.###H#",
	"#.####.UUUUUUUUUU.###H#",
	"#H####.UUUUUUUUUU.###H#",
	"#.####.UUUUUUUUUU.###H#",
	"#H####.UUUUUUUUUU.###H#",
	"#.####............###H#",
	"#H........L##########H#",
	"##.H.H.H.E.........H.H#",
	"#######################",
	"#######################",
	"#######################",
	"#######################",
	"#######################",
	"#######################",
	"#######################",
	"#######################",
]

# The chevet is the 11x6 block of 'Q' at columns 7-17, rows 4-9.
# The paid ring is the 38-tile corridor cycle around that chevet.
# Q was unused on every earlier floor. The sheet grows the ambulatory one
# column to the east. Cracks that sat on x=21 move to x=22. The new crack
# is (22,13). (11,11) through (21,11) are closed into the east pier, and
# (4,1) through (22,1) are closed on the north landing. With that pier solid
# beside the chevet, a swing-free survey costs 126 oil. (19,3), (20,3), and
# (21,3) stay open as the north passage from the ring to the east cracks, so
# the survey costs 120. No further ordinary floor is closed. (1,12), (1,13),
# and (1,14) stay ordinary walls. (2,1) and (3,1) stay open floor.
const CHEVET_ROWS: PackedStringArray = [
	"########################",
	"#S..####################",
	"#.####################H#",
	"#H####................H#",
	"#.####.QQQQQQQQQQQ.###H#",
	"#H####.QQQQQQQQQQQ.###H#",
	"#.####.QQQQQQQQQQQ.###H#",
	"#H####.QQQQQQQQQQQ.###H#",
	"#.####.QQQQQQQQQQQ.###H#",
	"#H####.QQQQQQQQQQQ.###H#",
	"#.####.............###H#",
	"#H........L###########H#",
	"##.H.H.H.E.........H..H#",
	"######################H#",
	"########################",
	"########################",
	"########################",
	"########################",
	"########################",
	"########################",
	"########################",
]


# The retrochoir is the 12x6 block of 'O' at columns 7-18, rows 4-9.
# The paid ring is the 40-tile corridor cycle around that retrochoir.
# O was unused on every earlier floor. P is the binding press, so it stays unused.
# The sheet grows the chevet one column to the east. Cracks that sat on x=22
# move to x=23. The new crack is (23,14). (11,11) through (22,11) are closed
# into the east pier, and (4,1) through (23,1) are closed on the north landing.
# (19,3), (20,3), and (21,3) stay open. With (22,3) still wall, a swing-free
# survey costs 136 oil. (22,3) stays open as one more passage cell, which
# brings the survey to 126. The ordinary floors (2,12) and (11,12) through
# (18,12) are closed as well, so the survey costs 120. (1,12), (1,13), and
# (1,14) stay ordinary walls. (2,1) and (3,1) stay open floor. (19,12) stays
# a crack.
const RETROCHOIR_ROWS: PackedStringArray = [
	"#########################",
	"#S..#####################",
	"#.#####################H#",
	"#H####.................H#",
	"#.####.OOOOOOOOOOOO.###H#",
	"#H####.OOOOOOOOOOOO.###H#",
	"#.####.OOOOOOOOOOOO.###H#",
	"#H####.OOOOOOOOOOOO.###H#",
	"#.####.OOOOOOOOOOOO.###H#",
	"#H####.OOOOOOOOOOOO.###H#",
	"#.####..............###H#",
	"#H........L############H#",
	"###H.H.H.E.########H...H#",
	"#######################H#",
	"#######################H#",
	"#########################",
	"#########################",
	"#########################",
	"#########################",
	"#########################",
	"#########################",
]

# The lady chapel is the 13x6 block of 'M' at columns 7-19, rows 4-9.
# The paid ring is the 42-tile corridor cycle around that chapel.
# M is the next unused letter. The church floors walk backward through unused
# letters (X, V, U, Q, O). N is the font, so M is next. O is the retrochoir,
# P is the binding press, and Q is the chevet.
# The sheet grows the retrochoir one column to the east. Cracks that sat on
# x=23 move to x=24. (19,12) stays. The new crack is (24,15). (11,11) through
# (23,11) start closed into the east pier, and (4,1) through (24,1) are closed
# on the north landing. (2,1) and (3,1) stay open. (19,3) through (22,3) stay
# open. With (23,3) still wall and the south gallery open, a swing-free survey
# costs 142 oil. (23,3) stays open as the next passage cell, which brings the
# survey to 132. Closing (2,12) and (11,12) through (18,12) brings it to 126.
# No other ordinary floor lowers that while the pier stays solid. (19,11) is
# opened so the gallery meets the south ring, which brings the survey to 116.
# (4,12) is then closed, so the survey costs 120. (1,12), (1,13), and (1,14)
# stay ordinary walls. Start, lift, and warden stay on (1,1), (10,11), and (9,12).
const LADY_CHAPEL_ROWS: PackedStringArray = [
	"##########################",
	"#S..######################",
	"#.######################H#",
	"#H####..................H#",
	"#.####.MMMMMMMMMMMMM.###H#",
	"#H####.MMMMMMMMMMMMM.###H#",
	"#.####.MMMMMMMMMMMMM.###H#",
	"#H####.MMMMMMMMMMMMM.###H#",
	"#.####.MMMMMMMMMMMMM.###H#",
	"#H####.MMMMMMMMMMMMM.###H#",
	"#.####...............###H#",
	"#H........L########.####H#",
	"###H#H.H.E.########H....H#",
	"########################H#",
	"########################H#",
	"########################H#",
	"##########################",
	"##########################",
	"##########################",
	"##########################",
	"##########################",
]

# The feretory is the 14x6 block of 'J' at columns 7-20, rows 4-9.
# The paid ring is the 44-tile corridor cycle around that feretory.
# J is the next free letter walking backward from M. L is the lift and K is
# the clock, so neither is free. M stays the lady chapel. O is the retrochoir,
# P is the binding press, Q is the chevet, and N is the font.
# The sheet grows the lady chapel one column to the east. Cracks that sat on
# x=24 move to x=25. (19,12) stays. The new crack is (25,16). (4,1) through
# (25,1) are closed on the north landing. (2,1) stays open. (19,3) through
# (23,3) stay open, and (24,3) is the new passage from the ring to the east
# cracks. With the lady chapel's south-gallery closures and the pier door
# carried forward, a swing-free survey costs 126 oil. Closing the next unused
# south-gallery cell (6,12) raises it to 128, so (6,12) stays open. Opening
# (4,12) brings the survey to 122. Closing (3,1) brings it to 120. (1,12),
# (1,13), and (1,14) stay ordinary walls. Start, lift, and warden stay on
# (1,1), (10,11), and (9,12).
const FERETORY_ROWS: PackedStringArray = [
	"###########################",
	"#S.########################",
	"#.#######################H#",
	"#H####...................H#",
	"#.####.JJJJJJJJJJJJJJ.###H#",
	"#H####.JJJJJJJJJJJJJJ.###H#",
	"#.####.JJJJJJJJJJJJJJ.###H#",
	"#H####.JJJJJJJJJJJJJJ.###H#",
	"#.####.JJJJJJJJJJJJJJ.###H#",
	"#H####.JJJJJJJJJJJJJJ.###H#",
	"#.####................###H#",
	"#H........L########.#####H#",
	"###H.H.H.E.########H.....H#",
	"#########################H#",
	"#########################H#",
	"#########################H#",
	"#########################H#",
	"###########################",
	"###########################",
	"###########################",
	"###########################",
]

# The chantry is the 14x6 block of 'I' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the feretory walks.
# I is the next free letter walking backward from J. H is a crack, so it is
# not free. J stays the feretory. L is the lift, K is the clock, M is the
# lady chapel, O is the retrochoir, P is the binding press, Q is the chevet,
# and N is the font.
# The sheet grows the feretory one column to the east. The shrine, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# Cracks that sat on x=25 stay on x=25. The new crack is (26,16), on the new
# column, immediately east of (25,16). With the feretory's closures carried
# forward, including (6,12) open, (4,12) open, and (3,1) closed, and with
# (2,1) still open, a swing-free survey costs 122 oil. Closing (6,12) raises
# that survey to 126, so (6,12) stays open. No new cell brings the survey to
# 120. Closing a ring tile or the warden's east swing would, and would break
# the sheet. (2,1) is closed so the survey costs 120. (1,12), (1,13), and
# (1,14) stay ordinary walls. Start, lift, and warden stay on (1,1), (10,11),
# and (9,12).
const CHANTRY_ROWS: PackedStringArray = [
	"############################",
	"#S##########################",
	"#.#######################H##",
	"#H####...................H##",
	"#.####.IIIIIIIIIIIIII.###H##",
	"#H####.IIIIIIIIIIIIII.###H##",
	"#.####.IIIIIIIIIIIIII.###H##",
	"#H####.IIIIIIIIIIIIII.###H##",
	"#.####.IIIIIIIIIIIIII.###H##",
	"#H####.IIIIIIIIIIIIII.###H##",
	"#.####................###H##",
	"#H........L########.#####H##",
	"###H.H.H.E.########H.....H##",
	"#########################H##",
	"#########################H##",
	"#########################H##",
	"#########################HH#",
	"############################",
	"############################",
	"############################",
	"############################",
]

# The sacristy is the 14x6 block of 'G' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the chantry walks.
# G is the next free letter walking backward from I. H is a crack, so it is
# not free. I stays the chantry. J stays the feretory. L is the lift, K is
# the clock, M is the lady chapel, O is the retrochoir, P is the binding
# press, Q is the chevet, and N is the font. S and E are the start and the
# warden.
# The sheet grows the chantry one column to the east. The screen, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# Cracks that sat on the chantry stay, except the dead-end (3,12). The new
# crack is (27,16), on the new column, immediately east of (26,16). With the
# chantry's closures carried forward, that single new crack surveys at 122
# oil. No new cell on the added column brings the survey to 120. Closing
# (6,12) or (4,12) raises it, and reopening (2,1) raises it. Closing a ring
# tile or the warden's east swing would bring it to 120 and would break the
# sheet. Closing (3,12) alone returns the survey to 120 but drops the crack
# count. (26,15) is opened as a crack between (25,15) and (26,16), which adds
# the crack back without lengthening the survey, so (3,12) is closed and
# (26,15) is the seam. (1,12), (1,13), and (1,14) stay ordinary walls. Start,
# lift, and warden stay on (1,1), (10,11), and (9,12).
const SACRISTY_ROWS: PackedStringArray = [
	"#############################",
	"#S###########################",
	"#.#######################H###",
	"#H####...................H###",
	"#.####.GGGGGGGGGGGGGG.###H###",
	"#H####.GGGGGGGGGGGGGG.###H###",
	"#.####.GGGGGGGGGGGGGG.###H###",
	"#H####.GGGGGGGGGGGGGG.###H###",
	"#.####.GGGGGGGGGGGGGG.###H###",
	"#H####.GGGGGGGGGGGGGG.###H###",
	"#.####................###H###",
	"#H........L########.#####H###",
	"####.H.H.E.########H.....H###",
	"#########################H###",
	"#########################H###",
	"#########################HH##",
	"#########################HHH#",
	"#############################",
	"#############################",
	"#############################",
	"#############################",
]

# The pyx is the 14x6 block of 'F' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the sacristy walks.
# F is the next free letter walking backward from G. H is a crack, so it is
# not free. G stays the sacristy. I stays the chantry. J stays the feretory.
# L is the lift, K is the clock, M is the lady chapel, O is the retrochoir,
# P is the binding press, Q is the chevet, and N is the font. S and E are the
# start and the warden.
# The sheet grows the sacristy one column to the east. The press, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# The sacristy's closures stay: (3,12) closed, (26,15) a crack, (2,1) and
# (3,1) closed, (6,12) and (4,12) open. The new crack is (28,16), on the new
# column, immediately east of (27,16). With those closures carried forward,
# that single new crack surveys at 122 oil. No new cell brings the survey to
# 120. Closing (6,12) raises it to 126. Closing (4,12) would bring it to 120,
# and so would closing a ring tile or the warden's east swing. (4,12), the
# ring, and the east swing stay open, because another way reaches 120.
# Reopening (2,1) raises the survey. Closing the dead-end crack (25,2) returns
# the survey to 120 and drops the count to 26. (27,15) is opened as a crack
# between (26,15) and (27,16), which adds the crack back without lengthening
# the survey. (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and
# warden stay on (1,1), (10,11), and (9,12).
const PYX_ROWS: PackedStringArray = [
	"##############################",
	"#S############################",
	"#.############################",
	"#H####...................H####",
	"#.####.FFFFFFFFFFFFFF.###H####",
	"#H####.FFFFFFFFFFFFFF.###H####",
	"#.####.FFFFFFFFFFFFFF.###H####",
	"#H####.FFFFFFFFFFFFFF.###H####",
	"#.####.FFFFFFFFFFFFFF.###H####",
	"#H####.FFFFFFFFFFFFFF.###H####",
	"#.####................###H####",
	"#H........L########.#####H####",
	"####.H.H.E.########H.....H####",
	"#########################H####",
	"#########################H####",
	"#########################HHH##",
	"#########################HHHH#",
	"##############################",
	"##############################",
	"##############################",
	"##############################",
]

# The aumbry is the 14x6 block of 'Z' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the pyx walks.
# Z is the next free letter walking backward from F. H is a crack, so it
# is not free. E is the warden. D is the scriptorium desk, C is the choir,
# B is the undercroft trough, and A is the apse. F stays the pyx. G stays
# the sacristy. I stays the chantry. J stays the feretory.
# The sheet grows the pyx one column to the east. The pyx, the ring, the
# warden, the lift, the start, and the 19-step path stay on their cells.
# The pyx's closures stay, except (4,12). (25,2) stays closed. (27,15),
# (26,15), and (28,16) stay cracks. (3,12) and (2,1) stay closed. (6,12)
# stays open. The new crack is (29,16), on the new column, immediately east
# of (28,16). With those closures carried forward, that single new crack
# surveys at 122 oil. No new cell brings the survey to 120. Closing (6,12)
# raises it to 126. Reopening (2,1) raises it. Closing a ring tile or the
# warden's east swing would bring it to 120 and would break the sheet.
# Every other legal cell fails, so (4,12) is closed and the survey is 120.
# (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and warden
# stay on (1,1), (10,11), and (9,12).
const AUMBRY_ROWS: PackedStringArray = [
	"###############################",
	"#S#############################",
	"#.#############################",
	"#H####...................H#####",
	"#.####.ZZZZZZZZZZZZZZ.###H#####",
	"#H####.ZZZZZZZZZZZZZZ.###H#####",
	"#.####.ZZZZZZZZZZZZZZ.###H#####",
	"#H####.ZZZZZZZZZZZZZZ.###H#####",
	"#.####.ZZZZZZZZZZZZZZ.###H#####",
	"#H####.ZZZZZZZZZZZZZZ.###H#####",
	"#.####................###H#####",
	"#H........L########.#####H#####",
	"#####H.H.E.########H.....H#####",
	"#########################H#####",
	"#########################H#####",
	"#########################HHH###",
	"#########################HHHHH#",
	"###############################",
	"###############################",
	"###############################",
	"###############################",
]

# The piscina is the 14x6 block of '@' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the aumbry walks.
# Y is the bell, so it is not free. Walking backward from Z, every letter
# is already bound: Z is the aumbry, X the crossing, W the well, V the
# transept, U the ambulatory, T the chart, S the start, R the reliquary
# and the rood, Q the chevet, P the binding, O the retrochoir, N the font,
# M the lady chapel, L the lift, K the clock, J the feretory, I the chantry,
# H a crack, G the sacristy, F the pyx, E the warden, D the scriptorium,
# C the choir, B the undercroft, and A the apse. The next free single
# survey glyph, walking backward past A, is '@'.
# The sheet grows the aumbry one column to the east. The aumbry, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# The aumbry's closures stay. (4,12), (25,2), (3,12), (2,1), and (3,1) stay
# closed. (6,12) stays open. (29,16), (28,16), (27,15), and (26,15) stay
# cracks. The new crack is (30,16), on the new column, immediately east of
# (29,16). With those closures carried forward, that single new crack
# surveys at 122 oil. No new cell brings the survey to 120. Closing (6,12)
# raises it to 126. Reopening (2,1) or (4,12) raises it. Closing a ring tile
# or the warden's east swing would bring it to 120 and would break the sheet.
# Every other previously open cell surveys at 132 or more. The west swing
# surveys at 121. Closing the dead-end crack (5,12) returns the survey to
# 120 and drops the count to 28 cracks. Opening (28,15) as a crack puts the
# count back to 29 without adding oil, so (5,12) is closed and (28,15) is
# the seam. (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and
# warden stay on (1,1), (10,11), and (9,12).
const PISCINA_ROWS: PackedStringArray = [
	"################################",
	"#S##############################",
	"#.##############################",
	"#H####...................H######",
	"#.####.@@@@@@@@@@@@@@.###H######",
	"#H####.@@@@@@@@@@@@@@.###H######",
	"#.####.@@@@@@@@@@@@@@.###H######",
	"#H####.@@@@@@@@@@@@@@.###H######",
	"#.####.@@@@@@@@@@@@@@.###H######",
	"#H####.@@@@@@@@@@@@@@.###H######",
	"#.####................###H######",
	"#H........L########.#####H######",
	"######.H.E.########H.....H######",
	"#########################H######",
	"#########################H######",
	"#########################HHHH###",
	"#########################HHHHHH#",
	"################################",
	"################################",
	"################################",
	"################################",
]

# The sedilia is the 14x6 block of '?' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the piscina walks.
# '?' is the next free glyph walking backward from '@'. '@' is the piscina.
# H is a crack. Every letter A-Z is already bound, and '@' is bound.
# The sheet grows the piscina one column to the east. The piscina, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# The piscina's closures stay. (5,12), (4,12), (25,2), (3,12), (2,1), and
# (3,1) stay closed. (30,16), (29,16), (28,16), (28,15), (27,15), and (26,15)
# stay cracks. The new crack is (31,16), on the new column, immediately east
# of (30,16). With those closures carried forward, that single new crack
# surveys at 122 oil. No new cell brings the survey to 120. Reopening (2,1)
# or (5,12) surveys at 124. Reopening (4,12) surveys at 132. Closing a ring
# tile or the warden's east swing would bring the survey to 120 and would
# break the sheet. The west swing surveys at 121. Every other previously
# open cell surveys at 132. Closing (6,12) is the only remaining cell that
# returns the survey to 120, and it keeps all thirty cracks, so (6,12) is
# closed. (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and
# warden stay on (1,1), (10,11), and (9,12).
const SEDILIA_ROWS: PackedStringArray = [
	"#################################",
	"#S###############################",
	"#.###############################",
	"#H####...................H#######",
	"#.####.??????????????.###H#######",
	"#H####.??????????????.###H#######",
	"#.####.??????????????.###H#######",
	"#H####.??????????????.###H#######",
	"#.####.??????????????.###H#######",
	"#H####.??????????????.###H#######",
	"#.####................###H#######",
	"#H........L########.#####H#######",
	"#######H.E.########H.....H#######",
	"#########################H#######",
	"#########################H#######",
	"#########################HHHH####",
	"#########################HHHHHHH#",
	"#################################",
	"#################################",
	"#################################",
	"#################################",
]


# The credence is the 14x6 block of '>' at columns 7-20, rows 4-9.
# The paid ring is the same 44-tile corridor cycle the sedilia walks.
# '>' is the next free glyph walking backward from '?'. '?' is the sedilia
# and '@' is the piscina. H is a crack. '=' is the crypt, so it is not free.
# The sheet grows the sedilia one column to the east. The sedilia, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# The sedilia's closures stay. (6,12), (5,12), (4,12), (25,2), (3,12), (2,1),
# and (3,1) stay closed. (31,16), (30,16), (29,16), (28,16), (28,15), (27,15),
# and (26,15) stay cracks. The new crack is (32,16), on the new column,
# immediately east of (31,16). No crack is closed. With those closures carried
# forward, that single new crack surveys at 122 oil, with 70 corridors and
# 31 cracks. No other previously open cell brings the survey to 120. Reopening
# (2,1) or (6,12) surveys at 124. Reopening (5,12) surveys at 130. Reopening
# (4,12) surveys at 132. The west swing surveys at 121. Closing (22,3) surveys
# at 132. A ring tile would bring the survey to 120 and would break the paid
# ring, so the ring stays open. The east swing (10,12) is the remaining cell
# that returns the survey to 120 and keeps every crack, so (10,12) is closed.
# (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and warden stay
# on (1,1), (10,11), and (9,12).
const CREDENCE_ROWS: PackedStringArray = [
	"##################################",
	"#S################################",
	"#.################################",
	"#H####...................H########",
	"#.####.>>>>>>>>>>>>>>.###H########",
	"#H####.>>>>>>>>>>>>>>.###H########",
	"#.####.>>>>>>>>>>>>>>.###H########",
	"#H####.>>>>>>>>>>>>>>.###H########",
	"#.####.>>>>>>>>>>>>>>.###H########",
	"#H####.>>>>>>>>>>>>>>.###H########",
	"#.####................###H########",
	"#H........L########.#####H########",
	"#######H.E#########H.....H########",
	"#########################H########",
	"#########################H########",
	"#########################HHHH#####",
	"#########################HHHHHHHH#",
	"##################################",
	"##################################",
	"##################################",
	"##################################",
]

# The reredos is the 14x6 block of '<' at columns 7-20, rows 4-9.
# '<' is the next free glyph walking backward from '>'. '>' is the credence,
# '?' is the sedilia, and '@' is the piscina. '=' is the crypt, so it is not free.
# '<' is unused, and an unknown glyph inks as one wall.
# The sheet grows the credence one column to the east. The credence, the ring,
# the warden, the lift, the start, and the 19-step path stay on their cells.
# The credence's closures stay. (10,12), (6,12), (5,12), (4,12), (25,2), (3,12),
# (2,1), and (3,1) stay closed. (32,16), (31,16), (30,16), (29,16), (28,16),
# (28,15), (27,15), and (26,15) stay cracks. The new crack is (33,16), on the
# new column, immediately east of (32,16). No crack is closed. With those
# closures carried forward, that single new crack surveys at 122 oil, with
# 69 corridors and 32 cracks. No new cell brings the survey to 120. Reopening
# (2,1) or (6,12) or (10,12) surveys at 124. Reopening (5,12) surveys at 130.
# Reopening (4,12) surveys at 132. The west swing surveys at 121. Closing
# (22,3) surveys at 132. The only cells that return the survey to 120 are the
# ring tiles (21,4), (7,10), and (9,10). (21,4) and (7,10) stay open. (9,10)
# is closed so the survey is 120. The ring leaves that one cell and steps
# through (8,11), (9,11), and the lift, so the ring still pays.
# (1,12), (1,13), and (1,14) stay ordinary walls. Start, lift, and warden stay
# on (1,1), (10,11), and (9,12).
const REREDOS_ROWS: PackedStringArray = [
	"###################################",
	"#S#################################",
	"#.#################################",
	"#H####...................H#########",
	"#.####.<<<<<<<<<<<<<<.###H#########",
	"#H####.<<<<<<<<<<<<<<.###H#########",
	"#.####.<<<<<<<<<<<<<<.###H#########",
	"#H####.<<<<<<<<<<<<<<.###H#########",
	"#.####.<<<<<<<<<<<<<<.###H#########",
	"#H####.<<<<<<<<<<<<<<.###H#########",
	"#.####...#............###H#########",
	"#H........L########.#####H#########",
	"#######H.E#########H.....H#########",
	"#########################H#########",
	"#########################H#########",
	"#########################HHHH######",
	"#########################HHHHHHHHH#",
	"###################################",
	"###################################",
	"###################################",
	"###################################",
]

# The predella is the 14x6 block of '[' at columns 7-20, rows 4-9.
# '[' is the next free glyph after '<'. '<' is the reredos, '>' is the
# credence, '?' is the sedilia, and '=' is the crypt. '[' is unused, and an
# unknown glyph inks as one wall.
# The sheet grows the reredos one column east. That new column stays wall.
# The reredos, the warden, the lift, the start, and the 19-step path stay on
# their cells. (10,12), (6,12), (5,12), (4,12), (25,2), (3,12), (2,1), (3,1),
# and (9,10) stay closed. (8,12) stays open. (33,16) stays a crack. The new
# crack is (29,15), immediately east of (28,15). A crack on the new column,
# such as (34,16), surveys at 122 oil with 68 corridors and 33 cracks. Closing
# (8,10), the only ring tile that can be stepped around on corridors that are
# already open, leaves that survey at 122. (21,4) would return it to 120, and
# (21,4) stays open. (10,10) and (20,10) also return particular cracks to 120,
# and each of those closures breaks the surrounding cycle, so the ring cannot
# step around them. (29,15) is visited by the existing tour without raising
# the oil, so the crack alone surveys at 120 with 68 corridors and 33 cracks.
# Closing (8,10) keeps that survey at 120. The ring leaves (8,10) and steps
# through (7,11), and it still leaves (9,10). (21,4) and (7,10) stay open.
# (1,12), (1,13), and (1,14) stay ordinary walls.
const PREDELLA_ROWS: PackedStringArray = [
	"####################################",
	"#S##################################",
	"#.##################################",
	"#H####...................H##########",
	"#.####.[[[[[[[[[[[[[[.###H##########",
	"#H####.[[[[[[[[[[[[[[.###H##########",
	"#.####.[[[[[[[[[[[[[[.###H##########",
	"#H####.[[[[[[[[[[[[[[.###H##########",
	"#.####.[[[[[[[[[[[[[[.###H##########",
	"#H####.[[[[[[[[[[[[[[.###H##########",
	"#.####..##............###H##########",
	"#H........L########.#####H##########",
	"#######H.E#########H.....H##########",
	"#########################H##########",
	"#########################H##########",
	"#########################HHHHH######",
	"#########################HHHHHHHHH##",
	"####################################",
	"####################################",
	"####################################",
	"####################################",
]

# The dossal is the 14x6 block of '{' at columns 7-20, rows 4-9.
# '{' is the next free glyph after '['. '[' is the predella, '<' is the
# reredos, '>' is the credence, '?' is the sedilia, and '=' is the crypt.
# '{' is unused, and an unknown glyph inks as one wall.
# The sheet grows the predella one column east. That new column stays wall.
# The predella, the warden, the lift, the start, and the 19-step path stay on
# their cells. (10,12), (6,12), (5,12), (4,12), (25,2), (3,12), (2,1), (3,1),
# (9,10), and (8,10) stay closed. (8,12) stays open. (29,15) and (33,16) stay
# cracks. The new crack is (30,15), immediately east of (29,15). No off-tour
# crack can be returned to 120 by a ring closure the ring can step around
# while (21,4) and (7,10) stay open. (7,10) is the only ring tile with a
# corridor detour already open, through (6,11). Closing it on a new-column
# crack such as (34,16) surveys at 120, and (7,10) stays open. (21,4) would
# also return that crack to 120, and it stays open. Closing (10,10) and
# opening (11,11) lets the ring step around (10,10) through (11,11) and the
# lift, and that pair does not change the oil. (30,15) is visited by the
# existing tour, so the crack alone surveys at 120 with 67 corridors and 34
# cracks. The closure and the opening keep that survey at 120. An off-tour
# crack such as (34,16), with (10,10) closed and (11,11) open, stays at 122.
# (24,13) and (26,14) are also absorbed by the tour and stay walls. The ring
# still steps around (8,10) through (7,11) and around (9,10) through (8,11),
# (9,11), and the lift. (21,4) and (7,10) stay open. (1,12), (1,13), and
# (1,14) stay ordinary walls.
const DOSSAL_ROWS: PackedStringArray = [
	"#####################################",
	"#S###################################",
	"#.###################################",
	"#H####...................H###########",
	"#.####.{{{{{{{{{{{{{{.###H###########",
	"#H####.{{{{{{{{{{{{{{.###H###########",
	"#.####.{{{{{{{{{{{{{{.###H###########",
	"#H####.{{{{{{{{{{{{{{.###H###########",
	"#.####.{{{{{{{{{{{{{{.###H###########",
	"#H####.{{{{{{{{{{{{{{.###H###########",
	"#.####..###...........###H###########",
	"#H........L.#######.#####H###########",
	"#######H.E#########H.....H###########",
	"#########################H###########",
	"#########################H###########",
	"#########################HHHHHH######",
	"#########################HHHHHHHHH###",
	"#####################################",
	"#####################################",
	"#####################################",
	"#####################################",
]

# The retable is the 14x6 block of ']' at columns 7-20, rows 4-9.
# ']' is the next free glyph after '{'. '{' is the dossal, '[' is the
# predella, '<' is the reredos, '>' is the credence, '?' is the sedilia,
# and '=' is the crypt. ']' is unused, and an unknown glyph inks as one wall.
# The sheet grows the dossal one column east. That new column stays wall.
# The dossal, the warden, the lift, the start, and the 19-step path stay on
# their cells. (10,10) stays closed and (11,11) stays open, so the ring still
# steps around (10,10) through (11,11) and the lift. (8,10) and (9,10) stay
# closed. (8,12) stays open. (10,12) stays closed. (21,4) and (7,10) stay
# open. (30,15) and (33,16) stay cracks. The new crack is (31,15), the wall
# immediately east of (30,15). The existing tour already visits it, so adding
# only that crack surveys at 120 oil with 67 corridors and 35 cracks.
# (24,13) and (26,14) do the same and stay walls. An off-tour crack such as
# (34,16) surveys at 122 while (21,4) and (7,10) stay open. Closing either of
# those would return that survey to 120, and both stay open. (1,12), (1,13),
# and (1,14) stay ordinary walls.
const RETABLE_ROWS: PackedStringArray = [
	"######################################",
	"#S####################################",
	"#.####################################",
	"#H####...................H############",
	"#.####.]]]]]]]]]]]]]].###H############",
	"#H####.]]]]]]]]]]]]]].###H############",
	"#.####.]]]]]]]]]]]]]].###H############",
	"#H####.]]]]]]]]]]]]]].###H############",
	"#.####.]]]]]]]]]]]]]].###H############",
	"#H####.]]]]]]]]]]]]]].###H############",
	"#.####..###...........###H############",
	"#H........L.#######.#####H############",
	"#######H.E#########H.....H############",
	"#########################H############",
	"#########################H############",
	"#########################HHHHHHH######",
	"#########################HHHHHHHHH####",
	"######################################",
	"######################################",
	"######################################",
	"######################################",
]

# The tester is the 14x6 block of '}' at columns 7-20, rows 4-9.
# '}' is the next free glyph after ']'. ']' is the retable, '{' is the
# dossal, '[' is the predella, '<' is the reredos, '>' is the credence,
# '?' is the sedilia, and '=' is the crypt. '}' is unused, and an unknown
# glyph inks as one wall.
# The sheet grows the retable one column east. That new column stays wall.
# The retable, the warden, the lift, the start, and the 19-step path stay on
# their cells. (10,10) stays closed and (11,11) stays open, so the ring still
# steps around (10,10) through (11,11) and the lift. (8,10) and (9,10) stay
# closed. (8,12) stays open. (10,12) stays closed. (21,4) and (7,10) stay
# open. There is no new closure. (31,15) and (33,16) stay cracks. The new
# crack is (32,15), the wall immediately east of (31,15). The existing tour
# already visits it, so adding only that crack surveys at 120 oil with 67
# corridors and 36 cracks. (24,13) and (26,14) do the same and stay walls.
# An off-tour crack such as (34,16) surveys at 122 while (21,4) and (7,10)
# stay open. Closing either of those would return that survey to 120, and
# both stay open. (1,12), (1,13), and (1,14) stay ordinary walls.
const TESTER_ROWS: PackedStringArray = [
	"#######################################",
	"#S#####################################",
	"#.#####################################",
	"#H####...................H#############",
	"#.####.}}}}}}}}}}}}}}.###H#############",
	"#H####.}}}}}}}}}}}}}}.###H#############",
	"#.####.}}}}}}}}}}}}}}.###H#############",
	"#H####.}}}}}}}}}}}}}}.###H#############",
	"#.####.}}}}}}}}}}}}}}.###H#############",
	"#H####.}}}}}}}}}}}}}}.###H#############",
	"#.####..###...........###H#############",
	"#H........L.#######.#####H#############",
	"#######H.E#########H.....H#############",
	"#########################H#############",
	"#########################H#############",
	"#########################HHHHHHHH######",
	"#########################HHHHHHHHH#####",
	"#######################################",
	"#######################################",
	"#######################################",
	"#######################################",
]

# The riddel is the 14x6 block of '~' at columns 7-20, rows 4-9.
# '~' is the next free glyph after '}'. '}' is the tester, ']' is the
# retable, '{' is the dossal, '[' is the predella, '<' is the reredos,
# '>' is the credence, '?' is the sedilia, and '=' is the crypt. '~' is
# unused, and an unknown glyph inks as one wall.
# The sheet grows the tester one column east. That new column stays wall.
# The tester, the warden, the lift, the start, and the 19-step path stay on
# their cells. (10,10) stays closed and (11,11) stays open, so the ring still
# steps around (10,10) through (11,11) and the lift. (8,10) and (9,10) stay
# closed. (8,12) stays open. (10,12) stays closed. (21,4) and (7,10) stay
# open. There is no new closure. (32,15) and (33,16) stay cracks. The new
# crack is (33,15), the wall immediately east of (32,15). The existing tour
# already visits it, so adding only that crack surveys at 120 oil with 67
# corridors and 37 cracks. (24,13) and (26,14) do the same and stay walls.
# An off-tour crack such as (34,16) surveys at 122 while (21,4) and (7,10)
# stay open. Closing either of those would return that survey to 120, and
# both stay open. (1,12), (1,13), and (1,14) stay ordinary walls.
const RIDDEL_ROWS: PackedStringArray = [
	"########################################",
	"#S######################################",
	"#.######################################",
	"#H####...................H##############",
	"#.####.~~~~~~~~~~~~~~.###H##############",
	"#H####.~~~~~~~~~~~~~~.###H##############",
	"#.####.~~~~~~~~~~~~~~.###H##############",
	"#H####.~~~~~~~~~~~~~~.###H##############",
	"#.####.~~~~~~~~~~~~~~.###H##############",
	"#H####.~~~~~~~~~~~~~~.###H##############",
	"#.####..###...........###H##############",
	"#H........L.#######.#####H##############",
	"#######H.E#########H.....H##############",
	"#########################H##############",
	"#########################H##############",
	"#########################HHHHHHHHH######",
	"#########################HHHHHHHHH######",
	"########################################",
	"########################################",
	"########################################",
	"########################################",
]

# The frontal is the 14x6 block of '!' at columns 7-20, rows 4-9.
# '!' is the next free glyph after '~'. Space is the next code point, and
# it is unused, but it is not a distinct mark. '!' is unused, and an unknown
# glyph inks as one wall. '~' is the riddel, '}' is the tester, ']' is the
# retable, '{' is the dossal, '[' is the predella, '<' is the reredos,
# '>' is the credence, '?' is the sedilia, and '=' is the crypt.
# The sheet grows the riddel one column east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (34,15) is the wall immediately east of (33,15). It is not on the existing
# tour: adding only that crack surveys at 122 oil. There is no on-tour wall
# east of (33,15). (24,13), (26,14), and (8,10) are the remaining on-tour
# walls and stay walls. Closing (7,10) returns that survey to 120. (6,11) is
# already open, so the ring steps around (7,10) through (6,11). (21,4) stays
# open. Closing (21,4) would also return the survey to 120, and it has no
# corridor detour. (10,10) stays closed and (11,11) stays open. (8,10) and
# (9,10) stay closed. (8,12) stays open. (10,12) stays closed. An off-tour
# crack such as (34,16) surveys at 122 while (21,4) and (7,10) stay open.
# (33,15) and (33,16) stay cracks. (1,12), (1,13), and (1,14) stay ordinary walls.
const FRONTAL_ROWS: PackedStringArray = [
	"#########################################",
	"#S#######################################",
	"#.#######################################",
	"#H####...................H###############",
	"#.####.!!!!!!!!!!!!!!.###H###############",
	"#H####.!!!!!!!!!!!!!!.###H###############",
	"#.####.!!!!!!!!!!!!!!.###H###############",
	"#H####.!!!!!!!!!!!!!!.###H###############",
	"#.####.!!!!!!!!!!!!!!.###H###############",
	"#H####.!!!!!!!!!!!!!!.###H###############",
	"#.####.####...........###H###############",
	"#H........L.#######.#####H###############",
	"#######H.E#########H.....H###############",
	"#########################H###############",
	"#########################H###############",
	"#########################HHHHHHHHHH######",
	"#########################HHHHHHHHH#######",
	"#########################################",
	"#########################################",
	"#########################################",
	"#########################################",
]

# The pall is the 14x6 block of '"' at columns 7-20, rows 4-9.
# '"' is the next mark after '!'. Space was the code point before '!' and was
# skipped because it is not a distinct mark. '"' is unused, and an unknown
# glyph inks as one wall. '!' is the frontal.
# The sheet grows the frontal one column east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (35,15) is the wall immediately east of (34,15). It is not on the tour:
# adding only that crack surveys at 122 oil. Closing (21,4) returns the survey
# to 120 oil and the same 19 steps. It is the only such cell. (21,4) cannot
# stay open. (20,4) is the pall and (22,4) is a wall, so there is no
# already-open corridor detour. The recorded walk is the frontal ring without
# (21,4), open between (21,3) and (21,5). (6,11) stays open. (10,10) stays
# closed and (11,11) stays open. (7,10), (8,10), and (9,10) stay closed.
# (8,12) stays open. (10,12) stays closed.
const PALL_ROWS: PackedStringArray = [
	'##########################################',
	'#S########################################',
	'#.########################################',
	'#H####...................H################',
	'#.####.""""""""""""""####H################',
	'#H####."""""""""""""".###H################',
	'#.####."""""""""""""".###H################',
	'#H####."""""""""""""".###H################',
	'#.####."""""""""""""".###H################',
	'#H####."""""""""""""".###H################',
	'#.####.####...........###H################',
	'#H........L.#######.#####H################',
	'#######H.E#########H.....H################',
	'#########################H################',
	'#########################H################',
	'#########################HHHHHHHHHHH######',
	'#########################HHHHHHHHH########',
	'##########################################',
	'##########################################',
	'##########################################',
	'##########################################',
]

# The herse is the 14x6 block of '$' at columns 7-20, rows 4-9.
# '#' is the wall mark and is already used. '$' is the next mark, it is unused,
# and an unknown glyph inks as one wall. '"' is the pall.
# The sheet grows the pall one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (36,15) is the wall immediately east of (35,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,4) stays closed. Closing
# (21,5) returns the survey to 120 oil and the same 19 steps. It is the only
# such cell. (21,4) and (22,5) are walls and (20,5) is the pall, so there is
# no already-open corridor detour. The recorded walk drops (21,5) and is open
# between (21,3) and (21,6). (6,11) stays open. (10,10) stays closed and
# (11,11) stays open.
const HERSE_ROWS: PackedStringArray = [
	"###########################################",
	"#S#########################################",
	"#.#########################################",
	"#H####...................H#################",
	"#.####.$$$$$$$$$$$$$$####H#################",
	"#H####.$$$$$$$$$$$$$$####H#################",
	"#.####.$$$$$$$$$$$$$$.###H#################",
	"#H####.$$$$$$$$$$$$$$.###H#################",
	"#.####.$$$$$$$$$$$$$$.###H#################",
	"#H####.$$$$$$$$$$$$$$.###H#################",
	"#.####.####...........###H#################",
	"#H........L.#######.#####H#################",
	"#######H.E#########H.....H#################",
	"#########################H#################",
	"#########################H#################",
	"#########################HHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########",
	"###########################################",
	"###########################################",
	"###########################################",
	"###########################################",
]

# The catafalque is the 14x6 block of '%' at columns 7-20, rows 4-9.
# '%' is unused, and an unknown glyph inks as one wall. '$' is the herse.
# The sheet grows the herse one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (37,15) is the wall immediately east of (36,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,5) and (21,4) stay closed.
# Closing (21,6) returns the survey to 120 oil and the same 19 steps. It is
# the only such cell. (21,5) and (22,6) are walls and (20,6) is the herse, so
# there is no already-open corridor detour. The recorded walk drops (21,6)
# and is open between (21,3) and (21,7). (6,11) stays open. (10,10) stays
# closed and (11,11) stays open.
const CATAFALQUE_ROWS: PackedStringArray = [
	"############################################",
	"#S##########################################",
	"#.##########################################",
	"#H####...................H##################",
	"#.####.%%%%%%%%%%%%%%####H##################",
	"#H####.%%%%%%%%%%%%%%####H##################",
	"#.####.%%%%%%%%%%%%%%####H##################",
	"#H####.%%%%%%%%%%%%%%.###H##################",
	"#.####.%%%%%%%%%%%%%%.###H##################",
	"#H####.%%%%%%%%%%%%%%.###H##################",
	"#.####.####...........###H##################",
	"#H........L.#######.#####H##################",
	"#######H.E#########H.....H##################",
	"#########################H##################",
	"#########################H##################",
	"#########################HHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########",
	"############################################",
	"############################################",
	"############################################",
	"############################################",
]

# The bier is the 14x6 block of '&' at columns 7-20, rows 4-9.
# '&' is unused, and an unknown glyph inks as one wall. '%' is the catafalque.
# The sheet grows the catafalque one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (38,15) is the wall immediately east of (37,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,6), (21,5), and (21,4) stay
# closed. Closing (21,7) returns the survey to 120 oil and the same 19 steps.
# It is the only such cell. (21,6) and (22,7) are walls and (20,7) is the
# catafalque, so there is no already-open corridor detour. The recorded walk
# drops (21,7) and is open between (21,3) and (21,8). (6,11) stays open.
# (10,10) stays closed and (11,11) stays open.
const BIER_ROWS: PackedStringArray = [
	"#############################################",
	"#S###########################################",
	"#.###########################################",
	"#H####...................H###################",
	"#.####.&&&&&&&&&&&&&&####H###################",
	"#H####.&&&&&&&&&&&&&&####H###################",
	"#.####.&&&&&&&&&&&&&&####H###################",
	"#H####.&&&&&&&&&&&&&&####H###################",
	"#.####.&&&&&&&&&&&&&&.###H###################",
	"#H####.&&&&&&&&&&&&&&.###H###################",
	"#.####.####...........###H###################",
	"#H........L.#######.#####H###################",
	"#######H.E#########H.....H###################",
	"#########################H###################",
	"#########################H###################",
	"#########################HHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########",
	"#############################################",
	"#############################################",
	"#############################################",
	"#############################################",
]

# The cerecloth is the 14x6 block of "'" at columns 7-20, rows 4-9.
# "'" is unused, and an unknown glyph inks as one wall. '&' is the bier.
# The sheet grows the bier one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (39,15) is the wall immediately east of (38,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,7), (21,6), (21,5), and
# (21,4) stay closed. Closing (21,8) returns the survey to 120 oil and the
# same 19 steps. It is the only such cell. (21,7) and (22,8) are walls and
# (20,8) is the bier, so there is no already-open corridor detour. The
# recorded walk drops (21,8) and is open between (21,3) and (21,9). (6,11)
# stays open. (10,10) stays closed and (11,11) stays open.
const CERECLOTH_ROWS: PackedStringArray = [
	"##############################################",
	"#S############################################",
	"#.############################################",
	"#H####...................H####################",
	"#.####.''''''''''''''####H####################",
	"#H####.''''''''''''''####H####################",
	"#.####.''''''''''''''####H####################",
	"#H####.''''''''''''''####H####################",
	"#.####.''''''''''''''####H####################",
	"#H####.''''''''''''''.###H####################",
	"#.####.####...........###H####################",
	"#H........L.#######.#####H####################",
	"#######H.E#########H.....H####################",
	"#########################H####################",
	"#########################H####################",
	"#########################HHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############",
	"##############################################",
	"##############################################",
	"##############################################",
	"##############################################",
]

# The hearse is the 14x6 block of '(' at columns 7-20, rows 4-9.
# '(' is unused, and an unknown glyph inks as one wall. "'" is the cerecloth.
# The sheet grows the cerecloth one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (40,15) is the wall immediately east of (39,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,8), (21,7), (21,6), (21,5),
# and (21,4) stay closed. Closing (21,9) returns the survey to 120 oil and the
# same 19 steps. It is the only such cell. (21,8) and (22,9) are walls and
# (20,9) is the cerecloth, so there is no already-open corridor detour. The
# recorded walk drops (21,9) and is open between (21,3) and (21,10). (6,11)
# stays open. (10,10) stays closed and (11,11) stays open.
const HEARSE_ROWS: PackedStringArray = [
	"###############################################",
	"#S#############################################",
	"#.#############################################",
	"#H####...................H#####################",
	"#.####.((((((((((((((####H#####################",
	"#H####.((((((((((((((####H#####################",
	"#.####.((((((((((((((####H#####################",
	"#H####.((((((((((((((####H#####################",
	"#.####.((((((((((((((####H#####################",
	"#H####.((((((((((((((####H#####################",
	"#.####.####...........###H#####################",
	"#H........L.#######.#####H#####################",
	"#######H.E#########H.....H#####################",
	"#########################H#####################",
	"#########################H#####################",
	"#########################HHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############",
	"###############################################",
	"###############################################",
	"###############################################",
	"###############################################",
]

# The shroud is the 14x6 block of ')' at columns 7-20, rows 4-9.
# ')' is unused, and an unknown glyph inks as one wall. '(' is the hearse.
# The sheet grows the hearse one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (41,15) is the wall immediately east of (40,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,9) through (21,4) stay closed.
# Closing (21,10) returns the survey to 120 oil and the same 19 steps. No new
# cell is opened. (22,10), (21,11), and (21,9) are walls. The recorded walk
# drops (21,10) and continues through the already-open (20,10). It is open
# between (21,3) and (20,10). (6,11) stays open. (10,10) stays closed and
# (11,11) stays open.
const SHROUD_ROWS: PackedStringArray = [
	"################################################",
	"#S##############################################",
	"#.##############################################",
	"#H####...................H######################",
	"#.####.))))))))))))))####H######################",
	"#H####.))))))))))))))####H######################",
	"#.####.))))))))))))))####H######################",
	"#H####.))))))))))))))####H######################",
	"#.####.))))))))))))))####H######################",
	"#H####.))))))))))))))####H######################",
	"#.####.####..........####H######################",
	"#H........L.#######.#####H######################",
	"#######H.E#########H.....H######################",
	"#########################H######################",
	"#########################H######################",
	"#########################HHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############",
	"################################################",
	"################################################",
	"################################################",
	"################################################",
]

# The pyre is the 14x6 block of ',' at columns 7-20, rows 4-9.
# '*' is the cistern pit and '+' is the cloister garth, so both are taken.
# ',' is unused, and an unknown glyph inks as one wall. ')' is the shroud.
# '(' is the hearse. The sheet grows the shroud one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay on their cells.
# (42,15) is the wall immediately east of (41,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,10) through (21,4) stay closed.
# (21,11) and (22,10) stay walls. Closing (20,10) returns the survey to 120 oil
# and the same 19 steps. No new cell is opened. (21,10), (20,11), and (20,9)
# are walls. The recorded walk drops (20,10) and continues through the
# already-open (19,10). It is open between (21,3) and (19,10). (6,11) stays
# open. (10,10) stays closed and (11,11) stays open.
const PYRE_ROWS: PackedStringArray = [
	"#################################################",
	"#S###############################################",
	"#.###############################################",
	"#H####...................H#######################",
	"#.####.,,,,,,,,,,,,,,####H#######################",
	"#H####.,,,,,,,,,,,,,,####H#######################",
	"#.####.,,,,,,,,,,,,,,####H#######################",
	"#H####.,,,,,,,,,,,,,,####H#######################",
	"#.####.,,,,,,,,,,,,,,####H#######################",
	"#H####.,,,,,,,,,,,,,,####H#######################",
	"#.####.####.........#####H#######################",
	"#H........L.#######.#####H#######################",
	"#######H.E#########H.....H#######################",
	"#########################H#######################",
	"#########################H#######################",
	"#########################HHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############",
	"#################################################",
	"#################################################",
	"#################################################",
	"#################################################",
]


# The cenotaph is the 14x6 block of ';' at columns 7-20, rows 4-9.
# '.' is the corridor mark, so it cannot ink a wall. ';' is unused and inks as one wall.
# ',' stays the pyre. '*' stays the cistern pit. '+' stays the cloister garth.
# ')' stays the shroud. '(' stays the hearse. The sheet grows the pyre one cell east.
# That new column stays wall. The warden, the lift, the start, and the 19-step path stay.
# (43,15) is the wall immediately east of (42,15). It is not on the tour:
# adding only that crack surveys at 122 oil. (21,10) through (21,4) stay closed.
# (20,10) stays closed. (21,11) and (22,10) stay walls. (20,11) and (20,9) stay walls.
# Closing (19,10) alone surveys at 176 oil, because (19,11) is open and (19,12) is a crack.
# Opening (18,11) is the smallest detour that restores the same 19 steps.
# The survey is 122 oil: the new crack is still a leaf, and the detour matches the closed cell.
# The recorded walk drops (19,10) and is open between (21,3) and (18,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const CENOTAPH_ROWS: PackedStringArray = [
	"##################################################",
	"#S################################################",
	"#.################################################",
	"#H####...................H########################",
	"#.####.;;;;;;;;;;;;;;####H########################",
	"#H####.;;;;;;;;;;;;;;####H########################",
	"#.####.;;;;;;;;;;;;;;####H########################",
	"#H####.;;;;;;;;;;;;;;####H########################",
	"#.####.;;;;;;;;;;;;;;####H########################",
	"#H####.;;;;;;;;;;;;;;####H########################",
	"#.####.####........######H########################",
	"#H........L.######..#####H########################",
	"#######H.E#########H.....H########################",
	"#########################H########################",
	"#########################H########################",
	"#########################HHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################",
	"##################################################",
	"##################################################",
	"##################################################",
	"##################################################",
]


# The winding is the 14x6 block of ':' at columns 7-20, rows 4-9.
# ';' stays the cenotaph. ':' is unused and inks as one wall.
# '.' stays the corridor mark. ',' stays the pyre. The sheet grows the cenotaph one cell east.
# That new column stays wall. The warden, the lift, the start, and the 19-step path stay.
# (44,15) is the wall immediately east of (43,15). It is not on the tour:
# adding only that crack surveys at 124 oil. (21,10) through (21,4) stay closed.
# (20,10) and (19,10) stay closed. (21,11) and (22,10) stay walls. (18,11) stays open.
# Closing (18,10) alone surveys at 178 oil, because (18,11) and (17,10) are open.
# Opening (17,11) is the smallest detour that restores the same 19 steps.
# The survey is 124 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening cancels that oil while the path stays 19 steps.
# The recorded walk drops (18,10) and is open between (21,3) and (17,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const WINDING_ROWS: PackedStringArray = [
	"###################################################",
	"#S#################################################",
	"#.#################################################",
	"#H####...................H#########################",
	"#.####.::::::::::::::####H#########################",
	"#H####.::::::::::::::####H#########################",
	"#.####.::::::::::::::####H#########################",
	"#H####.::::::::::::::####H#########################",
	"#.####.::::::::::::::####H#########################",
	"#H####.::::::::::::::####H#########################",
	"#.####.####.......#######H#########################",
	"#H........L.#####...#####H#########################",
	"#######H.E#########H.....H#########################",
	"#########################H#########################",
	"#########################H#########################",
	"#########################HHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################",
	"###################################################",
	"###################################################",
	"###################################################",
	"###################################################",
]


# The charnel is the 14x6 block of '-' at columns 7-20, rows 4-9.
# Apostrophe stays the cerecloth. Quotation mark stays the pall. Hyphen is unused and inks as one wall.
# ':' stays the winding. ';' stays the cenotaph. The sheet grows the winding one cell east.
# That new column stays wall. The warden, the lift, the start, and the 19-step path stay.
# (45,15) is the wall immediately east of (44,15). It is not on the tour:
# adding only that crack surveys at 126 oil. (21,10) through (21,4) stay closed.
# (20,10), (19,10), and (18,10) stay closed. (21,11) and (22,10) stay walls.
# (17,11) and (18,11) stay open.
# Closing (17,10) alone surveys at 180 oil, because (17,11) and (16,10) are open.
# Opening (16,11) is the one-cell detour that restores the same 19 steps.
# The survey is 126 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (17,10) and is open between (21,3) and (16,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const CHARNEL_ROWS: PackedStringArray = [
	'####################################################',
	'#S##################################################',
	'#.##################################################',
	'#H####...................H##########################',
	'#.####.--------------####H##########################',
	'#H####.--------------####H##########################',
	'#.####.--------------####H##########################',
	'#H####.--------------####H##########################',
	'#.####.--------------####H##########################',
	'#H####.--------------####H##########################',
	'#.####.####......########H##########################',
	'#H........L.####....#####H##########################',
	'#######H.E#########H.....H##########################',
	'#########################H##########################',
	'#########################H##########################',
	'#########################HHHHHHHHHHHHHHHHHHHHH######',
	'#########################HHHHHHHHH##################',
	'####################################################',
	'####################################################',
	'####################################################',
	'####################################################',
]


# The sepulchre is the 14x6 block of '_' at columns 7-20, rows 4-9.
# '.' is the corridor mark and inks as floor. '_' is unused and inks as one wall.
# '-' stays the charnel. '+' stays the cloister garth. The sheet grows the charnel one cell east.
# That new column stays wall. The warden, the lift, the start, and the 19-step path stay.
# (46,15) is the wall immediately east of (45,15). It is not on the tour:
# adding only that crack surveys at 128 oil. (21,10) through (21,4) stay closed.
# (20,10), (19,10), (18,10), and (17,10) stay closed. (21,11) and (22,10) stay walls.
# (16,11), (17,11), and (18,11) stay open.
# Closing (16,10) alone surveys at 182 oil, because (16,11) and (15,10) are open.
# Opening (15,11) is the one-cell detour that restores the same 19 steps.
# The survey is 128 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (16,10) and is open between (21,3) and (15,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const SEPULCHRE_ROWS: PackedStringArray = [
	"#####################################################",
	"#S###################################################",
	"#.###################################################",
	"#H####...................H###########################",
	"#.####.______________####H###########################",
	"#H####.______________####H###########################",
	"#.####.______________####H###########################",
	"#H####.______________####H###########################",
	"#.####.______________####H###########################",
	"#H####.______________####H###########################",
	"#.####.####.....#########H###########################",
	"#H........L.###.....#####H###########################",
	"#######H.E#########H.....H###########################",
	"#########################H###########################",
	"#########################H###########################",
	"#########################HHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################",
	"#####################################################",
	"#####################################################",
	"#####################################################",
	"#####################################################",
]


# The vault is the 14x6 block of '^' at columns 7-20, rows 4-9.
# '=' stays the crypt. '~' stays the riddel. '^' is unused and inks as one wall.
# '_' stays the sepulchre. The sheet grows the sepulchre one cell east.
# That new column stays wall. The warden, the lift, the start, and the 19-step path stay.
# (47,15) is the wall immediately east of (46,15). It is not on the tour:
# adding only that crack surveys at 130 oil. (21,10) through (21,4) stay closed.
# (20,10), (19,10), (18,10), (17,10), and (16,10) stay closed. (21,11) and (22,10) stay walls.
# (15,11), (16,11), (17,11), and (18,11) stay open.
# Closing (15,10) alone surveys at 184 oil, because (15,11) and (14,10) are open.
# Opening (14,11) is the one-cell detour that restores the same 19 steps.
# The survey is 130 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (15,10) and is open between (21,3) and (14,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const VAULT_ROWS: PackedStringArray = [
	"######################################################",
	"#S####################################################",
	"#.####################################################",
	"#H####...................H############################",
	"#.####.^^^^^^^^^^^^^^####H############################",
	"#H####.^^^^^^^^^^^^^^####H############################",
	"#.####.^^^^^^^^^^^^^^####H############################",
	"#H####.^^^^^^^^^^^^^^####H############################",
	"#.####.^^^^^^^^^^^^^^####H############################",
	"#H####.^^^^^^^^^^^^^^####H############################",
	"#.####.####....##########H############################",
	"#H........L.##......#####H############################",
	"#######H.E#########H.....H############################",
	"#########################H############################",
	"#########################H############################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################",
	"######################################################",
	"######################################################",
	"######################################################",
	"######################################################",
]


# The cairn is the 14x6 block of '/' at columns 7-20, rows 4-9.
# '*' stays the cistern pit. '&' stays the bier. '%' stays the catafalque.
# '/' is the next unused glyph and inks as one wall. '^' stays the vault.
# The sheet grows the vault one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay.
# (48,15) is the wall immediately east of (47,15). It is not on the tour:
# adding only that crack surveys at 132 oil. (21,10) through (21,4) stay closed.
# (20,10), (19,10), (18,10), (17,10), (16,10), and (15,10) stay closed.
# (21,11) and (22,10) stay walls.
# (14,11), (15,11), (16,11), (17,11), and (18,11) stay open.
# Closing (14,10) alone surveys at 186 oil, because (14,11) and (13,10) are open.
# Opening (13,11) is the one-cell detour that restores the same 19 steps.
# The survey is 132 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (14,10) and is open between (21,3) and (13,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const CAIRN_ROWS: PackedStringArray = [
	"#######################################################",
	"#S#####################################################",
	"#.#####################################################",
	"#H####...................H#############################",
	"#.####.//////////////####H#############################",
	"#H####.//////////////####H#############################",
	"#.####.//////////////####H#############################",
	"#H####.//////////////####H#############################",
	"#.####.//////////////####H#############################",
	"#H####.//////////////####H#############################",
	"#.####.####...###########H#############################",
	"#H........L.#.......#####H#############################",
	"#######H.E#########H.....H#############################",
	"#########################H#############################",
	"#########################H#############################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################",
	"#######################################################",
	"#######################################################",
	"#######################################################",
	"#######################################################",
]


# The columbarium is the 14x6 block of backslashes at columns 7-20, rows 4-9.
# '/' stays the cairn. '+' stays the cloister garth. The loculus uses '|'.
# The backslash selects nothing elsewhere and inks as one wall.
# The sheet grows the cairn one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay.
# (49,15) is the wall immediately east of (48,15). It is not on the tour:
# adding only that crack surveys at 134 oil. (21,10) through (21,4) stay closed.
# (20,10) through (14,10) stay closed. (13,10) is closed on this floor.
# (21,11) and (22,10) stay walls.
# (12,11) is the opened detour. (13,11) through (18,11) stay open.
# Closing (13,10) alone surveys at 188 oil, because (13,11) and (12,10) are open.
# Opening (12,11) is the one-cell detour that restores the same 19 steps.
# The survey is 134 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (13,10) and is open between (21,3) and (12,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const COLUMBARIUM_ROWS: PackedStringArray = [
	"########################################################",
	"#S######################################################",
	"#.######################################################",
	"#H####...................H##############################",
	"#.####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#H####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#.####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#H####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#.####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#H####.\\\\\\\\\\\\\\\\\\\\\\\\\\\\####H##############################",
	"#.####.####..############H##############################",
	"#H........L.........#####H##############################",
	"#######H.E#########H.....H##############################",
	"#########################H##############################",
	"#########################H##############################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################",
	"########################################################",
	"########################################################",
	"########################################################",
	"########################################################",
]


# The loculus is the 14x6 block of vertical bars at columns 7-20, rows 4-9.
# '\' stays the columbarium. '/' stays the cairn. '+' stays the cloister garth.
# The vertical bar selects nothing elsewhere and inks as one wall.
# The sheet grows the columbarium one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay.
# (50,15) is the wall immediately east of (49,15). It is not on the tour:
# adding only that crack surveys at 136 oil. (21,10) through (21,4) stay closed.
# (20,10) through (13,10) stay closed. (12,10) is closed on this floor.
# (21,11) and (22,10) stay walls.
# (11,11) is already open, so closing (12,10) does not need a new detour.
# (12,11) stays the one-cell detour and stays off the ring. (13,11) through (18,11) stay open.
# Closing (12,10) alone surveys at 136 oil, the same as the crack alone, because (11,11) and (12,11) are open.
# The survey is 136 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (12,10) and is open between (21,3) and (11,10).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const LOCULUS_ROWS: PackedStringArray = [
	"#########################################################",
	"#S#######################################################",
	"#.#######################################################",
	"#H####...................H###############################",
	"#.####.||||||||||||||####H###############################",
	"#H####.||||||||||||||####H###############################",
	"#.####.||||||||||||||####H###############################",
	"#H####.||||||||||||||####H###############################",
	"#.####.||||||||||||||####H###############################",
	"#H####.||||||||||||||####H###############################",
	"#.####.####.#############H###############################",
	"#H........L.........#####H###############################",
	"#######H.E#########H.....H###############################",
	"#########################H###############################",
	"#########################H###############################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################",
	"#########################################################",
	"#########################################################",
	"#########################################################",
	"#########################################################",
]



# The arcosolium is the 14x6 block of backticks at columns 7-20, rows 4-9.
# '|' stays the loculus. '\' stays the columbarium. '/' stays the cairn. '+' stays the cloister garth.
# ':' selects the winding. ';' selects the cenotaph. '=' selects the tomb.
# The backtick selects nothing elsewhere and inks as one wall.
# The sheet grows the loculus one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay.
# (51,15) is the wall immediately east of (50,15). It is not on the tour:
# adding only that crack surveys at 138 oil. (21,10) through (21,4) stay closed.
# (20,10) through (12,10) stay closed. (11,10) is closed on this floor.
# (21,11) and (22,10) stay walls.
# (11,10) is a dead end south of the loculus feature and north of (11,11).
# Closing it does not lengthen the 19-step path and opens no new cell.
# (12,11) stays the one-cell detour and stays off the ring. (13,11) through (18,11) stay open.
# Closing (11,10) surveys at 136 oil. The crack alone, with (11,10) still open, surveys at 138.
# The survey is 136 oil: the new crack is still a leaf, and no one-, two-, or three-cell
# opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (11,10) and is open between (21,3) and (11,11).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open.
const ARCOSOLIUM_ROWS: PackedStringArray = [
	"##########################################################",
	"#S########################################################",
	"#.########################################################",
	"#H####...................H################################",
	"#.####.``````````````####H################################",
	"#H####.``````````````####H################################",
	"#.####.``````````````####H################################",
	"#H####.``````````````####H################################",
	"#.####.``````````````####H################################",
	"#H####.``````````````####H################################",
	"#.####.##################H################################",
	"#H........L.........#####H################################",
	"#######H.E#########H.....H################################",
	"#########################H################################",
	"#########################H################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################",
	"##########################################################",
	"##########################################################",
	"##########################################################",
	"##########################################################",
]


# The cubiculum is the 14x6 block of 'a' at columns 7-20, rows 4-9.
# '`' stays the arcosolium. '|' stays the loculus. '\\' stays the columbarium. '/' stays the cairn. '+' stays the cloister garth.
# '~' selects the riddel. '!' selects the frontal. '?' selects the sedilia.
# 'a' is the next mark after the backtick. It selects nothing elsewhere and inks as one wall.
# The sheet grows the arcosolium one cell east. That new column stays wall.
# The warden, the lift, the start, and the 19-step path stay.
# (52,15) is the wall immediately east of (51,15). It is not on the tour:
# adding only that crack surveys at 138 oil. (11,10) and (10,10) are already closed.
# No open cell west of (11,11) has only one walkable neighbor except the start.
# (8,12) is the open pocket west of (11,11), beside the warden. Closing it keeps
# the 19-step path and lowers the survey from 138 to 137. No new cell is opened.
# (12,11) stays the one-cell detour and stays off the ring. (13,11) through (18,11) stay open.
# No one-, two-, or three-cell opening reaches a lower survey while the path stays 19 steps.
# The recorded walk drops (11,10). The paid ring also includes (22,3), already open east of (21,3).
# It is open between (22,3) and (11,11). It no longer enters (8,12).
# (6,11) stays open. (10,10) stays closed and (11,11) stays open. (10,12) stays closed.
const CUBICULUM_ROWS: PackedStringArray = [
	"###########################################################",
	"#S#########################################################",
	"#.#########################################################",
	"#H####...................H#################################",
	"#.####.aaaaaaaaaaaaaa####H#################################",
	"#H####.aaaaaaaaaaaaaa####H#################################",
	"#.####.aaaaaaaaaaaaaa####H#################################",
	"#H####.aaaaaaaaaaaaaa####H#################################",
	"#.####.aaaaaaaaaaaaaa####H#################################",
	"#H####.aaaaaaaaaaaaaa####H#################################",
	"#.####.##################H#################################",
	"#H........L.........#####H#################################",
	"#######H#E#########H.....H#################################",
	"#########################H#################################",
	"#########################H#################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################",
	"###########################################################",
	"###########################################################",
	"###########################################################",
	"###########################################################",
]



const HYPOGEUM_ROWS: PackedStringArray = [
	"############################################################",
	"#S##########################################################",
	"#.##########################################################",
	"#H####...................H##################################",
	"#.####.bbbbbbbbbbbbbb####H##################################",
	"#H####.bbbbbbbbbbbbbb####H##################################",
	"#.####.bbbbbbbbbbbbbb####H##################################",
	"#H####.bbbbbbbbbbbbbb####H##################################",
	"#.####.bbbbbbbbbbbbbb####H##################################",
	"#H####.bbbbbbbbbbbbbb####H##################################",
	"#.####.##################H##################################",
	"#H........L.........#####H##################################",
	"#########E#########H.....H##################################",
	"#########################H##################################",
	"#########################H##################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################",
	"############################################################",
	"############################################################",
	"############################################################",
	"############################################################",
]


const CATACOMB_ROWS: PackedStringArray = [
	"#############################################################",
	"#S###########################################################",
	"#.###########################################################",
	"#H####...................H###################################",
	"#.####.cccccccccccccc####H###################################",
	"#H####.cccccccccccccc####H###################################",
	"#.####.cccccccccccccc####H###################################",
	"#H####.cccccccccccccc####H###################################",
	"#.####.cccccccccccccc####H###################################",
	"#H####.cccccccccccccc####H###################################",
	"#.####.##################H###################################",
	"#H........L.........#####H###################################",
	"#########E#########H.....H###################################",
	"#########################H###################################",
	"#########################H###################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################",
	"#############################################################",
	"#############################################################",
	"#############################################################",
	"#############################################################",
]


const MAUSOLEUM_ROWS: PackedStringArray = [
	"##############################################################",
	"#S############################################################",
	"#.############################################################",
	"#H####...................H####################################",
	"#.####.dddddddddddddd####H####################################",
	"#H####.dddddddddddddd####H####################################",
	"#.####.dddddddddddddd####H####################################",
	"#H####.dddddddddddddd####H####################################",
	"#.####.dddddddddddddd####H####################################",
	"#H####.dddddddddddddd####H####################################",
	"#.####.##################H####################################",
	"#H........L.........#####H####################################",
	"#########E#########H.....H####################################",
	"#########################H####################################",
	"#########################H####################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############################",
	"##############################################################",
	"##############################################################",
	"##############################################################",
	"##############################################################",
]


const TUMULUS_ROWS: PackedStringArray = [
	"###############################################################",
	"#S#############################################################",
	"#.#############################################################",
	"#H####...................H#####################################",
	"#.####.eeeeeeeeeeeeee####H#####################################",
	"#H####.eeeeeeeeeeeeee####H#####################################",
	"#.####.eeeeeeeeeeeeee####H#####################################",
	"#H####.eeeeeeeeeeeeee####H#####################################",
	"#.####.eeeeeeeeeeeeee####H#####################################",
	"#H####.eeeeeeeeeeeeee####H#####################################",
	"#.####.##################H#####################################",
	"#H........L.........#####H#####################################",
	"#########E#########H.....H#####################################",
	"#########################H#####################################",
	"#########################H#####################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############################",
	"###############################################################",
	"###############################################################",
	"###############################################################",
	"###############################################################",
]


const BARROW_ROWS: PackedStringArray = [
	"################################################################",
	"#S##############################################################",
	"#.##############################################################",
	"#H####...................H######################################",
	"#.####.ffffffffffffff####H######################################",
	"#H####.ffffffffffffff####H######################################",
	"#.####.ffffffffffffff####H######################################",
	"#H####.ffffffffffffff####H######################################",
	"#.####.ffffffffffffff####H######################################",
	"#H####.ffffffffffffff####H######################################",
	"#.####.##################H######################################",
	"#H........L.........#####H######################################",
	"#########E#########H.....H######################################",
	"#########################H######################################",
	"#########################H######################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############################",
	"################################################################",
	"################################################################",
	"################################################################",
	"################################################################",
]


const DOLMEN_ROWS: PackedStringArray = [
	"#################################################################",
	"#S###############################################################",
	"#.###############################################################",
	"#H####...................H#######################################",
	"#.####.gggggggggggggg####H#######################################",
	"#H####.gggggggggggggg####H#######################################",
	"#.####.gggggggggggggg####H#######################################",
	"#H####.gggggggggggggg####H#######################################",
	"#.####.gggggggggggggg####H#######################################",
	"#H####.gggggggggggggg####H#######################################",
	"#.####.##################H#######################################",
	"#H........L.........#####H#######################################",
	"#########E#########H.....H#######################################",
	"#########################H#######################################",
	"#########################H#######################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############################",
	"#################################################################",
	"#################################################################",
	"#################################################################",
	"#################################################################",
]


const OPISTHODOMOS_ROWS: PackedStringArray = [
	"#############################################################################################################################################",
	"#S###########################################################################################################################################",
	"#.###########################################################################################################################################",
	"#H####...................H###################################################################################################################",
	"#.####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#H####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#.####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#H####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#.####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#H####.ÑÑÑÑÑÑÑÑÑÑÑÑÑÑ####H###################################################################################################################",
	"#.####.##################H###################################################################################################################",
	"#H........L.........#####H###################################################################################################################",
	"#########E#########H.....H###################################################################################################################",
	"#########################H###################################################################################################################",
	"#########################H###################################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################################################################################################",
	"#############################################################################################################################################",
	"#############################################################################################################################################",
	"#############################################################################################################################################",
	"#############################################################################################################################################",
]

const ADYTON_ROWS: PackedStringArray = [
	"############################################################################################################################################",
	"#S##########################################################################################################################################",
	"#.##########################################################################################################################################",
	"#H####...................H##################################################################################################################",
	"#.####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#H####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#.####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#H####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#.####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#H####.ÐÐÐÐÐÐÐÐÐÐÐÐÐÐ####H##################################################################################################################",
	"#.####.##################H##################################################################################################################",
	"#H........L.........#####H##################################################################################################################",
	"#########E#########H.....H##################################################################################################################",
	"#########################H##################################################################################################################",
	"#########################H##################################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################################################################################################",
	"############################################################################################################################################",
	"############################################################################################################################################",
	"############################################################################################################################################",
	"############################################################################################################################################",
]

const NAISKOS_ROWS: PackedStringArray = [
	"###########################################################################################################################################",
	"#S#########################################################################################################################################",
	"#.#########################################################################################################################################",
	"#H####...................H#################################################################################################################",
	"#.####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#H####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#.####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#H####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#.####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#H####.ÏÏÏÏÏÏÏÏÏÏÏÏÏÏ####H#################################################################################################################",
	"#.####.##################H#################################################################################################################",
	"#H........L.........#####H#################################################################################################################",
	"#########E#########H.....H#################################################################################################################",
	"#########################H#################################################################################################################",
	"#########################H#################################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################################################################################################",
	"###########################################################################################################################################",
	"###########################################################################################################################################",
	"###########################################################################################################################################",
	"###########################################################################################################################################"]
const PUTICULI_ROWS: PackedStringArray = [
	"##########################################################################################################################################",
	"#S########################################################################################################################################",
	"#.########################################################################################################################################",
	"#H####...................H################################################################################################################",
	"#.####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#H####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#.####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#H####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#.####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#H####.ÎÎÎÎÎÎÎÎÎÎÎÎÎÎ####H################################################################################################################",
	"#.####.##################H################################################################################################################",
	"#H........L.........#####H################################################################################################################",
	"#########E#########H.....H################################################################################################################",
	"#########################H################################################################################################################",
	"#########################H################################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################################################################################################",
	"##########################################################################################################################################",
	"##########################################################################################################################################",
	"##########################################################################################################################################",
	"##########################################################################################################################################"]
const MUNDUS_ROWS: PackedStringArray = [
	"#########################################################################################################################################",
	"#S#######################################################################################################################################",
	"#.#######################################################################################################################################",
	"#H####...................H###############################################################################################################",
	"#.####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#H####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#.####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#H####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#.####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#H####.ÍÍÍÍÍÍÍÍÍÍÍÍÍÍ####H###############################################################################################################",
	"#.####.##################H###############################################################################################################",
	"#H........L.........#####H###############################################################################################################",
	"#########E#########H.....H###############################################################################################################",
	"#########################H###############################################################################################################",
	"#########################H###############################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################################################################################################",
	"#########################################################################################################################################",
	"#########################################################################################################################################",
	"#########################################################################################################################################",
	"#########################################################################################################################################"]
const SPECUS_ROWS: PackedStringArray = [
	"########################################################################################################################################",
	"#S######################################################################################################################################",
	"#.######################################################################################################################################",
	"#H####...................H##############################################################################################################",
	"#.####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#H####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#.####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#H####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#.####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#H####.ÌÌÌÌÌÌÌÌÌÌÌÌÌÌ####H##############################################################################################################",
	"#.####.##################H##############################################################################################################",
	"#H........L.........#####H##############################################################################################################",
	"#########E#########H.....H##############################################################################################################",
	"#########################H##############################################################################################################",
	"#########################H##############################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################################################################################################",
	"########################################################################################################################################",
	"########################################################################################################################################",
	"########################################################################################################################################",
	"########################################################################################################################################"]
const BALDACHIN_ROWS: PackedStringArray = [
	"#######################################################################################################################################",
	"#S#####################################################################################################################################",
	"#.#####################################################################################################################################",
	"#H####...................H#############################################################################################################",
	"#.####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#H####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#.####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#H####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#.####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#H####.ËËËËËËËËËËËËËË####H#############################################################################################################",
	"#.####.##################H#############################################################################################################",
	"#H........L.........#####H#############################################################################################################",
	"#########E#########H.....H#############################################################################################################",
	"#########################H#############################################################################################################",
	"#########################H#############################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################################################################################################",
	"#######################################################################################################################################",
	"#######################################################################################################################################",
	"#######################################################################################################################################",
	"#######################################################################################################################################"]
const CIBORIUM_ROWS: PackedStringArray = [
	"######################################################################################################################################",
	"#S####################################################################################################################################",
	"#.####################################################################################################################################",
	"#H####...................H############################################################################################################",
	"#.####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#H####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#.####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#H####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#.####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#H####.ÊÊÊÊÊÊÊÊÊÊÊÊÊÊ####H############################################################################################################",
	"#.####.##################H############################################################################################################",
	"#H........L.........#####H############################################################################################################",
	"#########E#########H.....H############################################################################################################",
	"#########################H############################################################################################################",
	"#########################H############################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################################################################################################",
	"######################################################################################################################################",
	"######################################################################################################################################",
	"######################################################################################################################################",
	"######################################################################################################################################"]
const BEMA_ROWS: PackedStringArray = [
	"#####################################################################################################################################",
	"#S###################################################################################################################################",
	"#.###################################################################################################################################",
	"#H####...................H###########################################################################################################",
	"#.####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#H####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#.####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#H####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#.####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#H####.ÉÉÉÉÉÉÉÉÉÉÉÉÉÉ####H###########################################################################################################",
	"#.####.##################H###########################################################################################################",
	"#H........L.........#####H###########################################################################################################",
	"#########E#########H.....H###########################################################################################################",
	"#########################H###########################################################################################################",
	"#########################H###########################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################################################################################################",
	"#####################################################################################################################################",
	"#####################################################################################################################################",
	"#####################################################################################################################################",
	"#####################################################################################################################################"]
const SOLEA_ROWS: PackedStringArray = [
	"####################################################################################################################################",
	"#S##################################################################################################################################",
	"#.##################################################################################################################################",
	"#H####...................H##########################################################################################################",
	"#.####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#H####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#.####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#H####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#.####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#H####.ÈÈÈÈÈÈÈÈÈÈÈÈÈÈ####H##########################################################################################################",
	"#.####.##################H##########################################################################################################",
	"#H........L.........#####H##########################################################################################################",
	"#########E#########H.....H##########################################################################################################",
	"#########################H##########################################################################################################",
	"#########################H##########################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##################################################################################################",
	"####################################################################################################################################",
	"####################################################################################################################################",
	"####################################################################################################################################",
	"####################################################################################################################################"]
const THALAMOS_ROWS: PackedStringArray = [
	"###################################################################################################################################",
	"#S#################################################################################################################################",
	"#.#################################################################################################################################",
	"#H####...................H#########################################################################################################",
	"#.####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#H####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#.####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#H####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#.####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#H####.ÇÇÇÇÇÇÇÇÇÇÇÇÇÇ####H#########################################################################################################",
	"#.####.##################H#########################################################################################################",
	"#H........L.........#####H#########################################################################################################",
	"#########E#########H.....H#########################################################################################################",
	"#########################H#########################################################################################################",
	"#########################H#########################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################################################################################################",
	"###################################################################################################################################",
	"###################################################################################################################################",
	"###################################################################################################################################",
	"###################################################################################################################################"]
const PRODOMOS_ROWS: PackedStringArray = [
	"##################################################################################################################################",
	"#S################################################################################################################################",
	"#.################################################################################################################################",
	"#H####...................H########################################################################################################",
	"#.####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#H####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#.####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#H####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#.####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#H####.ÆÆÆÆÆÆÆÆÆÆÆÆÆÆ####H########################################################################################################",
	"#.####.##################H########################################################################################################",
	"#H........L.........#####H########################################################################################################",
	"#########E#########H.....H########################################################################################################",
	"#########################H########################################################################################################",
	"#########################H########################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################################################################################################",
	"##################################################################################################################################",
	"##################################################################################################################################",
	"##################################################################################################################################",
	"##################################################################################################################################"]
const ANTA_ROWS: PackedStringArray = [
	"#################################################################################################################################",
	"#S###############################################################################################################################",
	"#.###############################################################################################################################",
	"#H####...................H#######################################################################################################",
	"#.####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#H####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#.####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#H####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#.####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#H####.ÅÅÅÅÅÅÅÅÅÅÅÅÅÅ####H#######################################################################################################",
	"#.####.##################H#######################################################################################################",
	"#H........L.........#####H#######################################################################################################",
	"#########E#########H.....H#######################################################################################################",
	"#########################H#######################################################################################################",
	"#########################H#######################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############################################################################################",
	"#################################################################################################################################",
	"#################################################################################################################################",
	"#################################################################################################################################",
	"#################################################################################################################################"]
const PODIUM_ROWS: PackedStringArray = [
	"################################################################################################################################",
	"#S##############################################################################################################################",
	"#.##############################################################################################################################",
	"#H####...................H######################################################################################################",
	"#.####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#H####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#.####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#H####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#.####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#H####.ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ####H######################################################################################################",
	"#.####.##################H######################################################################################################",
	"#H........L.........#####H######################################################################################################",
	"#########E#########H.....H######################################################################################################",
	"#########################H######################################################################################################",
	"#########################H######################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############################################################################################",
	"################################################################################################################################",
	"################################################################################################################################",
	"################################################################################################################################",
	"################################################################################################################################"]
const STEREOBATE_ROWS: PackedStringArray = [
	"###############################################################################################################################",
	"#S#############################################################################################################################",
	"#.#############################################################################################################################",
	"#H####...................H#####################################################################################################",
	"#.####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#H####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#.####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#H####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#.####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#H####.ÃÃÃÃÃÃÃÃÃÃÃÃÃÃ####H#####################################################################################################",
	"#.####.##################H#####################################################################################################",
	"#H........L.........#####H#####################################################################################################",
	"#########E#########H.....H#####################################################################################################",
	"#########################H#####################################################################################################",
	"#########################H#####################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############################################################################################",
	"###############################################################################################################################",
	"###############################################################################################################################",
	"###############################################################################################################################",
	"###############################################################################################################################"]
const STYLOBATE_ROWS: PackedStringArray = [
	"##############################################################################################################################",
	"#S############################################################################################################################",
	"#.############################################################################################################################",
	"#H####...................H####################################################################################################",
	"#.####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#H####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#.####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#H####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#.####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#H####.ÂÂÂÂÂÂÂÂÂÂÂÂÂÂ####H####################################################################################################",
	"#.####.##################H####################################################################################################",
	"#H........L.........#####H####################################################################################################",
	"#########E#########H.....H####################################################################################################",
	"#########################H####################################################################################################",
	"#########################H####################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############################################################################################",
	"##############################################################################################################################",
	"##############################################################################################################################",
	"##############################################################################################################################",
	"##############################################################################################################################"
]
const CREPIDOMA_ROWS: PackedStringArray = [
	"#############################################################################################################################",
	"#S###########################################################################################################################",
	"#.###########################################################################################################################",
	"#H####...................H###################################################################################################",
	"#.####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#H####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#.####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#H####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#.####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#H####.ÁÁÁÁÁÁÁÁÁÁÁÁÁÁ####H###################################################################################################",
	"#.####.##################H###################################################################################################",
	"#H........L.........#####H###################################################################################################",
	"#########E#########H.....H###################################################################################################",
	"#########################H###################################################################################################",
	"#########################H###################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################################################################################",
	"#############################################################################################################################",
	"#############################################################################################################################",
	"#############################################################################################################################",
	"#############################################################################################################################"
]
const TEMENOS_ROWS: PackedStringArray = [
	"############################################################################################################################",
	"#S##########################################################################################################################",
	"#.##########################################################################################################################",
	"#H####...................H##################################################################################################",
	"#.####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#H####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#.####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#H####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#.####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#H####.ÀÀÀÀÀÀÀÀÀÀÀÀÀÀ####H##################################################################################################",
	"#.####.##################H##################################################################################################",
	"#H........L.........#####H##################################################################################################",
	"#########E#########H.....H##################################################################################################",
	"#########################H##################################################################################################",
	"#########################H##################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################################################################################",
	"############################################################################################################################",
	"############################################################################################################################",
	"############################################################################################################################",
	"############################################################################################################################"
]
const SERDAB_ROWS: PackedStringArray = [
	"###########################################################################################################################",
	"#S#########################################################################################################################",
	"#.#########################################################################################################################",
	"#H####...................H#################################################################################################",
	"#.####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#H####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#.####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#H####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#.####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#H####.¿¿¿¿¿¿¿¿¿¿¿¿¿¿####H#################################################################################################",
	"#.####.##################H#################################################################################################",
	"#H........L.........#####H#################################################################################################",
	"#########E#########H.....H#################################################################################################",
	"#########################H#################################################################################################",
	"#########################H#################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################################################################################",
	"###########################################################################################################################",
	"###########################################################################################################################",
	"###########################################################################################################################",
	"###########################################################################################################################"
]
const NAOS_ROWS: PackedStringArray = [
	"##########################################################################################################################",
	"#S########################################################################################################################",
	"#.########################################################################################################################",
	"#H####...................H################################################################################################",
	"#.####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#H####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#.####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#H####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#.####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#H####.¾¾¾¾¾¾¾¾¾¾¾¾¾¾####H################################################################################################",
	"#.####.##################H################################################################################################",
	"#H........L.........#####H################################################################################################",
	"#########E#########H.....H################################################################################################",
	"#########################H################################################################################################",
	"#########################H################################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################################################################################",
	"##########################################################################################################################",
	"##########################################################################################################################",
	"##########################################################################################################################",
	"##########################################################################################################################"
]
const HEROON_ROWS: PackedStringArray = [
	"#########################################################################################################################",
	"#S#######################################################################################################################",
	"#.#######################################################################################################################",
	"#H####...................H###############################################################################################",
	"#.####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#H####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#.####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#H####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#.####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#H####.½½½½½½½½½½½½½½####H###############################################################################################",
	"#.####.##################H###############################################################################################",
	"#H........L.........#####H###############################################################################################",
	"#########E#########H.....H###############################################################################################",
	"#########################H###############################################################################################",
	"#########################H###############################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################################################################################",
	"#########################################################################################################################",
	"#########################################################################################################################",
	"#########################################################################################################################",
	"#########################################################################################################################"
]
const FAVISSA_ROWS: PackedStringArray = [
	"########################################################################################################################",
	"#S######################################################################################################################",
	"#.######################################################################################################################",
	"#H####...................H##############################################################################################",
	"#.####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#H####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#.####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#H####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#.####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#H####.¼¼¼¼¼¼¼¼¼¼¼¼¼¼####H##############################################################################################",
	"#.####.##################H##############################################################################################",
	"#H........L.........#####H##############################################################################################",
	"#########E#########H.....H##############################################################################################",
	"#########################H##############################################################################################",
	"#########################H##############################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################################################################################",
	"########################################################################################################################",
	"########################################################################################################################",
	"########################################################################################################################",
	"########################################################################################################################"
]
const ZIGGURAT_ROWS: PackedStringArray = [
	"#######################################################################################################################",
	"#S#####################################################################################################################",
	"#.#####################################################################################################################",
	"#H####...................H#############################################################################################",
	"#.####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#H####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#.####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#H####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#.####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#H####.»»»»»»»»»»»»»»####H#############################################################################################",
	"#.####.##################H#############################################################################################",
	"#H........L.........#####H#############################################################################################",
	"#########E#########H.....H#############################################################################################",
	"#########################H#############################################################################################",
	"#########################H#############################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################################################################################",
	"#######################################################################################################################",
	"#######################################################################################################################",
	"#######################################################################################################################",
	"#######################################################################################################################"
]
const OBELISK_ROWS: PackedStringArray = [
	"######################################################################################################################",
	"#S####################################################################################################################",
	"#.####################################################################################################################",
	"#H####...................H############################################################################################",
	"#.####.ºººººººººººººº####H############################################################################################",
	"#H####.ºººººººººººººº####H############################################################################################",
	"#.####.ºººººººººººººº####H############################################################################################",
	"#H####.ºººººººººººººº####H############################################################################################",
	"#.####.ºººººººººººººº####H############################################################################################",
	"#H####.ºººººººººººººº####H############################################################################################",
	"#.####.##################H############################################################################################",
	"#H........L.........#####H############################################################################################",
	"#########E#########H.....H############################################################################################",
	"#########################H############################################################################################",
	"#########################H############################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################################################################################",
	"######################################################################################################################",
	"######################################################################################################################",
	"######################################################################################################################",
	"######################################################################################################################"
]
const AVENUE_ROWS: PackedStringArray = [
	"#####################################################################################################################",
	"#S###################################################################################################################",
	"#.###################################################################################################################",
	"#H####...................H###########################################################################################",
	"#.####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#H####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#.####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#H####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#.####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#H####.¹¹¹¹¹¹¹¹¹¹¹¹¹¹####H###########################################################################################",
	"#.####.##################H###########################################################################################",
	"#H........L.........#####H###########################################################################################",
	"#########E#########H.....H###########################################################################################",
	"#########################H###########################################################################################",
	"#########################H###########################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################################################################################",
	"#####################################################################################################################",
	"#####################################################################################################################",
	"#####################################################################################################################",
	"#####################################################################################################################"
]
const RECUMBENT_ROWS: PackedStringArray = [
	"####################################################################################################################",
	"#S##################################################################################################################",
	"#.##################################################################################################################",
	"#H####...................H##########################################################################################",
	"#.####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#H####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#.####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#H####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#.####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#H####.¸¸¸¸¸¸¸¸¸¸¸¸¸¸####H##########################################################################################",
	"#.####.##################H##########################################################################################",
	"#H........L.........#####H##########################################################################################",
	"#########E#########H.....H##########################################################################################",
	"#########################H##########################################################################################",
	"#########################H##########################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##################################################################################",
	"####################################################################################################################",
	"####################################################################################################################",
	"####################################################################################################################",
	"####################################################################################################################"
]
const TERTRE_ROWS: PackedStringArray = [
	"###################################################################################################################",
	"#S#################################################################################################################",
	"#.#################################################################################################################",
	"#H####...................H#########################################################################################",
	"#.####.··············####H#########################################################################################",
	"#H####.··············####H#########################################################################################",
	"#.####.··············####H#########################################################################################",
	"#H####.··············####H#########################################################################################",
	"#.####.··············####H#########################################################################################",
	"#H####.··············####H#########################################################################################",
	"#.####.##################H#########################################################################################",
	"#H........L.........#####H#########################################################################################",
	"#########E#########H.....H#########################################################################################",
	"#########################H#########################################################################################",
	"#########################H#########################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################################################################################",
	"###################################################################################################################",
	"###################################################################################################################",
	"###################################################################################################################",
	"###################################################################################################################"
]
const GALGAL_ROWS: PackedStringArray = [
	"##################################################################################################################",
	"#S################################################################################################################",
	"#.################################################################################################################",
	"#H####...................H########################################################################################",
	"#.####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#H####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#.####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#H####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#.####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#H####.¶¶¶¶¶¶¶¶¶¶¶¶¶¶####H########################################################################################",
	"#.####.##################H########################################################################################",
	"#H........L.........#####H########################################################################################",
	"#########E#########H.....H########################################################################################",
	"#########################H########################################################################################",
	"#########################H########################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################################################################################",
	"##################################################################################################################",
	"##################################################################################################################",
	"##################################################################################################################",
	"##################################################################################################################"
]
const PEULVAN_ROWS: PackedStringArray = [
	"#################################################################################################################",
	"#S###############################################################################################################",
	"#.###############################################################################################################",
	"#H####...................H#######################################################################################",
	"#.####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#H####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#.####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#H####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#.####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#H####.µµµµµµµµµµµµµµ####H#######################################################################################",
	"#.####.##################H#######################################################################################",
	"#H........L.........#####H#######################################################################################",
	"#########E#########H.....H#######################################################################################",
	"#########################H#######################################################################################",
	"#########################H#######################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############################################################################",
	"#################################################################################################################",
	"#################################################################################################################",
	"#################################################################################################################",
	"#################################################################################################################"
]
const CIPPUS_ROWS: PackedStringArray = [
	"################################################################################################################",
	"#S##############################################################################################################",
	"#.##############################################################################################################",
	"#H####...................H######################################################################################",
	"#.####.´´´´´´´´´´´´´´####H######################################################################################",
	"#H####.´´´´´´´´´´´´´´####H######################################################################################",
	"#.####.´´´´´´´´´´´´´´####H######################################################################################",
	"#H####.´´´´´´´´´´´´´´####H######################################################################################",
	"#.####.´´´´´´´´´´´´´´####H######################################################################################",
	"#H####.´´´´´´´´´´´´´´####H######################################################################################",
	"#.####.##################H######################################################################################",
	"#H........L.........#####H######################################################################################",
	"#########E#########H.....H######################################################################################",
	"#########################H######################################################################################",
	"#########################H######################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############################################################################",
	"################################################################################################################",
	"################################################################################################################",
	"################################################################################################################",
	"################################################################################################################"
]
const BETYL_ROWS: PackedStringArray = [
	"###############################################################################################################",
	"#S#############################################################################################################",
	"#.#############################################################################################################",
	"#H####...................H#####################################################################################",
	"#.####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#H####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#.####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#H####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#.####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#H####.³³³³³³³³³³³³³³####H#####################################################################################",
	"#.####.##################H#####################################################################################",
	"#H........L.........#####H#####################################################################################",
	"#########E#########H.....H#####################################################################################",
	"#########################H#####################################################################################",
	"#########################H#####################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############################################################################",
	"###############################################################################################################",
	"###############################################################################################################",
	"###############################################################################################################",
	"###############################################################################################################"
]
const BAETYL_ROWS: PackedStringArray = [
	"##############################################################################################################",
	"#S############################################################################################################",
	"#.############################################################################################################",
	"#H####...................H####################################################################################",
	"#.####.²²²²²²²²²²²²²²####H####################################################################################",
	"#H####.²²²²²²²²²²²²²²####H####################################################################################",
	"#.####.²²²²²²²²²²²²²²####H####################################################################################",
	"#H####.²²²²²²²²²²²²²²####H####################################################################################",
	"#.####.²²²²²²²²²²²²²²####H####################################################################################",
	"#H####.²²²²²²²²²²²²²²####H####################################################################################",
	"#.####.##################H####################################################################################",
	"#H........L.........#####H####################################################################################",
	"#########E#########H.....H####################################################################################",
	"#########################H####################################################################################",
	"#########################H####################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############################################################################",
	"##############################################################################################################",
	"##############################################################################################################",
	"##############################################################################################################",
	"##############################################################################################################"
]
const STELA_ROWS: PackedStringArray = [
	"#############################################################################################################",
	"#S###########################################################################################################",
	"#.###########################################################################################################",
	"#H####...................H###################################################################################",
	"#.####.±±±±±±±±±±±±±±####H###################################################################################",
	"#H####.±±±±±±±±±±±±±±####H###################################################################################",
	"#.####.±±±±±±±±±±±±±±####H###################################################################################",
	"#H####.±±±±±±±±±±±±±±####H###################################################################################",
	"#.####.±±±±±±±±±±±±±±####H###################################################################################",
	"#H####.±±±±±±±±±±±±±±####H###################################################################################",
	"#.####.##################H###################################################################################",
	"#H........L.........#####H###################################################################################",
	"#########E#########H.....H###################################################################################",
	"#########################H###################################################################################",
	"#########################H###################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################################################################",
	"#############################################################################################################",
	"#############################################################################################################",
	"#############################################################################################################",
	"#############################################################################################################"
]
const BOTHROS_ROWS: PackedStringArray = [
	"############################################################################################################",
	"#S##########################################################################################################",
	"#.##########################################################################################################",
	"#H####...................H##################################################################################",
	"#.####.°°°°°°°°°°°°°°####H##################################################################################",
	"#H####.°°°°°°°°°°°°°°####H##################################################################################",
	"#.####.°°°°°°°°°°°°°°####H##################################################################################",
	"#H####.°°°°°°°°°°°°°°####H##################################################################################",
	"#.####.°°°°°°°°°°°°°°####H##################################################################################",
	"#H####.°°°°°°°°°°°°°°####H##################################################################################",
	"#.####.##################H##################################################################################",
	"#H........L.........#####H##################################################################################",
	"#########E#########H.....H##################################################################################",
	"#########################H##################################################################################",
	"#########################H##################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################################################################",
	"############################################################################################################",
	"############################################################################################################",
	"############################################################################################################",
	"############################################################################################################"
]
const STOMION_ROWS: PackedStringArray = [
	"###########################################################################################################",
	"#S#########################################################################################################",
	"#.#########################################################################################################",
	"#H####...................H#################################################################################",
	"#.####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#H####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#.####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#H####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#.####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#H####.¯¯¯¯¯¯¯¯¯¯¯¯¯¯####H#################################################################################",
	"#.####.##################H#################################################################################",
	"#H........L.........#####H#################################################################################",
	"#########E#########H.....H#################################################################################",
	"#########################H#################################################################################",
	"#########################H#################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################################################################",
	"###########################################################################################################",
	"###########################################################################################################",
	"###########################################################################################################",
	"###########################################################################################################"
]
const DROMOS_ROWS: PackedStringArray = [
	"##########################################################################################################",
	"#S########################################################################################################",
	"#.########################################################################################################",
	"#H####...................H################################################################################",
	"#.####.®®®®®®®®®®®®®®####H################################################################################",
	"#H####.®®®®®®®®®®®®®®####H################################################################################",
	"#.####.®®®®®®®®®®®®®®####H################################################################################",
	"#H####.®®®®®®®®®®®®®®####H################################################################################",
	"#.####.®®®®®®®®®®®®®®####H################################################################################",
	"#H####.®®®®®®®®®®®®®®####H################################################################################",
	"#.####.##################H################################################################################",
	"#H........L.........#####H################################################################################",
	"#########E#########H.....H################################################################################",
	"#########################H################################################################################",
	"#########################H################################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################################################################",
	"##########################################################################################################",
	"##########################################################################################################",
	"##########################################################################################################",
	"##########################################################################################################"
]
const MASTABA_ROWS: PackedStringArray = [
	"#########################################################################################################",
	"#S#######################################################################################################",
	"#.#######################################################################################################",
	"#H####...................H###############################################################################",
	"#.####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#H####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#.####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#H####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#.####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#H####.¬¬¬¬¬¬¬¬¬¬¬¬¬¬####H###############################################################################",
	"#.####.##################H###############################################################################",
	"#H........L.........#####H###############################################################################",
	"#########E#########H.....H###############################################################################",
	"#########################H###############################################################################",
	"#########################H###############################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################################################################",
	"#########################################################################################################",
	"#########################################################################################################",
	"#########################################################################################################",
	"#########################################################################################################"
]
const ALLEE_ROWS: PackedStringArray = [
	"########################################################################################################",
	"#S######################################################################################################",
	"#.######################################################################################################",
	"#H####...................H##############################################################################",
	"#.####.««««««««««««««####H##############################################################################",
	"#H####.««««««««««««««####H##############################################################################",
	"#.####.««««««««««««««####H##############################################################################",
	"#H####.««««««««««««««####H##############################################################################",
	"#.####.««««««««««««««####H##############################################################################",
	"#H####.««««««««««««««####H##############################################################################",
	"#.####.##################H##############################################################################",
	"#H........L.........#####H##############################################################################",
	"#########E#########H.....H##############################################################################",
	"#########################H##############################################################################",
	"#########################H##############################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################################################################",
	"########################################################################################################",
	"########################################################################################################",
	"########################################################################################################",
	"########################################################################################################"
]
const THOLOS_ROWS: PackedStringArray = [
	"#######################################################################################################",
	"#S#####################################################################################################",
	"#.#####################################################################################################",
	"#H####...................H#############################################################################",
	"#.####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#H####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#.####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#H####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#.####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#H####.ªªªªªªªªªªªªªª####H#############################################################################",
	"#.####.##################H#############################################################################",
	"#H........L.........#####H#############################################################################",
	"#########E#########H.....H#############################################################################",
	"#########################H#############################################################################",
	"#########################H#############################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################################################################",
	"#######################################################################################################",
	"#######################################################################################################",
	"#######################################################################################################",
	"#######################################################################################################"
]
const NURAGHE_ROWS: PackedStringArray = [
	"######################################################################################################",
	"#S####################################################################################################",
	"#.####################################################################################################",
	"#H####...................H############################################################################",
	"#.####.©©©©©©©©©©©©©©####H############################################################################",
	"#H####.©©©©©©©©©©©©©©####H############################################################################",
	"#.####.©©©©©©©©©©©©©©####H############################################################################",
	"#H####.©©©©©©©©©©©©©©####H############################################################################",
	"#.####.©©©©©©©©©©©©©©####H############################################################################",
	"#H####.©©©©©©©©©©©©©©####H############################################################################",
	"#.####.##################H############################################################################",
	"#H........L.........#####H############################################################################",
	"#########E#########H.....H############################################################################",
	"#########################H############################################################################",
	"#########################H############################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################################################################",
	"######################################################################################################",
	"######################################################################################################",
	"######################################################################################################",
	"######################################################################################################"
]
const BROCH_ROWS: PackedStringArray = [
	"#####################################################################################################",
	"#S###################################################################################################",
	"#.###################################################################################################",
	"#H####...................H###########################################################################",
	"#.####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#H####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#.####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#H####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#.####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#H####.¨¨¨¨¨¨¨¨¨¨¨¨¨¨####H###########################################################################",
	"#.####.##################H###########################################################################",
	"#H........L.........#####H###########################################################################",
	"#########E#########H.....H###########################################################################",
	"#########################H###########################################################################",
	"#########################H###########################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################################################################",
	"#####################################################################################################",
	"#####################################################################################################",
	"#####################################################################################################",
	"#####################################################################################################"
]
const NAVETA_ROWS: PackedStringArray = [
	"####################################################################################################",
	"#S##################################################################################################",
	"#.##################################################################################################",
	"#H####...................H##########################################################################",
	"#.####.§§§§§§§§§§§§§§####H##########################################################################",
	"#H####.§§§§§§§§§§§§§§####H##########################################################################",
	"#.####.§§§§§§§§§§§§§§####H##########################################################################",
	"#H####.§§§§§§§§§§§§§§####H##########################################################################",
	"#.####.§§§§§§§§§§§§§§####H##########################################################################",
	"#H####.§§§§§§§§§§§§§§####H##########################################################################",
	"#.####.##################H##########################################################################",
	"#H........L.........#####H##########################################################################",
	"#########E#########H.....H##########################################################################",
	"#########################H##########################################################################",
	"#########################H##########################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##################################################################",
	"####################################################################################################",
	"####################################################################################################",
	"####################################################################################################",
	"####################################################################################################"
]
const TALAYOT_ROWS: PackedStringArray = [
	"###################################################################################################",
	"#S#################################################################################################",
	"#.#################################################################################################",
	"#H####...................H#########################################################################",
	"#.####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#H####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#.####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#H####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#.####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#H####.¦¦¦¦¦¦¦¦¦¦¦¦¦¦####H#########################################################################",
	"#.####.##################H#########################################################################",
	"#H........L.........#####H#########################################################################",
	"#########E#########H.....H#########################################################################",
	"#########################H#########################################################################",
	"#########################H#########################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################################################################",
	"###################################################################################################",
	"###################################################################################################",
	"###################################################################################################",
	"###################################################################################################"
]
const TOLMEN_ROWS: PackedStringArray = [
	"##################################################################################################",
	"#S################################################################################################",
	"#.################################################################################################",
	"#H####...................H########################################################################",
	"#.####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#H####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#.####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#H####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#.####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#H####.¥¥¥¥¥¥¥¥¥¥¥¥¥¥####H########################################################################",
	"#.####.##################H########################################################################",
	"#H........L.........#####H########################################################################",
	"#########E#########H.....H########################################################################",
	"#########################H########################################################################",
	"#########################H########################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################################################################",
	"##################################################################################################",
	"##################################################################################################",
	"##################################################################################################",
	"##################################################################################################"
]
const SARSEN_ROWS: PackedStringArray = [
	"#################################################################################################",
	"#S###############################################################################################",
	"#.###############################################################################################",
	"#H####...................H#######################################################################",
	"#.####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#H####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#.####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#H####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#.####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#H####.¤¤¤¤¤¤¤¤¤¤¤¤¤¤####H#######################################################################",
	"#.####.##################H#######################################################################",
	"#H........L.........#####H#######################################################################",
	"#########E#########H.....H#######################################################################",
	"#########################H#######################################################################",
	"#########################H#######################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############################################################",
	"#################################################################################################",
	"#################################################################################################",
	"#################################################################################################",
	"#################################################################################################"
]
const GALLAN_ROWS: PackedStringArray = [
	"################################################################################################",
	"#S##############################################################################################",
	"#.##############################################################################################",
	"#H####...................H######################################################################",
	"#.####.££££££££££££££####H######################################################################",
	"#H####.££££££££££££££####H######################################################################",
	"#.####.££££££££££££££####H######################################################################",
	"#H####.££££££££££££££####H######################################################################",
	"#.####.££££££££££££££####H######################################################################",
	"#H####.££££££££££££££####H######################################################################",
	"#.####.##################H######################################################################",
	"#H........L.........#####H######################################################################",
	"#########E#########H.....H######################################################################",
	"#########################H######################################################################",
	"#########################H######################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############################################################",
	"################################################################################################",
	"################################################################################################",
	"################################################################################################",
	"################################################################################################"
]
const DYSSE_ROWS: PackedStringArray = [
	"###############################################################################################",
	"#S#############################################################################################",
	"#.#############################################################################################",
	"#H####...................H#####################################################################",
	"#.####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#H####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#.####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#H####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#.####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#H####.¢¢¢¢¢¢¢¢¢¢¢¢¢¢####H#####################################################################",
	"#.####.##################H#####################################################################",
	"#H........L.........#####H#####################################################################",
	"#########E#########H.....H#####################################################################",
	"#########################H#####################################################################",
	"#########################H#####################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############################################################",
	"###############################################################################################",
	"###############################################################################################",
	"###############################################################################################",
	"###############################################################################################"
]
const HENGE_ROWS: PackedStringArray = [
	"##############################################################################################",
	"#S############################################################################################",
	"#.############################################################################################",
	"#H####...................H####################################################################",
	"#.####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#H####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#.####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#H####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#.####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#H####.¡¡¡¡¡¡¡¡¡¡¡¡¡¡####H####################################################################",
	"#.####.##################H####################################################################",
	"#H........L.........#####H####################################################################",
	"#########E#########H.....H####################################################################",
	"#########################H####################################################################",
	"#########################H####################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############################################################",
	"##############################################################################################",
	"##############################################################################################",
	"##############################################################################################",
	"##############################################################################################"
]
const CARNEDD_ROWS: PackedStringArray = [
	"#############################################################################################",
	"#S###########################################################################################",
	"#.###########################################################################################",
	"#H####...................H###################################################################",
	"#.####.zzzzzzzzzzzzzz####H###################################################################",
	"#H####.zzzzzzzzzzzzzz####H###################################################################",
	"#.####.zzzzzzzzzzzzzz####H###################################################################",
	"#H####.zzzzzzzzzzzzzz####H###################################################################",
	"#.####.zzzzzzzzzzzzzz####H###################################################################",
	"#H####.zzzzzzzzzzzzzz####H###################################################################",
	"#.####.##################H###################################################################",
	"#H........L.........#####H###################################################################",
	"#########E#########H.....H###################################################################",
	"#########################H###################################################################",
	"#########################H###################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################################################",
	"#############################################################################################",
	"#############################################################################################",
	"#############################################################################################",
	"#############################################################################################"
]
const FULACHT_ROWS: PackedStringArray = [
	"############################################################################################",
	"#S##########################################################################################",
	"#.##########################################################################################",
	"#H####...................H##################################################################",
	"#.####.99999999999999####H##################################################################",
	"#H####.99999999999999####H##################################################################",
	"#.####.99999999999999####H##################################################################",
	"#H####.99999999999999####H##################################################################",
	"#.####.99999999999999####H##################################################################",
	"#H####.99999999999999####H##################################################################",
	"#.####.##################H##################################################################",
	"#H........L.........#####H##################################################################",
	"#########E#########H.....H##################################################################",
	"#########################H##################################################################",
	"#########################H##################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################################################",
	"############################################################################################",
	"############################################################################################",
	"############################################################################################",
	"############################################################################################"
]
const LEACHT_ROWS: PackedStringArray = [
	"###########################################################################################",
	"#S#########################################################################################",
	"#.#########################################################################################",
	"#H####...................H#################################################################",
	"#.####.88888888888888####H#################################################################",
	"#H####.88888888888888####H#################################################################",
	"#.####.88888888888888####H#################################################################",
	"#H####.88888888888888####H#################################################################",
	"#.####.88888888888888####H#################################################################",
	"#H####.88888888888888####H#################################################################",
	"#.####.##################H#################################################################",
	"#H........L.........#####H#################################################################",
	"#########E#########H.....H#################################################################",
	"#########################H#################################################################",
	"#########################H#################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################################################",
	"###########################################################################################",
	"###########################################################################################",
	"###########################################################################################",
	"###########################################################################################"
]
const SOUTERRAIN_ROWS: PackedStringArray = [
	"##########################################################################################",
	"#S########################################################################################",
	"#.########################################################################################",
	"#H####...................H################################################################",
	"#.####.77777777777777####H################################################################",
	"#H####.77777777777777####H################################################################",
	"#.####.77777777777777####H################################################################",
	"#H####.77777777777777####H################################################################",
	"#.####.77777777777777####H################################################################",
	"#H####.77777777777777####H################################################################",
	"#.####.##################H################################################################",
	"#H........L.........#####H################################################################",
	"#########E#########H.....H################################################################",
	"#########################H################################################################",
	"#########################H################################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################################################",
	"##########################################################################################",
	"##########################################################################################",
	"##########################################################################################",
	"##########################################################################################"
]
const CLAVA_ROWS: PackedStringArray = [
	"#########################################################################################",
	"#S#######################################################################################",
	"#.#######################################################################################",
	"#H####...................H###############################################################",
	"#.####.66666666666666####H###############################################################",
	"#H####.66666666666666####H###############################################################",
	"#.####.66666666666666####H###############################################################",
	"#H####.66666666666666####H###############################################################",
	"#.####.66666666666666####H###############################################################",
	"#H####.66666666666666####H###############################################################",
	"#.####.##################H###############################################################",
	"#H........L.........#####H###############################################################",
	"#########E#########H.....H###############################################################",
	"#########################H###############################################################",
	"#########################H###############################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################################################",
	"#########################################################################################",
	"#########################################################################################",
	"#########################################################################################",
	"#########################################################################################"
]
const QUOIT_ROWS: PackedStringArray = [
	"########################################################################################",
	"#S######################################################################################",
	"#.######################################################################################",
	"#H####...................H##############################################################",
	"#.####.55555555555555####H##############################################################",
	"#H####.55555555555555####H##############################################################",
	"#.####.55555555555555####H##############################################################",
	"#H####.55555555555555####H##############################################################",
	"#.####.55555555555555####H##############################################################",
	"#H####.55555555555555####H##############################################################",
	"#.####.##################H##############################################################",
	"#H........L.........#####H##############################################################",
	"#########E#########H.....H##############################################################",
	"#########################H##############################################################",
	"#########################H##############################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################################################",
	"########################################################################################",
	"########################################################################################",
	"########################################################################################",
	"########################################################################################"
]
const COURTGRAVE_ROWS: PackedStringArray = [
	"#######################################################################################",
	"#S#####################################################################################",
	"#.#####################################################################################",
	"#H####...................H#############################################################",
	"#.####.44444444444444####H#############################################################",
	"#H####.44444444444444####H#############################################################",
	"#.####.44444444444444####H#############################################################",
	"#H####.44444444444444####H#############################################################",
	"#.####.44444444444444####H#############################################################",
	"#H####.44444444444444####H#############################################################",
	"#.####.##################H#############################################################",
	"#H........L.........#####H#############################################################",
	"#########E#########H.....H#############################################################",
	"#########################H#############################################################",
	"#########################H#############################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################################################",
	"#######################################################################################",
	"#######################################################################################",
	"#######################################################################################",
	"#######################################################################################"
]
const ENTRANCEGRAVE_ROWS: PackedStringArray = [
	"######################################################################################",
	"#S####################################################################################",
	"#.####################################################################################",
	"#H####...................H############################################################",
	"#.####.33333333333333####H############################################################",
	"#H####.33333333333333####H############################################################",
	"#.####.33333333333333####H############################################################",
	"#H####.33333333333333####H############################################################",
	"#.####.33333333333333####H############################################################",
	"#H####.33333333333333####H############################################################",
	"#.####.##################H############################################################",
	"#H........L.........#####H############################################################",
	"#########E#########H.....H############################################################",
	"#########################H############################################################",
	"#########################H############################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################################################",
	"######################################################################################",
	"######################################################################################",
	"######################################################################################",
	"######################################################################################"
]
const BOULDERBURIAL_ROWS: PackedStringArray = [
	"#####################################################################################",
	"#S###################################################################################",
	"#.###################################################################################",
	"#H####...................H###########################################################",
	"#.####.22222222222222####H###########################################################",
	"#H####.22222222222222####H###########################################################",
	"#.####.22222222222222####H###########################################################",
	"#H####.22222222222222####H###########################################################",
	"#.####.22222222222222####H###########################################################",
	"#H####.22222222222222####H###########################################################",
	"#.####.##################H###########################################################",
	"#H........L.........#####H###########################################################",
	"#########E#########H.....H###########################################################",
	"#########################H###########################################################",
	"#########################H###########################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################################################",
	"#####################################################################################",
	"#####################################################################################",
	"#####################################################################################",
	"#####################################################################################"
]
const RINGCAIRN_ROWS: PackedStringArray = [
	"####################################################################################",
	"#S##################################################################################",
	"#.##################################################################################",
	"#H####...................H##########################################################",
	"#.####.11111111111111####H##########################################################",
	"#H####.11111111111111####H##########################################################",
	"#.####.11111111111111####H##########################################################",
	"#H####.11111111111111####H##########################################################",
	"#.####.11111111111111####H##########################################################",
	"#H####.11111111111111####H##########################################################",
	"#.####.##################H##########################################################",
	"#H........L.........#####H##########################################################",
	"#########E#########H.....H##########################################################",
	"#########################H##########################################################",
	"#########################H##########################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##################################################",
	"####################################################################################",
	"####################################################################################",
	"####################################################################################",
	"####################################################################################"
]
const HEELCAIRN_ROWS: PackedStringArray = [
	"###################################################################################",
	"#S#################################################################################",
	"#.#################################################################################",
	"#H####...................H#########################################################",
	"#.####.00000000000000####H#########################################################",
	"#H####.00000000000000####H#########################################################",
	"#.####.00000000000000####H#########################################################",
	"#H####.00000000000000####H#########################################################",
	"#.####.00000000000000####H#########################################################",
	"#H####.00000000000000####H#########################################################",
	"#.####.##################H#########################################################",
	"#H........L.........#####H#########################################################",
	"#########E#########H.....H#########################################################",
	"#########################H#########################################################",
	"#########################H#########################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################################################",
	"###################################################################################",
	"###################################################################################",
	"###################################################################################",
	"###################################################################################"
]
const STALLEDCAIRN_ROWS: PackedStringArray = [
	"##################################################################################",
	"#S################################################################################",
	"#.################################################################################",
	"#H####...................H########################################################",
	"#.####.yyyyyyyyyyyyyy####H########################################################",
	"#H####.yyyyyyyyyyyyyy####H########################################################",
	"#.####.yyyyyyyyyyyyyy####H########################################################",
	"#H####.yyyyyyyyyyyyyy####H########################################################",
	"#.####.yyyyyyyyyyyyyy####H########################################################",
	"#H####.yyyyyyyyyyyyyy####H########################################################",
	"#.####.##################H########################################################",
	"#H........L.........#####H########################################################",
	"#########E#########H.....H########################################################",
	"#########################H########################################################",
	"#########################H########################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################################################",
	"##################################################################################",
	"##################################################################################",
	"##################################################################################",
	"##################################################################################"
]
const CHAMBEREDCAIRN_ROWS: PackedStringArray = [
	"#################################################################################",
	"#S###############################################################################",
	"#.###############################################################################",
	"#H####...................H#######################################################",
	"#.####.wwwwwwwwwwwwww####H#######################################################",
	"#H####.wwwwwwwwwwwwww####H#######################################################",
	"#.####.wwwwwwwwwwwwww####H#######################################################",
	"#H####.wwwwwwwwwwwwww####H#######################################################",
	"#.####.wwwwwwwwwwwwww####H#######################################################",
	"#H####.wwwwwwwwwwwwww####H#######################################################",
	"#.####.##################H#######################################################",
	"#H........L.........#####H#######################################################",
	"#########E#########H.....H#######################################################",
	"#########################H#######################################################",
	"#########################H#######################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###############################################",
	"#################################################################################",
	"#################################################################################",
	"#################################################################################",
	"#################################################################################"
]
const HUNEBED_ROWS: PackedStringArray = [
	"################################################################################",
	"#S##############################################################################",
	"#.##############################################################################",
	"#H####...................H######################################################",
	"#.####.vvvvvvvvvvvvvv####H######################################################",
	"#H####.vvvvvvvvvvvvvv####H######################################################",
	"#.####.vvvvvvvvvvvvvv####H######################################################",
	"#H####.vvvvvvvvvvvvvv####H######################################################",
	"#.####.vvvvvvvvvvvvvv####H######################################################",
	"#H####.vvvvvvvvvvvvvv####H######################################################",
	"#.####.##################H######################################################",
	"#H........L.........#####H######################################################",
	"#########E#########H.....H######################################################",
	"#########################H######################################################",
	"#########################H######################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##############################################",
	"################################################################################",
	"################################################################################",
	"################################################################################",
	"################################################################################"
]
const PORTALTOMB_ROWS: PackedStringArray = [
	"###############################################################################",
	"#S#############################################################################",
	"#.#############################################################################",
	"#H####...................H#####################################################",
	"#.####.uuuuuuuuuuuuuu####H#####################################################",
	"#H####.uuuuuuuuuuuuuu####H#####################################################",
	"#.####.uuuuuuuuuuuuuu####H#####################################################",
	"#H####.uuuuuuuuuuuuuu####H#####################################################",
	"#.####.uuuuuuuuuuuuuu####H#####################################################",
	"#H####.uuuuuuuuuuuuuu####H#####################################################",
	"#.####.##################H#####################################################",
	"#H........L.........#####H#####################################################",
	"#########E#########H.....H#####################################################",
	"#########################H#####################################################",
	"#########################H#####################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#############################################",
	"###############################################################################",
	"###############################################################################",
	"###############################################################################",
	"###############################################################################"
]
const WEDGEGRAVE_ROWS: PackedStringArray = [
	"##############################################################################",
	"#S############################################################################",
	"#.############################################################################",
	"#H####...................H####################################################",
	"#.####.tttttttttttttt####H####################################################",
	"#H####.tttttttttttttt####H####################################################",
	"#.####.tttttttttttttt####H####################################################",
	"#H####.tttttttttttttt####H####################################################",
	"#.####.tttttttttttttt####H####################################################",
	"#H####.tttttttttttttt####H####################################################",
	"#.####.##################H####################################################",
	"#H........L.........#####H####################################################",
	"#########E#########H.....H####################################################",
	"#########################H####################################################",
	"#########################H####################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH############################################",
	"##############################################################################",
	"##############################################################################",
	"##############################################################################",
	"##############################################################################"
]
const COURTCAIRN_ROWS: PackedStringArray = [
	"#############################################################################",
	"#S###########################################################################",
	"#.###########################################################################",
	"#H####...................H###################################################",
	"#.####.ssssssssssssss####H###################################################",
	"#H####.ssssssssssssss####H###################################################",
	"#.####.ssssssssssssss####H###################################################",
	"#H####.ssssssssssssss####H###################################################",
	"#.####.ssssssssssssss####H###################################################",
	"#H####.ssssssssssssss####H###################################################",
	"#.####.##################H###################################################",
	"#H........L.........#####H###################################################",
	"#########E#########H.....H###################################################",
	"#########################H###################################################",
	"#########################H###################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###########################################",
	"#############################################################################",
	"#############################################################################",
	"#############################################################################",
	"#############################################################################"
]
const LONGBARROW_ROWS: PackedStringArray = [
	"############################################################################",
	"#S##########################################################################",
	"#.##########################################################################",
	"#H####...................H##################################################",
	"#.####.rrrrrrrrrrrrrr####H##################################################",
	"#H####.rrrrrrrrrrrrrr####H##################################################",
	"#.####.rrrrrrrrrrrrrr####H##################################################",
	"#H####.rrrrrrrrrrrrrr####H##################################################",
	"#.####.rrrrrrrrrrrrrr####H##################################################",
	"#H####.rrrrrrrrrrrrrr####H##################################################",
	"#.####.##################H##################################################",
	"#H........L.........#####H##################################################",
	"#########E#########H.....H##################################################",
	"#########################H##################################################",
	"#########################H##################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##########################################",
	"############################################################################",
	"############################################################################",
	"############################################################################",
	"############################################################################"
]
const PASSAGEGRAVE_ROWS: PackedStringArray = [
	"###########################################################################",
	"#S#########################################################################",
	"#.#########################################################################",
	"#H####...................H#################################################",
	"#.####.qqqqqqqqqqqqqq####H#################################################",
	"#H####.qqqqqqqqqqqqqq####H#################################################",
	"#.####.qqqqqqqqqqqqqq####H#################################################",
	"#H####.qqqqqqqqqqqqqq####H#################################################",
	"#.####.qqqqqqqqqqqqqq####H#################################################",
	"#H####.qqqqqqqqqqqqqq####H#################################################",
	"#.####.##################H#################################################",
	"#H........L.........#####H#################################################",
	"#########E#########H.....H#################################################",
	"#########################H#################################################",
	"#########################H#################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#########################################",
	"###########################################################################",
	"###########################################################################",
	"###########################################################################",
	"###########################################################################"
]
const GALLERYGRAVE_ROWS: PackedStringArray = [
	"##########################################################################",
	"#S########################################################################",
	"#.########################################################################",
	"#H####...................H################################################",
	"#.####.pppppppppppppp####H################################################",
	"#H####.pppppppppppppp####H################################################",
	"#.####.pppppppppppppp####H################################################",
	"#H####.pppppppppppppp####H################################################",
	"#.####.pppppppppppppp####H################################################",
	"#H####.pppppppppppppp####H################################################",
	"#.####.##################H################################################",
	"#H........L.........#####H################################################",
	"#########E#########H.....H################################################",
	"#########################H################################################",
	"#########################H################################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH########################################",
	"##########################################################################",
	"##########################################################################",
	"##########################################################################",
	"##########################################################################"
]
const PERISTALITH_ROWS: PackedStringArray = [
	"#########################################################################",
	"#S#######################################################################",
	"#.#######################################################################",
	"#H####...................H###############################################",
	"#.####.oooooooooooooo####H###############################################",
	"#H####.oooooooooooooo####H###############################################",
	"#.####.oooooooooooooo####H###############################################",
	"#H####.oooooooooooooo####H###############################################",
	"#.####.oooooooooooooo####H###############################################",
	"#H####.oooooooooooooo####H###############################################",
	"#.####.##################H###############################################",
	"#H........L.........#####H###############################################",
	"#########E#########H.....H###############################################",
	"#########################H###############################################",
	"#########################H###############################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#######################################",
	"#########################################################################",
	"#########################################################################",
	"#########################################################################",
	"#########################################################################"
]
const KISTVAEN_ROWS: PackedStringArray = [
	"########################################################################",
	"#S######################################################################",
	"#.######################################################################",
	"#H####...................H##############################################",
	"#.####.nnnnnnnnnnnnnn####H##############################################",
	"#H####.nnnnnnnnnnnnnn####H##############################################",
	"#.####.nnnnnnnnnnnnnn####H##############################################",
	"#H####.nnnnnnnnnnnnnn####H##############################################",
	"#.####.nnnnnnnnnnnnnn####H##############################################",
	"#H####.nnnnnnnnnnnnnn####H##############################################",
	"#.####.##################H##############################################",
	"#H........L.........#####H##############################################",
	"#########E#########H.....H##############################################",
	"#########################H##############################################",
	"#########################H##############################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH######################################",
	"########################################################################",
	"########################################################################",
	"########################################################################",
	"########################################################################"
]
const CIST_ROWS: PackedStringArray = [
	"#######################################################################",
	"#S#####################################################################",
	"#.#####################################################################",
	"#H####...................H#############################################",
	"#.####.mmmmmmmmmmmmmm####H#############################################",
	"#H####.mmmmmmmmmmmmmm####H#############################################",
	"#.####.mmmmmmmmmmmmmm####H#############################################",
	"#H####.mmmmmmmmmmmmmm####H#############################################",
	"#.####.mmmmmmmmmmmmmm####H#############################################",
	"#H####.mmmmmmmmmmmmmm####H#############################################",
	"#.####.##################H#############################################",
	"#H........L.........#####H#############################################",
	"#########E#########H.....H#############################################",
	"#########################H#############################################",
	"#########################H#############################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#####################################",
	"#######################################################################",
	"#######################################################################",
	"#######################################################################",
	"#######################################################################"
]
const ORTHOSTAT_ROWS: PackedStringArray = [
	"######################################################################",
	"#S####################################################################",
	"#.####################################################################",
	"#H####...................H############################################",
	"#.####.llllllllllllll####H############################################",
	"#H####.llllllllllllll####H############################################",
	"#.####.llllllllllllll####H############################################",
	"#H####.llllllllllllll####H############################################",
	"#.####.llllllllllllll####H############################################",
	"#H####.llllllllllllll####H############################################",
	"#.####.##################H############################################",
	"#H........L.........#####H############################################",
	"#########E#########H.....H############################################",
	"#########################H############################################",
	"#########################H############################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH####################################",
	"######################################################################",
	"######################################################################",
	"######################################################################",
	"######################################################################"
]
const MONOLITH_ROWS: PackedStringArray = [
	"#####################################################################",
	"#S###################################################################",
	"#.###################################################################",
	"#H####...................H###########################################",
	"#.####.kkkkkkkkkkkkkk####H###########################################",
	"#H####.kkkkkkkkkkkkkk####H###########################################",
	"#.####.kkkkkkkkkkkkkk####H###########################################",
	"#H####.kkkkkkkkkkkkkk####H###########################################",
	"#.####.kkkkkkkkkkkkkk####H###########################################",
	"#H####.kkkkkkkkkkkkkk####H###########################################",
	"#.####.##################H###########################################",
	"#H........L.........#####H###########################################",
	"#########E#########H.....H###########################################",
	"#########################H###########################################",
	"#########################H###########################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH###################################",
	"#####################################################################",
	"#####################################################################",
	"#####################################################################",
	"#####################################################################"
]
const TRILITHON_ROWS: PackedStringArray = [
	"####################################################################",
	"#S##################################################################",
	"#.##################################################################",
	"#H####...................H##########################################",
	"#.####.jjjjjjjjjjjjjj####H##########################################",
	"#H####.jjjjjjjjjjjjjj####H##########################################",
	"#.####.jjjjjjjjjjjjjj####H##########################################",
	"#H####.jjjjjjjjjjjjjj####H##########################################",
	"#.####.jjjjjjjjjjjjjj####H##########################################",
	"#H####.jjjjjjjjjjjjjj####H##########################################",
	"#.####.##################H##########################################",
	"#H........L.........#####H##########################################",
	"#########E#########H.....H##########################################",
	"#########################H##########################################",
	"#########################H##########################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH##################################",
	"####################################################################",
	"####################################################################",
	"####################################################################",
	"####################################################################"
]
const MENHIR_ROWS: PackedStringArray = [
	"###################################################################",
	"#S#################################################################",
	"#.#################################################################",
	"#H####...................H#########################################",
	"#.####.iiiiiiiiiiiiii####H#########################################",
	"#H####.iiiiiiiiiiiiii####H#########################################",
	"#.####.iiiiiiiiiiiiii####H#########################################",
	"#H####.iiiiiiiiiiiiii####H#########################################",
	"#.####.iiiiiiiiiiiiii####H#########################################",
	"#H####.iiiiiiiiiiiiii####H#########################################",
	"#.####.##################H#########################################",
	"#H........L.........#####H#########################################",
	"#########E#########H.....H#########################################",
	"#########################H#########################################",
	"#########################H#########################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH#################################",
	"###################################################################",
	"###################################################################",
	"###################################################################",
	"###################################################################"
]
const CROMLECH_ROWS: PackedStringArray = [
	"##################################################################",
	"#S################################################################",
	"#.################################################################",
	"#H####...................H########################################",
	"#.####.hhhhhhhhhhhhhh####H########################################",
	"#H####.hhhhhhhhhhhhhh####H########################################",
	"#.####.hhhhhhhhhhhhhh####H########################################",
	"#H####.hhhhhhhhhhhhhh####H########################################",
	"#.####.hhhhhhhhhhhhhh####H########################################",
	"#H####.hhhhhhhhhhhhhh####H########################################",
	"#.####.##################H########################################",
	"#H........L.........#####H########################################",
	"#########E#########H.....H########################################",
	"#########################H########################################",
	"#########################H########################################",
	"#########################HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH######",
	"#########################HHHHHHHHH################################",
	"##################################################################",
	"##################################################################",
	"##################################################################",
	"##################################################################",
]








enum Tile { WALL, FLOOR, HAZARD, LIFT }
enum Mark { NONE, CORRIDOR, WALL, HAZARD }
enum EndReason { NONE, EXTRACTED, LAMP_OUT, ABANDONED }
enum Action { TURN_LEFT, TURN_RIGHT, FORWARD, BACK, STRAFE_LEFT, STRAFE_RIGHT, WAIT, MARK }

class Floor extends RefCounted:
	var id: String
	var title: String
	var rows: PackedStringArray
	var loop_name: String
	var loop: Array
	var record: String

class RunState extends RefCounted:
	var floor: Floor
	var pos: Vector2i
	var facing: int
	var oil: int
	var flask_capacity: int
	var marks: Dictionary
	var telegraph_index: int
	var end_reason: int
	var last_hit: bool
	var settled: bool

class Campaign extends RefCounted:
	var purse: int
	var flask_oil: int
	var upgraded: bool
	var last_bill: Dictionary
	var last_outcome: String
	var last_floor_id: String
	var completed: Dictionary


static var _floor_list: Array = []


static func floors() -> Array:
	if _floor_list.is_empty():
		_floor_list = [_make_cellar(), _make_cistern(), _make_cloister(), _make_crypt(), _make_ossuary(), _make_reliquary(), _make_undercroft(), _make_wellhouse(), _make_scriptorium(), _make_binding(), _make_chartroom(), _make_bellloft(), _make_clockroom(), _make_font(), _make_apse(), _make_choir(), _make_rood(), _make_crossing(), _make_transept(), _make_ambulatory(), _make_chevet(), _make_retrochoir(), _make_ladychapel(), _make_feretory(), _make_chantry(), _make_sacristy(), _make_pyx(), _make_aumbry(), _make_piscina(), _make_sedilia(), _make_credence(), _make_reredos(), _make_predella(), _make_dossal(), _make_retable(), _make_tester(), _make_riddel(), _make_frontal(), _make_pall(), _make_herse(), _make_catafalque(), _make_bier(), _make_cerecloth(), _make_hearse(), _make_shroud(), _make_pyre(), _make_cenotaph(), _make_winding(), _make_charnel(), _make_sepulchre(), _make_vault(), _make_cairn(), _make_columbarium(), _make_loculus(), _make_arcosolium(), _make_cubiculum(), _make_hypogeum(), _make_catacomb(), _make_mausoleum(), _make_tumulus(), _make_barrow(), _make_dolmen(), _make_cromlech(), _make_menhir(), _make_trilithon(), _make_monolith(), _make_orthostat(), _make_cist(), _make_kistvaen(), _make_peristalith(), _make_gallerygrave(), _make_passagegrave(), _make_longbarrow(), _make_courtcairn(), _make_wedgegrave(), _make_portaltomb(), _make_hunebed(), _make_chamberedcairn(), _make_stalledcairn(), _make_heelcairn(), _make_ringcairn(), _make_boulderburial(), _make_entrancegrave(), _make_courtgrave(), _make_quoit(), _make_clava(), _make_souterrain(), _make_leacht(), _make_fulacht(), _make_carnedd(), _make_henge(), _make_dysse(), _make_gallan(), _make_sarsen(), _make_tolmen(), _make_talayot(), _make_naveta(), _make_broch(), _make_nuraghe(), _make_tholos(), _make_allee(), _make_mastaba(), _make_dromos(), _make_stomion(), _make_bothros(), _make_stela(), _make_baetyl(), _make_betyl(), _make_cippus(), _make_peulvan(), _make_galgal(), _make_tertre(), _make_recumbent(), _make_avenue(), _make_obelisk(), _make_ziggurat(), _make_favissa(), _make_heroon(), _make_naos(), _make_serdab(), _make_temenos(), _make_crepidoma(), _make_stylobate(), _make_stereobate(), _make_podium(), _make_anta(), _make_prodomos(), _make_thalamos(), _make_solea(), _make_bema(), _make_ciborium(), _make_baldachin(), _make_specus(), _make_mundus(), _make_puticuli(), _make_naiskos(), _make_adyton(), _make_opisthodomos()]
	return _floor_list


static func default_floor() -> Floor:
	return floors()[0]


static func floor_named(id: String) -> Floor:
	for floor in floors():
		if floor.id == id:
			return floor
	return null


static func _use(floor: Floor) -> Floor:
	if floor == null:
		return default_floor()
	return floor


static func _make_cellar() -> Floor:
	var floor := Floor.new()
	floor.id = "cellar"
	floor.title = "The Cellar"
	floor.rows = CELLAR_ROWS
	floor.loop_name = "East square"
	floor.loop = [Vector2i(8, 3), Vector2i(9, 3), Vector2i(9, 4), Vector2i(8, 4)]
	floor.record = CELLAR_RECORD
	return floor


static func _make_cistern() -> Floor:
	var floor := Floor.new()
	floor.id = "cistern"
	floor.title = "The Cistern"
	floor.rows = CISTERN_ROWS
	floor.loop_name = "Cistern ring"
	var ring: Array = []
	for x in range(3, 8):
		ring.append(Vector2i(x, 3))
	for y in range(4, 7):
		ring.append(Vector2i(3, y))
		ring.append(Vector2i(7, y))
	for x in range(3, 8):
		ring.append(Vector2i(x, 7))
	floor.loop = ring
	floor.record = CISTERN_RECORD
	return floor


static func _make_cloister() -> Floor:
	var floor := Floor.new()
	floor.id = "cloister"
	floor.title = "The Cloister"
	floor.rows = CLOISTER_ROWS
	floor.loop_name = "Cloister walk"
	var ring: Array = []
	for x in range(3, 10):
		ring.append(Vector2i(x, 3))
	for y in range(4, 6):
		ring.append(Vector2i(3, y))
		ring.append(Vector2i(9, y))
	for x in range(3, 10):
		ring.append(Vector2i(x, 6))
	floor.loop = ring
	floor.record = CLOISTER_RECORD
	return floor


static func _make_crypt() -> Floor:
	var floor := Floor.new()
	floor.id = "crypt"
	floor.title = "The Crypt"
	floor.rows = CRYPT_ROWS
	floor.loop_name = "Crypt ring"
	var ring: Array = []
	for x in range(3, 9):
		ring.append(Vector2i(x, 2))
	for y in range(3, 7):
		ring.append(Vector2i(3, y))
		ring.append(Vector2i(8, y))
	for x in range(3, 9):
		ring.append(Vector2i(x, 7))
	floor.loop = ring
	floor.record = CRYPT_RECORD
	return floor


static func _make_ossuary() -> Floor:
	var floor := Floor.new()
	floor.id = "ossuary"
	floor.title = "The Ossuary"
	floor.rows = OSSUARY_ROWS
	floor.loop_name = "Ossuary ring"
	var ring: Array = []
	for x in range(3, 11):
		ring.append(Vector2i(x, 2))
	for y in range(3, 6):
		ring.append(Vector2i(3, y))
		ring.append(Vector2i(10, y))
	for x in range(3, 11):
		ring.append(Vector2i(x, 6))
	floor.loop = ring
	floor.record = OSSUARY_RECORD
	return floor


static func _make_reliquary() -> Floor:
	var floor := Floor.new()
	floor.id = "reliquary"
	floor.title = "The Reliquary"
	floor.rows = RELIQUARY_ROWS
	floor.loop_name = "Reliquary ring"
	var ring: Array = []
	for x in range(4, 9):
		ring.append(Vector2i(x, 2))
	for y in range(3, 8):
		ring.append(Vector2i(4, y))
		ring.append(Vector2i(8, y))
	for x in range(4, 9):
		ring.append(Vector2i(x, 8))
	floor.loop = ring
	floor.record = RELIQUARY_RECORD
	return floor


static func _make_undercroft() -> Floor:
	var floor := Floor.new()
	floor.id = "undercroft"
	floor.title = "The Undercroft"
	floor.rows = UNDERCROFT_ROWS
	floor.loop_name = "Undercroft ring"
	var ring: Array = []
	for x in range(5, 10):
		ring.append(Vector2i(x, 2))
	for y in range(3, 10):
		ring.append(Vector2i(5, y))
		ring.append(Vector2i(9, y))
	for x in range(5, 10):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = UNDERCROFT_RECORD
	return floor


static func _make_wellhouse() -> Floor:
	var floor := Floor.new()
	floor.id = "wellhouse"
	floor.title = "The Well House"
	floor.rows = WELL_ROWS
	floor.loop_name = "Well ring"
	var ring: Array = []
	for x in range(4, 11):
		ring.append(Vector2i(x, 2))
	for y in range(3, 9):
		ring.append(Vector2i(4, y))
		ring.append(Vector2i(10, y))
	for x in range(4, 11):
		ring.append(Vector2i(x, 9))
	floor.loop = ring
	floor.record = WELL_RECORD
	return floor


static func _make_scriptorium() -> Floor:
	var floor := Floor.new()
	floor.id = "scriptorium"
	floor.title = "The Scriptorium"
	floor.rows = SCRIPTORIUM_ROWS
	floor.loop_name = "Scriptorium ring"
	var ring: Array = []
	for x in range(5, 11):
		ring.append(Vector2i(x, 2))
	for y in range(3, 8):
		ring.append(Vector2i(10, y))
	ring.append(Vector2i(9, 7))
	for y in range(7, 11):
		ring.append(Vector2i(8, y))
	for x in range(8, 4, -1):
		ring.append(Vector2i(x, 11))
	for y in range(10, 2, -1):
		ring.append(Vector2i(5, y))
	floor.loop = ring
	floor.record = SCRIPTORIUM_RECORD
	return floor


static func _make_binding() -> Floor:
	var floor := Floor.new()
	floor.id = "binding"
	floor.title = "The Binding"
	floor.rows = BINDING_ROWS
	floor.loop_name = "Binding ring"
	var ring: Array = []
	for x in range(4, 9):
		ring.append(Vector2i(x, 2))
	for y in range(3, 8):
		ring.append(Vector2i(4, y))
		ring.append(Vector2i(8, y))
	for x in range(4, 9):
		ring.append(Vector2i(x, 8))
	floor.loop = ring
	floor.record = BINDING_RECORD
	return floor


static func _make_chartroom() -> Floor:
	var floor := Floor.new()
	floor.id = "chartroom"
	floor.title = "The Chart Room"
	floor.rows = CHART_ROWS
	floor.loop_name = "Chart room ring"
	var ring: Array = []
	for x in range(8, 12):
		ring.append(Vector2i(x, 1))
	for y in range(2, 10):
		ring.append(Vector2i(8, y))
		ring.append(Vector2i(11, y))
	for x in range(8, 12):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CHART_RECORD
	return floor


static func _make_bellloft() -> Floor:
	var floor := Floor.new()
	floor.id = "bellloft"
	floor.title = "The Bell Loft"
	floor.rows = BELL_ROWS
	floor.loop_name = "Bell loft ring"
	var ring: Array = []
	for x in range(5, 11):
		ring.append(Vector2i(x, 3))
	for y in range(4, 8):
		ring.append(Vector2i(5, y))
		ring.append(Vector2i(10, y))
	for x in range(5, 11):
		ring.append(Vector2i(x, 8))
	floor.loop = ring
	floor.record = BELL_RECORD
	return floor


static func _make_clockroom() -> Floor:
	var floor := Floor.new()
	floor.id = "clockroom"
	floor.title = "The Clock Room"
	floor.rows = CLOCK_ROWS
	floor.loop_name = "Clock room ring"
	var ring: Array = []
	for x in range(5, 12):
		ring.append(Vector2i(x, 3))
	for y in range(4, 8):
		ring.append(Vector2i(5, y))
		ring.append(Vector2i(11, y))
	for x in range(5, 12):
		ring.append(Vector2i(x, 8))
	floor.loop = ring
	floor.record = CLOCK_RECORD
	return floor


static func _make_font() -> Floor:
	var floor := Floor.new()
	floor.id = "font"
	floor.title = "The Font"
	floor.rows = FONT_ROWS
	floor.loop_name = "Font ring"
	var ring: Array = []
	for x in range(6, 12):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(11, y))
	for x in range(6, 12):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = FONT_RECORD
	return floor


static func _make_apse() -> Floor:
	var floor := Floor.new()
	floor.id = "apse"
	floor.title = "The Apse"
	floor.rows = APSE_ROWS
	floor.loop_name = "Apse ring"
	var ring: Array = []
	for x in range(6, 13):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(12, y))
	for x in range(6, 13):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = APSE_RECORD
	return floor


static func _make_choir() -> Floor:
	var floor := Floor.new()
	floor.id = "choir"
	floor.title = "The Choir"
	floor.rows = CHOIR_ROWS
	floor.loop_name = "Choir ring"
	var ring: Array = []
	for x in range(6, 14):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(13, y))
	for x in range(6, 14):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CHOIR_RECORD
	return floor


static func _make_rood() -> Floor:
	var floor := Floor.new()
	floor.id = "rood"
	floor.title = "The Rood"
	floor.rows = ROOD_ROWS
	floor.loop_name = "Rood ring"
	var ring: Array = []
	for x in range(6, 15):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(14, y))
	for x in range(6, 15):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = ROOD_RECORD
	return floor


static func _make_crossing() -> Floor:
	var floor := Floor.new()
	floor.id = "crossing"
	floor.title = "The Crossing"
	floor.rows = CROSSING_ROWS
	floor.loop_name = "Crossing ring"
	var ring: Array = []
	for x in range(6, 16):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(15, y))
	for x in range(6, 16):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CROSSING_RECORD
	return floor


static func _make_transept() -> Floor:
	var floor := Floor.new()
	floor.id = "transept"
	floor.title = "The Transept"
	floor.rows = TRANSEPT_ROWS
	floor.loop_name = "Transept ring"
	var ring: Array = []
	for x in range(6, 17):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(16, y))
	for x in range(6, 17):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = TRANSEPT_RECORD
	return floor


static func _make_ambulatory() -> Floor:
	var floor := Floor.new()
	floor.id = "ambulatory"
	floor.title = "The Ambulatory"
	floor.rows = AMBULATORY_ROWS
	floor.loop_name = "Ambulatory ring"
	var ring: Array = []
	for x in range(6, 18):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(17, y))
	for x in range(6, 18):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = AMBULATORY_RECORD
	return floor


static func _make_chevet() -> Floor:
	var floor := Floor.new()
	floor.id = "chevet"
	floor.title = "The Chevet"
	floor.rows = CHEVET_ROWS
	floor.loop_name = "Chevet ring"
	var ring: Array = []
	for x in range(6, 19):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(18, y))
	for x in range(6, 19):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CHEVET_RECORD
	return floor



static func _make_retrochoir() -> Floor:
	var floor := Floor.new()
	floor.id = "retrochoir"
	floor.title = "The Retrochoir"
	floor.rows = RETROCHOIR_ROWS
	floor.loop_name = "Retrochoir ring"
	var ring: Array = []
	for x in range(6, 20):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(19, y))
	for x in range(6, 20):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = RETROCHOIR_RECORD
	return floor


static func _make_ladychapel() -> Floor:
	var floor := Floor.new()
	floor.id = "ladychapel"
	floor.title = "The Lady Chapel"
	floor.rows = LADY_CHAPEL_ROWS
	floor.loop_name = "Lady chapel ring"
	var ring: Array = []
	for x in range(6, 21):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(20, y))
	for x in range(6, 21):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = LADY_CHAPEL_RECORD
	return floor


static func _make_feretory() -> Floor:
	var floor := Floor.new()
	floor.id = "feretory"
	floor.title = "The Feretory"
	floor.rows = FERETORY_ROWS
	floor.loop_name = "Feretory ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = FERETORY_RECORD
	return floor


static func _make_chantry() -> Floor:
	var floor := Floor.new()
	floor.id = "chantry"
	floor.title = "The Chantry"
	floor.rows = CHANTRY_ROWS
	floor.loop_name = "Chantry ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CHANTRY_RECORD
	return floor


static func _make_sacristy() -> Floor:
	var floor := Floor.new()
	floor.id = "sacristy"
	floor.title = "The Sacristy"
	floor.rows = SACRISTY_ROWS
	floor.loop_name = "Sacristy ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = SACRISTY_RECORD
	return floor

static func _make_pyx() -> Floor:
	var floor := Floor.new()
	floor.id = "pyx"
	floor.title = "The Pyx Chamber"
	floor.rows = PYX_ROWS
	floor.loop_name = "Pyx ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = PYX_RECORD
	return floor

static func _make_aumbry() -> Floor:
	var floor := Floor.new()
	floor.id = "aumbry"
	floor.title = "The Aumbry"
	floor.rows = AUMBRY_ROWS
	floor.loop_name = "Aumbry ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = AUMBRY_RECORD
	return floor

static func _make_piscina() -> Floor:
	var floor := Floor.new()
	floor.id = "piscina"
	floor.title = "The Piscina"
	floor.rows = PISCINA_ROWS
	floor.loop_name = "Piscina ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = PISCINA_RECORD
	return floor

static func _make_sedilia() -> Floor:
	var floor := Floor.new()
	floor.id = "sedilia"
	floor.title = "The Sedilia"
	floor.rows = SEDILIA_ROWS
	floor.loop_name = "Sedilia ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = SEDILIA_RECORD
	return floor

static func _make_credence() -> Floor:
	var floor := Floor.new()
	floor.id = "credence"
	floor.title = "The Credence"
	floor.rows = CREDENCE_ROWS
	floor.loop_name = "Credence ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = CREDENCE_RECORD
	return floor


static func _make_reredos() -> Floor:
	var floor := Floor.new()
	floor.id = "reredos"
	floor.title = "The Reredos"
	floor.rows = REREDOS_ROWS
	floor.loop_name = "Reredos ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(6, y))
		ring.append(Vector2i(21, y))
	for x in range(6, 9):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(10, 11))
	for x in range(10, 22):
		ring.append(Vector2i(x, 10))
	floor.loop = ring
	floor.record = REREDOS_RECORD
	return floor


static func _make_predella() -> Floor:
	var floor := Floor.new()
	floor.id = "predella"
	floor.title = "The Predella"
	floor.rows = PREDELLA_ROWS
	floor.loop_name = "Predella ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 9, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(7, 10))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = PREDELLA_RECORD
	return floor



static func _make_dossal() -> Floor:
	var floor := Floor.new()
	floor.id = "dossal"
	floor.title = "The Dossal"
	floor.rows = DOSSAL_ROWS
	floor.loop_name = "Dossal ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(7, 10))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = DOSSAL_RECORD
	return floor



static func _make_retable() -> Floor:
	var floor := Floor.new()
	floor.id = "retable"
	floor.title = "The Retable"
	floor.rows = RETABLE_ROWS
	floor.loop_name = "Retable ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(7, 10))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = RETABLE_RECORD
	return floor



static func _make_tester() -> Floor:
	var floor := Floor.new()
	floor.id = "tester"
	floor.title = "The Tester"
	floor.rows = TESTER_ROWS
	floor.loop_name = "Tester ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(7, 10))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = TESTER_RECORD
	return floor



static func _make_riddel() -> Floor:
	var floor := Floor.new()
	floor.id = "riddel"
	floor.title = "The Riddel"
	floor.rows = RIDDEL_ROWS
	floor.loop_name = "Riddel ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(7, 10))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = RIDDEL_RECORD
	return floor



static func _make_frontal() -> Floor:
	var floor := Floor.new()
	floor.id = "frontal"
	floor.title = "The Frontal"
	floor.rows = FRONTAL_ROWS
	floor.loop_name = "Frontal ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(4, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = FRONTAL_RECORD
	return floor



static func _make_pall() -> Floor:
	var floor := Floor.new()
	floor.id = "pall"
	floor.title = "The Pall"
	floor.rows = PALL_ROWS
	floor.loop_name = "Pall ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(5, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = PALL_RECORD
	return floor



static func _make_herse() -> Floor:
	var floor := Floor.new()
	floor.id = "herse"
	floor.title = "The Herse"
	floor.rows = HERSE_ROWS
	floor.loop_name = "Herse ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(6, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = HERSE_RECORD
	return floor



static func _make_catafalque() -> Floor:
	var floor := Floor.new()
	floor.id = "catafalque"
	floor.title = "The Catafalque"
	floor.rows = CATAFALQUE_ROWS
	floor.loop_name = "Catafalque ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(7, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CATAFALQUE_RECORD
	return floor



static func _make_bier() -> Floor:
	var floor := Floor.new()
	floor.id = "bier"
	floor.title = "The Bier"
	floor.rows = BIER_ROWS
	floor.loop_name = "Bier ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(8, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = BIER_RECORD
	return floor



static func _make_cerecloth() -> Floor:
	var floor := Floor.new()
	floor.id = "cerecloth"
	floor.title = "The Cerecloth"
	floor.rows = CERECLOTH_ROWS
	floor.loop_name = "Cerecloth ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for y in range(9, 10):
		ring.append(Vector2i(21, y))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CERECLOTH_RECORD
	return floor



static func _make_hearse() -> Floor:
	var floor := Floor.new()
	floor.id = "hearse"
	floor.title = "The Hearse"
	floor.rows = HEARSE_ROWS
	floor.loop_name = "Hearse ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(21, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = HEARSE_RECORD
	return floor



static func _make_shroud() -> Floor:
	var floor := Floor.new()
	floor.id = "shroud"
	floor.title = "The Shroud"
	floor.rows = SHROUD_ROWS
	floor.loop_name = "Shroud ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(20, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = SHROUD_RECORD
	return floor



static func _make_pyre() -> Floor:
	var floor := Floor.new()
	floor.id = "pyre"
	floor.title = "The Pyre"
	floor.rows = PYRE_ROWS
	floor.loop_name = "Pyre ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(19, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = PYRE_RECORD
	return floor



static func _make_cenotaph() -> Floor:
	var floor := Floor.new()
	floor.id = "cenotaph"
	floor.title = "The Cenotaph"
	floor.rows = CENOTAPH_ROWS
	floor.loop_name = "Cenotaph ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(18, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CENOTAPH_RECORD
	return floor



static func _make_winding() -> Floor:
	var floor := Floor.new()
	floor.id = "winding"
	floor.title = "The Winding"
	floor.rows = WINDING_ROWS
	floor.loop_name = "Winding ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(17, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = WINDING_RECORD
	return floor



static func _make_charnel() -> Floor:
	var floor := Floor.new()
	floor.id = "charnel"
	floor.title = "The Charnel"
	floor.rows = CHARNEL_ROWS
	floor.loop_name = "Charnel ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(16, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CHARNEL_RECORD
	return floor



static func _make_sepulchre() -> Floor:
	var floor := Floor.new()
	floor.id = "sepulchre"
	floor.title = "The Sepulchre"
	floor.rows = SEPULCHRE_ROWS
	floor.loop_name = "Sepulchre ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(15, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = SEPULCHRE_RECORD
	return floor



static func _make_vault() -> Floor:
	var floor := Floor.new()
	floor.id = "vault"
	floor.title = "The Vault"
	floor.rows = VAULT_ROWS
	floor.loop_name = "Vault ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(14, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = VAULT_RECORD
	return floor



static func _make_cairn() -> Floor:
	var floor := Floor.new()
	floor.id = "cairn"
	floor.title = "The Cairn"
	floor.rows = CAIRN_ROWS
	floor.loop_name = "Cairn ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(13, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CAIRN_RECORD
	return floor



static func _make_columbarium() -> Floor:
	var floor := Floor.new()
	floor.id = "columbarium"
	floor.title = "The Columbarium"
	floor.rows = COLUMBARIUM_ROWS
	floor.loop_name = "Columbarium ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(12, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = COLUMBARIUM_RECORD
	return floor



static func _make_loculus() -> Floor:
	var floor := Floor.new()
	floor.id = "loculus"
	floor.title = "The Loculus"
	floor.rows = LOCULUS_ROWS
	floor.loop_name = "Loculus ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	for x in range(11, 10, -1):
		ring.append(Vector2i(x, 10))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = LOCULUS_RECORD
	return floor



static func _make_arcosolium() -> Floor:
	var floor := Floor.new()
	floor.id = "arcosolium"
	floor.title = "The Arcosolium"
	floor.rows = ARCOSOLIUM_ROWS
	floor.loop_name = "Arcosolium ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = ARCOSOLIUM_RECORD
	return floor



static func _make_cubiculum() -> Floor:
	var floor := Floor.new()
	floor.id = "cubiculum"
	floor.title = "The Cubiculum"
	floor.rows = CUBICULUM_ROWS
	floor.loop_name = "Cubiculum ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CUBICULUM_RECORD
	return floor


static func _make_hypogeum() -> Floor:
	var floor := Floor.new()
	floor.id = "hypogeum"
	floor.title = "The Hypogeum"
	floor.rows = HYPOGEUM_ROWS
	floor.loop_name = "Hypogeum ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = HYPOGEUM_RECORD
	return floor

static func _make_catacomb() -> Floor:
	var floor := Floor.new()
	floor.id = "catacomb"
	floor.title = "The Catacomb"
	floor.rows = CATACOMB_ROWS
	floor.loop_name = "Catacomb ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	floor.loop = ring
	floor.record = CATACOMB_RECORD
	return floor

static func _make_mausoleum() -> Floor:
	var floor := Floor.new()
	floor.id = "mausoleum"
	floor.title = "The Mausoleum"
	floor.rows = MAUSOLEUM_ROWS
	floor.loop_name = "Mausoleum ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	floor.loop = ring
	floor.record = MAUSOLEUM_RECORD
	return floor

static func _make_tumulus() -> Floor:
	var floor := Floor.new()
	floor.id = "tumulus"
	floor.title = "The Tumulus"
	floor.rows = TUMULUS_ROWS
	floor.loop_name = "Tumulus ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	floor.loop = ring
	floor.record = TUMULUS_RECORD
	return floor

static func _make_barrow() -> Floor:
	var floor := Floor.new()
	floor.id = "barrow"
	floor.title = "The Barrow"
	floor.rows = BARROW_ROWS
	floor.loop_name = "Barrow ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	floor.loop = ring
	floor.record = BARROW_RECORD
	return floor

static func _make_dolmen() -> Floor:
	var floor := Floor.new()
	floor.id = "dolmen"
	floor.title = "The Dolmen"
	floor.rows = DOLMEN_ROWS
	floor.loop_name = "Dolmen ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = DOLMEN_RECORD
	return floor

static func _make_naiskos() -> Floor:
	var floor := Floor.new()
	floor.id = "naiskos"
	floor.title = "The Naiskos"
	floor.rows = NAISKOS_ROWS
	floor.loop_name = "Naiskos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = NAISKOS_RECORD
	return floor



static func _make_opisthodomos() -> Floor:
	var floor := Floor.new()
	floor.id = "opisthodomos"
	floor.title = "The Opisthodomos"
	floor.rows = OPISTHODOMOS_ROWS
	floor.loop_name = "Opisthodomos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = OPISTHODOMOS_RECORD
	return floor


static func _make_adyton() -> Floor:
	var floor := Floor.new()
	floor.id = "adyton"
	floor.title = "The Adyton"
	floor.rows = ADYTON_ROWS
	floor.loop_name = "Adyton ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ADYTON_RECORD
	return floor


static func _make_puticuli() -> Floor:
	var floor := Floor.new()
	floor.id = "puticuli"
	floor.title = "The Puticuli"
	floor.rows = PUTICULI_ROWS
	floor.loop_name = "Puticuli ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PUTICULI_RECORD
	return floor


static func _make_mundus() -> Floor:
	var floor := Floor.new()
	floor.id = "mundus"
	floor.title = "The Mundus"
	floor.rows = MUNDUS_ROWS
	floor.loop_name = "Mundus ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = MUNDUS_RECORD
	return floor


static func _make_specus() -> Floor:
	var floor := Floor.new()
	floor.id = "specus"
	floor.title = "The Specus"
	floor.rows = SPECUS_ROWS
	floor.loop_name = "Specus ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = SPECUS_RECORD
	return floor


static func _make_baldachin() -> Floor:
	var floor := Floor.new()
	floor.id = "baldachin"
	floor.title = "The Baldachin"
	floor.rows = BALDACHIN_ROWS
	floor.loop_name = "Baldachin ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BALDACHIN_RECORD
	return floor


static func _make_ciborium() -> Floor:
	var floor := Floor.new()
	floor.id = "ciborium"
	floor.title = "The Ciborium"
	floor.rows = CIBORIUM_ROWS
	floor.loop_name = "Ciborium ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CIBORIUM_RECORD
	return floor


static func _make_bema() -> Floor:
	var floor := Floor.new()
	floor.id = "bema"
	floor.title = "The Bema"
	floor.rows = BEMA_ROWS
	floor.loop_name = "Bema ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BEMA_RECORD
	return floor


static func _make_solea() -> Floor:
	var floor := Floor.new()
	floor.id = "solea"
	floor.title = "The Solea"
	floor.rows = SOLEA_ROWS
	floor.loop_name = "Solea ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = SOLEA_RECORD
	return floor


static func _make_thalamos() -> Floor:
	var floor := Floor.new()
	floor.id = "thalamos"
	floor.title = "The Thalamos"
	floor.rows = THALAMOS_ROWS
	floor.loop_name = "Thalamos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = THALAMOS_RECORD
	return floor


static func _make_prodomos() -> Floor:
	var floor := Floor.new()
	floor.id = "prodomos"
	floor.title = "The Prodomos"
	floor.rows = PRODOMOS_ROWS
	floor.loop_name = "Prodomos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PRODOMOS_RECORD
	return floor


static func _make_anta() -> Floor:
	var floor := Floor.new()
	floor.id = "anta"
	floor.title = "The Anta"
	floor.rows = ANTA_ROWS
	floor.loop_name = "Anta ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ANTA_RECORD
	return floor


static func _make_podium() -> Floor:
	var floor := Floor.new()
	floor.id = "podium"
	floor.title = "The Podium"
	floor.rows = PODIUM_ROWS
	floor.loop_name = "Podium ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PODIUM_RECORD
	return floor


static func _make_stereobate() -> Floor:
	var floor := Floor.new()
	floor.id = "stereobate"
	floor.title = "The Stereobate"
	floor.rows = STEREOBATE_ROWS
	floor.loop_name = "Stereobate ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = STEREOBATE_RECORD
	return floor


static func _make_stylobate() -> Floor:
	var floor := Floor.new()
	floor.id = "stylobate"
	floor.title = "The Stylobate"
	floor.rows = STYLOBATE_ROWS
	floor.loop_name = "Stylobate ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = STYLOBATE_RECORD
	return floor


static func _make_crepidoma() -> Floor:
	var floor := Floor.new()
	floor.id = "crepidoma"
	floor.title = "The Crepidoma"
	floor.rows = CREPIDOMA_ROWS
	floor.loop_name = "Crepidoma ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CREPIDOMA_RECORD
	return floor


static func _make_temenos() -> Floor:
	var floor := Floor.new()
	floor.id = "temenos"
	floor.title = "The Temenos"
	floor.rows = TEMENOS_ROWS
	floor.loop_name = "Temenos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = TEMENOS_RECORD
	return floor


static func _make_serdab() -> Floor:
	var floor := Floor.new()
	floor.id = "serdab"
	floor.title = "The Serdab"
	floor.rows = SERDAB_ROWS
	floor.loop_name = "Serdab ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = SERDAB_RECORD
	return floor


static func _make_naos() -> Floor:
	var floor := Floor.new()
	floor.id = "naos"
	floor.title = "The Naos"
	floor.rows = NAOS_ROWS
	floor.loop_name = "Naos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = NAOS_RECORD
	return floor


static func _make_heroon() -> Floor:
	var floor := Floor.new()
	floor.id = "heroon"
	floor.title = "The Heroon"
	floor.rows = HEROON_ROWS
	floor.loop_name = "Heroon ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = HEROON_RECORD
	return floor


static func _make_favissa() -> Floor:
	var floor := Floor.new()
	floor.id = "favissa"
	floor.title = "The Favissa"
	floor.rows = FAVISSA_ROWS
	floor.loop_name = "Favissa ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = FAVISSA_RECORD
	return floor


static func _make_ziggurat() -> Floor:
	var floor := Floor.new()
	floor.id = "ziggurat"
	floor.title = "The Ziggurat"
	floor.rows = ZIGGURAT_ROWS
	floor.loop_name = "Ziggurat ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ZIGGURAT_RECORD
	return floor


static func _make_obelisk() -> Floor:
	var floor := Floor.new()
	floor.id = "obelisk"
	floor.title = "The Obelisk"
	floor.rows = OBELISK_ROWS
	floor.loop_name = "Obelisk ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = OBELISK_RECORD
	return floor


static func _make_avenue() -> Floor:
	var floor := Floor.new()
	floor.id = "avenue"
	floor.title = "The Avenue"
	floor.rows = AVENUE_ROWS
	floor.loop_name = "Avenue ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = AVENUE_RECORD
	return floor


static func _make_recumbent() -> Floor:
	var floor := Floor.new()
	floor.id = "recumbent"
	floor.title = "The Recumbent"
	floor.rows = RECUMBENT_ROWS
	floor.loop_name = "Recumbent ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = RECUMBENT_RECORD
	return floor


static func _make_tertre() -> Floor:
	var floor := Floor.new()
	floor.id = "tertre"
	floor.title = "The Tertre"
	floor.rows = TERTRE_ROWS
	floor.loop_name = "Tertre ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = TERTRE_RECORD
	return floor


static func _make_galgal() -> Floor:
	var floor := Floor.new()
	floor.id = "galgal"
	floor.title = "The Galgal"
	floor.rows = GALGAL_ROWS
	floor.loop_name = "Galgal ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = GALGAL_RECORD
	return floor


static func _make_peulvan() -> Floor:
	var floor := Floor.new()
	floor.id = "peulvan"
	floor.title = "The Peulvan"
	floor.rows = PEULVAN_ROWS
	floor.loop_name = "Peulvan ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PEULVAN_RECORD
	return floor


static func _make_cippus() -> Floor:
	var floor := Floor.new()
	floor.id = "cippus"
	floor.title = "The Cippus"
	floor.rows = CIPPUS_ROWS
	floor.loop_name = "Cippus ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CIPPUS_RECORD
	return floor


static func _make_betyl() -> Floor:
	var floor := Floor.new()
	floor.id = "betyl"
	floor.title = "The Betyl"
	floor.rows = BETYL_ROWS
	floor.loop_name = "Betyl ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BETYL_RECORD
	return floor


static func _make_baetyl() -> Floor:
	var floor := Floor.new()
	floor.id = "baetyl"
	floor.title = "The Baetyl"
	floor.rows = BAETYL_ROWS
	floor.loop_name = "Baetyl ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BAETYL_RECORD
	return floor


static func _make_stela() -> Floor:
	var floor := Floor.new()
	floor.id = "stela"
	floor.title = "The Stela"
	floor.rows = STELA_ROWS
	floor.loop_name = "Stela ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = STELA_RECORD
	return floor


static func _make_bothros() -> Floor:
	var floor := Floor.new()
	floor.id = "bothros"
	floor.title = "The Bothros"
	floor.rows = BOTHROS_ROWS
	floor.loop_name = "Bothros ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BOTHROS_RECORD
	return floor


static func _make_stomion() -> Floor:
	var floor := Floor.new()
	floor.id = "stomion"
	floor.title = "The Stomion"
	floor.rows = STOMION_ROWS
	floor.loop_name = "Stomion ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = STOMION_RECORD
	return floor


static func _make_dromos() -> Floor:
	var floor := Floor.new()
	floor.id = "dromos"
	floor.title = "The Dromos"
	floor.rows = DROMOS_ROWS
	floor.loop_name = "Dromos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = DROMOS_RECORD
	return floor


static func _make_mastaba() -> Floor:
	var floor := Floor.new()
	floor.id = "mastaba"
	floor.title = "The Mastaba"
	floor.rows = MASTABA_ROWS
	floor.loop_name = "Mastaba ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = MASTABA_RECORD
	return floor


static func _make_allee() -> Floor:
	var floor := Floor.new()
	floor.id = "allee"
	floor.title = "The Allee"
	floor.rows = ALLEE_ROWS
	floor.loop_name = "Allee ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ALLEE_RECORD
	return floor


static func _make_tholos() -> Floor:
	var floor := Floor.new()
	floor.id = "tholos"
	floor.title = "The Tholos"
	floor.rows = THOLOS_ROWS
	floor.loop_name = "Tholos ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = THOLOS_RECORD
	return floor


static func _make_nuraghe() -> Floor:
	var floor := Floor.new()
	floor.id = "nuraghe"
	floor.title = "The Nuraghe"
	floor.rows = NURAGHE_ROWS
	floor.loop_name = "Nuraghe ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = NURAGHE_RECORD
	return floor


static func _make_broch() -> Floor:
	var floor := Floor.new()
	floor.id = "broch"
	floor.title = "The Broch"
	floor.rows = BROCH_ROWS
	floor.loop_name = "Broch ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BROCH_RECORD
	return floor


static func _make_naveta() -> Floor:
	var floor := Floor.new()
	floor.id = "naveta"
	floor.title = "The Naveta"
	floor.rows = NAVETA_ROWS
	floor.loop_name = "Naveta ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = NAVETA_RECORD
	return floor


static func _make_talayot() -> Floor:
	var floor := Floor.new()
	floor.id = "talayot"
	floor.title = "The Talayot"
	floor.rows = TALAYOT_ROWS
	floor.loop_name = "Talayot ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = TALAYOT_RECORD
	return floor


static func _make_tolmen() -> Floor:
	var floor := Floor.new()
	floor.id = "tolmen"
	floor.title = "The Tolmen"
	floor.rows = TOLMEN_ROWS
	floor.loop_name = "Tolmen ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = TOLMEN_RECORD
	return floor


static func _make_sarsen() -> Floor:
	var floor := Floor.new()
	floor.id = "sarsen"
	floor.title = "The Sarsen"
	floor.rows = SARSEN_ROWS
	floor.loop_name = "Sarsen ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = SARSEN_RECORD
	return floor


static func _make_gallan() -> Floor:
	var floor := Floor.new()
	floor.id = "gallan"
	floor.title = "The Gallan"
	floor.rows = GALLAN_ROWS
	floor.loop_name = "Gallan ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = GALLAN_RECORD
	return floor


static func _make_dysse() -> Floor:
	var floor := Floor.new()
	floor.id = "dysse"
	floor.title = "The Dysse"
	floor.rows = DYSSE_ROWS
	floor.loop_name = "Dysse ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = DYSSE_RECORD
	return floor


static func _make_henge() -> Floor:
	var floor := Floor.new()
	floor.id = "henge"
	floor.title = "The Henge"
	floor.rows = HENGE_ROWS
	floor.loop_name = "Henge ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = HENGE_RECORD
	return floor


static func _make_carnedd() -> Floor:
	var floor := Floor.new()
	floor.id = "carnedd"
	floor.title = "The Carnedd"
	floor.rows = CARNEDD_ROWS
	floor.loop_name = "Carnedd ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CARNEDD_RECORD
	return floor


static func _make_fulacht() -> Floor:
	var floor := Floor.new()
	floor.id = "fulacht"
	floor.title = "The Fulacht"
	floor.rows = FULACHT_ROWS
	floor.loop_name = "Fulacht ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = FULACHT_RECORD
	return floor


static func _make_leacht() -> Floor:
	var floor := Floor.new()
	floor.id = "leacht"
	floor.title = "The Leacht"
	floor.rows = LEACHT_ROWS
	floor.loop_name = "Leacht ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = LEACHT_RECORD
	return floor


static func _make_souterrain() -> Floor:
	var floor := Floor.new()
	floor.id = "souterrain"
	floor.title = "The Souterrain"
	floor.rows = SOUTERRAIN_ROWS
	floor.loop_name = "Souterrain ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = SOUTERRAIN_RECORD
	return floor


static func _make_clava() -> Floor:
	var floor := Floor.new()
	floor.id = "clava"
	floor.title = "The Clava"
	floor.rows = CLAVA_ROWS
	floor.loop_name = "Clava ring"
	var ring: Array = []
	for x in range(6, 25):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CLAVA_RECORD
	return floor


static func _make_quoit() -> Floor:
	var floor := Floor.new()
	floor.id = "quoit"
	floor.title = "The Quoit"
	floor.rows = QUOIT_ROWS
	floor.loop_name = "Quoit ring"
	var ring: Array = []
	for x in range(6, 24):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = QUOIT_RECORD
	return floor


static func _make_courtgrave() -> Floor:
	var floor := Floor.new()
	floor.id = "courtgrave"
	floor.title = "The Courtgrave"
	floor.rows = COURTGRAVE_ROWS
	floor.loop_name = "Courtgrave ring"
	var ring: Array = []
	for x in range(6, 23):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = COURTGRAVE_RECORD
	return floor


static func _make_entrancegrave() -> Floor:
	var floor := Floor.new()
	floor.id = "entrancegrave"
	floor.title = "The Entrancegrave"
	floor.rows = ENTRANCEGRAVE_ROWS
	floor.loop_name = "Entrancegrave ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ENTRANCEGRAVE_RECORD
	return floor


static func _make_boulderburial() -> Floor:
	var floor := Floor.new()
	floor.id = "boulderburial"
	floor.title = "The Boulderburial"
	floor.rows = BOULDERBURIAL_ROWS
	floor.loop_name = "Boulderburial ring"
	var ring: Array = []
	for x in range(6, 21):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = BOULDERBURIAL_RECORD
	return floor


static func _make_ringcairn() -> Floor:
	var floor := Floor.new()
	floor.id = "ringcairn"
	floor.title = "The Ringcairn"
	floor.rows = RINGCAIRN_ROWS
	floor.loop_name = "Ringcairn ring"
	var ring: Array = []
	for x in range(6, 20):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = RINGCAIRN_RECORD
	return floor


static func _make_heelcairn() -> Floor:
	var floor := Floor.new()
	floor.id = "heelcairn"
	floor.title = "The Heelcairn"
	floor.rows = HEELCAIRN_ROWS
	floor.loop_name = "Heelcairn ring"
	var ring: Array = []
	for x in range(6, 19):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = HEELCAIRN_RECORD
	return floor


static func _make_stalledcairn() -> Floor:
	var floor := Floor.new()
	floor.id = "stalledcairn"
	floor.title = "The Stalledcairn"
	floor.rows = STALLEDCAIRN_ROWS
	floor.loop_name = "Stalledcairn ring"
	var ring: Array = []
	for x in range(6, 18):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = STALLEDCAIRN_RECORD
	return floor


static func _make_chamberedcairn() -> Floor:
	var floor := Floor.new()
	floor.id = "chamberedcairn"
	floor.title = "The Chamberedcairn"
	floor.rows = CHAMBEREDCAIRN_ROWS
	floor.loop_name = "Chamberedcairn ring"
	var ring: Array = []
	for x in range(6, 17):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CHAMBEREDCAIRN_RECORD
	return floor


static func _make_hunebed() -> Floor:
	var floor := Floor.new()
	floor.id = "hunebed"
	floor.title = "The Hunebed"
	floor.rows = HUNEBED_ROWS
	floor.loop_name = "Hunebed ring"
	var ring: Array = []
	for x in range(6, 18):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = HUNEBED_RECORD
	return floor


static func _make_portaltomb() -> Floor:
	var floor := Floor.new()
	floor.id = "portaltomb"
	floor.title = "The Portaltomb"
	floor.rows = PORTALTOMB_ROWS
	floor.loop_name = "Portaltomb ring"
	var ring: Array = []
	for x in range(6, 19):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PORTALTOMB_RECORD
	return floor


static func _make_wedgegrave() -> Floor:
	var floor := Floor.new()
	floor.id = "wedgegrave"
	floor.title = "The Wedgegrave"
	floor.rows = WEDGEGRAVE_ROWS
	floor.loop_name = "Wedgegrave ring"
	var ring: Array = []
	for x in range(6, 20):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = WEDGEGRAVE_RECORD
	return floor


static func _make_courtcairn() -> Floor:
	var floor := Floor.new()
	floor.id = "courtcairn"
	floor.title = "The Courtcairn"
	floor.rows = COURTCAIRN_ROWS
	floor.loop_name = "Courtcairn ring"
	var ring: Array = []
	for x in range(6, 21):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = COURTCAIRN_RECORD
	return floor


static func _make_longbarrow() -> Floor:
	var floor := Floor.new()
	floor.id = "longbarrow"
	floor.title = "The Longbarrow"
	floor.rows = LONGBARROW_ROWS
	floor.loop_name = "Longbarrow ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = LONGBARROW_RECORD
	return floor


static func _make_passagegrave() -> Floor:
	var floor := Floor.new()
	floor.id = "passagegrave"
	floor.title = "The Passagegrave"
	floor.rows = PASSAGEGRAVE_ROWS
	floor.loop_name = "Passagegrave ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PASSAGEGRAVE_RECORD
	return floor


static func _make_gallerygrave() -> Floor:
	var floor := Floor.new()
	floor.id = "gallerygrave"
	floor.title = "The Gallerygrave"
	floor.rows = GALLERYGRAVE_ROWS
	floor.loop_name = "Gallerygrave ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = GALLERYGRAVE_RECORD
	return floor


static func _make_peristalith() -> Floor:
	var floor := Floor.new()
	floor.id = "peristalith"
	floor.title = "The Peristalith"
	floor.rows = PERISTALITH_ROWS
	floor.loop_name = "Peristalith ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(19, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = PERISTALITH_RECORD
	return floor


static func _make_kistvaen() -> Floor:
	var floor := Floor.new()
	floor.id = "kistvaen"
	floor.title = "The Kistvaen"
	floor.rows = KISTVAEN_ROWS
	floor.loop_name = "Kistvaen ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(18, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = KISTVAEN_RECORD
	return floor


static func _make_cist() -> Floor:
	var floor := Floor.new()
	floor.id = "cist"
	floor.title = "The Cist"
	floor.rows = CIST_ROWS
	floor.loop_name = "Cist ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(17, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CIST_RECORD
	return floor


static func _make_orthostat() -> Floor:
	var floor := Floor.new()
	floor.id = "orthostat"
	floor.title = "The Orthostat"
	floor.rows = ORTHOSTAT_ROWS
	floor.loop_name = "Orthostat ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(16, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = ORTHOSTAT_RECORD
	return floor


static func _make_monolith() -> Floor:
	var floor := Floor.new()
	floor.id = "monolith"
	floor.title = "The Monolith"
	floor.rows = MONOLITH_ROWS
	floor.loop_name = "Monolith ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(15, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = MONOLITH_RECORD
	return floor


static func _make_trilithon() -> Floor:
	var floor := Floor.new()
	floor.id = "trilithon"
	floor.title = "The Trilithon"
	floor.rows = TRILITHON_ROWS
	floor.loop_name = "Trilithon ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(14, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = TRILITHON_RECORD
	return floor


static func _make_menhir() -> Floor:
	var floor := Floor.new()
	floor.id = "menhir"
	floor.title = "The Menhir"
	floor.rows = MENHIR_ROWS
	floor.loop_name = "Menhir ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(13, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = MENHIR_RECORD
	return floor


static func _make_cromlech() -> Floor:
	var floor := Floor.new()
	floor.id = "cromlech"
	floor.title = "The Cromlech"
	floor.rows = CROMLECH_ROWS
	floor.loop_name = "Cromlech ring"
	var ring: Array = []
	for x in range(6, 22):
		ring.append(Vector2i(x, 3))
	ring.append(Vector2i(22, 3))
	ring.append(Vector2i(23, 3))
	ring.append(Vector2i(24, 3))
	ring.append(Vector2i(11, 11))
	ring.append(Vector2i(12, 11))
	ring.append(Vector2i(10, 11))
	ring.append(Vector2i(9, 11))
	ring.append(Vector2i(8, 11))
	ring.append(Vector2i(7, 11))
	ring.append(Vector2i(6, 11))
	ring.append(Vector2i(6, 10))
	for y in range(9, 3, -1):
		ring.append(Vector2i(6, y))
	ring.append(Vector2i(5, 11))
	ring.append(Vector2i(4, 11))
	ring.append(Vector2i(3, 11))
	ring.append(Vector2i(2, 11))
	floor.loop = ring
	floor.record = CROMLECH_RECORD
	return floor


static func width(floor: Floor = null) -> int:
	return _use(floor).rows[0].length()


static func height(floor: Floor = null) -> int:
	return _use(floor).rows.size()


static func in_bounds(p: Vector2i, floor: Floor = null) -> bool:
	var rows := _use(floor).rows
	return p.y >= 0 and p.y < rows.size() and p.x >= 0 and p.x < rows[p.y].length()


static func glyph_at(p: Vector2i, floor: Floor = null) -> String:
	var plan := _use(floor)
	if not in_bounds(p, plan):
		return "#"
	return plan.rows[p.y][p.x]


static func tile_at(p: Vector2i, floor: Floor = null) -> int:
	var ch := glyph_at(p, floor)
	if ch == "#" or ch == "*" or ch == "+":
		return Tile.WALL
	if ch == "H":
		return Tile.HAZARD
	if ch == "L":
		return Tile.LIFT
	if ch == "." or ch == "S" or ch == "E":
		return Tile.FLOOR
	return Tile.WALL


static func find_char(ch: String, floor: Floor = null) -> Vector2i:
	var rows := _use(floor).rows
	for y in rows.size():
		var x := rows[y].find(ch)
		if x >= 0:
			return Vector2i(x, y)
	return Vector2i(-1, -1)


static func start_pos(floor: Floor = null) -> Vector2i:
	return find_char("S", floor)


static func lift_pos(floor: Floor = null) -> Vector2i:
	return find_char("L", floor)


static func enemy_pos(floor: Floor = null) -> Vector2i:
	return find_char("E", floor)


static func cardinals() -> Array:
	return [Vector2i(0, -1), Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0)]


static func dir_vector(facing: int) -> Vector2i:
	match posmod(facing, 4):
		0:
			return Vector2i(0, -1)
		1:
			return Vector2i(1, 0)
		2:
			return Vector2i(0, 1)
		_:
			return Vector2i(-1, 0)


static func facing_from_vector(d: Vector2i) -> int:
	if d == Vector2i(0, -1):
		return 0
	if d == Vector2i(1, 0):
		return 1
	if d == Vector2i(0, 1):
		return 2
	return 3


static func swing_tiles(floor: Floor = null) -> Array:
	var enemy := enemy_pos(floor)
	return [enemy + Vector2i(1, 0), enemy + Vector2i(-1, 0)]


static func telegraph_tile(index: int, floor: Floor = null) -> Vector2i:
	var swings := swing_tiles(floor)
	return swings[posmod(index, swings.size())]


static func loop_cells(floor: Floor = null) -> Array:
	return _use(floor).loop.duplicate()


static func is_walkable(p: Vector2i, floor: Floor = null) -> bool:
	var plan := _use(floor)
	if p == enemy_pos(plan):
		return false
	var t := tile_at(p, plan)
	return t == Tile.FLOOR or t == Tile.HAZARD or t == Tile.LIFT


static func is_corridor_cell(p: Vector2i, floor: Floor = null) -> bool:
	var plan := _use(floor)
	if p == enemy_pos(plan):
		return false
	var t := tile_at(p, plan)
	return t == Tile.FLOOR or t == Tile.LIFT


static func corridor_cells(floor: Floor = null) -> Array:
	var plan := _use(floor)
	var cells: Array = []
	for y in height(plan):
		for x in width(plan):
			var p := Vector2i(x, y)
			if is_corridor_cell(p, plan):
				cells.append(p)
	return cells


static func hazard_cells(floor: Floor = null) -> Array:
	var plan := _use(floor)
	var cells: Array = []
	for y in height(plan):
		for x in width(plan):
			var p := Vector2i(x, y)
			if tile_at(p, plan) == Tile.HAZARD:
				cells.append(p)
	return cells


static func walkable_approach(tile: Vector2i, floor: Floor = null) -> Vector2i:
	var plan := _use(floor)
	for d in cardinals():
		var n: Vector2i = tile + d
		if is_walkable(n, plan):
			return n
	return Vector2i(-1, -1)


static func new_campaign() -> Campaign:
	var c := Campaign.new()
	c.purse = 0
	c.flask_oil = SMALL_FLASK_OIL
	c.upgraded = false
	c.last_outcome = "fresh"
	c.last_floor_id = ""
	c.completed = {}
	c.last_bill = payout({})
	return c


static func can_buy(c: Campaign) -> bool:
	return not c.upgraded and c.purse >= LARGE_FLASK_COST


static func buy_flask(c: Campaign) -> bool:
	if not can_buy(c):
		return false
	c.purse -= LARGE_FLASK_COST
	c.flask_oil = LARGE_FLASK_OIL
	c.upgraded = true
	return true


static func new_run(flask_oil: int, floor: Floor = null) -> RunState:
	var plan := _use(floor)
	var state := RunState.new()
	state.floor = plan
	state.pos = start_pos(plan)
	state.facing = facing_from_vector(Vector2i(1, 0))
	state.oil = flask_oil
	state.flask_capacity = flask_oil
	state.marks = {}
	state.marks[state.pos] = Mark.CORRIDOR
	state.telegraph_index = 0
	state.end_reason = EndReason.NONE
	state.last_hit = false
	state.settled = false
	return state


static func accurate_sheet(floor: Floor = null) -> Dictionary:
	var plan := _use(floor)
	var marks := {}
	for cell in corridor_cells(plan):
		marks[cell] = Mark.CORRIDOR
	for cell in hazard_cells(plan):
		marks[cell] = Mark.HAZARD
	return marks


static func true_mark(p: Vector2i, floor: Floor = null) -> int:
	var plan := _use(floor)
	if p == enemy_pos(plan):
		return Mark.NONE
	match tile_at(p, plan):
		Tile.HAZARD:
			return Mark.HAZARD
		Tile.FLOOR, Tile.LIFT:
			return Mark.CORRIDOR
		_:
			return Mark.WALL


static func census_accepted(marks: Dictionary, floor: Floor = null) -> bool:
	var plan := _use(floor)
	for cell in corridor_cells(plan):
		if int(marks.get(cell, Mark.NONE)) != Mark.CORRIDOR:
			return false
	for cell in hazard_cells(plan):
		if int(marks.get(cell, Mark.NONE)) != Mark.HAZARD:
			return false
	for key in marks.keys():
		var p: Vector2i = key
		if not in_bounds(p, plan):
			return false
		var mark := int(marks[key])
		if mark == Mark.NONE:
			continue
		if mark != true_mark(p, plan):
			return false
	for cell in loop_cells(plan):
		if int(marks.get(cell, Mark.NONE)) != Mark.CORRIDOR:
			return false
	return true


static func payout(marks: Dictionary, floor: Floor = null) -> Dictionary:
	var plan := _use(floor)
	var corridor_total := corridor_cells(plan)
	var hazard_total := hazard_cells(plan)
	var corridors := 0
	for cell in corridor_total:
		if int(marks.get(cell, Mark.NONE)) == Mark.CORRIDOR:
			corridors += 1
	var hazards := 0
	for cell in hazard_total:
		if int(marks.get(cell, Mark.NONE)) == Mark.HAZARD:
			hazards += 1
	var loop_complete := true
	for cell in loop_cells(plan):
		if int(marks.get(cell, Mark.NONE)) != Mark.CORRIDOR:
			loop_complete = false
			break
	var corridor_pay := corridors * CORRIDOR_VALUE
	var hazard_pay := hazards * HAZARD_VALUE
	var loop_pay := LOOP_VALUE if loop_complete else 0
	return {
		"corridors": corridors,
		"corridor_total": corridor_total.size(),
		"corridor_rate": CORRIDOR_VALUE,
		"corridor_pay": corridor_pay,
		"hazards": hazards,
		"hazard_total": hazard_total.size(),
		"hazard_rate": HAZARD_VALUE,
		"hazard_pay": hazard_pay,
		"loop": 1 if loop_complete else 0,
		"loop_name": plan.loop_name,
		"loop_rate": LOOP_VALUE,
		"loop_pay": loop_pay,
		"total": corridor_pay + hazard_pay + loop_pay,
	}


static func format_bill(bill: Dictionary) -> String:
	var lines := PackedStringArray()
	lines.append("Corridors    %d/%d    %d" % [bill.corridors, bill.corridor_total, bill.corridor_pay])
	lines.append("Hazards      %d/%d     %d" % [bill.hazards, bill.hazard_total, bill.hazard_pay])
	lines.append("%s  %d/1     %d" % [bill.loop_name, bill.loop, bill.loop_pay])
	lines.append("Total              %d" % bill.total)
	return "\n".join(lines)


static func outcome_line(campaign: Campaign) -> String:
	var title := ""
	if campaign.last_floor_id != "":
		var floor := floor_named(campaign.last_floor_id)
		if floor != null:
			title = floor.title
	match campaign.last_outcome:
		"complete":
			return "%s census is complete. The payout below was added to your purse." % title
		"paid":
			if title == "":
				return "Sheet turned in. The payout below was added to your purse."
			return "%s sheet was turned in. The payout below was added to your purse. That census is not finished." % title
		"dark":
			return "The lamp went out. A lost sheet pays nothing."
		"abandoned":
			return "You came back without the lift. The clerk pays nothing."
		_:
			return "No sheet has been turned in yet."


static func settle(campaign: Campaign, state: RunState) -> Dictionary:
	if state.settled:
		return campaign.last_bill
	state.settled = true
	if state.floor != null:
		campaign.last_floor_id = state.floor.id
	if state.end_reason == EndReason.EXTRACTED:
		var paid := payout(state.marks, state.floor)
		campaign.purse += int(paid.total)
		campaign.last_bill = paid
		if census_accepted(state.marks, state.floor):
			campaign.completed[state.floor.id] = true
			campaign.last_outcome = "complete"
		else:
			campaign.last_outcome = "paid"
		return paid
	var lost := payout({}, state.floor)
	campaign.last_bill = lost
	if state.end_reason == EndReason.ABANDONED:
		campaign.last_outcome = "abandoned"
	else:
		campaign.last_outcome = "dark"
	return lost


static func mark_name(mark: int) -> String:
	match mark:
		Mark.WALL:
			return "wall"
		Mark.HAZARD:
			return "hazard"
		Mark.CORRIDOR:
			return "corridor"
		_:
			return "blank"


static func cycle_mark(current: int) -> int:
	match current:
		Mark.NONE:
			return Mark.WALL
		Mark.WALL:
			return Mark.HAZARD
		Mark.HAZARD:
			return Mark.CORRIDOR
		_:
			return Mark.NONE


static func strike_line(state: RunState) -> String:
	var delta := telegraph_tile(state.telegraph_index, state.floor) - state.pos
	var fwd := dir_vector(state.facing)
	var back := dir_vector(state.facing + 2)
	var right := dir_vector(state.facing + 1)
	var left := dir_vector(state.facing + 3)
	if delta == Vector2i.ZERO:
		return "The warden's swing will hit the tile you are standing on."
	if delta == fwd:
		return "The warden's swing will hit the tile ahead."
	if delta == back:
		return "The warden's swing will hit the tile behind you."
	if delta == left:
		return "The warden's swing will hit the tile to your left."
	if delta == right:
		return "The warden's swing will hit the tile to your right."
	return "The warden's swing is the red ring on your sheet. It is live light, not ink."


static func ahead_line(state: RunState) -> String:
	var plan := state.floor
	var n: Vector2i = state.pos + dir_vector(state.facing)
	if n == enemy_pos(plan):
		return "Ahead: the warden blocks that tile."
	if n == telegraph_tile(state.telegraph_index, plan) and is_walkable(n, plan):
		return "Ahead: the telegraphed swing. Stepping in burns %d extra oil." % HIT_OIL
	match tile_at(n, plan):
		Tile.WALL:
			if glyph_at(n, plan) == "*":
				return "Ahead: the cistern pit. It inks as a wall."
			if glyph_at(n, plan) == "+":
				return "Ahead: the garth. It inks as a wall."
			if glyph_at(n, plan) == "=":
				return "Ahead: the tomb. It inks as a wall."
			if glyph_at(n, plan) == "x":
				return "Ahead: the bone stack. It inks as a wall."
			if glyph_at(n, plan) == "R":
				if plan != null and plan.id == "rood":
					return "Ahead: the rood. It inks as a wall."
				return "Ahead: the reliquary case. It inks as a wall."
			if glyph_at(n, plan) == "B":
				return "Ahead: the brine trough. It inks as a wall."
			if glyph_at(n, plan) == "W":
				return "Ahead: the well shaft. It inks as a wall."
			if glyph_at(n, plan) == "D":
				return "Ahead: the copying desk. It inks as a wall."
			if glyph_at(n, plan) == "P":
				return "Ahead: the press. It inks as a wall."
			if glyph_at(n, plan) == "T":
				return "Ahead: the chart table. It inks as a wall."
			if glyph_at(n, plan) == "Y":
				return "Ahead: the bell. It inks as a wall."
			if glyph_at(n, plan) == "K":
				return "Ahead: the clock. It inks as a wall."
			if glyph_at(n, plan) == "N":
				return "Ahead: the font. It inks as a wall."
			if glyph_at(n, plan) == "A":
				return "Ahead: the apse. It inks as a wall."
			if glyph_at(n, plan) == "C":
				return "Ahead: the choir. It inks as a wall."
			if glyph_at(n, plan) == "X":
				return "Ahead: the crossing. It inks as a wall."
			if glyph_at(n, plan) == "V":
				return "Ahead: the transept. It inks as a wall."
			if glyph_at(n, plan) == "U":
				return "Ahead: the ambulatory. It inks as a wall."
			if glyph_at(n, plan) == "Q":
				return "Ahead: the chevet. It inks as a wall."
			if glyph_at(n, plan) == "O":
				return "Ahead: the retrochoir. It inks as a wall."
			if glyph_at(n, plan) == "M":
				return "Ahead: the lady chapel. It inks as a wall."
			if glyph_at(n, plan) == "J":
				return "Ahead: the feretory. It inks as a wall."
			if glyph_at(n, plan) == "I":
				return "Ahead: the chantry. It inks as a wall."
			if glyph_at(n, plan) == "G":
				return "Ahead: the sacristy. It inks as a wall."
			if glyph_at(n, plan) == "F":
				return "Ahead: the pyx. It inks as a wall."
			if glyph_at(n, plan) == "Z":
				return "Ahead: the aumbry. It inks as a wall."
			if glyph_at(n, plan) == "@":
				return "Ahead: the piscina. It inks as a wall."
			if glyph_at(n, plan) == "?":
				return "Ahead: the sedilia. It inks as a wall."
			if glyph_at(n, plan) == ">":
				return "Ahead: the credence. It inks as a wall."
			if glyph_at(n, plan) == "<":
				return "Ahead: the reredos. It inks as a wall."
			if glyph_at(n, plan) == "[":
				return "Ahead: the predella. It inks as a wall."
			if glyph_at(n, plan) == "{":
				return "Ahead: the dossal. It inks as a wall."
			if glyph_at(n, plan) == "]":
				return "Ahead: the retable. It inks as a wall."
			if glyph_at(n, plan) == "}":
				return "Ahead: the tester. It inks as a wall."
			if glyph_at(n, plan) == "~":
				return "Ahead: the riddel. It inks as a wall."
			if glyph_at(n, plan) == "!":
				return "Ahead: the frontal. It inks as a wall."
			if glyph_at(n, plan) == "\"":
				return "Ahead: the pall. It inks as a wall."
			if glyph_at(n, plan) == "$":
				return "Ahead: the herse. It inks as a wall."
			if glyph_at(n, plan) == "%":
				return "Ahead: the catafalque. It inks as a wall."
			if glyph_at(n, plan) == "&":
				return "Ahead: the bier. It inks as a wall."
			if glyph_at(n, plan) == "'":
				return "Ahead: the cerecloth. It inks as a wall."
			if glyph_at(n, plan) == "(":
				return "Ahead: the hearse. It inks as a wall."
			if glyph_at(n, plan) == ")":
				return "Ahead: the shroud. It inks as a wall."
			if glyph_at(n, plan) == ",":
				return "Ahead: the pyre. It inks as a wall."
			if glyph_at(n, plan) == ";":
				return "Ahead: the cenotaph. It inks as a wall."
			if glyph_at(n, plan) == ":":
				return "Ahead: the winding. It inks as a wall."
			if glyph_at(n, plan) == "-":
				return "Ahead: the charnel. It inks as a wall."
			if glyph_at(n, plan) == "_":
				return "Ahead: the sepulchre. It inks as a wall."
			if glyph_at(n, plan) == "^":
				return "Ahead: the vault. It inks as a wall."
			if glyph_at(n, plan) == "/":
				return "Ahead: the cairn. It inks as a wall."
			if glyph_at(n, plan) == "\\":
				return "Ahead: the columbarium. It inks as a wall."
			if glyph_at(n, plan) == "|":
				return "Ahead: the loculus. It inks as a wall."
			if glyph_at(n, plan) == "`":
				return "Ahead: the arcosolium. It inks as a wall."
			if glyph_at(n, plan) == "a":
				return "Ahead: the cubiculum. It inks as a wall."
			if glyph_at(n, plan) == "b":
				return "Ahead: the hypogeum. It inks as a wall."
			if glyph_at(n, plan) == "c":
				return "Ahead: the catacomb. It inks as a wall."
			if glyph_at(n, plan) == "d":
				return "Ahead: the mausoleum. It inks as a wall."
			if glyph_at(n, plan) == "e":
				return "Ahead: the tumulus. It inks as a wall."
			if glyph_at(n, plan) == "f":
				return "Ahead: the barrow. It inks as a wall."
			if glyph_at(n, plan) == "g":
				return "Ahead: the dolmen. It inks as a wall."
			if glyph_at(n, plan) == "h":
				return "Ahead: the cromlech. It inks as a wall."
			if glyph_at(n, plan) == "i":
				return "Ahead: the menhir. It inks as a wall."
			if glyph_at(n, plan) == "j":
				return "Ahead: the trilithon. It inks as a wall."
			if glyph_at(n, plan) == "k":
				return "Ahead: the monolith. It inks as a wall."
			if glyph_at(n, plan) == "l":
				return "Ahead: the orthostat. It inks as a wall."
			if glyph_at(n, plan) == "m":
				return "Ahead: the cist. It inks as a wall."
			if glyph_at(n, plan) == "n":
				return "Ahead: the kistvaen. It inks as a wall."
			if glyph_at(n, plan) == "o":
				return "Ahead: the peristalith. It inks as a wall."
			if glyph_at(n, plan) == "p":
				return "Ahead: the gallerygrave. It inks as a wall."
			if glyph_at(n, plan) == "q":
				return "Ahead: the passagegrave. It inks as a wall."
			if glyph_at(n, plan) == "r":
				return "Ahead: the longbarrow. It inks as a wall."
			if glyph_at(n, plan) == "s":
				return "Ahead: the courtcairn. It inks as a wall."
			if glyph_at(n, plan) == "t":
				return "Ahead: the wedgegrave. It inks as a wall."
			if glyph_at(n, plan) == "u":
				return "Ahead: the portaltomb. It inks as a wall."
			if glyph_at(n, plan) == "v":
				return "Ahead: the hunebed. It inks as a wall."
			if glyph_at(n, plan) == "w":
				return "Ahead: the chamberedcairn. It inks as a wall."
			if glyph_at(n, plan) == "y":
				return "Ahead: the stalledcairn. It inks as a wall."
			if glyph_at(n, plan) == "0":
				return "Ahead: the heelcairn. It inks as a wall."
			if glyph_at(n, plan) == "1":
				return "Ahead: the ringcairn. It inks as a wall."
			if glyph_at(n, plan) == "2":
				return "Ahead: the boulderburial. It inks as a wall."
			if glyph_at(n, plan) == "3":
				return "Ahead: the entrancegrave. It inks as a wall."
			if glyph_at(n, plan) == "4":
				return "Ahead: the courtgrave. It inks as a wall."
			if glyph_at(n, plan) == "5":
				return "Ahead: the quoit. It inks as a wall."
			if glyph_at(n, plan) == "6":
				return "Ahead: the clava. It inks as a wall."
			if glyph_at(n, plan) == "7":
				return "Ahead: the souterrain. It inks as a wall."
			if glyph_at(n, plan) == "8":
				return "Ahead: the leacht. It inks as a wall."
			if glyph_at(n, plan) == "9":
				return "Ahead: the fulacht. It inks as a wall."
			if glyph_at(n, plan) == "z":
				return "Ahead: the carnedd. It inks as a wall."
			if glyph_at(n, plan) == "¡":
				return "Ahead: the henge. It inks as a wall."
			if glyph_at(n, plan) == "¢":
				return "Ahead: the dysse. It inks as a wall."
			if glyph_at(n, plan) == "£":
				return "Ahead: the gallan. It inks as a wall."
			if glyph_at(n, plan) == "¤":
				return "Ahead: the sarsen. It inks as a wall."
			if glyph_at(n, plan) == "¥":
				return "Ahead: the tolmen. It inks as a wall."
			if glyph_at(n, plan) == "¦":
				return "Ahead: the talayot. It inks as a wall."
			if glyph_at(n, plan) == "§":
				return "Ahead: the naveta. It inks as a wall."
			if glyph_at(n, plan) == "¨":
				return "Ahead: the broch. It inks as a wall."
			if glyph_at(n, plan) == "©":
				return "Ahead: the nuraghe. It inks as a wall."
			if glyph_at(n, plan) == "ª":
				return "Ahead: the tholos. It inks as a wall."
			if glyph_at(n, plan) == "«":
				return "Ahead: the allee. It inks as a wall."
			if glyph_at(n, plan) == "¬":
				return "Ahead: the mastaba. It inks as a wall."
			if glyph_at(n, plan) == "®":
				return "Ahead: the dromos. It inks as a wall."
			if glyph_at(n, plan) == "¯":
				return "Ahead: the stomion. It inks as a wall."
			if glyph_at(n, plan) == "°":
				return "Ahead: the bothros. It inks as a wall."
			if glyph_at(n, plan) == "±":
				return "Ahead: the stela. It inks as a wall."
			if glyph_at(n, plan) == "²":
				return "Ahead: the baetyl. It inks as a wall."
			if glyph_at(n, plan) == "³":
				return "Ahead: the betyl. It inks as a wall."
			if glyph_at(n, plan) == "´":
				return "Ahead: the cippus. It inks as a wall."
			if glyph_at(n, plan) == "µ":
				return "Ahead: the peulvan. It inks as a wall."
			if glyph_at(n, plan) == "¶":
				return "Ahead: the galgal. It inks as a wall."
			if glyph_at(n, plan) == "·":
				return "Ahead: the tertre. It inks as a wall."
			if glyph_at(n, plan) == "¸":
				return "Ahead: the recumbent. It inks as a wall."
			if glyph_at(n, plan) == "¹":
				return "Ahead: the avenue. It inks as a wall."
			if glyph_at(n, plan) == "º":
				return "Ahead: the obelisk. It inks as a wall."
			if glyph_at(n, plan) == "»":
				return "Ahead: the ziggurat. It inks as a wall."
			if glyph_at(n, plan) == "¼":
				return "Ahead: the favissa. It inks as a wall."
			if glyph_at(n, plan) == "½":
				return "Ahead: the heroon. It inks as a wall."
			if glyph_at(n, plan) == "¾":
				return "Ahead: the naos. It inks as a wall."
			if glyph_at(n, plan) == "¿":
				return "Ahead: the serdab. It inks as a wall."
			if glyph_at(n, plan) == "À":
				return "Ahead: the temenos. It inks as a wall."
			if glyph_at(n, plan) == "Á":
				return "Ahead: the crepidoma. It inks as a wall."
			if glyph_at(n, plan) == "Â":
				return "Ahead: the stylobate. It inks as a wall."
			if glyph_at(n, plan) == "Ã":
				return "Ahead: the stereobate. It inks as a wall."
			if glyph_at(n, plan) == "Ä":
				return "Ahead: the podium. It inks as a wall."
			if glyph_at(n, plan) == "Å":
				return "Ahead: the anta. It inks as a wall."
			if glyph_at(n, plan) == "Æ":
				return "Ahead: the prodomos. It inks as a wall."
			if glyph_at(n, plan) == "Ç":
				return "Ahead: the thalamos. It inks as a wall."
			if glyph_at(n, plan) == "È":
				return "Ahead: the solea. It inks as a wall."
			if glyph_at(n, plan) == "É":
				return "Ahead: the bema. It inks as a wall."
			if glyph_at(n, plan) == "Ê":
				return "Ahead: the ciborium. It inks as a wall."
			if glyph_at(n, plan) == "Ë":
				return "Ahead: the baldachin. It inks as a wall."
			if glyph_at(n, plan) == "Ì":
				return "Ahead: the specus. It inks as a wall."
			if glyph_at(n, plan) == "Í":
				return "Ahead: the mundus. It inks as a wall."
			if glyph_at(n, plan) == "Î":
				return "Ahead: the puticuli. It inks as a wall."
			if glyph_at(n, plan) == "Ï":
				return "Ahead: the naiskos. It inks as a wall."
			if glyph_at(n, plan) == "Ð":
				return "Ahead: the adyton. It inks as a wall."
			if glyph_at(n, plan) == "Ñ":
				return "Ahead: the opisthodomos. It inks as a wall."
			return "Ahead: wall."
		Tile.HAZARD:
			if plan != null and plan.id == "cistern":
				return "Ahead: a seep crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cloister":
				return "Ahead: a cinder crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "crypt":
				return "Ahead: an ash crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ossuary":
				return "Ahead: a chalk crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "reliquary":
				return "Ahead: a nail crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "undercroft":
				return "Ahead: a salt crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "wellhouse":
				return "Ahead: a well crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "scriptorium":
				return "Ahead: an ink crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "binding":
				return "Ahead: a glue crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "chartroom":
				return "Ahead: a chart crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "bellloft":
				return "Ahead: a bell crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "clockroom":
				return "Ahead: a clock crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "font":
				return "Ahead: a font crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "apse":
				return "Ahead: an apse crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "choir":
				return "Ahead: a choir crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "rood":
				return "Ahead: a rood crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "crossing":
				return "Ahead: a crossing crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "transept":
				return "Ahead: a transept crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ambulatory":
				return "Ahead: an ambulatory crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "chevet":
				return "Ahead: a chevet crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "retrochoir":
				return "Ahead: a retrochoir crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ladychapel":
				return "Ahead: a lady-chapel crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "feretory":
				return "Ahead: a feretory crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "chantry":
				return "Ahead: a chantry crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "sacristy":
				return "Ahead: a sacristy crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "pyx":
				return "Ahead: a pyx crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "aumbry":
				return "Ahead: an aumbry crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "piscina":
				return "Ahead: a piscina crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "sedilia":
				return "Ahead: a sedilia crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "credence":
				return "Ahead: a credence crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "reredos":
				return "Ahead: a reredos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "predella":
				return "Ahead: a predella crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "dossal":
				return "Ahead: a dossal crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "retable":
				return "Ahead: a retable crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "tester":
				return "Ahead: a tester crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "riddel":
				return "Ahead: a riddel crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "frontal":
				return "Ahead: a frontal crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "pall":
				return "Ahead: a pall crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "herse":
				return "Ahead: a herse crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "catafalque":
				return "Ahead: a catafalque crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "bier":
				return "Ahead: a bier crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cerecloth":
				return "Ahead: a cerecloth crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "hearse":
				return "Ahead: a hearse crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "shroud":
				return "Ahead: a shroud crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "pyre":
				return "Ahead: a pyre crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cenotaph":
				return "Ahead: a cenotaph crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "winding":
				return "Ahead: a winding crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "charnel":
				return "Ahead: a charnel crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "sepulchre":
				return "Ahead: a sepulchre crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "vault":
				return "Ahead: a vault crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cairn":
				return "Ahead: a cairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "columbarium":
				return "Ahead: a columbarium crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "loculus":
				return "Ahead: a loculus crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "arcosolium":
				return "Ahead: an arcosolium crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cubiculum":
				return "Ahead: a cubiculum crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "hypogeum":
				return "Ahead: a hypogeum crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "catacomb":
				return "Ahead: a catacomb crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "mausoleum":
				return "Ahead: a mausoleum crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "tumulus":
				return "Ahead: a tumulus crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "barrow":
				return "Ahead: a barrow crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "dolmen":
				return "Ahead: a dolmen crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cromlech":
				return "Ahead: a cromlech crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "menhir":
				return "Ahead: a menhir crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "trilithon":
				return "Ahead: a trilithon crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "monolith":
				return "Ahead: a monolith crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "orthostat":
				return "Ahead: an orthostat crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cist":
				return "Ahead: a cist crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "kistvaen":
				return "Ahead: a kistvaen crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "peristalith":
				return "Ahead: a peristalith crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "gallerygrave":
				return "Ahead: a gallerygrave crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "passagegrave":
				return "Ahead: a passagegrave crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "longbarrow":
				return "Ahead: a longbarrow crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "courtcairn":
				return "Ahead: a courtcairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "wedgegrave":
				return "Ahead: a wedgegrave crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "portaltomb":
				return "Ahead: a portaltomb crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "hunebed":
				return "Ahead: a hunebed crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "chamberedcairn":
				return "Ahead: a chamberedcairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "stalledcairn":
				return "Ahead: a stalledcairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "heelcairn":
				return "Ahead: a heelcairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ringcairn":
				return "Ahead: a ringcairn crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "boulderburial":
				return "Ahead: a boulderburial crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "entrancegrave":
				return "Ahead: an entrancegrave crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "courtgrave":
				return "Ahead: a courtgrave crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "quoit":
				return "Ahead: a quoit crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "clava":
				return "Ahead: a clava crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "souterrain":
				return "Ahead: a souterrain crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "leacht":
				return "Ahead: a leacht crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "fulacht":
				return "Ahead: a fulacht crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "carnedd":
				return "Ahead: a carnedd crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "henge":
				return "Ahead: a henge crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "dysse":
				return "Ahead: a dysse crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "gallan":
				return "Ahead: a gallan crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "sarsen":
				return "Ahead: a sarsen crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "tolmen":
				return "Ahead: a tolmen crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "talayot":
				return "Ahead: a talayot crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "naveta":
				return "Ahead: a naveta crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "broch":
				return "Ahead: a broch crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "nuraghe":
				return "Ahead: a nuraghe crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "tholos":
				return "Ahead: a tholos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "allee":
				return "Ahead: an allee crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "mastaba":
				return "Ahead: a mastaba crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "dromos":
				return "Ahead: a dromos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "stomion":
				return "Ahead: a stomion crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "bothros":
				return "Ahead: a bothros crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "stela":
				return "Ahead: a stela crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "baetyl":
				return "Ahead: a baetyl crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "betyl":
				return "Ahead: a betyl crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "cippus":
				return "Ahead: a cippus crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "peulvan":
				return "Ahead: a peulvan crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "galgal":
				return "Ahead: a galgal crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "tertre":
				return "Ahead: a tertre crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "recumbent":
				return "Ahead: a recumbent crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "avenue":
				return "Ahead: an avenue crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "obelisk":
				return "Ahead: an obelisk crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ziggurat":
				return "Ahead: a ziggurat crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "favissa":
				return "Ahead: a favissa crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "heroon":
				return "Ahead: a heroon crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "naos":
				return "Ahead: a naos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "serdab":
				return "Ahead: a serdab crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "temenos":
				return "Ahead: a temenos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "crepidoma":
				return "Ahead: a crepidoma crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "stylobate":
				return "Ahead: a stylobate crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "stereobate":
				return "Ahead: a stereobate crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "podium":
				return "Ahead: a podium crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "anta":
				return "Ahead: an anta crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "prodomos":
				return "Ahead: a prodomos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "thalamos":
				return "Ahead: a thalamos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "solea":
				return "Ahead: a solea crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "bema":
				return "Ahead: a bema crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "ciborium":
				return "Ahead: a ciborium crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "baldachin":
				return "Ahead: a baldachin crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "specus":
				return "Ahead: a specus crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "mundus":
				return "Ahead: a mundus crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "puticuli":
				return "Ahead: a puticuli crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "naiskos":
				return "Ahead: a naiskos crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "adyton":
				return "Ahead: a adyton crack. Stepping inks it and costs no extra oil."
			if plan != null and plan.id == "opisthodomos":
				return "Ahead: a opisthodomos crack. Stepping inks it and costs no extra oil."
			return "Ahead: a hazard crack. Stepping inks it and costs no extra oil."
		Tile.LIFT:
			return "Ahead: the lift. Stepping on carries the sheet out."
		_:
			return "Ahead: open floor."


static func act(state: RunState, action: int) -> Dictionary:
	if state.end_reason != EndReason.NONE:
		return _pack(state, false, false, false, 0, false, "The descent is over.")
	match action:
		Action.TURN_LEFT:
			state.facing = posmod(state.facing + 3, 4)
			return _pack(state, true, false, false, 0, false, "You turn left.")
		Action.TURN_RIGHT:
			state.facing = posmod(state.facing + 1, 4)
			return _pack(state, true, false, false, 0, false, "You turn right.")
		Action.FORWARD:
			return step(state, dir_vector(state.facing))
		Action.BACK:
			return step(state, dir_vector(state.facing + 2))
		Action.STRAFE_LEFT:
			return step(state, dir_vector(state.facing + 3))
		Action.STRAFE_RIGHT:
			return step(state, dir_vector(state.facing + 1))
		Action.WAIT:
			return step(state, Vector2i.ZERO)
		Action.MARK:
			return mark_faced(state)
		_:
			return _pack(state, false, false, false, 0, false, "")


static func mark_faced(state: RunState) -> Dictionary:
	if state.end_reason != EndReason.NONE:
		return _pack(state, false, false, false, 0, false, "The descent is over.")
	var target := state.pos + dir_vector(state.facing)
	if not in_bounds(target, state.floor):
		return _pack(state, false, false, false, 0, false, "Nothing there to mark.")
	var current := int(state.marks.get(target, Mark.NONE))
	var nxt := cycle_mark(current)
	if nxt == Mark.NONE:
		state.marks.erase(target)
	else:
		state.marks[target] = nxt
	return _pack(state, true, false, false, 0, false, "Faced ink is now %s." % mark_name(nxt))


static func step(state: RunState, dir: Vector2i) -> Dictionary:
	var plan := state.floor
	if state.end_reason != EndReason.NONE:
		return _pack(state, false, false, false, 0, false, "The descent is over.")
	if state.oil <= 0:
		state.oil = 0
		state.end_reason = EndReason.LAMP_OUT
		return _pack(state, false, false, false, 0, false, "The lamp is out.")
	if dir == Vector2i.ZERO:
		state.oil -= MOVE_OIL
		var waited_hit := _resolve_strike(state)
		_finish_if_dark(state, false)
		var wait_message := "You wait for the swing to pass."
		if waited_hit and state.end_reason == EndReason.LAMP_OUT:
			wait_message = "The swing snuffs the lamp."
		elif waited_hit:
			wait_message = "The swing catches the lamp."
		elif state.end_reason == EndReason.LAMP_OUT:
			wait_message = "The lamp drinks the last of its oil."
		return _pack(state, true, false, waited_hit, MOVE_OIL + (HIT_OIL if waited_hit else 0), false, wait_message)

	var target := state.pos + dir
	if not is_walkable(target, plan):
		if tile_at(target, plan) == Tile.WALL:
			_observe(state, target)
			if glyph_at(target, plan) == "*":
				return _pack(state, false, false, false, 0, true, "You tap the cistern pit and ink it if the square was blank.")
			if glyph_at(target, plan) == "+":
				return _pack(state, false, false, false, 0, true, "You tap the garth and ink it if the square was blank.")
			if glyph_at(target, plan) == "=":
				return _pack(state, false, false, false, 0, true, "You tap the tomb and ink it if the square was blank.")
			if glyph_at(target, plan) == "x":
				return _pack(state, false, false, false, 0, true, "You tap the bone stack and ink it if the square was blank.")
			if glyph_at(target, plan) == "R":
				if plan != null and plan.id == "rood":
					return _pack(state, false, false, false, 0, true, "You tap the rood and ink it if the square was blank.")
				return _pack(state, false, false, false, 0, true, "You tap the reliquary case and ink it if the square was blank.")
			if glyph_at(target, plan) == "B":
				return _pack(state, false, false, false, 0, true, "You tap the brine trough and ink it if the square was blank.")
			if glyph_at(target, plan) == "W":
				return _pack(state, false, false, false, 0, true, "You tap the well shaft and ink it if the square was blank.")
			if glyph_at(target, plan) == "D":
				return _pack(state, false, false, false, 0, true, "You tap the copying desk and ink it if the square was blank.")
			if glyph_at(target, plan) == "P":
				return _pack(state, false, false, false, 0, true, "You tap the press and ink it if the square was blank.")
			if glyph_at(target, plan) == "T":
				return _pack(state, false, false, false, 0, true, "You tap the chart table and ink it if the square was blank.")
			if glyph_at(target, plan) == "Y":
				return _pack(state, false, false, false, 0, true, "You tap the bell and ink it if the square was blank.")
			if glyph_at(target, plan) == "K":
				return _pack(state, false, false, false, 0, true, "You tap the clock and ink it if the square was blank.")
			if glyph_at(target, plan) == "N":
				return _pack(state, false, false, false, 0, true, "You tap the font and ink it if the square was blank.")
			if glyph_at(target, plan) == "A":
				return _pack(state, false, false, false, 0, true, "You tap the apse and ink it if the square was blank.")
			if glyph_at(target, plan) == "C":
				return _pack(state, false, false, false, 0, true, "You tap the choir and ink it if the square was blank.")
			if glyph_at(target, plan) == "X":
				return _pack(state, false, false, false, 0, true, "You tap the crossing and ink it if the square was blank.")
			if glyph_at(target, plan) == "V":
				return _pack(state, false, false, false, 0, true, "You tap the transept and ink it if the square was blank.")
			if glyph_at(target, plan) == "U":
				return _pack(state, false, false, false, 0, true, "You tap the ambulatory and ink it if the square was blank.")
			if glyph_at(target, plan) == "Q":
				return _pack(state, false, false, false, 0, true, "You tap the chevet and ink it if the square was blank.")
			if glyph_at(target, plan) == "O":
				return _pack(state, false, false, false, 0, true, "You tap the retrochoir and ink it if the square was blank.")
			if glyph_at(target, plan) == "M":
				return _pack(state, false, false, false, 0, true, "You tap the lady chapel and ink it if the square was blank.")
			if glyph_at(target, plan) == "J":
				return _pack(state, false, false, false, 0, true, "You tap the feretory and ink it if the square was blank.")
			if glyph_at(target, plan) == "I":
				return _pack(state, false, false, false, 0, true, "You tap the chantry and ink it if the square was blank.")
			if glyph_at(target, plan) == "G":
				return _pack(state, false, false, false, 0, true, "You tap the sacristy and ink it if the square was blank.")
			if glyph_at(target, plan) == "F":
				return _pack(state, false, false, false, 0, true, "You tap the pyx and ink it if the square was blank.")
			if glyph_at(target, plan) == "Z":
				return _pack(state, false, false, false, 0, true, "You tap the aumbry and ink it if the square was blank.")
			if glyph_at(target, plan) == "@":
				return _pack(state, false, false, false, 0, true, "You tap the piscina and ink it if the square was blank.")
			if glyph_at(target, plan) == "?":
				return _pack(state, false, false, false, 0, true, "You tap the sedilia and ink it if the square was blank.")
			if glyph_at(target, plan) == ">":
				return _pack(state, false, false, false, 0, true, "You tap the credence and ink it if the square was blank.")
			if glyph_at(target, plan) == "<":
				return _pack(state, false, false, false, 0, true, "You tap the reredos and ink it if the square was blank.")
			if glyph_at(target, plan) == "[":
				return _pack(state, false, false, false, 0, true, "You tap the predella and ink it if the square was blank.")
			if glyph_at(target, plan) == "{":
				return _pack(state, false, false, false, 0, true, "You tap the dossal and ink it if the square was blank.")
			if glyph_at(target, plan) == "]":
				return _pack(state, false, false, false, 0, true, "You tap the retable and ink it if the square was blank.")
			if glyph_at(target, plan) == "}":
				return _pack(state, false, false, false, 0, true, "You tap the tester and ink it if the square was blank.")
			if glyph_at(target, plan) == "~":
				return _pack(state, false, false, false, 0, true, "You tap the riddel and ink it if the square was blank.")
			if glyph_at(target, plan) == "!":
				return _pack(state, false, false, false, 0, true, "You tap the frontal and ink it if the square was blank.")
			if glyph_at(target, plan) == "\"":
				return _pack(state, false, false, false, 0, true, "You tap the pall and ink it if the square was blank.")
			if glyph_at(target, plan) == "$":
				return _pack(state, false, false, false, 0, true, "You tap the herse and ink it if the square was blank.")
			if glyph_at(target, plan) == "%":
				return _pack(state, false, false, false, 0, true, "You tap the catafalque and ink it if the square was blank.")
			if glyph_at(target, plan) == "&":
				return _pack(state, false, false, false, 0, true, "You tap the bier and ink it if the square was blank.")
			if glyph_at(target, plan) == "'":
				return _pack(state, false, false, false, 0, true, "You tap the cerecloth and ink it if the square was blank.")
			if glyph_at(target, plan) == "(":
				return _pack(state, false, false, false, 0, true, "You tap the hearse and ink it if the square was blank.")
			if glyph_at(target, plan) == ")":
				return _pack(state, false, false, false, 0, true, "You tap the shroud and ink it if the square was blank.")
			if glyph_at(target, plan) == ",":
				return _pack(state, false, false, false, 0, true, "You tap the pyre and ink it if the square was blank.")
			if glyph_at(target, plan) == ";":
				return _pack(state, false, false, false, 0, true, "You tap the cenotaph and ink it if the square was blank.")
			if glyph_at(target, plan) == ":":
				return _pack(state, false, false, false, 0, true, "You tap the winding and ink it if the square was blank.")
			if glyph_at(target, plan) == "-":
				return _pack(state, false, false, false, 0, true, "You tap the charnel and ink it if the square was blank.")
			if glyph_at(target, plan) == "_":
				return _pack(state, false, false, false, 0, true, "You tap the sepulchre and ink it if the square was blank.")
			if glyph_at(target, plan) == "^":
				return _pack(state, false, false, false, 0, true, "You tap the vault and ink it if the square was blank.")
			if glyph_at(target, plan) == "/":
				return _pack(state, false, false, false, 0, true, "You tap the cairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "\\":
				return _pack(state, false, false, false, 0, true, "You tap the columbarium and ink it if the square was blank.")
			if glyph_at(target, plan) == "|":
				return _pack(state, false, false, false, 0, true, "You tap the loculus and ink it if the square was blank.")
			if glyph_at(target, plan) == "`":
				return _pack(state, false, false, false, 0, true, "You tap the arcosolium and ink it if the square was blank.")
			if glyph_at(target, plan) == "a":
				return _pack(state, false, false, false, 0, true, "You tap the cubiculum and ink it if the square was blank.")
			if glyph_at(target, plan) == "b":
				return _pack(state, false, false, false, 0, true, "You tap the hypogeum and ink it if the square was blank.")
			if glyph_at(target, plan) == "c":
				return _pack(state, false, false, false, 0, true, "You tap the catacomb and ink it if the square was blank.")
			if glyph_at(target, plan) == "d":
				return _pack(state, false, false, false, 0, true, "You tap the mausoleum and ink it if the square was blank.")
			if glyph_at(target, plan) == "e":
				return _pack(state, false, false, false, 0, true, "You tap the tumulus and ink it if the square was blank.")
			if glyph_at(target, plan) == "f":
				return _pack(state, false, false, false, 0, true, "You tap the barrow and ink it if the square was blank.")
			if glyph_at(target, plan) == "g":
				return _pack(state, false, false, false, 0, true, "You tap the dolmen and ink it if the square was blank.")
			if glyph_at(target, plan) == "h":
				return _pack(state, false, false, false, 0, true, "You tap the cromlech and ink it if the square was blank.")
			if glyph_at(target, plan) == "i":
				return _pack(state, false, false, false, 0, true, "You tap the menhir and ink it if the square was blank.")
			if glyph_at(target, plan) == "j":
				return _pack(state, false, false, false, 0, true, "You tap the trilithon and ink it if the square was blank.")
			if glyph_at(target, plan) == "k":
				return _pack(state, false, false, false, 0, true, "You tap the monolith and ink it if the square was blank.")
			if glyph_at(target, plan) == "l":
				return _pack(state, false, false, false, 0, true, "You tap the orthostat and ink it if the square was blank.")
			if glyph_at(target, plan) == "m":
				return _pack(state, false, false, false, 0, true, "You tap the cist and ink it if the square was blank.")
			if glyph_at(target, plan) == "n":
				return _pack(state, false, false, false, 0, true, "You tap the kistvaen and ink it if the square was blank.")
			if glyph_at(target, plan) == "o":
				return _pack(state, false, false, false, 0, true, "You tap the peristalith and ink it if the square was blank.")
			if glyph_at(target, plan) == "p":
				return _pack(state, false, false, false, 0, true, "You tap the gallerygrave and ink it if the square was blank.")
			if glyph_at(target, plan) == "q":
				return _pack(state, false, false, false, 0, true, "You tap the passagegrave and ink it if the square was blank.")
			if glyph_at(target, plan) == "r":
				return _pack(state, false, false, false, 0, true, "You tap the longbarrow and ink it if the square was blank.")
			if glyph_at(target, plan) == "s":
				return _pack(state, false, false, false, 0, true, "You tap the courtcairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "t":
				return _pack(state, false, false, false, 0, true, "You tap the wedgegrave and ink it if the square was blank.")
			if glyph_at(target, plan) == "u":
				return _pack(state, false, false, false, 0, true, "You tap the portaltomb and ink it if the square was blank.")
			if glyph_at(target, plan) == "v":
				return _pack(state, false, false, false, 0, true, "You tap the hunebed and ink it if the square was blank.")
			if glyph_at(target, plan) == "w":
				return _pack(state, false, false, false, 0, true, "You tap the chamberedcairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "y":
				return _pack(state, false, false, false, 0, true, "You tap the stalledcairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "0":
				return _pack(state, false, false, false, 0, true, "You tap the heelcairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "1":
				return _pack(state, false, false, false, 0, true, "You tap the ringcairn and ink it if the square was blank.")
			if glyph_at(target, plan) == "2":
				return _pack(state, false, false, false, 0, true, "You tap the boulderburial and ink it if the square was blank.")
			if glyph_at(target, plan) == "3":
				return _pack(state, false, false, false, 0, true, "You tap the entrancegrave and ink it if the square was blank.")
			if glyph_at(target, plan) == "4":
				return _pack(state, false, false, false, 0, true, "You tap the courtgrave and ink it if the square was blank.")
			if glyph_at(target, plan) == "5":
				return _pack(state, false, false, false, 0, true, "You tap the quoit and ink it if the square was blank.")
			if glyph_at(target, plan) == "6":
				return _pack(state, false, false, false, 0, true, "You tap the clava and ink it if the square was blank.")
			if glyph_at(target, plan) == "7":
				return _pack(state, false, false, false, 0, true, "You tap the souterrain and ink it if the square was blank.")
			if glyph_at(target, plan) == "8":
				return _pack(state, false, false, false, 0, true, "You tap the leacht and ink it if the square was blank.")
			if glyph_at(target, plan) == "9":
				return _pack(state, false, false, false, 0, true, "You tap the fulacht and ink it if the square was blank.")
			if glyph_at(target, plan) == "z":
				return _pack(state, false, false, false, 0, true, "You tap the carnedd and ink it if the square was blank.")
			if glyph_at(target, plan) == "¡":
				return _pack(state, false, false, false, 0, true, "You tap the henge and ink it if the square was blank.")
			if glyph_at(target, plan) == "¢":
				return _pack(state, false, false, false, 0, true, "You tap the dysse and ink it if the square was blank.")
			if glyph_at(target, plan) == "£":
				return _pack(state, false, false, false, 0, true, "You tap the gallan and ink it if the square was blank.")
			if glyph_at(target, plan) == "¤":
				return _pack(state, false, false, false, 0, true, "You tap the sarsen and ink it if the square was blank.")
			if glyph_at(target, plan) == "¥":
				return _pack(state, false, false, false, 0, true, "You tap the tolmen and ink it if the square was blank.")
			if glyph_at(target, plan) == "¦":
				return _pack(state, false, false, false, 0, true, "You tap the talayot and ink it if the square was blank.")
			if glyph_at(target, plan) == "§":
				return _pack(state, false, false, false, 0, true, "You tap the naveta and ink it if the square was blank.")
			if glyph_at(target, plan) == "¨":
				return _pack(state, false, false, false, 0, true, "You tap the broch and ink it if the square was blank.")
			if glyph_at(target, plan) == "©":
				return _pack(state, false, false, false, 0, true, "You tap the nuraghe and ink it if the square was blank.")
			if glyph_at(target, plan) == "ª":
				return _pack(state, false, false, false, 0, true, "You tap the tholos and ink it if the square was blank.")
			if glyph_at(target, plan) == "«":
				return _pack(state, false, false, false, 0, true, "You tap the allee and ink it if the square was blank.")
			if glyph_at(target, plan) == "¬":
				return _pack(state, false, false, false, 0, true, "You tap the mastaba and ink it if the square was blank.")
			if glyph_at(target, plan) == "®":
				return _pack(state, false, false, false, 0, true, "You tap the dromos and ink it if the square was blank.")
			if glyph_at(target, plan) == "¯":
				return _pack(state, false, false, false, 0, true, "You tap the stomion and ink it if the square was blank.")
			if glyph_at(target, plan) == "°":
				return _pack(state, false, false, false, 0, true, "You tap the bothros and ink it if the square was blank.")
			if glyph_at(target, plan) == "±":
				return _pack(state, false, false, false, 0, true, "You tap the stela and ink it if the square was blank.")
			if glyph_at(target, plan) == "²":
				return _pack(state, false, false, false, 0, true, "You tap the baetyl and ink it if the square was blank.")
			if glyph_at(target, plan) == "³":
				return _pack(state, false, false, false, 0, true, "You tap the betyl and ink it if the square was blank.")
			if glyph_at(target, plan) == "´":
				return _pack(state, false, false, false, 0, true, "You tap the cippus and ink it if the square was blank.")
			if glyph_at(target, plan) == "µ":
				return _pack(state, false, false, false, 0, true, "You tap the peulvan and ink it if the square was blank.")
			if glyph_at(target, plan) == "¶":
				return _pack(state, false, false, false, 0, true, "You tap the galgal and ink it if the square was blank.")
			if glyph_at(target, plan) == "·":
				return _pack(state, false, false, false, 0, true, "You tap the tertre and ink it if the square was blank.")
			if glyph_at(target, plan) == "¸":
				return _pack(state, false, false, false, 0, true, "You tap the recumbent and ink it if the square was blank.")
			if glyph_at(target, plan) == "¹":
				return _pack(state, false, false, false, 0, true, "You tap the avenue and ink it if the square was blank.")
			if glyph_at(target, plan) == "º":
				return _pack(state, false, false, false, 0, true, "You tap the obelisk and ink it if the square was blank.")
			if glyph_at(target, plan) == "»":
				return _pack(state, false, false, false, 0, true, "You tap the ziggurat and ink it if the square was blank.")
			if glyph_at(target, plan) == "¼":
				return _pack(state, false, false, false, 0, true, "You tap the favissa and ink it if the square was blank.")
			if glyph_at(target, plan) == "½":
				return _pack(state, false, false, false, 0, true, "You tap the heroon and ink it if the square was blank.")
			if glyph_at(target, plan) == "¾":
				return _pack(state, false, false, false, 0, true, "You tap the naos and ink it if the square was blank.")
			if glyph_at(target, plan) == "¿":
				return _pack(state, false, false, false, 0, true, "You tap the serdab and ink it if the square was blank.")
			if glyph_at(target, plan) == "À":
				return _pack(state, false, false, false, 0, true, "You tap the temenos and ink it if the square was blank.")
			if glyph_at(target, plan) == "Á":
				return _pack(state, false, false, false, 0, true, "You tap the crepidoma and ink it if the square was blank.")
			if glyph_at(target, plan) == "Â":
				return _pack(state, false, false, false, 0, true, "You tap the stylobate and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ã":
				return _pack(state, false, false, false, 0, true, "You tap the stereobate and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ä":
				return _pack(state, false, false, false, 0, true, "You tap the podium and ink it if the square was blank.")
			if glyph_at(target, plan) == "Å":
				return _pack(state, false, false, false, 0, true, "You tap the anta and ink it if the square was blank.")
			if glyph_at(target, plan) == "Æ":
				return _pack(state, false, false, false, 0, true, "You tap the prodomos and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ç":
				return _pack(state, false, false, false, 0, true, "You tap the thalamos and ink it if the square was blank.")
			if glyph_at(target, plan) == "È":
				return _pack(state, false, false, false, 0, true, "You tap the solea and ink it if the square was blank.")
			if glyph_at(target, plan) == "É":
				return _pack(state, false, false, false, 0, true, "You tap the bema and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ê":
				return _pack(state, false, false, false, 0, true, "You tap the ciborium and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ë":
				return _pack(state, false, false, false, 0, true, "You tap the baldachin and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ì":
				return _pack(state, false, false, false, 0, true, "You tap the specus and ink it if the square was blank.")
			if glyph_at(target, plan) == "Í":
				return _pack(state, false, false, false, 0, true, "You tap the mundus and ink it if the square was blank.")
			if glyph_at(target, plan) == "Î":
				return _pack(state, false, false, false, 0, true, "You tap the puticuli and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ï":
				return _pack(state, false, false, false, 0, true, "You tap the naiskos and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ð":
				return _pack(state, false, false, false, 0, true, "You tap the adyton and ink it if the square was blank.")
			if glyph_at(target, plan) == "Ñ":
				return _pack(state, false, false, false, 0, true, "You tap the opisthodomos and ink it if the square was blank.")
			return _pack(state, false, false, false, 0, true, "You tap a wall and ink it if the square was blank.")
		if target == enemy_pos(plan):
			return _pack(state, false, false, false, 0, true, "The warden occupies that tile.")
		return _pack(state, false, false, false, 0, true, "You cannot step there.")

	state.pos = target
	state.oil -= MOVE_OIL
	_observe(state, target)
	var on_lift := tile_at(target, plan) == Tile.LIFT
	var hit := _resolve_strike(state)
	_finish_if_dark(state, on_lift)
	var message := "You step."
	if on_lift:
		message = "The lift takes you and the sheet up."
	elif hit and state.end_reason == EndReason.LAMP_OUT:
		message = "The swing snuffs the lamp."
	elif hit:
		message = "The swing catches the lamp."
	elif state.end_reason == EndReason.LAMP_OUT:
		message = "The lamp drinks the last of its oil."
	elif tile_at(target, plan) == Tile.HAZARD:
		if plan != null and plan.id == "cistern":
			message = "You cross a seep crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cloister":
			message = "You cross a cinder crack. It is inked if the square was blank."
		elif plan != null and plan.id == "crypt":
			message = "You cross an ash crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ossuary":
			message = "You cross a chalk crack. It is inked if the square was blank."
		elif plan != null and plan.id == "reliquary":
			message = "You cross a nail crack. It is inked if the square was blank."
		elif plan != null and plan.id == "undercroft":
			message = "You cross a salt crack. It is inked if the square was blank."
		elif plan != null and plan.id == "wellhouse":
			message = "You cross a well crack. It is inked if the square was blank."
		elif plan != null and plan.id == "scriptorium":
			message = "You cross an ink crack. It is inked if the square was blank."
		elif plan != null and plan.id == "binding":
			message = "You cross a glue crack. It is inked if the square was blank."
		elif plan != null and plan.id == "chartroom":
			message = "You cross a chart crack. It is inked if the square was blank."
		elif plan != null and plan.id == "bellloft":
			message = "You cross a bell crack. It is inked if the square was blank."
		elif plan != null and plan.id == "clockroom":
			message = "You cross a clock crack. It is inked if the square was blank."
		elif plan != null and plan.id == "font":
			message = "You cross a font crack. It is inked if the square was blank."
		elif plan != null and plan.id == "apse":
			message = "You cross an apse crack. It is inked if the square was blank."
		elif plan != null and plan.id == "choir":
			message = "You cross a choir crack. It is inked if the square was blank."
		elif plan != null and plan.id == "rood":
			message = "You cross a rood crack. It is inked if the square was blank."
		elif plan != null and plan.id == "crossing":
			message = "You cross a crossing crack. It is inked if the square was blank."
		elif plan != null and plan.id == "transept":
			message = "You cross a transept crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ambulatory":
			message = "You cross an ambulatory crack. It is inked if the square was blank."
		elif plan != null and plan.id == "chevet":
			message = "You cross a chevet crack. It is inked if the square was blank."
		elif plan != null and plan.id == "retrochoir":
			message = "You cross a retrochoir crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ladychapel":
			message = "You cross a lady-chapel crack. It is inked if the square was blank."
		elif plan != null and plan.id == "feretory":
			message = "You cross a feretory crack. It is inked if the square was blank."
		elif plan != null and plan.id == "chantry":
			message = "You cross a chantry crack. It is inked if the square was blank."
		elif plan != null and plan.id == "sacristy":
			message = "You cross a sacristy crack. It is inked if the square was blank."
		elif plan != null and plan.id == "pyx":
			message = "You cross a pyx crack. It is inked if the square was blank."
		elif plan != null and plan.id == "aumbry":
			message = "You cross an aumbry crack. It is inked if the square was blank."
		elif plan != null and plan.id == "piscina":
			message = "You cross a piscina crack. It is inked if the square was blank."
		elif plan != null and plan.id == "sedilia":
			message = "You cross a sedilia crack. It is inked if the square was blank."
		elif plan != null and plan.id == "credence":
			message = "You cross a credence crack. It is inked if the square was blank."
		elif plan != null and plan.id == "reredos":
			message = "You cross a reredos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "predella":
			message = "You cross a predella crack. It is inked if the square was blank."
		elif plan != null and plan.id == "dossal":
			message = "You cross a dossal crack. It is inked if the square was blank."
		elif plan != null and plan.id == "retable":
			message = "You cross a retable crack. It is inked if the square was blank."
		elif plan != null and plan.id == "tester":
			message = "You cross a tester crack. It is inked if the square was blank."
		elif plan != null and plan.id == "riddel":
			message = "You cross a riddel crack. It is inked if the square was blank."
		elif plan != null and plan.id == "frontal":
			message = "You cross a frontal crack. It is inked if the square was blank."
		elif plan != null and plan.id == "pall":
			message = "You cross a pall crack. It is inked if the square was blank."
		elif plan != null and plan.id == "herse":
			message = "You cross a herse crack. It is inked if the square was blank."
		elif plan != null and plan.id == "catafalque":
			message = "You cross a catafalque crack. It is inked if the square was blank."
		elif plan != null and plan.id == "bier":
			message = "You cross a bier crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cerecloth":
			message = "You cross a cerecloth crack. It is inked if the square was blank."
		elif plan != null and plan.id == "hearse":
			message = "You cross a hearse crack. It is inked if the square was blank."
		elif plan != null and plan.id == "shroud":
			message = "You cross a shroud crack. It is inked if the square was blank."
		elif plan != null and plan.id == "pyre":
			message = "You cross a pyre crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cenotaph":
			message = "You cross a cenotaph crack. It is inked if the square was blank."
		elif plan != null and plan.id == "winding":
			message = "You cross a winding crack. It is inked if the square was blank."
		elif plan != null and plan.id == "charnel":
			message = "You cross a charnel crack. It is inked if the square was blank."
		elif plan != null and plan.id == "sepulchre":
			message = "You cross a sepulchre crack. It is inked if the square was blank."
		elif plan != null and plan.id == "vault":
			message = "You cross a vault crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cairn":
			message = "You cross a cairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "columbarium":
			message = "You cross a columbarium crack. It is inked if the square was blank."
		elif plan != null and plan.id == "loculus":
			message = "You cross a loculus crack. It is inked if the square was blank."
		elif plan != null and plan.id == "arcosolium":
			message = "You cross an arcosolium crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cubiculum":
			message = "You cross a cubiculum crack. It is inked if the square was blank."
		elif plan != null and plan.id == "hypogeum":
			message = "You cross a hypogeum crack. It is inked if the square was blank."
		elif plan != null and plan.id == "catacomb":
			message = "You cross a catacomb crack. It is inked if the square was blank."
		elif plan != null and plan.id == "mausoleum":
			message = "You cross a mausoleum crack. It is inked if the square was blank."
		elif plan != null and plan.id == "tumulus":
			message = "You cross a tumulus crack. It is inked if the square was blank."
		elif plan != null and plan.id == "barrow":
			message = "You cross a barrow crack. It is inked if the square was blank."
		elif plan != null and plan.id == "dolmen":
			message = "You cross a dolmen crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cromlech":
			message = "You cross a cromlech crack. It is inked if the square was blank."
		elif plan != null and plan.id == "menhir":
			message = "You cross a menhir crack. It is inked if the square was blank."
		elif plan != null and plan.id == "trilithon":
			message = "You cross a trilithon crack. It is inked if the square was blank."
		elif plan != null and plan.id == "monolith":
			message = "You cross a monolith crack. It is inked if the square was blank."
		elif plan != null and plan.id == "orthostat":
			message = "You cross an orthostat crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cist":
			message = "You cross a cist crack. It is inked if the square was blank."
		elif plan != null and plan.id == "kistvaen":
			message = "You cross a kistvaen crack. It is inked if the square was blank."
		elif plan != null and plan.id == "peristalith":
			message = "You cross a peristalith crack. It is inked if the square was blank."
		elif plan != null and plan.id == "gallerygrave":
			message = "You cross a gallerygrave crack. It is inked if the square was blank."
		elif plan != null and plan.id == "passagegrave":
			message = "You cross a passagegrave crack. It is inked if the square was blank."
		elif plan != null and plan.id == "longbarrow":
			message = "You cross a longbarrow crack. It is inked if the square was blank."
		elif plan != null and plan.id == "courtcairn":
			message = "You cross a courtcairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "wedgegrave":
			message = "You cross a wedgegrave crack. It is inked if the square was blank."
		elif plan != null and plan.id == "portaltomb":
			message = "You cross a portaltomb crack. It is inked if the square was blank."
		elif plan != null and plan.id == "hunebed":
			message = "You cross a hunebed crack. It is inked if the square was blank."
		elif plan != null and plan.id == "chamberedcairn":
			message = "You cross a chamberedcairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "stalledcairn":
			message = "You cross a stalledcairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "heelcairn":
			message = "You cross a heelcairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ringcairn":
			message = "You cross a ringcairn crack. It is inked if the square was blank."
		elif plan != null and plan.id == "boulderburial":
			message = "You cross a boulderburial crack. It is inked if the square was blank."
		elif plan != null and plan.id == "entrancegrave":
			message = "You cross an entrancegrave crack. It is inked if the square was blank."
		elif plan != null and plan.id == "courtgrave":
			message = "You cross a courtgrave crack. It is inked if the square was blank."
		elif plan != null and plan.id == "quoit":
			message = "You cross a quoit crack. It is inked if the square was blank."
		elif plan != null and plan.id == "clava":
			message = "You cross a clava crack. It is inked if the square was blank."
		elif plan != null and plan.id == "souterrain":
			message = "You cross a souterrain crack. It is inked if the square was blank."
		elif plan != null and plan.id == "leacht":
			message = "You cross a leacht crack. It is inked if the square was blank."
		elif plan != null and plan.id == "fulacht":
			message = "You cross a fulacht crack. It is inked if the square was blank."
		elif plan != null and plan.id == "carnedd":
			message = "You cross a carnedd crack. It is inked if the square was blank."
		elif plan != null and plan.id == "henge":
			message = "You cross a henge crack. It is inked if the square was blank."
		elif plan != null and plan.id == "dysse":
			message = "You cross a dysse crack. It is inked if the square was blank."
		elif plan != null and plan.id == "gallan":
			message = "You cross a gallan crack. It is inked if the square was blank."
		elif plan != null and plan.id == "sarsen":
			message = "You cross a sarsen crack. It is inked if the square was blank."
		elif plan != null and plan.id == "tolmen":
			message = "You cross a tolmen crack. It is inked if the square was blank."
		elif plan != null and plan.id == "talayot":
			message = "You cross a talayot crack. It is inked if the square was blank."
		elif plan != null and plan.id == "naveta":
			message = "You cross a naveta crack. It is inked if the square was blank."
		elif plan != null and plan.id == "broch":
			message = "You cross a broch crack. It is inked if the square was blank."
		elif plan != null and plan.id == "nuraghe":
			message = "You cross a nuraghe crack. It is inked if the square was blank."
		elif plan != null and plan.id == "tholos":
			message = "You cross a tholos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "allee":
			message = "You cross an allee crack. It is inked if the square was blank."
		elif plan != null and plan.id == "mastaba":
			message = "You cross a mastaba crack. It is inked if the square was blank."
		elif plan != null and plan.id == "dromos":
			message = "You cross a dromos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "stomion":
			message = "You cross a stomion crack. It is inked if the square was blank."
		elif plan != null and plan.id == "bothros":
			message = "You cross a bothros crack. It is inked if the square was blank."
		elif plan != null and plan.id == "stela":
			message = "You cross a stela crack. It is inked if the square was blank."
		elif plan != null and plan.id == "baetyl":
			message = "You cross a baetyl crack. It is inked if the square was blank."
		elif plan != null and plan.id == "betyl":
			message = "You cross a betyl crack. It is inked if the square was blank."
		elif plan != null and plan.id == "cippus":
			message = "You cross a cippus crack. It is inked if the square was blank."
		elif plan != null and plan.id == "peulvan":
			message = "You cross a peulvan crack. It is inked if the square was blank."
		elif plan != null and plan.id == "galgal":
			message = "You cross a galgal crack. It is inked if the square was blank."
		elif plan != null and plan.id == "tertre":
			message = "You cross a tertre crack. It is inked if the square was blank."
		elif plan != null and plan.id == "recumbent":
			message = "You cross a recumbent crack. It is inked if the square was blank."
		elif plan != null and plan.id == "avenue":
			message = "You cross an avenue crack. It is inked if the square was blank."
		elif plan != null and plan.id == "obelisk":
			message = "You cross an obelisk crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ziggurat":
			message = "You cross a ziggurat crack. It is inked if the square was blank."
		elif plan != null and plan.id == "favissa":
			message = "You cross a favissa crack. It is inked if the square was blank."
		elif plan != null and plan.id == "heroon":
			message = "You cross a heroon crack. It is inked if the square was blank."
		elif plan != null and plan.id == "naos":
			message = "You cross a naos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "serdab":
			message = "You cross a serdab crack. It is inked if the square was blank."
		elif plan != null and plan.id == "temenos":
			message = "You cross a temenos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "crepidoma":
			message = "You cross a crepidoma crack. It is inked if the square was blank."
		elif plan != null and plan.id == "stylobate":
			message = "You cross a stylobate crack. It is inked if the square was blank."
		elif plan != null and plan.id == "stereobate":
			message = "You cross a stereobate crack. It is inked if the square was blank."
		elif plan != null and plan.id == "podium":
			message = "You cross a podium crack. It is inked if the square was blank."
		elif plan != null and plan.id == "anta":
			message = "You cross an anta crack. It is inked if the square was blank."
		elif plan != null and plan.id == "prodomos":
			message = "You cross a prodomos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "thalamos":
			message = "You cross a thalamos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "solea":
			message = "You cross a solea crack. It is inked if the square was blank."
		elif plan != null and plan.id == "bema":
			message = "You cross a bema crack. It is inked if the square was blank."
		elif plan != null and plan.id == "ciborium":
			message = "You cross a ciborium crack. It is inked if the square was blank."
		elif plan != null and plan.id == "baldachin":
			message = "You cross a baldachin crack. It is inked if the square was blank."
		elif plan != null and plan.id == "specus":
			message = "You cross a specus crack. It is inked if the square was blank."
		elif plan != null and plan.id == "mundus":
			message = "You cross a mundus crack. It is inked if the square was blank."
		elif plan != null and plan.id == "puticuli":
			message = "You cross a puticuli crack. It is inked if the square was blank."
		elif plan != null and plan.id == "naiskos":
			message = "You cross a naiskos crack. It is inked if the square was blank."
		elif plan != null and plan.id == "adyton":
			message = "You cross a adyton crack. It is inked if the square was blank."
		elif plan != null and plan.id == "opisthodomos":
			message = "You cross a opisthodomos crack. It is inked if the square was blank."
		else:
			message = "You cross a hazard crack. It is inked if the square was blank."
	return _pack(state, true, true, hit, MOVE_OIL + (HIT_OIL if hit else 0), false, message)


static func abandon(state: RunState) -> void:
	if state.end_reason == EndReason.NONE:
		state.end_reason = EndReason.ABANDONED


static func shortest_path_cells(floor: Floor = null) -> Array:
	var plan := _use(floor)
	var start := start_pos(plan)
	var goal := lift_pos(plan)
	var q: Array = [start]
	var head := 0
	var parent := {}
	parent[start] = start
	while head < q.size():
		var pos: Vector2i = q[head]
		head += 1
		if pos == goal:
			break
		for d in cardinals():
			var nxt: Vector2i = pos + d
			if parent.has(nxt) or not is_walkable(nxt, plan):
				continue
			parent[nxt] = pos
			q.append(nxt)
	if not parent.has(goal):
		return []
	var cells: Array = []
	var cur: Vector2i = goal
	while cur != start:
		cells.append(cur)
		cur = parent[cur]
	cells.append(start)
	cells.reverse()
	return cells


static func shortest_path_steps(floor: Floor = null) -> int:
	var cells := shortest_path_cells(floor)
	if cells.is_empty():
		return -1
	return cells.size() - 1


static func scripted_safe_actions(floor: Floor = null) -> Array:
	var plan := _use(floor)
	var goals := {}
	goals[lift_pos(plan)] = true
	var found: Dictionary = search_safe(start_pos(plan), 0, goals, plan)
	if not bool(found.get("ok", false)):
		return []
	return found.actions


static func safe_survey_steps(floor: Floor = null) -> int:
	var plan := _use(floor)
	var needed := {}
	for cell in corridor_cells(plan):
		needed[cell] = true
	for cell in hazard_cells(plan):
		needed[cell] = true
	var pos := start_pos(plan)
	var ti := 0
	needed.erase(pos)
	var steps := 0
	var guard := 0
	while not needed.is_empty():
		guard += 1
		if guard > 400:
			return -1
		var found: Dictionary = search_safe(pos, ti, needed, plan)
		if not bool(found.get("ok", false)):
			return -1
		var walked: Dictionary = _apply_actions(pos, ti, found.actions, plan)
		pos = walked.pos
		ti = int(walked.ti)
		steps += int(walked.steps)
		for cell in walked.visited:
			needed.erase(cell)
	if pos != lift_pos(plan):
		var goals := {}
		goals[lift_pos(plan)] = true
		var home: Dictionary = search_safe(pos, ti, goals, plan)
		if not bool(home.get("ok", false)):
			return -1
		steps += home.actions.size()
	return steps


static func search_safe(start: Vector2i, ti: int, goals: Dictionary, floor: Floor = null) -> Dictionary:
	var plan := _use(floor)
	if goals.has(start):
		return {"ok": true, "actions": [], "pos": start, "ti": ti}
	var swings := swing_tiles(plan)
	var start_key := Vector3i(start.x, start.y, ti)
	var q: Array = [start_key]
	var head := 0
	var parent := {}
	parent[start_key] = start_key
	var action_for := {}
	while head < q.size():
		var key: Vector3i = q[head]
		head += 1
		var pos := Vector2i(key.x, key.y)
		var turn := key.z
		var tele: Vector2i = swings[turn]
		var options: Array = cardinals()
		options.append(Vector2i.ZERO)
		for d in options:
			var nxt: Vector2i = pos if d == Vector2i.ZERO else pos + d
			if d != Vector2i.ZERO and not is_walkable(nxt, plan):
				continue
			if nxt == tele:
				continue
			var nti := (turn + 1) % swings.size()
			var nk := Vector3i(nxt.x, nxt.y, nti)
			if parent.has(nk):
				continue
			parent[nk] = key
			action_for[nk] = d
			if goals.has(nxt):
				return {
					"ok": true,
					"actions": _reconstruct(nk, parent, action_for, start_key),
					"pos": nxt,
					"ti": nti,
				}
			q.append(nk)
	return {"ok": false, "actions": [], "pos": start, "ti": ti}


static func _reconstruct(goal_key: Vector3i, parent: Dictionary, action_for: Dictionary, start_key: Vector3i) -> Array:
	var actions: Array = []
	var key := goal_key
	while key != start_key:
		actions.append(action_for[key])
		key = parent[key]
	actions.reverse()
	return actions


static func _apply_actions(pos: Vector2i, ti: int, actions: Array, floor: Floor = null) -> Dictionary:
	var visited: Array = []
	var swings := swing_tiles(floor)
	for d in actions:
		if d != Vector2i.ZERO:
			pos += d
		ti = (ti + 1) % swings.size()
		visited.append(pos)
	return {"pos": pos, "ti": ti, "steps": actions.size(), "visited": visited}


static func _observe(state: RunState, p: Vector2i) -> void:
	if int(state.marks.get(p, Mark.NONE)) != Mark.NONE:
		return
	match tile_at(p, state.floor):
		Tile.HAZARD:
			state.marks[p] = Mark.HAZARD
		Tile.FLOOR, Tile.LIFT:
			state.marks[p] = Mark.CORRIDOR
		Tile.WALL:
			state.marks[p] = Mark.WALL


static func _resolve_strike(state: RunState) -> bool:
	var hit := state.pos == telegraph_tile(state.telegraph_index, state.floor)
	state.last_hit = hit
	if hit:
		state.oil -= HIT_OIL
		if state.oil < 0:
			state.oil = 0
	var swings := swing_tiles(state.floor)
	state.telegraph_index = (state.telegraph_index + 1) % swings.size()
	return hit


static func _finish_if_dark(state: RunState, on_lift: bool) -> void:
	if on_lift:
		state.end_reason = EndReason.EXTRACTED
		return
	if state.oil <= 0:
		state.oil = 0
		state.end_reason = EndReason.LAMP_OUT


static func _pack(state: RunState, ok: bool, moved: bool, hit: bool, oil_spent: int, bumped: bool, message: String) -> Dictionary:
	return {
		"ok": ok,
		"moved": moved,
		"hit": hit,
		"oil_spent": oil_spent,
		"bumped": bumped,
		"ended": state.end_reason != EndReason.NONE,
		"extracted": state.end_reason == EndReason.EXTRACTED,
		"message": message,
	}
