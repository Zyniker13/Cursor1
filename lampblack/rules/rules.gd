class_name LampRules
extends RefCounted

## Lampblack rules.
##
## Turn order
## 1. The player takes one action: step to an adjacent tile, wait, or toggle an adjacent lamp.
## 2. A call may come from that action. It does not change the step taken in step 3.
##    Snuffing a lamp (lit became dark) calls the nearest guard. Stepping onto a plate
##    calls the nearest guard. Stepping onto a bell calls every guard who has a floor
##    path to that bell. Distance is Manhattan from the guard's tile to the target.
##    A tie goes to the lowest guard index. A guard with no floor path to a bell is not
##    called and keeps the rail. Waiting on a plate or a bell does not call again.
##    Lighting a lamp calls nobody.
## 3. Every guard then moves one tile according to the alert that was already active
##    at the start of the turn, or along their rail if they are not alert and not holding.
## 4. The call from step 2 becomes the active alert after that movement. Each called
##    guard's arrow shows the tile he will step to on the next turn.
## 5. Stepping onto the exit wins immediately, before the guards move.
##    Sharing a tile with a guard, or standing on a watched tile, is a loss. That is
##    checked after the player's action and again after the guards move.
##
## Light
## A lit lamp illuminates a Manhattan diamond of its radius, clipped by walls.
## A tile is inside the diamond when its distance from the lamp is at most the radius
## and it is not strictly behind the lamp. "Behind" means the step from the lamp to the
## tile has a negative dot product with the lamp's facing (north, east, south, or west).
## Sideways tiles count. The tile directly behind the lamp stays dark, so the player
## can stand there and snuff it. Walls block the flood; they are never lit. A grate does
## not stop the flood and is never marked lit, so tiles past it still light. A sill stops
## the flood. The sill itself is lit, and tiles past it stay dark. A pane does not stop
## the flood and is never marked lit, so tiles past it still light. The pane itself is
## never lit and is never dark floor, because nobody can stand on it. A curtain does not
## stop the flood. The curtain itself is lit, and tiles past it still light. A shade
## stops the flood. The shade itself is never lit, and tiles past it stay dark. A screen
## does not stop the flood. The screen itself is lit, and tiles past it still light. A
## glaze does not stop the flood. The glaze itself is lit, and tiles past it still light.
## A mica does not stop the flood. The mica itself is never lit, and tiles past it
## still light. A baize stops the flood. The baize itself is never lit, and tiles
## past it stay dark. A scrim stops the flood. The scrim itself is lit, and tiles
## past it stay dark. A gauze does not stop a flood that reaches it from another
## tile. The gauze itself is lit, and tiles past it still light. A lamp standing
## on a gauze does not shine past that tile. A voile does not stop a flood that
## reaches it from another tile. The voile itself is lit, and tiles past it still
## light. A lamp standing on a voile does not shine past that tile. A shade, a
## mica, a baize, and a grate already stay dark under a lamp, so a voile does not.
## A lawn stops the flood. The lawn itself is lit, and tiles past it stay dark.
## A muslin stops the flood. The muslin itself is lit, and tiles past it stay dark.
## A cambric stops the flood. The cambric itself is lit, and tiles past it stay dark.
## A holland does not stop the flood. The holland itself is lit, and tiles past it light.
## A buckram does not stop the flood. The buckram itself is lit, and tiles past it light.
## A ticking does not stop the flood. The ticking itself is lit, and tiles past it light.
## A denim does not stop the flood. The denim itself is lit, and tiles past it light.
## A canvas does not stop the flood. The canvas itself is lit until you step on it.
## A drill does not stop the flood. The drill itself is lit until you step on it.
## A twill does not stop the flood. The twill itself starts dark.
## A duck does not stop the flood. The duck itself stays dark.
## A nankeen does not stop the flood. The nankeen itself stays dark.
## A linsey does not stop the flood. The linsey itself stays dark.
## A huck does not stop the flood. The huck itself stays dark.
## A dimity does not stop the flood. The dimity itself starts dark.
## An osnaburg does not stop the flood. The osnaburg itself starts dark, and the step leaves it dark.
## A nainsook does not stop the flood. The nainsook itself starts dark, and the failed step leaves it dark.
## A longcloth does not stop the flood. The longcloth itself starts dark, and the failed step leaves it dark.
## An organdy does not stop the flood. The organdy itself starts dark, and the step leaves it dark.
## A tarlatan does not stop the flood. The tarlatan itself starts dark, and the step lights it.
## A percale does not stop the flood. The percale itself starts dark, and the failed step leaves it dark.
## A batiste does not stop the flood. The batiste itself starts dark, and the failed step lights it.
## A broadcloth does not stop the flood. The broadcloth itself starts dark, and the failed step lights it.
## A chambray does not stop the flood. The chambray itself starts dark, and the failed step lights it.
## A seersucker does not stop the flood. The seersucker itself starts dark, and the failed step lights it.
## A gingham does not stop the flood. The gingham itself starts dark, and the step leaves it dark.
## A shirting does not stop the flood. The shirting itself starts dark, and the step lights it.
## A zephyr does not stop the flood. The zephyr itself starts dark, and the step lights it.
## A poplin does not stop the flood. The poplin itself starts dark, and the step lights it.
## A sateen does not stop the flood. The sateen itself starts dark, and the step lights it.
## A faille does not stop the flood. The faille itself starts dark, and the step lights it.
## A grosgrain does not stop the flood. The grosgrain itself starts dark, and the step lights it.
## A taffeta does not stop the flood. The taffeta itself starts dark, and the step lights it.
## An organza does not stop the flood. The organza itself starts dark, and the step lights it.
## A chiffon does not stop the flood. The chiffon itself starts dark, and the step leaves it dark.
## A georgette does not stop the flood. The georgette itself starts dark, and the step lights it.
## A ninon does not stop the flood. The ninon itself starts dark, and the step leaves it dark.
## A charmeuse does not stop the flood. The charmeuse itself starts dark, and the step lights it.
## A tulle does not stop the flood. The tulle itself starts dark, and the step leaves it dark.
## A crepon does not stop the flood. The crepon itself starts dark, and the step lights it.
## A habotai does not stop the flood. The habotai itself starts dark, and the step leaves it dark.
## A surah does not stop the flood. The surah itself starts dark, and the step lights it.
## A foulard does not stop the flood. The foulard itself starts dark, and the step leaves it dark.
## A pongee does not stop the flood. The pongee itself starts dark, and the step lights it.
## A shantung does not stop the flood. The shantung itself starts dark, and the step leaves it dark.
## A dupioni does not stop the flood. The dupioni itself starts dark, and the step lights it.
## A bombazine does not stop the flood. The bombazine itself starts dark, and the step leaves it dark.
## A tussah does not stop the flood. The tussah itself starts dark, and the step lights it.
## A radzimir does not stop the flood. The radzimir itself starts dark, and the step leaves it dark.
## A peau does not stop the flood. The peau itself starts dark, and the step lights it.
## A marocain does not stop the flood. The marocain itself starts dark, and the step leaves it dark.
## A delaine does not stop the flood. The delaine itself starts dark, and the step lights it.
## An alpaca does not stop the flood. The alpaca itself starts dark, and the step leaves it dark.
## A cashmere does not stop the flood. The cashmere itself starts dark, and the step lights it.
## A serge does not stop the flood. The serge itself starts dark, and the step leaves it dark.
## A kersey does not stop the flood. The kersey itself starts dark, and the step lights it.
## A melton does not stop the flood. The melton itself starts dark, and the step leaves it dark.
## A merino does not stop the flood. The merino itself starts dark, and the step lights it.
## A mockado does not stop the flood. The mockado itself starts dark, and the step leaves it dark.
## A mohair does not stop the flood. The mohair itself starts dark, and the step leaves it dark.
## A moire does not stop the flood. The moire itself starts dark, and the step lights it.
## A moleskin does not stop the flood. The moleskin itself starts dark, and the step leaves it dark.
## A jean does not stop the flood. The jean itself starts dark.
##
## Movement
## Dark floor and a dark exit may be entered. A gap may be entered only while it is lit.
## Lit floor that no guard is watching is refused. Stepping onto a watched tile is a loss,
## not a refusal — watched means the tile is lit and lies in a guard's vision.
## A plate is floor. It may be entered while it is dark. A lit plate is refused, the same
## as other lit floor, until the lamp covering it is snuffed.
## A bell is floor. It may be entered while it is dark. A lit bell is refused, the same
## as other lit floor, until the lamp covering it is snuffed.
## A grate is floor you may enter. It stays dark even when a lamp's diamond covers its
## tile, so standing on it is not a loss. A lit floor tile beside a grate is still refused.
## A sill is floor. It may be entered while it is dark. A lamp lights it. A lit sill is
## refused, the same as other lit floor, until the lamp covering it is snuffed. Stepping
## onto a lit sill a guard is watching is a loss, the same as any lit floor.
## A pane is not floor. You cannot enter it. A guard cannot enter it.
## A curtain is floor. A lamp lights it. An unwatched lit curtain is refused, the same
## as other lit floor. Stepping onto a lit curtain a guard is watching is a loss.
## A shade is floor you may enter. It stays dark even when a lamp's diamond covers its
## tile, so standing on it is not a loss. A lit floor tile beside a shade is still refused.
## A screen is floor. A lamp lights it. An unwatched lit screen is refused, the same
## as other lit floor. Stepping onto a lit screen a guard is watching is a loss.
## A glaze is floor. A lamp lights it. An unwatched lit glaze is refused, the same
## as other lit floor. Stepping onto a lit glaze a guard is watching is a loss.
## A mica is floor you may enter. It stays dark even when a lamp's diamond covers its
## tile, so standing on it is not a loss.
## A baize is floor you may enter. It stays dark even when a lamp's diamond covers its
## tile, so standing on it is not a loss.
## A scrim is floor. It may be entered only while it is dark. A lamp lights it. An
## unwatched lit scrim is refused, the same as other lit floor. Stepping onto a lit
## scrim a guard is watching is a loss.
## A gauze is floor. It may be entered only while it is dark. A lamp lights it. An
## unwatched lit gauze is refused, the same as other lit floor. Stepping onto a lit
## gauze a guard is watching is a loss.
## A voile is floor. A lamp lights it. The early step onto an unwatched lit voile
## succeeds. A shade, a mica, and a baize already stay dark, so the voile does
## not copy them. Stepping onto a lit voile a guard is watching is still a loss.
## A lawn is floor. A lamp lights it. The early step onto an unwatched lit lawn
## succeeds. A second lamp's light stops at the lawn. No lit cloth already stops
## a second lamp and also allows that early step, so you still leave by stepping
## on the dark lawn. Stepping onto a lit lawn a guard is watching is a loss.
## A muslin is floor. A lamp lights it. The early step onto an unwatched lit
## muslin fails. A scrim already stops a second lamp and refuses that early
## step, so a guard can enter a muslin. You still leave by stepping on the dark
## muslin. Stepping onto a lit muslin a guard is watching is a loss.
## A cambric is floor. A lamp lights it. The early step onto an unwatched lit
## cambric succeeds. A second lamp's light stops at the cambric. A guard can
## enter it.
## A holland is floor. A lamp lights it. The early step onto an unwatched lit
## holland succeeds. A second lamp's light passes through it. A guard can
## enter it. A voile lets that light pass and allows the early step, but a
## guard cannot enter a voile. A cambric allows the early step and a guard
## can enter it, but a second lamp's light stops at a cambric. A lawn stops the light and allows the early step, but a guard
## cannot enter a lawn. A muslin stops the light and a guard can enter it, but
## the early step fails. Stepping onto a lit cambric a guard is watching is a loss.
## A buckram is floor. A lamp lights it. The early step onto an unwatched lit
## buckram fails. A second lamp's light passes through it. A guard can enter
## it. A holland lets that light pass and a guard can enter it, but the early
## step onto a holland succeeds. You still leave by stepping on the dark buckram.
## A ticking is floor. A lamp lights it. The early step onto an unwatched lit
## ticking succeeds. A second lamp's light passes through it. Sight stops at
## it, so a guard does not see a lit tile through it. A guard can enter it.
## A voile lets the light pass and allows the early step, but a guard cannot
## enter a voile and sight does not stop. A buckram lets the light pass and a
## guard can enter it, but the early step fails and sight does not stop. You
## still leave by stepping on the dark ticking.
## A denim is floor. A lamp lights it. The early step onto an unwatched lit
## denim succeeds. A second lamp's light passes through it. Sight passes, so a
## guard sees a lit tile through it. A guard can enter it. A cambric stops a
## second lamp and allows the early step, and a guard can enter it, so that
## light flip was already taken. You do not leave by stepping on the dark
## denim. You leave only by stepping on the lit denim.
## A canvas is floor. A lamp lights it. The early step onto an unwatched lit
## canvas succeeds, and that step puts the canvas out. Before the step, sight
## passes, a second lamp's light passes, and a guard can enter. You leave by
## stepping on the canvas, and that step is what makes it dark. A denim stays
## lit under that step. A buckram refuses the early step.
## A drill is floor. A lamp lights it. A cambric already stops a second lamp,
## and a voile already keeps a guard out, so those flips were taken. Sight does
## not pass through the lit drill. The early step onto an unwatched lit drill
## succeeds, and that step puts the drill out. A second lamp's light still
## passes, and a guard can still enter. You leave by stepping on the drill,
## and that step is what makes it dark.
## A twill is floor. It starts dark: a lamp does not light it until you step
## on it. The step that leaves lights it. Sight does not pass through it. A
## second lamp's light still passes, and a guard can still enter. The early
## step onto the dark twill succeeds and lights it. A drill starts lit and
## that step puts the drill out. A buckram refuses the early step.
## A duck is floor. It stays dark. The leaving step fails, and the duck stays
## dark. Sight does not pass through it. A second lamp's light still passes,
## and a guard can still enter. The early step onto the dark duck fails too.
## A twill lets that step succeed, and the step lights the twill.
## A nankeen is floor. It stays dark. The early step onto the dark nankeen
## succeeds, and the nankeen stays dark. The leaving step also succeeds, and
## the nankeen stays dark. A duck refuses both steps. A twill lets the leaving
## step succeed and lights the twill.
## A jean is floor. It starts dark. Stepping onto it lights it. The leaving
## step then fails, so the player stays on the lit jean. A nankeen lets both
## steps succeed and stays dark. A duck refuses both steps. A twill lights on
## the leaving step, and the player leaves.
## A linsey is floor. It stays dark. The early step onto the dark linsey
## succeeds, and the linsey stays dark. The leaving step then fails, so the
## player stays on the dark linsey. A nankeen lets that leaving step succeed.
## A jean lights on the step and keeps the player on the lit cloth. A twill
## lights on the leaving step, and the player leaves.
## A huck is floor. It stays dark. The early step onto the dark huck fails.
## If the player is already on it, the leaving step also fails, so the player
## stays on the dark huck. A duck refuses the early step, and a step off that
## dark duck onto an open tile succeeds. A linsey lets the early step succeed.
## A dimity is floor. It starts dark. Stepping onto it lights it. The leaving
## step succeeds, and the cloth goes dark as the player leaves. A twill stays
## lit after that leave. A jean lights on the step and the leaving step fails.
## An osnaburg is floor. It starts dark. Stepping onto it succeeds, and the
## osnaburg stays dark. The leaving step succeeds, and the cloth goes dark
## as the player leaves. A dimity lights on that step. A linsey's leave fails.
## A huck misses the step. A jean lights and the leaving step fails. A twill
## leaves and stays lit.
## A nainsook is floor. It starts dark. The early step onto it fails, and the
## nainsook stays dark. The leaving step succeeds, and the cloth goes dark
## as the player leaves. An osnaburg step succeeds and stays dark. A dimity
## lights on that step. A huck misses the step. A linsey's leave fails. A
## jean lights and the leaving step fails. A twill leaves and stays lit. A
## duck's leave succeeds and the duck stays dark.
##
## A longcloth is floor. It starts dark. The early step onto it fails, and the
## longcloth stays dark. The leaving step fails, and the cloth lights under
## the player who stays. A twill already lights on the step, the leaving step
## succeeds, and the cloth stays lit, so that pair is not this cloth. An
## osnaburg step succeeds and stays dark, and its leave goes dark. A nainsook
## leave succeeds and goes dark. A dimity lights on the step and goes dark on
## the leave. A huck misses the step and the leave fails. A linsey's leave
## fails on the dark cloth. A jean lights and the leave fails, so it stays lit.
##
## An organdy is floor. It starts dark. The early step onto it succeeds, and the
## organdy stays dark. The leaving step fails, and the cloth lights under the
## player who stays. A longcloth misses that step: the step fails and the
## longcloth stays dark. A twill misses it too: the step lights the twill, and
## the leave succeeds while the twill stays lit. An osnaburg step succeeds and
## stays dark, and its leave goes dark. A nainsook step fails and its leave
## goes dark. A dimity lights on the step and goes dark on the leave. A huck
## misses the step and the leave fails. A linsey's leave fails on the dark cloth.
## A jean lights and the leave fails, so it stays lit.
##
## A tarlatan is floor. It starts dark. The early step onto it succeeds, and the
## tarlatan lights. The leaving step fails, and the cloth goes dark under the
## player who stays. An organdy misses that step: the step succeeds and the
## organdy stays dark, and its failed leave lights the cloth. A longcloth misses
## the step: the step fails and the longcloth stays dark, and its failed leave
## lights the cloth. A twill misses the leave: the step lights the twill, and the
## leave succeeds while the twill stays lit. A jean lights and the leave fails,
## so it stays lit.
##
## A percale is floor. It starts dark. The early step onto it fails, and the
## percale stays dark. The leaving step succeeds, and the cloth lights as the
## player leaves. An organdy misses that step: the step succeeds and the organdy
## stays dark, and the failed leave lights the cloth under the player who stays.
## A longcloth misses the leave: the step fails and the longcloth stays dark, and
## the failed leave lights the cloth under the player who stays. A twill misses
## it: the step lights the twill, and the leave succeeds while the twill stays lit.
##
## A batiste is floor. It starts dark. The early step onto it fails, and the
## batiste lights. The leaving step fails, and the cloth goes dark under the
## player who stays. An organdy misses that step: the step succeeds and the
## organdy stays dark, and the failed leave lights the cloth under the player
## who stays. A longcloth misses it: the step fails and the longcloth stays
## dark, and the failed leave lights the cloth under the player who stays. A
## twill misses it: the step lights the twill, and the leave succeeds while the
## twill stays lit. A tarlatan misses the step: the step succeeds and the
## tarlatan lights, and the failed leave puts it dark.
##
## A broadcloth is floor. It starts dark. The early step onto it fails, and the
## broadcloth lights. The leaving step fails, and the cloth lights under the
## player who stays. An organdy misses that step: the step succeeds and the
## organdy stays dark, and the failed leave lights the cloth. A longcloth misses
## the step: the step fails and the longcloth stays dark, and the failed leave
## lights the cloth. A twill misses it: the step lights the twill, and the leave
## succeeds while the twill stays lit. A tarlatan misses the step: the step
## succeeds and the tarlatan lights, and the failed leave puts it dark. A percale
## misses it: the step fails and the percale stays dark, and the leaving step
## succeeds and the cloth lights. A batiste misses the leave: the failed step
## lights it, and the failed leave puts it dark.
##
## A chambray is floor. It starts dark. The early step onto it fails, and the
## chambray lights. The leaving step succeeds, and the cloth goes dark. An
## organdy misses that step: the step succeeds and the organdy stays dark, and
## the failed leave lights the cloth. A longcloth misses the step: the step fails
## and the longcloth stays dark, and the failed leave lights the cloth. A twill
## misses it: the step lights the twill, and the leave succeeds while the twill
## stays lit. A tarlatan misses the step: the step succeeds and the tarlatan
## lights, and the failed leave puts it dark. A percale misses it: the step fails
## and the percale stays dark, and the leaving step succeeds and the cloth lights.
## A batiste misses the leave: the failed step lights it, and the failed leave
## puts it dark under the player who stays. A broadcloth misses the leave: the
## failed step lights it, and the failed leave lights it under the player who stays.
##
## A seersucker is floor. It starts dark. The early step onto it fails, and the
## seersucker lights. The leaving step succeeds, and the cloth lights. An organdy
## misses that step: the step succeeds and the organdy stays dark, and the failed
## leave lights the cloth. A longcloth misses the step: the step fails and the
## longcloth stays dark, and the failed leave lights the cloth. A twill misses it:
## the step lights the twill and the player moves, and a dark twill stays dark
## when the leave succeeds. A tarlatan misses the step: the step succeeds and the
## tarlatan lights, and the failed leave puts it dark. A percale misses the step:
## the step fails and the percale stays dark, and the leaving step succeeds and
## the cloth lights. A batiste misses the leave: the failed step lights it, and
## the failed leave puts it dark under the player who stays. A broadcloth misses
## the leave: the failed step lights it, and the failed leave lights it under the
## player who stays. A chambray misses the leave: the failed step lights it, and
## the leaving step succeeds and the cloth goes dark.
##
## A gingham is floor. It starts dark. The early step onto it succeeds, and the
## gingham stays dark. The leaving step succeeds, and the cloth lights. An organdy
## matches that step and misses the leave: the failed leave lights the cloth under
## the player who stays. A longcloth misses both: the step fails and the cloth stays
## dark, and the failed leave lights it. A twill misses both: the step lights the
## cloth and the player moves, and a dark twill stays dark when the leave succeeds.
## A tarlatan misses both: the step succeeds and the cloth lights, and the failed
## leave puts it dark under the player who stays. A percale misses the step: it fails
## and the cloth stays dark, while the leaving step succeeds and the cloth lights.
## A batiste misses both: the step fails and the cloth lights, and the failed leave
## puts it dark. A broadcloth misses both: the step fails and the cloth lights, and
## the failed leave lights it under the player who stays. A chambray misses both: the
## step fails and the cloth lights, and the leaving step succeeds and the cloth goes
## dark. A seersucker misses the step: it fails and the cloth lights, while the
## leaving step succeeds and the cloth lights.
##
## A shirting is floor. It starts dark. The early step onto it succeeds, and the
## shirting lights. The leaving step succeeds, and the cloth lights. An organdy
## misses both: the step stays dark, and the failed leave lights the cloth under
## the player who stays. A longcloth misses both: the step fails and the cloth stays
## dark, and the failed leave lights it. A twill matches the step and misses the
## leave: the step lights the cloth and the player moves, and a dark twill stays
## dark when the leave succeeds. A tarlatan matches the step and misses the leave:
## the step succeeds and the cloth lights, and the failed leave puts it dark. A
## percale misses the step: it fails and the cloth stays dark, while the leaving
## step succeeds and the cloth lights. A batiste misses both: the step fails and
## the cloth lights, and the failed leave puts it dark. A broadcloth misses both:
## the step fails and the cloth lights, and the failed leave lights it. A chambray
## misses both: the step fails and the cloth lights, and the leaving step succeeds
## and the cloth goes dark. A seersucker misses the step: it fails and the cloth
## lights, while the leaving step succeeds and the cloth lights. A gingham misses
## the step: it succeeds and the cloth stays dark, while the leaving step succeeds
## and the cloth lights.
##
## A zephyr is floor. It starts dark. The early step onto it succeeds, and the
## zephyr lights. The leaving step fails, and the cloth lights under the player
## who stays. An organdy misses the step: it succeeds and the cloth stays dark,
## while the failed leave lights the cloth. A longcloth misses the step: it fails
## and the cloth stays dark, while the failed leave lights the cloth. A twill
## matches the step and misses the leave: the step lights the cloth and the player
## moves, and a dark twill stays dark when the leave succeeds. A tarlatan matches
## the step and misses the leave: the step succeeds and the cloth lights, and the
## failed leave puts it dark. A percale misses both: the step fails and the cloth
## stays dark, and the leaving step succeeds and the cloth lights. A batiste misses
## both: the step fails and the cloth lights, and the failed leave puts it dark.
## A broadcloth misses the step: it fails and the cloth lights, while the failed
## leave lights the cloth under the player who stays. A chambray misses both: the
## step fails and the cloth lights, and the leaving step succeeds and the cloth
## goes dark. A seersucker misses both: the step fails and the cloth lights, and
## the leaving step succeeds and the cloth lights. A gingham misses both: the step
## succeeds and the cloth stays dark, and the leaving step succeeds and the cloth
## lights. A shirting matches the step and misses the leave: the step succeeds and
## the cloth lights, and the leaving step succeeds and the cloth lights.
##
## A poplin is floor. It starts dark. The early step onto it succeeds, and the
## poplin lights. The leaving step fails. A dark poplin lights under the player
## who stays, and a lit poplin goes dark under the player who stays. An organdy
## misses the step: it succeeds and the cloth stays dark, while the failed leave
## lights the cloth. A longcloth misses the step: it fails and the cloth stays
## dark, while the failed leave lights the cloth. A twill matches the step and
## misses the leave: the step lights the cloth and the player moves, and a dark
## twill stays dark when the leave succeeds. A tarlatan matches the step and
## misses the leave: the failed leave puts a dark cloth dark. A percale misses
## both: the step fails and the cloth stays dark, and the leaving step succeeds
## and the cloth lights. A batiste misses both: the step fails and the cloth
## lights, and the failed leave puts a dark cloth dark. A broadcloth misses the
## step: it fails and the cloth lights, while a lit broadcloth stays lit. A
## chambray misses both: the step fails and the cloth lights, and the leaving
## step succeeds and the cloth goes dark. A seersucker misses both: the step
## fails and the cloth lights, and the leaving step succeeds and the cloth
## lights. A gingham misses both: the step succeeds and the cloth stays dark,
## and the leaving step succeeds and the cloth lights. A shirting matches the
## step and misses the leave: the leaving step succeeds and the cloth lights.
## A zephyr matches the step and the dark leave, and misses the lit leave: a lit
## zephyr stays lit when the leave fails.
##
## A sateen is floor. It starts dark. The early step onto it succeeds, and the
## sateen lights. The leaving step fails. A dark sateen stays dark under the
## player who stays, and a lit sateen stays lit under the player who stays. An
## organdy misses the step and the dark leave: the step succeeds and the cloth
## stays dark, and the failed leave lights the cloth. A longcloth misses the
## step and the dark leave: the step fails and the cloth stays dark, and the
## failed leave lights the cloth. A twill matches the step and misses the leave:
## the step lights the cloth and the player moves, and the leave succeeds while
## the cloth stays as it is. A tarlatan matches the step and the dark leave, and
## misses the lit leave: a lit tarlatan goes dark. A percale misses both: the
## step fails and the cloth stays dark, and the leaving step succeeds and the
## cloth lights. A batiste misses the step and the lit leave: the step fails and
## the cloth lights, and a lit batiste goes dark. A broadcloth misses the step
## and the dark leave: the step fails and the cloth lights, and the failed leave
## lights a dark cloth. A chambray misses both: the step fails and the cloth
## lights, and the leaving step succeeds and the cloth goes dark. A seersucker
## misses both: the step fails and the cloth lights, and the leaving step
## succeeds and the cloth lights. A gingham misses both: the step succeeds and
## the cloth stays dark, and the leaving step succeeds and the cloth lights. A
## shirting matches the step and misses the leave: the leaving step succeeds and
## the cloth lights. A zephyr matches the step and the lit leave, and misses the
## dark leave: a dark zephyr lights when the leave fails. A poplin matches the
## step and misses the leave: a dark poplin lights and a lit poplin goes dark.
##
## A faille is floor. It starts dark. The early step onto it succeeds, and the
## faille lights. The leaving step fails. A dark faille stays dark under the
## player who stays, and a lit faille goes dark under the player who stays. An
## organdy misses the step and the leave: the step succeeds and the cloth stays
## dark, the failed leave lights a dark cloth, and a lit organdy stays lit. A
## longcloth misses the step and the leave: the step fails and the cloth stays
## dark, and the failed leave lights a dark cloth. A twill matches the step and
## misses the leave: the step lights the cloth and the player moves, and the
## leave succeeds while a lit twill stays lit. A tarlatan matches the step and
## the leave: the failed leave puts the cloth dark. A percale misses both: the
## step fails and the cloth stays dark, and the leaving step succeeds and the
## cloth lights. A batiste misses the step: it fails and the cloth lights, and
## the failed leave puts the cloth dark. A broadcloth misses the step and the
## leave: the step fails and the cloth lights, the failed leave lights a dark
## cloth, and a lit broadcloth stays lit. A chambray misses the step and the
## leave: the step fails and the cloth lights, and the leaving step succeeds and
## the cloth goes dark. A seersucker misses both: the step fails and the cloth
## lights, and the leaving step succeeds and the cloth lights. A gingham misses
## both: the step succeeds and the cloth stays dark, and the leaving step
## succeeds and the cloth lights. A shirting matches the step and misses the
## leave: the leaving step succeeds and the cloth lights. A zephyr matches the
## step and misses the leave: a dark zephyr lights and a lit zephyr stays lit. A
## poplin matches the step and the lit leave, and misses the dark leave: a dark
## poplin lights and a lit poplin goes dark. A sateen matches the step and the
## dark leave, and misses the lit leave: a lit sateen stays lit.
##
## A grosgrain is floor. It starts dark. The early step onto it succeeds, and the
## grosgrain lights. The leaving step fails. A dark grosgrain lights under the
## player who stays, and a lit grosgrain stays lit under the player who stays. An
## organdy misses the step: the step succeeds and the cloth stays dark, and the
## failed leave lights the cloth. A longcloth misses the step: the step fails and
## the cloth stays dark, and the failed leave lights the cloth. A twill matches
## the step and misses the leave: the step lights the cloth and the player moves,
## and the leave succeeds while a lit twill stays lit. A tarlatan matches the step
## and misses the leave: the failed leave puts the cloth dark. A percale misses
## both: the step fails and the cloth stays dark, and the leaving step succeeds
## and the cloth lights. A batiste misses both: the step fails and the cloth
## lights, and the failed leave puts the cloth dark. A broadcloth misses the step:
## the step fails and the cloth lights, and the failed leave lights a dark cloth.
## A chambray misses both: the step fails and the cloth lights, and the leaving
## step succeeds and the cloth goes dark. A seersucker misses both: the step fails
## and the cloth lights, and the leaving step succeeds and the cloth lights. A
## gingham misses both: the step succeeds and the cloth stays dark, and the
## leaving step succeeds and the cloth lights. A shirting matches the step and
## misses the leave: the leaving step succeeds and the cloth lights. A zephyr
## matches the step and the leave: a dark zephyr lights and a lit zephyr stays lit.
## A poplin matches the step and the dark leave, and misses the lit leave: a lit
## poplin goes dark. A sateen matches the step and the lit leave, and misses the
## dark leave: a dark sateen stays dark. A faille matches the step and misses the
## leave: a dark faille stays dark and a lit faille goes dark.
##
## A taffeta is floor. It starts dark. The early step onto it succeeds, and the
## taffeta lights. The leaving step succeeds. A dark taffeta lights as the player
## leaves, and a lit taffeta goes dark as the player leaves. An organdy misses the
## step and the leave: the step succeeds and the cloth stays dark, and the failed
## leave lights the cloth. A longcloth misses the step and the leave: the step
## fails and the cloth stays dark, and the failed leave lights the cloth. A twill
## matches the step and misses the leave: the leave succeeds while a dark twill
## stays dark and a lit twill stays lit. A tarlatan matches the step and the lit
## leave, and misses the leave: the leave fails and a dark tarlatan stays dark. A
## percale misses the step and the lit leave: the step fails and the cloth stays
## dark, and the leaving step succeeds and the cloth lights. A batiste misses
## both: the step fails and the cloth lights, and the failed leave puts the cloth
## dark. A broadcloth misses both: the step fails and the cloth lights, and the
## failed leave lights a dark cloth. A chambray misses the step and the dark
## leave: the step fails and the cloth lights, and a dark chambray stays dark
## when the leave succeeds. A seersucker misses the step and the lit leave: the
## step fails and the cloth lights, and a lit seersucker stays lit when the leave
## succeeds. A gingham misses the step and the lit leave: the step succeeds and
## the cloth stays dark, and a lit gingham stays lit when the leave succeeds. A
## shirting matches the step and the dark leave, and misses the lit leave: a lit
## shirting stays lit when the leave succeeds. A zephyr matches the step and the
## dark leave, and misses the leave: the leave fails and a lit zephyr stays lit.
## A poplin matches the step and the cloth pair, and misses the leave: the leave
## fails, a dark poplin lights, and a lit poplin goes dark. A sateen matches the
## step and misses the leave: the leave fails, a dark sateen stays dark, and a
## lit sateen stays lit. A faille matches the step and the lit leave, and misses
## the leave: the leave fails and a dark faille stays dark. A grosgrain matches
## the step and the dark leave, and misses the leave: the leave fails and a lit
## grosgrain stays lit.
##
## An organza is floor. It starts dark. The early step onto it succeeds, and the
## organza lights. The leaving step succeeds. A dark organza stays dark as the
## player leaves, and a lit organza goes dark as the player leaves. A taffeta
## matches the step, the leave, and the lit cloth, and misses the dark cloth: a
## dark taffeta lights. An organdy misses the step and the leave. A longcloth
## misses the step and the leave. A twill matches the step and the dark leave,
## and a lit twill stays lit. A tarlatan matches the step and the cloth pair, and
## the leave fails. A percale misses the step and the dark leave. A batiste
## misses the step and the leave. A broadcloth misses both. A chambray misses
## the step: the leave succeeds, a dark chambray stays dark, and a lit chambray
## goes dark. A seersucker misses the step and the cloth. A gingham misses the
## step and the cloth. A shirting matches the step and the leave, and misses the
## cloth. A zephyr matches the step and misses the leave. A poplin matches the
## step and the lit cloth, and misses the leave. A sateen matches the step and
## the dark cloth, and misses the leave. A faille matches the step and the cloth
## pair, and misses the leave. A grosgrain matches the step and misses the leave.
##
## A chiffon is floor. It starts dark. The early step onto it succeeds, and the
## chiffon stays dark. The leaving step succeeds. A dark chiffon lights as the
## player leaves, and a lit chiffon goes dark as the player leaves. An organza
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the organza, and a dark organza stays dark. A taffeta matches
## the leave, the dark cloth, and the lit cloth, and misses the step. A gingham
## matches the step and the dark leave, and a lit gingham stays lit. An organdy
## matches the step and misses the leave. A longcloth misses the step and the
## leave. A twill misses the step. A tarlatan misses the step and the leave. A
## percale misses the step. A batiste misses the step and the leave. A
## broadcloth misses both. A chambray misses the step and the dark leave. A
## seersucker misses the step and the cloth. A shirting misses the step and the
## lit leave. A zephyr misses the step and the leave. A poplin misses the step
## and the leave. A sateen misses the step and the leave. A faille misses the
## step and the leave. A grosgrain misses the step and the leave.
##
## A georgette is floor. It starts dark. The early step onto it succeeds, and the
## georgette lights. The leaving step succeeds. A dark georgette stays dark as the
## player leaves, and a lit georgette goes dark as the player leaves. A chiffon
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the chiffon dark, and a dark chiffon lights. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A ninon is floor. It starts dark. The early step onto it succeeds, and the
## ninon stays dark. The leaving step succeeds. A dark ninon lights as the
## player leaves, and a lit ninon goes dark as the player leaves. A georgette
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the georgette, and a dark georgette stays dark. Chiffon's
## comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A charmeuse is floor. It starts dark. The early step onto it succeeds, and the
## charmeuse lights. The leaving step succeeds. A dark charmeuse stays dark as the
## player leaves, and a lit charmeuse goes dark as the player leaves. A ninon
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the ninon dark, and a dark ninon lights. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the
## ones recorded against the chiffon.
##
## A tulle is floor. It starts dark. The early step onto it succeeds, and the
## tulle stays dark. The leaving step succeeds. A dark tulle lights as the
## player leaves, and a lit tulle goes dark as the player leaves. A charmeuse
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the charmeuse, and a dark charmeuse stays dark. Ninon's
## comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the
## ones recorded against the chiffon.
##
## A crepon is floor. It starts dark. The early step onto it succeeds, and the
## crepon lights. The leaving step succeeds. A dark crepon stays dark as the
## player leaves, and a lit crepon goes dark as the player leaves. A tulle
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the tulle dark, and a dark tulle lights. Charmeuse's
## comparisons stay the ones recorded against the tulle. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay
## the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon.
##
## A habotai is floor. It starts dark. The early step onto it succeeds, and the
## habotai stays dark. The leaving step succeeds. A dark habotai lights as the
## player leaves, and a lit habotai goes dark as the player leaves. A crepon
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the crepon, and a dark crepon stays dark. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the
## ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against
## the ninon. Chiffon's comparisons stay the ones recorded against the georgette.
## Organza's comparisons stay the ones recorded against the chiffon.
##
## A surah is floor. It starts dark. The early step onto it succeeds, and the
## surah lights. The leaving step succeeds. A dark surah stays dark as the
## player leaves, and a lit surah goes dark as the player leaves. A habotai
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the habotai dark, and a dark habotai lights. Crepon's
## comparisons stay the ones recorded against the habotai. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the
## ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against
## the ninon. Chiffon's comparisons stay the ones recorded against the georgette.
## Organza's comparisons stay the ones recorded against the chiffon.
##
## A foulard is floor. It starts dark. The early step onto it succeeds, and the
## foulard stays dark. The leaving step succeeds. A dark foulard lights as the
## player leaves, and a lit foulard goes dark as the player leaves. A surah
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the surah, and a dark surah stays dark. Habotai's comparisons
## stay the ones recorded against the surah. Crepon's comparisons stay the ones
## recorded against the habotai. Tulle's comparisons stay the ones recorded against
## the crepon. Charmeuse's comparisons stay the ones recorded against the tulle.
## Ninon's comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay
## the ones recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon.
##
## A pongee is floor. It starts dark. The early step onto it succeeds, and the
## pongee lights. The leaving step succeeds. A dark pongee stays dark as the
## player leaves, and a lit pongee goes dark as the player leaves. A foulard
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the foulard dark, and a dark foulard lights. Surah's comparisons
## stay the ones recorded against the foulard. Habotai's comparisons stay the ones
## recorded against the surah. Crepon's comparisons stay the ones recorded against
## the habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's
## comparisons stay the ones recorded against the charmeuse. Georgette's comparisons
## stay the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
##
## A shantung is floor. It starts dark. The early step onto it succeeds, and the
## shantung stays dark. The leaving step succeeds. A dark shantung lights as the
## player leaves, and a lit shantung goes dark as the player leaves. A pongee
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the pongee, and a dark pongee stays dark. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones
## recorded against the foulard. Habotai's comparisons stay the ones recorded against
## the surah. Crepon's comparisons stay the ones recorded against the habotai. Tulle's
## comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones
## recorded against the charmeuse. Georgette's comparisons stay the ones recorded
## against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A dupioni is floor. It starts dark. The early step onto it succeeds, and the
## dupioni lights. The leaving step succeeds. A dark dupioni stays dark as the
## player leaves, and a lit dupioni goes dark as the player leaves. A shantung
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the shantung dark, and a dark shantung lights. Pongee's comparisons
## stay the ones recorded against the shantung. Foulard's comparisons stay the ones
## recorded against the pongee. Surah's comparisons stay the ones recorded against the
## foulard. Habotai's comparisons stay the ones recorded against the surah. Crepon's
## comparisons stay the ones recorded against the habotai. Tulle's comparisons stay the
## ones recorded against the crepon. Charmeuse's comparisons stay the ones recorded
## against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's
## comparisons stay the ones recorded against the georgette. Organza's comparisons stay
## the ones recorded against the chiffon.
##
## A bombazine is floor. It starts dark. The early step onto it succeeds, and the
## bombazine stays dark. The leaving step succeeds. A dark bombazine lights as the
## player leaves, and a lit bombazine goes dark as the player leaves. A dupioni
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the dupioni, and a dark dupioni stays dark. Shantung's comparisons
## stay the ones recorded against the dupioni. Pongee's comparisons stay the ones
## recorded against the shantung. Foulard's comparisons stay the ones recorded against
## the pongee. Surah's comparisons stay the ones recorded against the foulard. Habotai's
## comparisons stay the ones recorded against the surah. Crepon's comparisons stay the
## ones recorded against the habotai. Tulle's comparisons stay the ones recorded against
## the crepon. Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's
## comparisons stay the ones recorded against the charmeuse. Georgette's comparisons stay
## the ones recorded against the ninon. Chiffon's comparisons stay the ones recorded
## against the georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A tussah is floor. It starts dark. The early step onto it succeeds, and the
## tussah lights. The leaving step succeeds. A dark tussah stays dark as the
## player leaves, and a lit tussah goes dark as the player leaves. A bombazine
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the bombazine dark, and a dark bombazine lights. Dupioni's
## comparisons stay the ones recorded against the bombazine. Shantung's comparisons
## stay the ones recorded against the dupioni. Pongee's comparisons stay the ones
## recorded against the shantung. Foulard's comparisons stay the ones recorded against
## the pongee. Surah's comparisons stay the ones recorded against the foulard. Habotai's
## comparisons stay the ones recorded against the surah. Crepon's comparisons stay the
## ones recorded against the habotai. Tulle's comparisons stay the ones recorded against
## the crepon. Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's
## comparisons stay the ones recorded against the charmeuse. Georgette's comparisons stay
## the ones recorded against the ninon. Chiffon's comparisons stay the ones recorded
## against the georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A radzimir is floor. It starts dark. The early step onto it succeeds, and the
## radzimir stays dark. The leaving step succeeds. A dark radzimir lights as the
## player leaves, and a lit radzimir goes dark as the player leaves. A tussah
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the tussah, and a dark tussah stays dark. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones
## recorded against the bombazine. Shantung's comparisons stay the ones recorded
## against the dupioni. Pongee's comparisons stay the ones recorded against the
## shantung. Foulard's comparisons stay the ones recorded against the pongee. Surah's
## comparisons stay the ones recorded against the foulard. Habotai's comparisons stay
## the ones recorded against the surah. Crepon's comparisons stay the ones recorded
## against the habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay the ones
## recorded against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A peau is floor. It starts dark. The early step onto it succeeds, and the
## peau lights. The leaving step succeeds. A dark peau stays dark as the
## player leaves, and a lit peau goes dark as the player leaves. A radzimir
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the radzimir dark, and a dark radzimir lights. Tussah's
## comparisons stay the ones recorded against the radzimir. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones
## recorded against the bombazine. Shantung's comparisons stay the ones recorded
## against the dupioni. Pongee's comparisons stay the ones recorded against the
## shantung. Foulard's comparisons stay the ones recorded against the pongee. Surah's
## comparisons stay the ones recorded against the foulard. Habotai's comparisons stay
## the ones recorded against the surah. Crepon's comparisons stay the ones recorded
## against the habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay the ones
## recorded against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A marocain is floor. It starts dark. The early step onto it succeeds, and the
## marocain stays dark. The leaving step succeeds. A dark marocain lights as the
## player leaves, and a lit marocain goes dark as the player leaves. A peau
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the peau, and a dark peau stays dark. Radzimir's comparisons
## stay the ones recorded against the peau. Tussah's comparisons stay the ones
## recorded against the radzimir. Bombazine's comparisons stay the ones recorded
## against the tussah. Dupioni's comparisons stay the ones recorded against the
## bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's
## comparisons stay the ones recorded against the pongee. Surah's comparisons stay
## the ones recorded against the foulard. Habotai's comparisons stay the ones recorded
## against the surah. Crepon's comparisons stay the ones recorded against the habotai.
## Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against the
## ninon. Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A delaine is floor. It starts dark. The early step onto it succeeds, and the
## delaine lights. The leaving step succeeds. A dark delaine stays dark as the
## player leaves, and a lit delaine goes dark as the player leaves. A marocain
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the marocain dark, and a dark marocain lights. Peau's
## comparisons stay the ones recorded against the marocain. Radzimir's comparisons
## stay the ones recorded against the peau. Tussah's comparisons stay the ones
## recorded against the radzimir. Bombazine's comparisons stay the ones recorded
## against the tussah. Dupioni's comparisons stay the ones recorded against the
## bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's
## comparisons stay the ones recorded against the pongee. Surah's comparisons stay
## the ones recorded against the foulard. Habotai's comparisons stay the ones recorded
## against the surah. Crepon's comparisons stay the ones recorded against the habotai.
## Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against the
## ninon. Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## An alpaca is floor. It starts dark. The early step onto it succeeds, and the
## alpaca stays dark. The leaving step succeeds. A dark alpaca lights as the
## player leaves, and a lit alpaca goes dark as the player leaves. A delaine
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the delaine, and a dark delaine stays dark. Marocain's
## comparisons stay the ones recorded against the delaine. Peau's comparisons
## stay the ones recorded against the marocain. Radzimir's comparisons stay the
## ones recorded against the peau. Tussah's comparisons stay the ones recorded
## against the radzimir. Bombazine's comparisons stay the ones recorded against
## the tussah. Dupioni's comparisons stay the ones recorded against the bombazine.
## Shantung's comparisons stay the ones recorded against the dupioni. Pongee's
## comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones
## recorded against the foulard. Habotai's comparisons stay the ones recorded
## against the surah. Crepon's comparisons stay the ones recorded against the habotai.
## Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against the
## ninon. Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A cashmere is floor. It starts dark. The early step onto it succeeds, and the
## cashmere lights. The leaving step succeeds. A dark cashmere stays dark as the
## player leaves, and a lit cashmere goes dark as the player leaves. An alpaca
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the alpaca dark, and a dark alpaca lights. Delaine's
## comparisons stay the ones recorded against the alpaca. Marocain's comparisons
## stay the ones recorded against the delaine. Peau's comparisons stay the ones
## recorded against the marocain. Radzimir's comparisons stay the ones recorded
## against the peau. Tussah's comparisons stay the ones recorded against the
## radzimir. Bombazine's comparisons stay the ones recorded against the tussah.
## Dupioni's comparisons stay the ones recorded against the bombazine. Shantung's
## comparisons stay the ones recorded against the dupioni. Pongee's comparisons
## stay the ones recorded against the shantung. Foulard's comparisons stay the ones
## recorded against the pongee. Surah's comparisons stay the ones recorded against
## the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the
## charmeuse. Georgette's comparisons stay the ones recorded against the ninon.
## Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A serge is floor. It starts dark. The early step onto it succeeds, and the
## serge stays dark. The leaving step succeeds. A dark serge lights as the
## player leaves, and a lit serge goes dark as the player leaves. A cashmere
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the cashmere, and a dark cashmere stays dark. Alpaca's
## comparisons stay the ones recorded against the cashmere. Delaine's comparisons
## stay the ones recorded against the alpaca. Marocain's comparisons stay the ones
## recorded against the delaine. Peau's comparisons stay the ones recorded against
## the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's
## comparisons stay the ones recorded against the tussah. Dupioni's comparisons stay
## the ones recorded against the bombazine. Shantung's comparisons stay the ones
## recorded against the dupioni. Pongee's comparisons stay the ones recorded against
## the shantung. Foulard's comparisons stay the ones recorded against the pongee.
## Surah's comparisons stay the ones recorded against the foulard. Habotai's comparisons
## stay the ones recorded against the surah. Crepon's comparisons stay the ones recorded
## against the habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay the ones
## recorded against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
##
## A kersey is floor. It starts dark. The early step onto it succeeds, and the
## kersey lights. The leaving step succeeds. A dark kersey stays dark as the
## player leaves, and a lit kersey goes dark as the player leaves. A serge
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the serge dark, and a dark serge lights. Cashmere's
## comparisons stay the ones recorded against the serge. Alpaca's comparisons
## stay the ones recorded against the cashmere. Delaine's comparisons stay the ones
## recorded against the alpaca. Marocain's comparisons stay the ones recorded against
## the delaine. Peau's comparisons stay the ones recorded against the marocain.
## Radzimir's comparisons stay the ones recorded against the peau. Tussah's comparisons
## stay the ones recorded against the radzimir. Bombazine's comparisons stay the ones
## recorded against the tussah. Dupioni's comparisons stay the ones recorded against
## the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the
## charmeuse. Georgette's comparisons stay the ones recorded against the ninon.
## Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
##
## A melton is floor. It starts dark. The early step onto it succeeds, and the
## melton stays dark. The leaving step succeeds. A dark melton lights as the
## player leaves, and a lit melton goes dark as the player leaves. A kersey
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the kersey, and a dark kersey stays dark. Serge's
## comparisons stay the ones recorded against the kersey. Cashmere's
## comparisons stay the ones recorded against the serge. Alpaca's comparisons
## stay the ones recorded against the cashmere. The older comparisons stay the
## ones recorded on the kersey.
##
## A merino is floor. It starts dark. The early step onto it succeeds, and the
## merino lights. The leaving step succeeds. A dark merino stays dark as the
## player leaves, and a lit merino goes dark as the player leaves. A melton
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the melton dark, and a dark melton lights. Kersey's
## comparisons stay the ones recorded against the melton. Serge's comparisons
## stay the ones recorded against the kersey. The older comparisons stay the
## ones recorded on the melton.
##
## A mockado is floor. It starts dark. The early step onto it succeeds, and the
## mockado stays dark. The leaving step succeeds. A dark mockado lights as the
## player leaves, and a lit mockado goes dark as the player leaves. A merino
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the merino, and a dark merino stays dark. Melton's
## comparisons stay the ones recorded against the merino. Kersey's comparisons
## stay the ones recorded against the melton. The older comparisons stay the
## ones recorded on the merino.
##
## A mohair is floor. It starts dark. The early step onto it succeeds, and the
## mohair stays dark. The leaving step succeeds. A dark mohair lights as the
## player leaves, and a lit mohair goes dark as the player leaves. A mogadore
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the mogadore, and a dark mogadore stays dark. Mockado's
## comparisons stay the ones recorded against the mogadore. Merino's
## comparisons stay the ones recorded against the mockado. The older comparisons
## stay the ones recorded on the mogadore.
##
## A moire is floor. It starts dark. The early step onto it succeeds, and the
## moire lights. The leaving step succeeds. A dark moire stays dark as the
## player leaves, and a lit moire goes dark as the player leaves. A mohair
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step leaves the mohair dark, and a dark mohair lights. Mogadore's
## comparisons stay the ones recorded against the mohair. Mockado's
## comparisons stay the ones recorded against the mogadore. The older comparisons
## stay the ones recorded on the mohair.
##
## A moleskin is floor. It starts dark. The early step onto it succeeds, and the
## moleskin stays dark. The leaving step succeeds. A dark moleskin lights as the
## player leaves, and a lit moleskin goes dark as the player leaves. A moire
## matches the leave and the lit cloth, and misses the step and the dark cloth:
## the step lights the moire, and a dark moire stays dark. Mohair's
## comparisons stay the ones recorded against the moire. Mogadore's
## comparisons stay the ones recorded against the mohair. The older comparisons
## stay the ones recorded on the moire.
##
## Plates
## The turn the player steps onto a plate calls the nearest guard, by the same rule as a
## snuff: Manhattan distance to that plate, and the lowest guard index wins a tie. The
## call does not change the step taken on that turn. The guard takes the arrow step on
## the next turn, then walks toward the plate and holds there. Waiting while already on
## the plate does not call again. Leaving and stepping back on does. Lighting a lamp
## still calls nobody. Snuffing a lamp still does.
##
## Bells
## The turn the player steps onto a bell calls every guard who has a floor path to that
## bell. Each called guard takes the arrow step on the next turn, then walks to the bell
## and holds there. The call does not change the step taken on that turn. Waiting while
## already on the bell does not call again. Leaving and stepping back on does. A snuff
## still calls only the nearest guard. A plate still calls only the nearest guard.
## Lighting a lamp still calls nobody. A bell pulls a guard off an existing hold. A guard
## with no floor path to the bell is not called and keeps the rail. A grate is not a
## floor path. A sill is not a floor path. A pane is not a floor path. A curtain is a
## floor path. A shade is not a floor path. A screen is not a floor path. A glaze is
## not a floor path. A mica is not a floor path. A baize is not a floor path.
## A scrim is not a floor path. A gauze is not a floor path. A voile is not a floor path. A lawn is not a floor path. A muslin is a floor path. A cambric is a floor path. A holland is a floor path. A buckram is a floor path. A ticking is a floor path. A denim is a floor path. A canvas is a floor path. A drill is a floor path. A twill is a floor path. A duck is a floor path. A nankeen is a floor path. A jean is a floor path. A linsey is a floor path. A huck is a floor path. A dimity is a floor path. An osnaburg is a floor path. A nainsook is a floor path. A longcloth is a floor path. An organdy is a floor path. A tarlatan is a floor path. A percale is a floor path. A batiste is a floor path. A broadcloth is a floor path. A chambray is a floor path. A seersucker is a floor path. A gingham is a floor path. A shirting is a floor path. A zephyr is a floor path. A poplin is a floor path. A sateen is a floor path. A faille is a floor path. A grosgrain is a floor path. A taffeta is a floor path. An organza is a floor path. A chiffon is a floor path. A georgette is a floor path. A ninon is a floor path. A charmeuse is a floor path. A tulle is a floor path. A crepon is a floor path. A habotai is a floor path. A surah is a floor path. A foulard is a floor path. A pongee is a floor path. A shantung is a floor path. A dupioni is a floor path. A bombazine is a floor path. A tussah is a floor path. A radzimir is a floor path. A peau is a floor path. A marocain is a floor path. A delaine is a floor path. An alpaca is a floor path. A cashmere is a floor path. A serge is a floor path. A kersey is a floor path. A melton is a floor path. A merino is a floor path. A mockado is a floor path. A mogadore is a floor path. A mohair is a floor path.
##
## Grates
## A grate is floor you may enter. It is never lit, even when a lamp's diamond covers
## its tile. Light does not stop at it: tiles past the grate still light. Because the
## grate itself stays dark, standing on it is not a loss, and it blocks vision the same
## way any dark floor does. A guard cannot enter a grate. Pathing treats it as closed,
## the same as a wall, so a called guard walks around it. A grate does not call a guard.
## A plate still calls only the nearest guard. A bell still calls every guard who can
## reach it, and a grate is not a path. A lit floor tile beside a grate is still refused.
##
## Sills
## A sill is floor you may enter while it is dark. A lamp lights it. Standing on a lit
## sill is a loss, the same as any lit floor: a lit sill no guard is watching is refused,
## and stepping onto a lit sill a guard is watching loses. Light stops at the sill. The
## sill itself is lit, and tiles past it stay dark even when the lamp's diamond would
## have reached them. That is the difference from a grate, which stays dark and lets
## light through. A guard cannot see through a sill. A lit sill can still be watched.
## A guard cannot enter a sill. Pathing treats it as closed, the same as a wall, so a
## called guard walks around it. A sill calls nobody. It is never a hold. A plate still
## calls only the nearest guard. A bell still calls every guard who can reach it, and a
## sill is not a path.
##
## Panes
## A pane is not floor. You cannot enter it. A guard cannot enter it. Pathing treats it
## as closed, the same as a wall. Light does not stop at a pane. A lamp's diamond
## continues through it, and tiles past it light. The pane itself is never lit and is
## never dark floor, because nobody can stand on it. Vision does not stop at a pane. A
## guard sees lit tiles beyond it. A pane calls nobody. It is never a hold. A plate
## still calls only the nearest guard. A bell still calls every guard who can reach it,
## and a pane is not a path. A pane is not a wall, a sill, a grate, a plate, or a bell.
## A wall blocks the light and the sight. A sill is floor, is lit, and stops both the
## light and the sight. A grate is floor you may enter, stays dark, lets the light
## through, and blocks sight because it is dark. A pane lets both the light and the
## sight through, and neither you nor a guard can step on it.
##
## Curtains
## A curtain is floor you may enter. A lamp lights it. An unwatched lit curtain is
## refused, the same as unwatched lit floor. Stepping onto a curtain a guard is watching
## is a loss. Light does not stop at a curtain: tiles past it still light. Vision does
## stop at a curtain, even when the curtain is lit and the tile past it is lit. A guard
## does not see through it. The lit curtain tile itself can still be watched. A guard
## can enter a curtain. Pathing treats it as open floor, so a plate path and a bell path
## can go through it, and a called guard can walk through it. A curtain calls nobody.
## It is never a hold. A plate still calls only the nearest guard. A bell still calls
## every guard who has a floor path, and a curtain counts as that path. A curtain is not
## a wall, a sill, a grate, a pane, a plate, or a bell. A wall blocks the light and the
## sight, and nobody can enter it. A sill is floor, is lit, stops the light, stops the
## sight, and a guard cannot enter it. A grate stays dark, lets the light through,
## blocks sight because it is dark, and a guard cannot enter it. A pane lets the light
## and the sight through, and neither you nor a guard can step on it. A curtain is lit,
## lets the light through, stops the sight, and a guard can step on it.
##
## Shades
## A shade is floor you may enter. It is never lit, even when a lamp's diamond covers
## its tile. Standing on it is not a loss, because it stays dark. Light stops at a
## shade: tiles past it stay dark even when the lamp's diamond would have reached them.
## Vision stops there the same way any dark floor stops vision. A guard cannot enter a
## shade. Pathing treats it as closed, the same as a wall, so a called guard walks
## around it. A shade calls nobody. It is never a hold. A plate still calls only the
## nearest guard. A bell still calls every guard who has a floor path, and a shade is
## not that path. A shade is not a wall, a sill, a grate, a pane, a plate, a bell, or
## a curtain. A curtain is lit, lets the light through, stops the sight, and a guard
## can step on it. A grate stays dark, lets the light through, and a guard cannot enter
## it. A sill is lit, stops the light, stops the sight, and a guard cannot enter it. A
## pane lets the light and the sight through, and nobody can step on it. A wall blocks
## the light and the sight, and nobody can step on it. A shade stays dark, stops the
## light, stops the sight, and you can step on it. A guard cannot.
##
## Screens
## A screen is floor you may enter. A lamp lights it. An unwatched lit screen is
## refused, the same as unwatched lit floor. Stepping onto a screen a guard is watching
## is a loss. Light does not stop at a screen: tiles past it still light. Vision does
## stop at a screen, even when the screen is lit and the tile past it is lit. A guard
## does not see through it. The lit screen tile itself can still be watched. A guard
## cannot enter a screen. Pathing treats it as closed, the same as a wall, so a
## called guard walks around it. A screen calls nobody. It is never a hold. A plate
## still calls only the nearest guard. A bell still calls every guard who has a floor
## path, and a screen is not that path. A screen is not a wall, a sill, a grate, a
## pane, a plate, a bell, a curtain, or a shade. A curtain is lit, lets the light
## through, stops the sight, and a guard can step on it. A shade stays dark, stops the
## light, stops the sight, and you can step on it. A guard cannot. A grate stays dark,
## lets the light through, and a guard cannot enter it. A sill is lit, stops the light,
## stops the sight, and a guard cannot enter it. A pane lets the light and the sight
## through, and nobody can step on it. A screen is lit, lets the light through, stops
## the sight, and a guard cannot step on it.
##
## Glazes
## A glaze is floor you may enter. A lamp lights it. An unwatched lit glaze is
## refused, the same as unwatched lit floor. Stepping onto a glaze a guard is watching
## is a loss. Light does not stop at a glaze: tiles past it still light. Sight does
## not stop while the glaze is lit: a guard sees through a lit glaze to the lit tiles
## past it. When the glaze is dark, it is ordinary dark floor for vision, so sight
## stops there because the cell is dark. A guard cannot enter a glaze. Pathing treats
## it as closed, the same as a wall, so a called guard walks around it. A glaze calls
## nobody. It is never a hold. A plate still calls only the nearest guard. A bell
## still calls every guard who has a floor path, and a glaze is not that path. A glaze
## is not a wall, a sill, a grate, a pane, a plate, a bell, a curtain, a shade, or a
## screen. A screen is lit, lets the light through, stops the sight, and a guard cannot
## step on it. A curtain is lit, lets the light through, stops the sight, and a guard
## can step on it. A shade stays dark, stops the light, stops the sight, and you can
## step on it. A guard cannot. A grate stays dark, lets the light through, and a guard
## cannot enter it. A sill is lit, stops the light, stops the sight, and a guard cannot
## enter it. A pane lets the light and the sight through, and nobody can step on it.
## A glaze is lit, lets the light through, lets the sight through while it is lit, and
## a guard cannot step on it.
##
## Micas
## A mica is floor you may enter. It stays dark even when a lamp's diamond covers
## its tile, so you may step onto it while a lamp is lit. Standing on it is not a
## loss, because it stays dark. Light does not stop at a mica: tiles past it still
## light. Sight does not stop at a mica: a guard sees lit tiles beyond it, even
## though the mica cell itself is dark. A guard cannot enter a mica. Pathing treats
## it as closed, the same as a wall, so a called guard walks around it. A mica
## calls nobody. It is never a hold. A plate still calls only the nearest guard.
## A bell still calls every guard who has a floor path, and a mica is not that
## path. A mica is not a wall, a sill, a grate, a pane, a plate, a bell, a curtain,
## a shade, a screen, or a glaze. A glaze is lit, so the step onto it before the
## snuff fails. A shade stays dark and stops the light. A grate stays dark and lets
## the light through, but a guard does not see through a grate. A screen is lit,
## lets the light through, and stops the sight. A pane lets the light and the sight
## through, and nobody can step on it. A curtain lets the light through, stops the
## sight, and a guard can enter it. A sill is lit and stops both the light and the
## sight. A mica stays dark, lets the light through, lets the sight through, and
## a guard cannot step on it.
##
## Baizes
## A baize is floor you may enter. It stays dark even when a lamp's diamond
## covers its tile, so you may step onto it while a lamp is lit. Standing on
## it is not a loss, because it stays dark. Light stops at a baize: tiles past
## it stay dark even when the lamp's diamond would have reached them. Sight
## does not stop at a baize: a guard sees lit tiles beyond the dark baize, even
## though the baize cell itself is dark and is not watched. A guard cannot
## enter a baize. Pathing treats it as closed, the same as a wall, so a called
## guard walks around it. A baize calls nobody. It is never a hold. A plate
## still calls only the nearest guard. A bell still calls every guard who has
## a floor path, and a baize is not that path. A baize is not a wall, a sill,
## a grate, a pane, a plate, a bell, a curtain, a shade, a screen, a glaze, or
## a mica. A mica stays dark and lets the light through. A grate stays dark,
## lets the light through, and stops the sight. A shade stays dark, stops the
## light, and stops the sight. A glaze is lit, lets the light through, and lets
## the sight through while it is lit. A screen is lit, lets the light through,
## and stops the sight. A pane lets the light and the sight through, and nobody
## can step on it. A curtain lets the light through, stops the sight, and a
## guard can enter it. A sill is lit and stops both the light and the sight.
## A baize stays dark, stops the light, lets the sight through, and a guard
## cannot step on it.
##
## Scrims
## A scrim is floor you may enter only while it is dark. A lamp lights it, the
## same way a sill, a screen, and a glaze light. An unwatched lit scrim is
## refused. Stepping onto a lit scrim a guard is watching is a loss. Standing
## on it after the lamp is snuffed is not a loss, because it is dark. Light
## stops at a scrim: the scrim itself is lit, and tiles past it stay dark even
## when the lamp's diamond would have reached them. Sight does not stop while
## the scrim is lit: a guard sees lit tiles beyond the lit scrim, and the lit
## scrim itself can be watched. When the scrim is dark, sight stops the same
## way any dark floor does. A guard cannot enter a scrim. Pathing treats it as
## closed, the same as a wall, so a called guard walks around it. A scrim calls
## nobody. It is never a hold. A plate still calls only the nearest guard. A
## bell still calls every guard who has a floor path, and a scrim is not that
## path. A scrim is not a wall, a sill, a grate, a pane, a plate, a bell, a
## curtain, a shade, a screen, a glaze, a mica, or a baize. A baize stays dark,
## stops the light, and lets the sight through. A mica stays dark, lets the
## light through, and lets the sight through. A glaze is lit, lets the light
## through, and lets the sight through while it is lit. A sill is lit, stops
## the light, and stops the sight. A screen is lit, lets the light through, and
## stops the sight. A shade stays dark, stops the light, and stops the sight.
## A grate stays dark, lets the light through, and stops the sight. A scrim is
## lit, stops the light, lets the sight through while it is lit, and a guard
## cannot step on it.
##
## Gauzes
## A gauze is the scrim with one flip: light that reaches it from another lamp
## passes through. A scrim stops that light. A gauze is floor you may enter only
## while it is dark. A lamp lights it, the same way a sill, a screen, a glaze,
## and a scrim light. An unwatched lit gauze is refused. Stepping onto a lit
## gauze a guard is watching is a loss. Standing on it after the lamp is snuffed
## is not a loss, because it is dark. A lamp standing on the gauze does not shine
## past it, the same as a lamp standing on a scrim. A second lamp's light passes
## the gauze: the gauze itself is lit, and tiles past it light even when a scrim
## would have left them dark. Sight does not stop while the gauze is lit: a guard
## sees lit tiles beyond the lit gauze, and the lit gauze itself can be watched.
## When the gauze is dark, sight stops the same way any dark floor does. A guard
## cannot enter a gauze. Pathing treats it as closed, the same as a wall, so a
## called guard walks around it. A gauze calls nobody. It is never a hold. A
## plate still calls only the nearest guard. A bell still calls every guard who
## has a floor path, and a gauze is not that path. A gauze is not a wall, a sill,
## a grate, a pane, a plate, a bell, a curtain, a shade, a screen, a glaze, a
## mica, a baize, or a scrim. A scrim is lit and stops the light. A screen is lit,
## lets the light through, and stops the sight. A shade stays dark, stops the
## light, and stops the sight. A baize stays dark, stops the light, and lets the
## sight through. A glaze is lit, lets the light through, and lets the sight
## through while it is lit. A gauze is lit, a second lamp's light passes it, the
## sight passes while it is lit, and a guard cannot step on it.
##
## Voiles
## A shade stays dark under a lamp. A mica stays dark. A baize stays dark. A grate
## stays dark. A voile does not copy that. It is the gauze with one flip: the
## early step onto the lit voile succeeds. A gauze refuses that step. A voile is
## floor a lamp lights, the same way a gauze lights. An unwatched lit voile may
## be entered. Stepping onto a lit voile a guard is watching is a loss. Standing
## on it after the lamp is snuffed is not a loss, because it is dark. A lamp
## standing on the voile does not shine past it. A second lamp's light passes
## the voile: the voile itself is lit, and tiles past it light even when a scrim
## would have left them dark. Sight does not stop while the voile is lit: a
## guard sees lit tiles beyond the lit voile, and the lit voile itself can be
## watched. When the voile is dark, sight stops the same way any dark floor
## does. A guard cannot enter a voile. Pathing treats it as closed, the same as
## a wall, so a called guard walks around it. A voile calls nobody. It is never
## a hold. A plate still calls only the nearest guard. A bell still calls every
## guard who has a floor path, and a voile is not that path. A voile is not a
## wall, a sill, a grate, a pane, a plate, a bell, a curtain, a shade, a screen,
## a glaze, a mica, a baize, a scrim, or a gauze. A gauze is lit and the early
## step onto it fails. A voile is lit, a second lamp's light passes it, the
## sight passes while it is lit, the early step onto it succeeds, and a guard
## cannot step on it.
##
## Lawns
## A lawn is the voile with one flip: a second lamp's light stops at the lawn.
## A voile lets that light pass. A scrim also stops the light, but the early step
## onto a lit scrim fails. A gauze lets the light pass and refuses the early
## step. No lit cloth already stops a second lamp and also allows the early
## step, so you still leave by stepping on the dark lawn. A lawn is floor a
## lamp lights. An unwatched lit lawn may be entered. Stepping onto a lit lawn
## a guard is watching is a loss. Standing on it after the lamp is snuffed is
## not a loss, because it is dark. Light stops at a lawn: the lawn itself is
## lit, and tiles past it stay dark even when the lamp's diamond would have
## reached them. Sight does not stop while the lawn is lit: a guard sees lit
## tiles beyond the lit lawn, and the lit lawn itself can be watched. When the
## lawn is dark, sight stops the same way any dark floor does. A guard cannot
## enter a lawn. Pathing treats it as closed, the same as a wall, so a called
## guard walks around it. A lawn calls nobody. It is never a hold. A plate
## still calls only the nearest guard. A bell still calls every guard who has a
## floor path, and a lawn is not that path. A lawn is not a wall, a sill, a
## grate, a pane, a plate, a bell, a curtain, a shade, a screen, a glaze, a
## mica, a baize, a scrim, a gauze, or a voile. A voile is lit and a second
## lamp's light passes it. A scrim is lit, stops the light, and the early step
## onto it fails. A lawn is lit, a second lamp's light stops at it, the early
## step onto it succeeds, and a guard cannot step on it.
##
## Muslins
## A scrim already stops a second lamp and refuses the early step onto the lit
## cloth. A muslin does not copy that pair. A guard can enter a muslin. A muslin
## is floor a lamp lights. An unwatched lit muslin is refused. Stepping onto a
## lit muslin a guard is watching is a loss. Standing on it after the lamp is
## snuffed is not a loss, because it is dark, and that dark step is how you
## leave. Light stops at a muslin: the muslin itself is lit, and tiles past it
## stay dark even when the lamp's diamond would have reached them. Sight does
## not stop while the muslin is lit: a guard sees lit tiles beyond the lit
## muslin, and the lit muslin itself can be watched. When the muslin is dark,
## sight stops the same way any dark floor does. A guard can enter a muslin.
## Pathing treats it as open, the same as a curtain, so a called guard can walk
## through it. A lawn is closed to guards, so the same call walks around the
## lawn. A muslin calls nobody. It is never a hold. A plate still calls only
## the nearest guard. A bell still calls every guard who has a floor path, and
## a muslin is that path. A muslin is not a wall, a sill, a grate, a pane, a
## plate, a bell, a curtain, a shade, a screen, a glaze, a mica, a baize, a
## scrim, a gauze, a voile, or a lawn. A scrim is lit, stops the light, refuses
## the early step, and a guard cannot enter it. A lawn is lit, stops the light,
## and the early step onto it succeeds. A muslin is lit, a second lamp's light
## stops at it, the early step onto it fails, and a guard can enter it.
##
## Cambrics
## A cambric is the muslin with one flip: the early step onto the lit cambric
## succeeds. A muslin refuses that step. A lawn also allows the early step, but
## a guard cannot enter a lawn. No cloth already stops a second lamp, allows
## the early step, and can be entered by a guard. A cambric is floor a lamp
## lights. An unwatched lit cambric may be entered. Stepping onto a lit cambric
## a guard is watching is a loss. Standing on it after the lamp is snuffed is
## not a loss, because it is dark, and that dark step is how you leave. Light
## stops at a cambric: the cambric itself is lit, and tiles past it stay dark
## even when the lamp's diamond would have reached them. Sight does not stop
## while the cambric is lit: a guard sees lit tiles beyond the lit cambric, and
## the lit cambric itself can be watched. When the cambric is dark, sight stops
## the same way any dark floor does. A guard can enter a cambric. Pathing
## treats it as open, the same as a muslin, so a called guard can walk through
## it. A lawn is closed to guards, so the same call walks around the lawn. A
## cambric calls nobody. It is never a hold. A plate still calls only the
## nearest guard. A bell still calls every guard who has a floor path, and a
## cambric is that path. A cambric is not a wall, a sill, a grate, a pane, a
## plate, a bell, a curtain, a shade, a screen, a glaze, a mica, a baize, a
## scrim, a gauze, a voile, a lawn, or a muslin. A muslin is lit, stops the
## light, refuses the early step, and a guard can enter it. A lawn is lit,
## stops the light, allows the early step, and a guard cannot enter it. A
## cambric is lit, a second lamp's light stops at it, the early step onto it
## succeeds, and a guard can enter it.
##
## Hollands
## A holland is the voile with one flip: a guard can enter it. A voile already
## lets a second lamp pass and allows the early step, but a guard cannot enter
## a voile. A cambric allows the early step and a guard can enter it, but a
## second lamp's light stops at a cambric. No cloth already lets a second lamp
## pass, allows the early step, and can be entered by a guard. A holland is
## floor a lamp lights. An unwatched lit holland may be entered. Stepping onto
## a lit holland a guard is watching is a loss. Standing on it after the lamp
## is snuffed is not a loss, because it is dark, and that dark step is how you
## leave. Light passes a holland: the holland itself is lit, and tiles past it
## light. A lamp standing on a holland does not shine past that tile. Sight
## does not stop while the holland is lit: a guard sees lit tiles beyond the
## lit holland, and the lit holland itself can be watched. When the holland is
## dark, sight stops the same way any dark floor does. A guard can enter a
## holland. Pathing treats it as open, the same as a cambric, so a called
## guard can walk through it. A voile is closed to guards, so the same call
## walks around the voile. A holland calls nobody. It is never a hold. A plate
## still calls only the nearest guard. A bell still calls every guard who has
## a floor path, and a holland is that path. A holland is not a wall, a sill,
## a grate, a pane, a plate, a bell, a curtain, a shade, a screen, a glaze, a
## mica, a baize, a scrim, a gauze, a voile, a lawn, a muslin, or a cambric. A
## voile is lit, a second lamp's light passes, the early step succeeds, and a
## guard cannot enter it. A cambric is lit, a second lamp's light stops, the
## early step succeeds, and a guard can enter it. A holland is lit, a second
## lamp's light passes through it, the early step onto it succeeds, and a
## guard can enter it.
##
## Buckrams
## A buckram is the holland with one flip: the early step fails. A holland
## already lets a second lamp pass and a guard can enter it, but the early
## step onto a lit holland succeeds. A muslin refuses the early step and a
## guard can enter it, but a second lamp's light stops at a muslin. A gauze
## refuses the early step and lets a second lamp pass, but a guard cannot
## enter a gauze. No cloth already lets a second lamp pass, refuses the early
## step, and can be entered by a guard. A buckram is floor a lamp lights. An
## unwatched lit buckram is refused, the same as other lit floor. Stepping
## onto a lit buckram a guard is watching is a loss. Standing on it after the
## lamp is snuffed is not a loss, because it is dark, and that dark step is
## how you leave. Light passes a buckram: the buckram itself is lit, and tiles
## past it light. A lamp standing on a buckram does not shine past that tile.
## Sight does not stop while the buckram is lit: a guard sees lit tiles beyond
## the lit buckram, and the lit buckram itself can be watched. When the
## buckram is dark, sight stops the same way any dark floor does. A guard can
## enter a buckram. Pathing treats it as open, the same as a holland, so a
## called guard can walk through it. A voile is closed to guards, so the same
## call walks around the voile. A buckram calls nobody. It is never a hold. A
## plate still calls only the nearest guard. A bell still calls every guard
## who has a floor path, and a buckram is that path. A buckram is not a wall,
## a sill, a grate, a pane, a plate, a bell, a curtain, a shade, a screen, a
## glaze, a mica, a baize, a scrim, a gauze, a voile, a lawn, a muslin, a
## cambric, or a holland. A holland is lit, a second lamp's light passes, the
## early step succeeds, and a guard can enter it. A buckram is lit, a second
## lamp's light passes through it, the early step onto it fails, and a guard
## can enter it.
##
## Tickings
## A ticking is the buckram with the early step restored and sight stopped.
## A voile already lets a second lamp pass and allows the early step, but a
## guard cannot enter a voile, and sight does not stop. No cloth was free to
## take that guard-entry flip, so sight is the flip. A ticking is floor a lamp
## lights. An unwatched lit ticking may be entered. Stepping onto a lit
## ticking a guard is watching is a loss. Standing on it after the lamp is
## snuffed is not a loss, because it is dark, and that dark step is how you
## leave. Light passes a ticking: the ticking itself is lit, and tiles past it
## light. A lamp standing on a ticking does not shine past that tile. Sight
## stops at a lit ticking: the lit ticking itself can be watched, and a guard
## does not see a lit tile through it. When the ticking is dark, sight stops
## the same way any dark floor does. A guard can enter a ticking. Pathing
## treats it as open, the same as a buckram. A voile is closed to guards, so
## the same call walks around the voile. A ticking calls nobody. It is never a
## hold. A plate still calls only the nearest guard. A bell still calls every
## guard who has a floor path, and a ticking is that path. A ticking is lit, a
## second lamp's light passes through it, the early step onto it succeeds, a
## guard does not see through it, and a guard can enter it.
##
## Denims
## A denim is the ticking with sight restored and the leaving step flipped.
## A cambric already stops a second lamp, allows the early step, and can be
## entered by a guard, and sight does not stop at a cambric. No cloth was free
## to take that light flip, so the leaving step is the flip. A denim is floor
## a lamp lights. An unwatched lit denim may be entered. A dark denim is
## refused, so you do not leave by stepping on it. You leave only by stepping
## on the lit denim. Stepping onto a lit denim a guard is watching is a loss.
## Light passes a denim: the denim itself is lit, and tiles past it light. A
## lamp standing on a denim does not shine past that tile. Sight does not stop
## while the denim is lit: a guard sees lit tiles beyond the lit denim, and the
## lit denim itself can be watched. When the denim is dark, sight stops the
## same way any dark floor does, and the step onto it is refused. A guard can
## enter a denim. Pathing treats it as open, the same as a ticking. A voile is
## closed to guards, so the same call walks around the voile. A denim calls
## nobody. It is never a hold. A plate still calls only the nearest guard. A
## bell still calls every guard who has a floor path, and a denim is that path.
## A denim is lit, a second lamp's light passes through it, the early step onto
## it succeeds, sight passes, a guard can enter it, and you leave only on the
## lit denim.
##
## Canvases
## A canvas is the denim with the leaving step flipped again: the step puts the
## cloth out. No cloth already goes dark because you stepped on it. A canvas is
## floor a lamp lights. Before the step, a second lamp's light passes, sight
## passes, and a guard can enter. An unwatched lit canvas may be entered, and
## that step puts it out, so the canvas itself is dark afterward while tiles
## past it stay lit. You leave by stepping on the canvas, and that step is what
## makes it dark. A denim stays lit under the same step, so you do not leave
## while the canvas stays lit. A buckram refuses the early step. Stepping onto
## a lit canvas a guard is watching is a loss, and that loss does not put it
## out. A dark canvas may still be entered, and it is already dark. A lamp
## standing on a canvas does not shine past that tile. A canvas calls nobody.
## It is never a hold. A guard can enter it. A bell still calls every guard who
## has a floor path, and a canvas is that path.
##
## Drills
## A drill is the canvas with sight flipped. A cambric already stops a second
## lamp, and a voile already refuses a guard, so those flips were taken. A
## ticking already stops sight, but a ticking stays lit when you step on it.
## A drill is floor a lamp lights. A second lamp's light passes. A guard can
## enter it. An unwatched lit drill may be entered, and that step puts it out.
## Sight does not pass through the lit drill: the lit drill itself can be
## watched, and a guard does not see a lit tile through it. A canvas lets that
## guard see through. You leave by stepping on the drill, and that step is
## what makes it dark. A denim stays lit under the same step. A buckram
## refuses the early step. A drill calls nobody. It is never a hold. A bell
## still calls every guard who has a floor path, and a drill is that path.
##
## Twills
## A twill is the drill with the lamp flipped. No cloth already starts dark
## and then lights because you stepped on it. A buckram refuses the early step
## and stays lit, so that is not this rule. A twill starts dark even where a
## lamp reaches it. The flood still passes, so tiles past the dark twill light.
## A guard can enter the dark twill. Sight does not pass through it: while it
## is dark it is ordinary dark floor, and after the step lights it a guard
## still does not see a lit tile through it. The early step onto the dark
## twill succeeds, and that step lights it. You leave by stepping on the dark
## twill, and that step is what lights it. A drill starts lit, and the same
## step puts the drill out. A denim starts lit and stays lit. A cambric still
## stops a second lamp. A voile still keeps a guard out. A twill calls nobody.
## It is never a hold.
##
## Ducks
## A duck is the twill with the leaving step flipped. The twill starts dark
## and the step that leaves lights it. No cloth already refuses that step and
## stays dark. A buckram refuses the early step and stays lit. A denim refuses
## a dark step, but a lamp lights the denim, and you leave on the lit denim.
## A duck stays dark even where a lamp reaches it. The flood still passes.
## A guard can enter the dark duck. You cannot. The early step fails, and the
## leaving step fails, and the duck stays dark. A twill lets that step
## succeed and lights the twill. Sight does not pass through the dark duck.
## A cambric still stops a second lamp. A voile still keeps a guard out. A
## duck calls nobody. It is never a hold.
##
## Nankeens
## A nankeen is the duck with the step flipped the other way. A duck refuses
## the early step and the leaving step, and it stays dark. A twill lets the
## leaving step succeed and that step lights the twill. No cloth already lets
## both steps succeed and stays dark. A nankeen stays dark even where a lamp
## reaches it. The flood still passes. A guard can enter it. You can enter it
## too. The early step succeeds, and the nankeen stays dark. The leaving step
## succeeds, and the nankeen stays dark. A duck refuses those steps. A twill
## lights on the leaving step. Sight does not pass through the dark nankeen.
## A cambric still stops a second lamp. A voile still keeps a guard out. A
## nankeen calls nobody. It is never a hold.
##
## Jeans
## A jean is the nankeen with the step flipped again. A nankeen lets the early
## step and the leaving step succeed, and it stays dark. A duck refuses both
## steps and stays dark. A twill lets the leaving step succeed, that step
## lights the twill, and the player leaves. No cloth already lights when you
## step on it and then keeps you on the lit cloth. A jean starts dark. The
## flood still passes. A guard can enter the dark jean. Stepping onto it
## lights it. The next step fails, and the player stays on the lit jean. A
## nankeen lets that next step succeed and stays dark. A twill lets the player
## leave. Sight does not pass through the dark jean. A cambric still stops a
## second lamp. A voile still keeps a guard out. A jean calls nobody. It is
## never a hold.
##
## Linseys
## A linsey is the nankeen with the leaving step flipped. A nankeen lets the
## early step and the leaving step succeed, and it stays dark. A jean lights
## when you step on it, and the leaving step fails so the player stays on the
## lit jean. A twill lights on the leaving step, and the player leaves. No
## cloth already lets the step succeed, stays dark, and then keeps the player
## on that dark cloth. A linsey stays dark even where a lamp reaches it. The
## flood still passes. A guard can enter the dark linsey. You can enter it
## too. The early step succeeds, and the linsey stays dark. The leaving step
## fails, and the player stays on the dark linsey. A nankeen lets that step
## succeed. A jean keeps you on a lit cloth. Sight does not pass through the
## dark linsey. A cambric still stops a second lamp. A voile still keeps a
## guard out. A linsey calls nobody. It is never a hold.
##
## Hucks
## A huck is the linsey with the early step flipped, and the duck with the
## leaving step flipped the other way. A linsey lets the early step succeed
## and then keeps the player on the dark cloth. A duck refuses the early step.
## Standing on that dark duck, a step onto an open tile succeeds and the duck
## stays dark, so the early-fail and leave-succeed pair is already the duck.
## A nankeen lets both steps succeed and stays dark. A jean lights on the step
## and keeps the player on the lit cloth. A twill lights on the step and the
## player leaves. No cloth already refuses the early step and also keeps the
## player on the dark cloth. A huck stays dark even where a lamp reaches it.
## The flood still passes. A guard can enter the dark huck. You cannot. The
## early step fails, and the huck stays dark. The leaving step fails, and the
## player stays on the dark huck. A duck lets that leaving step succeed. A
## linsey lets the early step succeed. Sight does not pass through the dark
## huck. A cambric still stops a second lamp. A voile still keeps a guard out.
## A huck calls nobody. It is never a hold.
##
## Dimities
## A dimity is the twill with the leave flipped again. A twill lights when you
## step on it, the leaving step succeeds, and the cloth stays lit. A jean
## lights when you step on it, and the leaving step fails, so the cloth stays
## lit. A canvas goes dark when you step on it, and it starts lit. No cloth
## already lights on the step, lets the player leave, and goes dark on that
## leave. A dimity starts dark even where a lamp reaches it. The flood still
## passes. A guard can enter the dark dimity. The early step succeeds, and
## that step lights it. The leaving step succeeds, and the dimity goes dark.
## A twill stays lit after the same leave. A jean keeps the player on the lit
## cloth. A huck refuses the early step and keeps the player on the dark
## cloth. Sight does not pass through the dark dimity, and the step that
## lights it does not open the sight. A cambric still stops a second lamp. A
## voile still keeps a guard out. A dimity calls nobody. It is never a hold.
##
## Osnaburgs
## An osnaburg is the dimity with the step left dark. A dimity lights when you
## step on it, the leaving step succeeds, and the cloth goes dark. A nankeen
## lets both steps succeed and stays dark. A linsey lets the step succeed,
## stays dark, and the leaving step fails. A huck refuses the early step and
## keeps the player on the dark cloth. A jean lights on the step and the
## leaving step fails, so the cloth stays lit. A twill lights on the step,
## the leaving step succeeds, and the cloth stays lit. No cloth already lets
## the step succeed, stays dark, lets the player leave, and goes dark on that
## leave. An osnaburg starts dark even where a lamp reaches it. The flood
## still passes. A guard can enter the dark osnaburg. The early step
## succeeds, and the osnaburg stays dark. The leaving step succeeds, and the
## osnaburg goes dark. A dimity would have lit on that step. A linsey keeps
## the player on the dark cloth. A huck misses the step. A jean keeps the
## player on the lit cloth. A twill stays lit after the same leave. Sight
## does not pass through the dark osnaburg. A cambric still stops a second
## lamp. A voile still keeps a guard out. An osnaburg calls nobody. It is
## never a hold.
##
## Nainsooks
## A nainsook is the osnaburg with the early step refused. An osnaburg lets
## the step succeed and stays dark. A dimity lights when you step on it, the
## leaving step succeeds, and the cloth goes dark. A huck refuses the early
## step and keeps the player on the dark cloth. A linsey lets the step
## succeed, stays dark, and the leaving step fails. A jean lights on the
## step and the leaving step fails, so the cloth stays lit. A twill lights
## on the step, the leaving step succeeds, and the cloth stays lit. A duck
## refuses the early step, and a step off that dark duck succeeds while the
## duck stays dark. No cloth already lets the step fail, stays dark, lets
## the player leave, and goes dark on that leave. A nainsook starts dark
## even where a lamp reaches it. The flood still passes. A guard can enter
## the dark nainsook. The early step fails, and the nainsook stays dark. The
## leaving step succeeds, and the nainsook goes dark. An osnaburg step
## succeeds and stays dark. A dimity would have lit on that step. A huck
## misses the step. A linsey keeps the player on the dark cloth. A jean
## keeps the player on the lit cloth. A twill stays lit after the same
## leave. A duck's leave succeeds and the duck stays dark. Leaving a lit
## nainsook puts it dark, and the same leave leaves a lit duck lit. Sight
## does not pass through the dark nainsook. A cambric still stops a second
## lamp. A voile still keeps a guard out. A nainsook calls nobody. It is
## never a hold.
##
## Longcloths
## A longcloth is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark longcloth. The early step onto it fails, and the longcloth stays
## dark. The leaving step fails, and the cloth lights under the player who
## stays. A twill already lights on the step and stays lit after a successful
## leave. An osnaburg step succeeds and stays dark, and the leave puts it dark.
## A nainsook leave succeeds and puts the cloth dark. A dimity lights on the
## step and goes dark on the leave. A huck refuses the early step and the
## leave, and stays dark. A linsey's leave fails on the dark cloth. A jean
## lights and the leave fails, so the player stays on the lit cloth. Sight
## does not pass through the longcloth. A cambric still stops a second lamp.
## A voile still keeps a guard out. A longcloth calls nobody. It is never a hold.
##
## Organdies
## An organdy is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark organdy. The early step onto it succeeds, and the organdy stays
## dark. The leaving step fails, and the cloth lights under the player who
## stays. A longcloth misses that step and stays dark. A twill lights on the
## step and stays lit after a successful leave. An osnaburg step succeeds and
## stays dark, and the leave puts it dark. A nainsook step fails, and its leave
## puts the cloth dark. A dimity lights on the step and goes dark on the leave.
## A huck refuses the early step and the leave, and stays dark. A linsey's leave
## fails on the dark cloth. A jean lights and the leave fails, so the player
## stays on the lit cloth. Sight does not pass through the organdy. A cambric
## still stops a second lamp. A voile still keeps a guard out. An organdy calls
## nobody. It is never a hold.
##
## Tarlatans
## A tarlatan is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark tarlatan. The early step onto it succeeds, and the tarlatan lights.
## The leaving step fails, and the cloth goes dark under the player who stays.
## An organdy misses that step and stays dark. Its failed leave lights the cloth.
## A longcloth misses the step and stays dark. Its failed leave lights the cloth.
## A twill lights on the step and stays lit after a successful leave. A jean
## lights and the leave fails, so the player stays on the lit cloth. Sight does
## not pass through the tarlatan. A cambric still stops a second lamp. A voile
## still keeps a guard out. A tarlatan calls nobody. It is never a hold.
##
## Percales
## A percale is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark percale. The early step onto it fails, and the percale stays dark.
## The leaving step succeeds, and the cloth lights as the player leaves. An
## organdy misses that step and stays dark. Its failed leave lights the cloth.
## A longcloth misses the leave and lights the cloth under the player who stays.
## A twill lights on the step and stays lit after a successful leave. Sight does
## not pass through the percale. A cambric still stops a second lamp. A voile
## still keeps a guard out. A percale calls nobody. It is never a hold.
##
## Batistes
## A batiste is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark batiste. The early step onto it fails, and the batiste lights. The
## leaving step fails, and the cloth goes dark under the player who stays. An
## organdy misses that step and stays dark. Its failed leave lights the cloth.
## A longcloth misses the step and stays dark. Its failed leave lights the cloth.
## A twill lights on the step and stays lit after a successful leave. A tarlatan
## lights on a successful step, and the failed leave puts it dark. Sight does
## not pass through the batiste. A cambric still stops a second lamp. A voile
## still keeps a guard out. A batiste calls nobody. It is never a hold.
##
## Broadcloths
## A broadcloth is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark broadcloth. The early step onto it fails, and the broadcloth lights.
## The leaving step fails, and the cloth lights under the player who stays. An
## organdy misses that step and stays dark. A longcloth misses the step and stays
## dark. A twill lights on the step and stays lit after a successful leave. A
## tarlatan lights on a successful step, and the failed leave puts it dark. A
## percale step stays dark, and the leaving step succeeds and lights the cloth.
## A batiste failed leave puts the cloth dark. Sight does not pass through the
## broadcloth. A cambric still stops a second lamp. A voile still keeps a guard
## out. A broadcloth calls nobody. It is never a hold.
##
## Chambrays
## A chambray is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark chambray. The early step onto it fails, and the chambray lights. The
## leaving step succeeds, and the cloth goes dark. An organdy misses that step
## and stays dark. A longcloth misses the step and stays dark. A twill lights on
## the step and stays lit after a successful leave. A tarlatan lights on a
## successful step, and the failed leave puts it dark. A percale step stays dark,
## and the leaving step succeeds and lights the cloth. A batiste failed leave
## puts the cloth dark under the player who stays. A broadcloth failed leave
## lights the cloth under the player who stays. Sight does not pass through the
## chambray. A cambric still stops a second lamp. A voile still keeps a guard
## out. A chambray calls nobody. It is never a hold.
##
## Seersuckers
## A seersucker is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark seersucker. The early step onto it fails, and the seersucker lights.
## The leaving step succeeds, and the cloth lights. An organdy misses that step
## and stays dark. A longcloth misses the step and stays dark. A twill lights on
## the step and the player moves. A tarlatan lights on a successful step, and the
## failed leave puts it dark. A percale step stays dark, and the leaving step
## succeeds and lights the cloth. A batiste failed leave puts the cloth dark
## under the player who stays. A broadcloth failed leave lights the cloth under
## the player who stays. A chambray leaving step succeeds and puts the cloth
## dark. Sight does not pass through the seersucker. A cambric still stops a
## second lamp. A voile still keeps a guard out. A seersucker calls nobody. It
## is never a hold.
##
## Ginghams
## A gingham is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark gingham. The early step onto it succeeds, and the gingham stays dark.
## The leaving step succeeds, and the cloth lights. An organdy matches that step
## and misses the leave. A longcloth misses both. A twill lights on the step, and
## a dark twill stays dark when the leave succeeds. A tarlatan lights on a
## successful step, and the failed leave puts it dark. A percale stays dark on the
## failed step and lights on a successful leave. A batiste leave fails and puts
## the cloth dark. A broadcloth leave fails and the cloth stays lit. A chambray
## leave succeeds and puts the cloth dark. A seersucker step fails and lights the
## cloth. Sight does not pass through the gingham. A cambric still stops a second
## lamp. A voile still keeps a guard out. A gingham calls nobody. It is never a
## hold.
##
## Shirtings
## A shirting is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark shirting. The early step onto it succeeds, and the shirting lights.
## The leaving step succeeds, and the cloth lights. An organdy misses both. A
## longcloth misses both. A twill lights on the step, and a dark twill stays dark
## when the leave succeeds. A tarlatan lights on a successful step, and the failed
## leave puts it dark. A percale stays dark on the failed step and lights on a
## successful leave. A batiste leave fails and puts the cloth dark. A broadcloth
## leave fails and the cloth stays lit. A chambray leave succeeds and puts the
## cloth dark. A seersucker step fails and lights the cloth. A gingham step
## succeeds and the cloth stays dark. Sight does not pass through the shirting.
## A cambric still stops a second lamp. A voile still keeps a guard out. A
## shirting calls nobody. It is never a hold.
##
## Zephyrs
## A zephyr is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark zephyr. The early step onto it succeeds, and the zephyr lights. The
## leaving step fails, and the cloth lights under the player who stays. An organdy
## misses the step. A longcloth misses the step. A twill lights on the step, and a
## dark twill stays dark when the leave succeeds. A tarlatan lights on a successful
## step, and the failed leave puts it dark. A percale stays dark on the failed step
## and lights on a successful leave. A batiste leave fails and puts the cloth dark.
## A broadcloth step fails and lights the cloth. A chambray leave succeeds and puts
## the cloth dark. A seersucker step fails and the leave succeeds. A gingham step
## succeeds and the cloth stays dark. A shirting leave succeeds and the cloth
## lights. Sight does not pass through the zephyr. A cambric still stops a second
## lamp. A voile still keeps a guard out. A zephyr calls nobody. It is never a hold.
##
## Poplins
## A poplin is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark poplin. The early step onto it succeeds, and the poplin lights. The
## leaving step fails. A dark poplin lights, and a lit poplin goes dark. An
## organdy misses the step. A longcloth misses the step. A twill lights on the
## step, and a dark twill stays dark when the leave succeeds. A tarlatan lights
## on a successful step, and the failed leave puts a dark cloth dark. A percale
## stays dark on the failed step and lights on a successful leave. A batiste
## leave fails and puts a dark cloth dark. A broadcloth step fails and a lit
## broadcloth stays lit. A chambray leave succeeds and puts the cloth dark. A
## seersucker step fails and the leave succeeds. A gingham step succeeds and the
## cloth stays dark. A shirting leave succeeds and the cloth lights. A lit zephyr
## stays lit when the leave fails. Sight does not pass through the poplin. A
## cambric still stops a second lamp. A voile still keeps a guard out. A poplin
## calls nobody. It is never a hold.
##
## Sateens
## A sateen is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark sateen. The early step onto it succeeds, and the sateen lights. The
## leaving step fails. A dark sateen stays dark, and a lit sateen stays lit. An
## organdy misses the step and the dark leave. A longcloth misses the step and
## the dark leave. A twill lights on the step, and the leave succeeds while the
## cloth stays as it is. A tarlatan matches the dark leave, and a lit tarlatan
## goes dark. A percale stays dark on the failed step and lights on a successful
## leave. A batiste step fails and a lit batiste goes dark. A broadcloth step
## fails and the failed leave lights a dark cloth. A chambray leave succeeds and
## puts the cloth dark. A seersucker step fails and the leave succeeds. A
## gingham step succeeds and the cloth stays dark. A shirting leave succeeds and
## the cloth lights. A dark zephyr lights when the leave fails. A dark poplin
## lights and a lit poplin goes dark. Sight does not pass through the sateen. A
## cambric still stops a second lamp. A voile still keeps a guard out. A sateen
## calls nobody. It is never a hold.
##
## Failles
## A faille is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark faille. The early step onto it succeeds, and the faille lights. The
## leaving step fails. A dark faille stays dark, and a lit faille goes dark. An
## organdy misses the step and the leave. A longcloth misses the step and the
## leave. A twill lights on the step, and the leave succeeds while a lit twill
## stays lit. A tarlatan matches the leave and puts the cloth dark. A percale
## stays dark on the failed step and lights on a successful leave. A batiste
## step fails and the failed leave puts the cloth dark. A broadcloth step fails
## and a lit broadcloth stays lit. A chambray leave succeeds and puts the cloth
## dark. A seersucker step fails and the leave succeeds. A gingham step succeeds
## and the cloth stays dark. A shirting leave succeeds and the cloth lights. A
## dark zephyr lights and a lit zephyr stays lit. A dark poplin lights and a lit
## poplin goes dark. A lit sateen stays lit when the leave fails. Sight does not
## pass through the faille. A cambric still stops a second lamp. A voile still
## keeps a guard out. A faille calls nobody. It is never a hold.
##
## Grosgrains
## A grosgrain is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark grosgrain. The early step onto it succeeds, and the grosgrain lights.
## The leaving step fails. A dark grosgrain lights, and a lit grosgrain stays lit.
## An organdy misses the step. A longcloth misses the step. A twill lights on the
## step, and the leave succeeds while a lit twill stays lit. A tarlatan matches
## the step and the failed leave puts the cloth dark. A percale stays dark on the
## failed step and lights on a successful leave. A batiste step fails and the
## failed leave puts the cloth dark. A broadcloth step fails and the failed leave
## lights a dark cloth. A chambray leave succeeds and puts the cloth dark. A
## seersucker step fails and the leave succeeds. A gingham step succeeds and the
## cloth stays dark. A shirting leave succeeds and the cloth lights. A zephyr
## matches the leave: a dark zephyr lights and a lit zephyr stays lit. A lit
## poplin goes dark when the leave fails. A dark sateen stays dark when the leave
## fails. A dark faille stays dark and a lit faille goes dark. Sight does not
## pass through the grosgrain. A cambric still stops a second lamp. A voile still
## keeps a guard out. A grosgrain calls nobody. It is never a hold.
##
## Taffetas
## A taffeta is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark taffeta. The early step onto it succeeds, and the taffeta lights.
## The leaving step succeeds. A dark taffeta lights, and a lit taffeta goes dark.
## An organdy misses the step and the leave. A longcloth misses the step and the
## leave. A twill leave succeeds while a dark twill stays dark and a lit twill
## stays lit. A tarlatan leave fails and a dark tarlatan stays dark. A percale
## stays dark on the failed step and lights on a successful leave. A batiste
## step fails and the failed leave puts the cloth dark. A broadcloth step fails
## and the failed leave lights a dark cloth. A chambray step fails and a dark
## chambray stays dark when the leave succeeds. A seersucker step fails and a
## lit seersucker stays lit when the leave succeeds. A gingham step succeeds and
## the cloth stays dark. A lit shirting stays lit when the leave succeeds. A lit
## zephyr stays lit when the leave fails. A dark poplin lights and a lit poplin
## goes dark when the leave fails. A dark sateen stays dark and a lit sateen
## stays lit when the leave fails. A dark faille stays dark when the leave fails.
## A lit grosgrain stays lit when the leave fails. Sight does not pass through
## the taffeta. A cambric still stops a second lamp. A voile still keeps a guard
## out. A taffeta calls nobody. It is never a hold.
##
## Organzas
## An organza is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark organza. The early step onto it succeeds, and the organza lights.
## The leaving step succeeds. A dark organza stays dark, and a lit organza goes
## dark. A taffeta matches the step, the leave, and the lit cloth. A dark taffeta
## lights, so the taffeta misses the dark cloth. An organdy misses the step and
## the leave. A longcloth misses the step and the leave. A lit twill stays lit
## when the leave succeeds. A tarlatan leave fails and both cloths end dark. A
## percale stays dark on the failed step and lights on a successful leave. A
## batiste step fails and the failed leave puts the cloth dark. A broadcloth
## step fails and the failed leave lights a dark cloth. A chambray step fails,
## and a dark chambray stays dark when the leave succeeds. A seersucker step
## fails and a lit seersucker stays lit when the leave succeeds. A gingham step
## succeeds and the cloth stays dark. A shirting leave succeeds and both cloths
## end lit. A zephyr leave fails and a lit zephyr stays lit. A poplin leave fails,
## a dark poplin lights, and a lit poplin goes dark. A sateen leave fails, a dark
## sateen stays dark, and a lit sateen stays lit. A faille leave fails and a dark
## faille stays dark. A grosgrain leave fails and a lit grosgrain stays lit.
## Sight does not pass through the organza. A cambric still stops a second lamp.
## A voile still keeps a guard out. An organza calls nobody. It is never a hold.
##
## Chiffons
## A chiffon is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark chiffon. The early step onto it succeeds, and the chiffon stays dark.
## The leaving step succeeds. A dark chiffon lights, and a lit chiffon goes dark.
## An organza matches the leave and the lit cloth. The organza step lights the
## cloth, and a dark organza stays dark. A taffeta step lights the cloth. A
## gingham step stays dark, and a lit gingham stays lit when the leave succeeds.
## An organdy step stays dark and the leave fails. A longcloth misses the step
## and the leave. A twill step lights the cloth. A tarlatan step lights the cloth
## and the leave fails. A percale step fails and stays dark. A batiste step fails
## and the failed leave puts the cloth dark. A broadcloth step fails and the
## failed leave lights a dark cloth. A chambray step fails and a dark chambray
## stays dark when the leave succeeds. A seersucker step fails and a lit
## seersucker stays lit. A shirting step lights the cloth and a lit shirting
## stays lit. A zephyr leave fails. A poplin leave fails. A sateen leave fails.
## A faille leave fails. A grosgrain leave fails. Sight does not pass through the
## chiffon. A cambric still stops a second lamp. A voile still keeps a guard out.
## A chiffon calls nobody. It is never a hold.
##
## Georgettes
## A georgette is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark georgette. The early step onto it succeeds, and the georgette lights.
## The leaving step succeeds. A dark georgette stays dark, and a lit georgette
## goes dark. A chiffon matches the leave and the lit cloth. The chiffon step
## leaves the cloth dark, and a dark chiffon lights. Organza's comparisons stay
## the ones recorded against the chiffon: the organza step lights the cloth, a
## dark organza stays dark, and a lit organza goes dark. A taffeta step lights
## the cloth, and a dark taffeta lights. A gingham step stays dark. An organdy
## step stays dark and the leave fails. A longcloth misses the step and the
## leave. A twill step lights the cloth. A tarlatan step lights the cloth and the
## leave fails. A percale step fails and stays dark. A batiste step fails and the
## failed leave puts the cloth dark. A broadcloth step fails and the failed leave
## lights a dark cloth. A chambray step fails and a dark chambray stays dark when
## the leave succeeds. A seersucker step fails and a lit seersucker stays lit. A
## shirting step lights the cloth and a lit shirting stays lit. A zephyr leave
## fails. A poplin leave fails. A sateen leave fails. A faille leave fails. A
## grosgrain leave fails. Sight does not pass through the georgette. A cambric
## still stops a second lamp. A voile still keeps a guard out. A georgette calls
## nobody. It is never a hold.
##
## Ninons
## A ninon is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark ninon. The early step onto it succeeds, and the ninon stays dark.
## The leaving step succeeds. A dark ninon lights, and a lit ninon goes dark.
## A georgette matches the leave and the lit cloth. The georgette step lights
## the cloth, and a dark georgette stays dark. Chiffon's comparisons stay the
## ones recorded against the georgette: the chiffon step leaves the cloth dark,
## a dark chiffon lights, and a lit chiffon goes dark. Organza's comparisons
## stay the ones recorded against the chiffon. A taffeta step lights the cloth,
## and a dark taffeta lights. A gingham step stays dark. An organdy step stays
## dark and the leave fails. A longcloth misses the step and the leave. A twill
## step lights the cloth. A tarlatan step lights the cloth and the leave fails.
## A percale step fails and stays dark. A batiste step fails and the failed
## leave puts the cloth dark. A broadcloth step fails and the failed leave
## lights a dark cloth. A chambray step fails and a dark chambray stays dark
## when the leave succeeds. A seersucker step fails and a lit seersucker stays
## lit. A shirting step lights the cloth and a lit shirting stays lit. A zephyr
## leave fails. A poplin leave fails. A sateen leave fails. A faille leave
## fails. A grosgrain leave fails. Sight does not pass through the ninon. A
## cambric still stops a second lamp. A voile still keeps a guard out. A ninon
## calls nobody. It is never a hold.
##
## Charmeuses
## A charmeuse is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark charmeuse. The early step onto it succeeds, and the charmeuse lights.
## The leaving step succeeds. A dark charmeuse stays dark, and a lit charmeuse
## goes dark. A ninon matches the leave and the lit cloth. The ninon step leaves
## the cloth dark, and a dark ninon lights. Georgette's comparisons stay the ones
## recorded against the ninon: the georgette step lights the cloth, a dark
## georgette stays dark, and a lit georgette goes dark. Chiffon's comparisons stay
## the ones recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon. A taffeta step lights the cloth, and a dark
## taffeta lights. A gingham step stays dark. An organdy step stays dark and the
## leave fails. A longcloth misses the step and the leave. A twill step lights
## the cloth. A tarlatan step lights the cloth and the leave fails. A percale
## step fails and stays dark. A batiste step fails and the failed leave puts the
## cloth dark. A broadcloth step fails and the failed leave lights a dark cloth.
## A chambray step fails and a dark chambray stays dark when the leave succeeds.
## A seersucker step fails and a lit seersucker stays lit. A shirting step lights
## the cloth and a lit shirting stays lit. A zephyr leave fails. A poplin leave
## fails. A sateen leave fails. A faille leave fails. A grosgrain leave fails.
## Sight does not pass through the charmeuse. A cambric still stops a second
## lamp. A voile still keeps a guard out. A charmeuse calls nobody. It is never
## a hold.
##
## Tulles
## A tulle is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark tulle. The early step onto it succeeds, and the tulle stays dark.
## The leaving step succeeds. A dark tulle lights, and a lit tulle goes dark.
## A charmeuse matches the leave and the lit cloth. The charmeuse step lights
## the cloth, and a dark charmeuse stays dark. Ninon's comparisons stay the
## ones recorded against the charmeuse: the ninon step leaves the cloth dark,
## a dark ninon lights, and a lit ninon goes dark. Georgette's comparisons stay
## the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon. A taffeta step lights the cloth, and a dark
## taffeta
## lights. A gingham step stays dark. An organdy step stays dark and the leave
## fails. A longcloth misses the step and the leave. A twill step lights the
## cloth. A tarlatan step lights the cloth and the leave fails. A percale step
## fails and stays dark. A batiste step fails and the failed leave puts the
## cloth dark. A broadcloth step fails and the failed leave lights a dark cloth.
## A chambray step fails and a dark chambray stays dark when the leave succeeds.
## A seersucker step fails and a lit seersucker stays lit. A shirting step lights
## the cloth and a lit shirting stays lit. A zephyr leave fails. A poplin leave
## fails. A sateen leave fails. A faille leave fails. A grosgrain leave fails.
## Sight does not pass through the tulle. A cambric still stops a second lamp.
## A voile still keeps a guard out. A tulle calls nobody. It is never a hold.
##
## Crepons
## A crepon is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark crepon. The early step onto it succeeds, and the crepon lights.
## The leaving step succeeds. A dark crepon stays dark, and a lit crepon goes
## dark. A tulle matches the leave and the lit cloth. The tulle step leaves the
## cloth dark, and a dark tulle lights. Charmeuse's comparisons stay the ones
## recorded against the tulle: the charmeuse step lights the cloth, a dark
## charmeuse stays dark, and a lit charmeuse goes dark. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay
## the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon. A taffeta step lights the cloth, and a dark
## taffeta lights. A gingham step stays dark. An organdy step stays dark and the
## leave fails. A longcloth misses the step and the leave. A twill step lights
## the cloth. A tarlatan step lights the cloth and the leave fails. A percale
## step fails and stays dark. A batiste step fails and the failed leave puts the
## cloth dark. A broadcloth step fails and the failed leave lights a dark cloth.
## A chambray step fails and a dark chambray stays dark when the leave succeeds.
## A seersucker step fails and a lit seersucker stays lit. A shirting step lights
## the cloth and a lit shirting stays lit. A zephyr leave fails. A poplin leave
## fails. A sateen leave fails. A faille leave fails. A grosgrain leave fails.
## Sight does not pass through the crepon. A cambric still stops a second lamp.
## A voile still keeps a guard out. A crepon calls nobody. It is never a hold.
##
## Habotais
## A habotai is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark habotai. The early step onto it succeeds, and the habotai stays dark.
## The leaving step succeeds. A dark habotai lights, and a lit habotai goes dark.
## A crepon matches the leave and the lit cloth. The crepon step lights the cloth,
## and a dark crepon stays dark. Tulle's comparisons stay the ones recorded against
## the crepon: the tulle step leaves the cloth dark, a dark tulle lights, and a lit
## tulle goes dark. Charmeuse's comparisons stay the ones recorded against the tulle.
## Ninon's comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay
## the ones recorded against the georgette. Organza's comparisons stay the ones
## recorded against the chiffon. A taffeta step lights the cloth, and a dark taffeta
## lights. A gingham step stays dark. An organdy step stays dark and the leave fails.
## A longcloth misses the step and the leave. A twill step lights the cloth. A
## tarlatan step lights the cloth and the leave fails. A percale step fails and stays
## dark. A batiste step fails and the failed leave puts the cloth dark. A broadcloth
## step fails and the failed leave lights a dark cloth. A chambray step fails and a
## dark chambray stays dark when the leave succeeds. A seersucker step fails and a lit
## seersucker stays lit. A shirting step lights the cloth and a lit shirting stays lit.
## A zephyr leave fails. A poplin leave fails. A sateen leave fails. A faille leave
## fails. A grosgrain leave fails. Sight does not pass through the habotai. A cambric
## still stops a second lamp. A voile still keeps a guard out. A habotai calls nobody.
## It is never a hold.
##
## Surahs
## A surah is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark surah. The early step onto it succeeds, and the surah lights.
## The leaving step succeeds. A dark surah stays dark, and a lit surah goes dark.
## A habotai matches the leave and the lit cloth. The habotai step leaves the cloth
## dark, and a dark habotai lights. Crepon's comparisons stay the ones recorded
## against the habotai: the crepon step lights the cloth, and a dark crepon stays
## dark. Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's
## comparisons stay the ones recorded against the tulle. Ninon's comparisons stay
## the ones recorded against the charmeuse. Georgette's comparisons stay the ones
## recorded against the ninon. Chiffon's comparisons stay the ones recorded against
## the georgette. Organza's comparisons stay the ones recorded against the chiffon.
## A taffeta step lights the cloth, and a dark taffeta lights. A gingham step stays
## dark. An organdy step stays dark and the leave fails. A longcloth misses the step
## and the leave. A twill step lights the cloth. A tarlatan step lights the cloth and
## the leave fails. A percale step fails and stays dark. A batiste step fails and the
## failed leave puts the cloth dark. A broadcloth step fails and the failed leave
## lights a dark cloth. A chambray step fails and a dark chambray stays dark when the
## leave succeeds. A seersucker step fails and a lit seersucker stays lit. A shirting
## step lights the cloth and a lit shirting stays lit. A zephyr leave fails. A poplin
## leave fails. A sateen leave fails. A faille leave fails. A grosgrain leave fails.
## Sight does not pass through the surah. A cambric still stops a second lamp. A voile
## still keeps a guard out. A surah calls nobody. It is never a hold.
##
## Foulards
## A foulard is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark foulard. The early step onto it succeeds, and the foulard stays dark.
## The leaving step succeeds. A dark foulard lights, and a lit foulard goes dark.
## A surah matches the leave and the lit cloth. The surah step lights the cloth,
## and a dark surah stays dark. Habotai's comparisons stay the ones recorded against
## the surah: the habotai step leaves the cloth dark, a dark habotai lights, and a
## lit habotai goes dark. Crepon's comparisons stay the ones recorded against the
## habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's
## comparisons stay the ones recorded against the charmeuse. Georgette's comparisons
## stay the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon. A taffeta step lights the cloth, and a dark taffeta lights.
## A gingham step stays dark. An organdy step stays dark and the leave fails. A
## longcloth misses the step and the leave. A twill step lights the cloth. A
## tarlatan step lights the cloth and the leave fails. A percale step fails and stays
## dark. A batiste step fails and the failed leave puts the cloth dark. A broadcloth
## step fails and the failed leave lights a dark cloth. A chambray step fails and a
## dark chambray stays dark when the leave succeeds. A seersucker step fails and a lit
## seersucker stays lit. A shirting step lights the cloth and a lit shirting stays lit.
## A zephyr leave fails. A poplin leave fails. A sateen leave fails. A faille leave
## fails. A grosgrain leave fails. Sight does not pass through the foulard. A cambric
## still stops a second lamp. A voile still keeps a guard out. A foulard calls nobody.
## It is never a hold.
##
## Pongees
## A pongee is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark pongee. The early step onto it succeeds, and the pongee lights.
## The leaving step succeeds. A dark pongee stays dark, and a lit pongee goes
## dark. A foulard matches the leave and the lit cloth. The foulard step leaves the
## cloth dark, and a dark foulard lights. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the
## surah. Crepon's comparisons stay the ones recorded against the habotai. Tulle's
## comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones
## recorded against the charmeuse. Georgette's comparisons stay the ones recorded
## against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the pongee. A cambric still stops a second lamp.
## A voile still keeps a guard out. A pongee calls nobody. It is never a hold.
##
## Shantungs
## A shantung is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark shantung. The early step onto it succeeds, and the shantung stays dark.
## The leaving step succeeds. A dark shantung lights, and a lit shantung goes dark.
## A pongee matches the leave and the lit cloth. The pongee step lights the cloth,
## and a dark pongee stays dark. Foulard's comparisons stay the ones recorded against
## the pongee. Surah's comparisons stay the ones recorded against the foulard.
## Habotai's comparisons stay the ones recorded against the surah. Crepon's
## comparisons stay the ones recorded against the habotai. Tulle's comparisons stay
## the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the
## charmeuse. Georgette's comparisons stay the ones recorded against the ninon.
## Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the shantung. A cambric still stops a second lamp.
## A voile still keeps a guard out. A shantung calls nobody. It is never a hold.
##
## Dupioni
## A dupioni is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark dupioni. The early step onto it succeeds, and the dupioni lights.
## The leaving step succeeds. A dark dupioni stays dark, and a lit dupioni goes dark.
## A shantung matches the leave and the lit cloth. The shantung step leaves the cloth
## dark, and a dark shantung lights. Pongee's comparisons stay the ones recorded against
## the shantung. Foulard's comparisons stay the ones recorded against the pongee.
## Surah's comparisons stay the ones recorded against the foulard. Habotai's comparisons
## stay the ones recorded against the surah. Crepon's comparisons stay the ones recorded
## against the habotai. Tulle's comparisons stay the ones recorded against the crepon.
## Charmeuse's comparisons stay the ones recorded against the tulle. Ninon's comparisons
## stay the ones recorded against the charmeuse. Georgette's comparisons stay the ones
## recorded against the ninon. Chiffon's comparisons stay the ones recorded against the
## georgette. Organza's comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the dupioni. A cambric still stops a second lamp.
## A voile still keeps a guard out. A dupioni calls nobody. It is never a hold.
##
## Bombazine
## A bombazine is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark bombazine. The early step onto it succeeds, and the bombazine stays dark.
## The leaving step succeeds. A dark bombazine lights, and a lit bombazine goes dark.
## A dupioni matches the leave and the lit cloth. The dupioni step lights the cloth,
## and a dark dupioni stays dark. Shantung's comparisons stay the ones recorded against
## the dupioni. Pongee's comparisons stay the ones recorded against the shantung.
## Foulard's comparisons stay the ones recorded against the pongee. Surah's comparisons
## stay the ones recorded against the foulard. Habotai's comparisons stay the ones
## recorded against the surah. Crepon's comparisons stay the ones recorded against the
## habotai. Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's
## comparisons stay the ones recorded against the tulle. Ninon's comparisons stay the ones
## recorded against the charmeuse. Georgette's comparisons stay the ones recorded against
## the ninon. Chiffon's comparisons stay the ones recorded against the georgette.
## Organza's comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the bombazine. A cambric still stops a second lamp.
## A voile still keeps a guard out. A bombazine calls nobody. It is never a hold.
##
## Tussah
## A tussah is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark tussah. The early step onto it succeeds, and the tussah lights.
## The leaving step succeeds. A dark tussah stays dark, and a lit tussah goes dark.
## A bombazine matches the leave and the lit cloth. The bombazine step leaves the cloth
## dark, and a dark bombazine lights. Dupioni's comparisons stay the ones recorded against
## the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the
## charmeuse. Georgette's comparisons stay the ones recorded against the ninon. Chiffon's
## comparisons stay the ones recorded against the georgette. Organza's comparisons stay
## the ones recorded against the chiffon.
## Sight does not pass through the tussah. A cambric still stops a second lamp.
## A voile still keeps a guard out. A tussah calls nobody. It is never a hold.
##
## Radzimir
## A radzimir is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark radzimir. The early step onto it succeeds, and the radzimir stays dark.
## The leaving step succeeds. A dark radzimir lights, and a lit radzimir goes dark.
## A tussah matches the leave and the lit cloth. The tussah step lights the cloth,
## and a dark tussah stays dark. Bombazine's comparisons stay the ones recorded against
## the tussah. Dupioni's comparisons stay the ones recorded against the bombazine.
## Shantung's comparisons stay the ones recorded against the dupioni. Pongee's
## comparisons stay the ones recorded against the shantung. Foulard's comparisons stay
## the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons
## stay the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the
## charmeuse. Georgette's comparisons stay the ones recorded against the ninon.
## Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the radzimir. A cambric still stops a second lamp.
## A voile still keeps a guard out. A radzimir calls nobody. It is never a hold.
##
## Peau
## A peau is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark peau. The early step onto it succeeds, and the peau lights.
## The leaving step succeeds. A dark peau stays dark, and a lit peau goes dark.
## A radzimir matches the leave and the lit cloth. The radzimir step leaves the cloth
## dark, and a dark radzimir lights. Tussah's comparisons stay the ones recorded against
## the radzimir. Bombazine's comparisons stay the ones recorded against the tussah.
## Dupioni's comparisons stay the ones recorded against the bombazine. Shantung's
## comparisons stay the ones recorded against the dupioni. Pongee's comparisons stay
## the ones recorded against the shantung. Foulard's comparisons stay the ones recorded
## against the pongee. Surah's comparisons stay the ones recorded against the foulard.
## Habotai's comparisons stay the ones recorded against the surah. Crepon's comparisons
## stay the ones recorded against the habotai. Tulle's comparisons stay the ones recorded
## against the crepon. Charmeuse's comparisons stay the ones recorded against the tulle.
## Ninon's comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay the
## ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the peau. A cambric still stops a second lamp.
## A voile still keeps a guard out. A peau calls nobody. It is never a hold.
##
## Marocain
## A marocain is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark marocain. The early step onto it succeeds, and the marocain stays dark.
## The leaving step succeeds. A dark marocain lights, and a lit marocain goes dark.
## A peau matches the leave and the lit cloth. The peau step lights the cloth,
## and a dark peau stays dark. Radzimir's comparisons stay the ones recorded against
## the peau. Tussah's comparisons stay the ones recorded against the radzimir.
## Bombazine's comparisons stay the ones recorded against the tussah. Dupioni's
## comparisons stay the ones recorded against the bombazine. Shantung's comparisons
## stay the ones recorded against the dupioni. Pongee's comparisons stay the ones
## recorded against the shantung. Foulard's comparisons stay the ones recorded against
## the pongee. Surah's comparisons stay the ones recorded against the foulard.
## Habotai's comparisons stay the ones recorded against the surah. Crepon's comparisons
## stay the ones recorded against the habotai. Tulle's comparisons stay the ones recorded
## against the crepon. Charmeuse's comparisons stay the ones recorded against the tulle.
## Ninon's comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay the
## ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the marocain. A cambric still stops a second lamp.
## A voile still keeps a guard out. A marocain calls nobody. It is never a hold.
##
## Delaine
## A delaine is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark delaine. The early step onto it succeeds, and the delaine lights.
## The leaving step succeeds. A dark delaine stays dark, and a lit delaine goes dark.
## A marocain matches the leave and the lit cloth. The marocain step leaves the cloth
## dark, and a dark marocain lights. Peau's comparisons stay the ones recorded against
## the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's
## comparisons stay the ones recorded against the tussah. Dupioni's comparisons stay
## the ones recorded against the bombazine. Shantung's comparisons stay the ones recorded
## against the dupioni. Pongee's comparisons stay the ones recorded against the shantung.
## Foulard's comparisons stay the ones recorded against the pongee. Surah's comparisons
## stay the ones recorded against the foulard. Habotai's comparisons stay the ones recorded
## against the surah. Crepon's comparisons stay the ones recorded against the habotai.
## Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's comparisons
## stay the ones recorded against the tulle. Ninon's comparisons stay the ones recorded
## against the charmeuse. Georgette's comparisons stay the ones recorded against the ninon.
## Chiffon's comparisons stay the ones recorded against the georgette. Organza's comparisons
## stay the ones recorded against the chiffon.
## Sight does not pass through the delaine. A cambric still stops a second lamp.
## A voile still keeps a guard out. A delaine calls nobody. It is never a hold.
##
## Alpaca
## An alpaca is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark alpaca. The early step onto it succeeds, and the alpaca stays dark.
## The leaving step succeeds. A dark alpaca lights, and a lit alpaca goes dark.
## A delaine matches the leave and the lit cloth. The delaine step lights the cloth,
## and a dark delaine stays dark. Marocain's comparisons stay the ones recorded against
## the delaine. Peau's comparisons stay the ones recorded against the marocain.
## Radzimir's comparisons stay the ones recorded against the peau. Tussah's comparisons
## stay the ones recorded against the radzimir. Bombazine's comparisons stay the ones
## recorded against the tussah. Dupioni's comparisons stay the ones recorded against the
## bombazine. Shantung's comparisons stay the ones recorded against the dupioni. Pongee's
## comparisons stay the ones recorded against the shantung. Foulard's comparisons stay the
## ones recorded against the pongee. Surah's comparisons stay the ones recorded against the
## foulard. Habotai's comparisons stay the ones recorded against the surah. Crepon's
## comparisons stay the ones recorded against the habotai. Tulle's comparisons stay the ones
## recorded against the crepon. Charmeuse's comparisons stay the ones recorded against the
## tulle. Ninon's comparisons stay the ones recorded against the charmeuse. Georgette's
## comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay the ones
## recorded against the georgette. Organza's comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the alpaca. A cambric still stops a second lamp.
## A voile still keeps a guard out. An alpaca calls nobody. It is never a hold.
##
## Cashmere
## A cashmere is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark cashmere. The early step onto it succeeds, and the cashmere lights.
## The leaving step succeeds. A dark cashmere stays dark, and a lit cashmere goes dark.
## An alpaca matches the leave and the lit cloth. The alpaca step leaves the cloth
## dark, and a dark alpaca lights. Delaine's comparisons stay the ones recorded against
## the alpaca. Marocain's comparisons stay the ones recorded against the delaine.
## Peau's comparisons stay the ones recorded against the marocain. Radzimir's comparisons
## stay the ones recorded against the peau. Tussah's comparisons stay the ones recorded
## against the radzimir. Bombazine's comparisons stay the ones recorded against the tussah.
## Dupioni's comparisons stay the ones recorded against the bombazine. Shantung's comparisons
## stay the ones recorded against the dupioni. Pongee's comparisons stay the ones recorded
## against the shantung. Foulard's comparisons stay the ones recorded against the pongee.
## Surah's comparisons stay the ones recorded against the foulard. Habotai's comparisons stay
## the ones recorded against the surah. Crepon's comparisons stay the ones recorded against
## the habotai. Tulle's comparisons stay the ones recorded against the crepon. Charmeuse's
## comparisons stay the ones recorded against the tulle. Ninon's comparisons stay the ones
## recorded against the charmeuse. Georgette's comparisons stay the ones recorded against the
## ninon. Chiffon's comparisons stay the ones recorded against the georgette. Organza's
## comparisons stay the ones recorded against the chiffon.
## Sight does not pass through the cashmere. A cambric still stops a second lamp.
## A voile still keeps a guard out. A cashmere calls nobody. It is never a hold.
##
## Serge
## A serge is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark serge. The early step onto it succeeds, and the serge stays dark.
## The leaving step succeeds. A dark serge lights, and a lit serge goes dark.
## A cashmere matches the leave and the lit cloth. The cashmere step lights the cloth,
## and a dark cashmere stays dark. Alpaca's comparisons stay the ones recorded against
## the cashmere. Delaine's comparisons stay the ones recorded against the alpaca.
## Marocain's comparisons stay the ones recorded against the delaine. Peau's comparisons
## stay the ones recorded against the marocain. Radzimir's comparisons stay the ones recorded
## against the peau. Tussah's comparisons stay the ones recorded against the radzimir.
## Bombazine's comparisons stay the ones recorded against the tussah. Dupioni's comparisons
## stay the ones recorded against the bombazine. Shantung's comparisons stay the ones recorded
## against the dupioni. Pongee's comparisons stay the ones recorded against the shantung.
## Foulard's comparisons stay the ones recorded against the pongee. Surah's comparisons stay
## the ones recorded against the foulard. Habotai's comparisons stay the ones recorded against
## the surah. Crepon's comparisons stay the ones recorded against the habotai. Tulle's
## comparisons stay the ones recorded against the crepon. Charmeuse's comparisons stay the ones
## recorded against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's comparisons stay
## the ones recorded against the georgette. Organza's comparisons stay the ones recorded against
## the chiffon.
## Sight does not pass through the serge. A cambric still stops a second lamp.
## A voile still keeps a guard out. A serge calls nobody. It is never a hold.
##
## Kersey
## A kersey is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark kersey. The early step onto it succeeds, and the kersey lights.
## The leaving step succeeds. A dark kersey stays dark, and a lit kersey goes dark.
## A serge matches the leave and the lit cloth. The serge step leaves the cloth
## dark, and a dark serge lights. Cashmere's comparisons stay the ones recorded against
## the serge. Alpaca's comparisons stay the ones recorded against the cashmere.
## Delaine's comparisons stay the ones recorded against the alpaca. Marocain's comparisons
## stay the ones recorded against the delaine. Peau's comparisons stay the ones recorded
## against the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones recorded
## against the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons stay
## the ones recorded against the crepon. Charmeuse's comparisons stay the ones recorded
## against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the kersey. A cambric still stops a second lamp.
## A voile still keeps a guard out. A kersey calls nobody. It is never a hold.
##
## Melton
## A melton is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark melton. The early step onto it succeeds, and the melton stays dark.
## The leaving step succeeds. A dark melton lights, and a lit melton goes dark.
## A kersey matches the leave and the lit cloth. The kersey step lights the cloth,
## and a dark kersey stays dark. Serge's comparisons stay the ones recorded against
## the kersey. Cashmere's comparisons stay the ones recorded against the serge.
## Alpaca's comparisons stay the ones recorded against the cashmere.
## Delaine's comparisons stay the ones recorded against the alpaca. Marocain's comparisons
## stay the ones recorded against the delaine. Peau's comparisons stay the ones recorded
## against the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones recorded
## against the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons stay
## the ones recorded against the crepon. Charmeuse's comparisons stay the ones recorded
## against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the melton. A cambric still stops a second lamp.
## A voile still keeps a guard out. A melton calls nobody. It is never a hold.
##
## Merino
## A merino is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark merino. The early step onto it succeeds, and the merino lights.
## The leaving step succeeds. A dark merino stays dark, and a lit merino goes dark.
## A melton matches the leave and the lit cloth. The melton step leaves the cloth
## dark, and a dark melton lights. Kersey's comparisons stay the ones recorded against
## the melton. Serge's comparisons stay the ones recorded against the kersey.
## Cashmere's comparisons stay the ones recorded against the serge.
## Alpaca's comparisons stay the ones recorded against the cashmere.
## Delaine's comparisons stay the ones recorded against the alpaca. Marocain's comparisons
## stay the ones recorded against the delaine. Peau's comparisons stay the ones recorded
## against the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones recorded
## against the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons stay
## the ones recorded against the crepon. Charmeuse's comparisons stay the ones recorded
## against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the merino. A cambric still stops a second lamp.
## A voile still keeps a guard out. A merino calls nobody. It is never a hold.
##
## Mockado
## A mockado is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark mockado. The early step onto it succeeds, and the mockado stays dark.
## The leaving step succeeds. A dark mockado lights, and a lit mockado goes dark.
## A merino matches the leave and the lit cloth. The merino step lights the cloth,
## and a dark merino stays dark. Melton's comparisons stay the ones recorded against
## the merino. Kersey's comparisons stay the ones recorded against the melton.
## Serge's comparisons stay the ones recorded against the kersey.
## Cashmere's comparisons stay the ones recorded against the serge.
## Alpaca's comparisons stay the ones recorded against the cashmere.
## Delaine's comparisons stay the ones recorded against the alpaca. Marocain's comparisons
## stay the ones recorded against the delaine. Peau's comparisons stay the ones recorded
## against the marocain. Radzimir's comparisons stay the ones recorded against the peau.
## Tussah's comparisons stay the ones recorded against the radzimir. Bombazine's comparisons
## stay the ones recorded against the tussah. Dupioni's comparisons stay the ones recorded
## against the bombazine. Shantung's comparisons stay the ones recorded against the dupioni.
## Pongee's comparisons stay the ones recorded against the shantung. Foulard's comparisons
## stay the ones recorded against the pongee. Surah's comparisons stay the ones recorded
## against the foulard. Habotai's comparisons stay the ones recorded against the surah.
## Crepon's comparisons stay the ones recorded against the habotai. Tulle's comparisons stay
## the ones recorded against the crepon. Charmeuse's comparisons stay the ones recorded
## against the tulle. Ninon's comparisons stay the ones recorded against the charmeuse.
## Georgette's comparisons stay the ones recorded against the ninon. Chiffon's comparisons
## stay the ones recorded against the georgette. Organza's comparisons stay the ones recorded
## against the chiffon.
## Sight does not pass through the mockado. A cambric still stops a second lamp.
## A voile still keeps a guard out. A mockado calls nobody. It is never a hold.
##
## Mohair
## A mohair is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark mohair. The early step onto it succeeds, and the mohair stays dark.
## The leaving step succeeds. A dark mohair lights, and a lit mohair goes dark.
## A mogadore matches the leave and the lit cloth. The mogadore step lights the cloth,
## and a dark mogadore stays dark. Mockado's comparisons stay the ones recorded against
## the mogadore. Merino's comparisons stay the ones recorded against the mockado.
## Melton's comparisons stay the ones recorded against the merino.
## Sight does not pass through the mohair. A cambric still stops a second lamp.
## A voile still keeps a guard out. A mohair calls nobody. It is never a hold.
##
## Moire
## A moire is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark moire. The early step onto it succeeds, and the moire lights.
## The leaving step succeeds. A dark moire stays dark, and a lit moire goes dark.
## A mohair matches the leave and the lit cloth. The mohair step leaves the cloth dark,
## and a dark mohair lights. Mogadore's comparisons stay the ones recorded against
## the mohair. Mockado's comparisons stay the ones recorded against the mogadore.
## Merino's comparisons stay the ones recorded against the mockado.
## Sight does not pass through the moire. A cambric still stops a second lamp.
## A voile still keeps a guard out. A moire calls nobody. It is never a hold.
##
## Moleskin
## A moleskin is floor. It starts dark even where a lamp reaches it. The flood
## still passes, so a second lamp can light a tile beyond it. A guard can enter
## the dark moleskin. The early step onto it succeeds, and the moleskin stays dark.
## The leaving step succeeds. A dark moleskin lights, and a lit moleskin goes dark.
## A moire matches the leave and the lit cloth. The moire step lights the cloth,
## and a dark moire stays dark. Mohair's comparisons stay the ones recorded against
## the moire. Mogadore's comparisons stay the ones recorded against the mohair.
## Mockado's comparisons stay the ones recorded against the mogadore.
## Sight does not pass through the moleskin. A cambric still stops a second lamp.
## A voile still keeps a guard out. A moleskin calls nobody. It is never a hold.
##
## Vision
## Each guard watches a Manhattan diamond of their vision radius, and only on tiles that
## are currently lit. Walls and dark tiles block vision. A grate stays dark, so it blocks
## vision the same way any dark floor does. A shade stays dark, so it blocks vision the
## same way any dark floor does. A sill blocks vision even when it is lit, so
## a guard cannot see through it; the lit sill itself can still be watched. A curtain
## blocks vision even when it is lit and the tile past it is lit, so a guard cannot see
## through it; the lit curtain itself can still be watched. A screen
## blocks vision even when it is lit and the tile past it is lit, so a guard cannot see
## through it; the lit screen itself can still be watched. A pane does
## not block vision, even though the pane itself is never lit, so a guard sees lit tiles
## beyond it. A lit glaze does not block vision, so a guard sees lit tiles beyond it.
## A dark glaze blocks vision the same way any dark floor does. A mica stays dark, but
## vision does not stop at it, so a guard sees lit tiles beyond it. The mica cell
## itself is not watched, because it is dark. A baize stays dark and stops the
## light, but vision does not stop at it, so a guard sees lit tiles beyond it.
## The baize cell itself is not watched, because it is dark. A lit scrim does not
## block vision, so a guard sees lit tiles beyond it, and the lit scrim itself
## can be watched. A dark scrim blocks vision the same way any dark floor does.
## A lit gauze does not block vision, so a guard sees lit tiles beyond it, and
## the lit gauze itself can be watched. A dark gauze blocks vision the same way
## any dark floor does.
## A lit voile does not block vision, so a guard sees lit tiles beyond it, and
## the lit voile itself can be watched. A dark voile blocks vision the same way
## any dark floor does.
## A lit lawn does not block vision, so a guard sees lit tiles beyond it, and
## the lit lawn itself can be watched. A dark lawn blocks vision the same way
## any dark floor does.
## A lit muslin does not block vision, so a guard sees lit tiles beyond it, and
## the lit muslin itself can be watched. A dark muslin blocks vision the same way
## any dark floor does.
## A lit cambric does not block vision, so a guard sees lit tiles beyond it, and
## the lit cambric itself can be watched. A dark cambric blocks vision the same
## way any dark floor does.
## A lit holland does not block vision, so a guard sees lit tiles beyond it, and
## the lit holland itself can be watched. A dark holland blocks vision the same
## way any dark floor does.
## A lit buckram does not block vision, so a guard sees lit tiles beyond it, and
## the lit buckram itself can be watched. A dark buckram blocks vision the same
## way any dark floor does.
## A lit ticking blocks vision, so a guard does not see a lit tile through it.
## The lit ticking itself can still be watched. A dark ticking blocks vision
## the same way any dark floor does.
## A lit denim does not block vision, so a guard sees lit tiles beyond it, and
## the lit denim itself can be watched. A dark denim blocks vision the same
## way any dark floor does.
## A lit canvas does not block vision, so a guard sees lit tiles beyond it, and
## the lit canvas itself can be watched. The step that puts a canvas out makes
## that cell dark, and then sight stops there the same way any dark floor does.
## A lit drill blocks vision, so a guard does not see a lit tile through it.
## The lit drill itself can still be watched. The step that puts a drill out
## makes that cell dark, and then sight stops there the same way any dark
## floor does.
## A twill starts dark, so sight stops there the same way any dark floor does.
## The step that lights it does not open the sight: a lit twill still blocks
## vision, and the lit twill itself can be watched.
## A duck stays dark, so sight stops there the same way any dark floor does.
## A nankeen stays dark, so sight stops there the same way any dark floor does.
## A linsey stays dark, so sight stops there the same way any dark floor does.
## A huck stays dark, so sight stops there the same way any dark floor does.
## A dimity starts dark, so sight stops there the same way any dark floor does.
## The step that lights it does not open the sight. The leave puts it dark again.
## An osnaburg starts dark, so sight stops there the same way any dark floor does.
## The step that leaves it dark does not open the sight. The leave puts it dark again.
## A nainsook starts dark, so sight stops there the same way any dark floor does.
## The failed step does not open the sight. The leave puts it dark again.
## A longcloth starts dark, so sight stops there the same way any dark floor does.
## The failed step does not open the sight. The failed leave lights the cloth,
## and sight still stops on that longcloth.
## An organdy starts dark, so sight stops there the same way any dark floor does.
## The step that leaves it dark does not open the sight. The failed leave lights
## the cloth, and sight still stops on that organdy.
## A tarlatan starts dark, so sight stops there the same way any dark floor does.
## The step that lights it does not open the sight. The failed leave puts the
## cloth dark again, and sight still stops on that tarlatan.
## A percale starts dark, so sight stops there the same way any dark floor does.
## The failed step does not open the sight. The leave lights the cloth, and
## sight still stops on that percale.
## A batiste starts dark, so sight stops there the same way any dark floor does.
## The failed step lights the cloth, and sight still stops on that batiste. The
## failed leave puts the cloth dark again, and sight still stops there.
## A broadcloth starts dark, so sight stops there the same way any dark floor does.
## The failed step lights the cloth, and sight still stops on that broadcloth. The
## failed leave lights the cloth, and sight still stops there.
## A chambray starts dark, so sight stops there the same way any dark floor does.
## The failed step lights the cloth, and sight still stops on that chambray. The
## leaving step puts the cloth dark again, and sight still stops there.
## A seersucker starts dark, so sight stops there the same way any dark floor does.
## The failed step lights the cloth, and sight still stops on that seersucker. The
## leaving step lights the cloth, and sight still stops there.
## A gingham starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that gingham. The
## leaving step lights the cloth, and sight still stops there.
## A shirting starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that shirting. The
## leaving step lights the cloth, and sight still stops there.
## A zephyr starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that zephyr. The leaving
## step fails and the cloth lights, and sight still stops there.
## A poplin starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that poplin. The leaving
## step fails, a dark poplin lights, a lit poplin goes dark, and sight still stops.
## A sateen starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that sateen. The leaving
## step fails, a dark sateen stays dark, a lit sateen stays lit, and sight still stops.
## A faille starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that faille. The leaving
## step fails, a dark faille stays dark, a lit faille goes dark, and sight still stops.
## A grosgrain starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that grosgrain. The leaving
## step fails, a dark grosgrain lights, a lit grosgrain stays lit, and sight still stops.
## A taffeta starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that taffeta. The leaving
## step succeeds, a dark taffeta lights, a lit taffeta goes dark, and sight still stops.
## An organza starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that organza. The leaving
## step succeeds, a dark organza stays dark, a lit organza goes dark, and sight still stops.
## A chiffon starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that chiffon. The leaving
## step succeeds, a dark chiffon lights, a lit chiffon goes dark, and sight still stops.
## A georgette starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that georgette. The leaving
## step succeeds, a dark georgette stays dark, a lit georgette goes dark, and sight still stops.
## A ninon starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that ninon. The leaving
## step succeeds, a dark ninon lights, a lit ninon goes dark, and sight still stops.
## A charmeuse starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that charmeuse. The leaving
## step succeeds, a dark charmeuse stays dark, a lit charmeuse goes dark, and sight still stops.
## A tulle starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that tulle. The leaving
## step succeeds, a dark tulle lights, a lit tulle goes dark, and sight still stops.
## A crepon starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that crepon. The leaving
## step succeeds, a dark crepon stays dark, a lit crepon goes dark, and sight still stops.
## A habotai starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that habotai. The leaving
## step succeeds, a dark habotai lights, a lit habotai goes dark, and sight still stops.
## A surah starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that surah. The leaving
## step succeeds, a dark surah stays dark, a lit surah goes dark, and sight still stops.
## A foulard starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that foulard. The leaving
## step succeeds, a dark foulard lights, a lit foulard goes dark, and sight still stops.
## A pongee starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that pongee. The leaving
## step succeeds, a dark pongee stays dark, a lit pongee goes dark, and sight still stops.
## A shantung starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that shantung. The leaving
## step succeeds, a dark shantung lights, a lit shantung goes dark, and sight still stops.
## A dupioni starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that dupioni. The leaving
## step succeeds, a dark dupioni stays dark, a lit dupioni goes dark, and sight still stops.
## A bombazine starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that bombazine. The leaving
## step succeeds, a dark bombazine lights, a lit bombazine goes dark, and sight still stops.
## A tussah starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that tussah. The leaving
## step succeeds, a dark tussah stays dark, a lit tussah goes dark, and sight still stops.
## A radzimir starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that radzimir. The leaving
## step succeeds, a dark radzimir lights, a lit radzimir goes dark, and sight still stops.
## A peau starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that peau. The leaving
## step succeeds, a dark peau stays dark, a lit peau goes dark, and sight still stops.
## A marocain starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that marocain. The leaving
## step succeeds, a dark marocain lights, a lit marocain goes dark, and sight still stops.
## A delaine starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that delaine. The leaving
## step succeeds, a dark delaine stays dark, a lit delaine goes dark, and sight still stops.
## An alpaca starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that alpaca. The leaving
## step succeeds, a dark alpaca lights, a lit alpaca goes dark, and sight still stops.
## A cashmere starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that cashmere. The leaving
## step succeeds, a dark cashmere stays dark, a lit cashmere goes dark, and sight still stops.
## A serge starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that serge. The leaving
## step succeeds, a dark serge lights, a lit serge goes dark, and sight still stops.
## A kersey starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that kersey. The leaving
## step succeeds, a dark kersey stays dark, a lit kersey goes dark, and sight still stops.
## A melton starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that melton. The leaving
## step succeeds, a dark melton lights, a lit melton goes dark, and sight still stops.
## A merino starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that merino. The leaving
## step succeeds, a dark merino stays dark, a lit merino goes dark, and sight still stops.
## A mockado starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that mockado. The leaving
## step succeeds, a dark mockado lights, a lit mockado goes dark, and sight still stops.
## A mohair starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that mohair. The leaving
## step succeeds, a dark mohair lights, a lit mohair goes dark, and sight still stops.
## A moire starts dark, so sight stops there the same way any dark floor does.
## The step lights the cloth, and sight still stops on that moire. The leaving
## step succeeds, a dark moire stays dark, a lit moire goes dark, and sight still stops.
## A moleskin starts dark, so sight stops there the same way any dark floor does.
## The step leaves the cloth dark, and sight still stops on that moleskin. The leaving
## step succeeds, a dark moleskin lights, a lit moleskin goes dark, and sight still stops.
## A jean starts dark, so sight stops there the same way any dark floor does.
## The step that lights it does not open the sight.
## A guard standing in the dark can still look into an adjacent lit tile. The
## guard's own tile is not marked watched; standing on the guard is a separate loss.
##
## Guards
## Alerted guards take one step along a shortest 4-neighbor path to the tile they were
## called to, a lamp, a plate, or a bell. Neighbors are expanded north, east, south,
## then west, and that order breaks ties. They may walk on floor, plate, bell, exit,
## and curtain tiles, lit or dark, and through muslins, cambrics, hollands, buckrams, tickings, denims, canvases, drills, twills, ducks, nankeens, jeans, linseys, hucks, dimities, osnaburgs, nainsooks, longcloths, organdies, tarlatans, percales, batistes, broadcloths, chambrays, seersuckers, ginghams, shirtings, zephyrs, poplins, sateens, failles, grosgrains, taffetas, organzas, chiffons, georgettes, ninons, charmeuses, tulles, crepons, habotais, surahs, foulards, pongees, shantungs, dupionis, bombazines, tussahs, radzimirs, peaus, marocains, delaines, alpacas, cashmeres, serges, kerseys, meltons, merinos, mockados, mogadores, mohairs, moires, and moleskins, but not through walls, gaps, grates, sills, panes, shades, screens, glazes, micas, baizes, scrims, gauzes, voiles, or lawns. When they step onto that tile
## they hold there. They do not resume the rail unless a later snuff, plate, or bell calls them.
## A guard who is not alert and not holding patrols their rail. The rail is a list of
## waypoints. rail_index is the waypoint they are walking toward, and rail_dir is +1 or -1.
## On reaching that waypoint they advance the index, reversing at either end. A rail with
## fewer than two waypoints means they stand still until called.
##
## Undo
## A snapshot taken before each accepted action restores the player's position and facing,
## every lamp's lit flag, and every guard's position, rail index, rail direction, alert
## target, and hold flag.

enum Tile { WALL, FLOOR, GAP, EXIT, PLATE, BELL, GRATE, SILL, PANE, CURTAIN, SHADE, SCREEN, GLAZE, MICA, BAIZE, SCRIM, GAUZE, VOILE, LAWN, MUSLIN, CAMBRIC, HOLLAND, BUCKRAM, TICKING, DENIM, CANVAS, DRILL, TWILL, DUCK, NANKEEN, JEAN, LINSEY, HUCK, DIMITY, OSNABURG, NAINSOOK, LONGCLOTH, ORGANDY, TARLATAN, PERCALE, BATISTE, BROADCLOTH, CHAMBRAY, SEERSUCKER, GINGHAM, SHIRTING, ZEPHYR, POPLIN, SATEEN, FAILLE, GROSGRAIN, TAFFETA, ORGANZA, CHIFFON, GEORGETTE, NINON, CHARMEUSE, TULLE, CREPON, HABOTAI, SURAH, FOULARD, PONGEE, SHANTUNG, DUPIONI, BOMBAZINE, TUSSAH, RADZIMIR, PEAU, MAROCAIN, DELAINE, ALPACA, CASHMERE, SERGE, KERSEY, MELTON, MERINO, MOCKADO, MOGADOR, MOHAIR, MOIRE, MOLESKIN }
enum Result { OK, WIN, LOSS, ILLEGAL }

const DIRS := [Vector2i(0, -1), Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0)]
const FACING := {
	"n": Vector2i(0, -1),
	"e": Vector2i(1, 0),
	"s": Vector2i(0, 1),
	"w": Vector2i(-1, 0),
}


static func build(rows: PackedStringArray, lamps: Array, guards: Array) -> Dictionary:
	var height := rows.size()
	var width := rows[0].length()
	var tiles: Array = []
	tiles.resize(width * height)
	var player := {"x": 1, "y": 1, "fx": 1, "fy": 0}
	for y in height:
		var row: String = rows[y]
		if row.length() != width:
			push_error("ragged row %d" % y)
		for x in width:
			var ch := row.substr(x, 1)
			var kind := Tile.WALL
			match ch:
				"#":
					kind = Tile.WALL
				".":
					kind = Tile.FLOOR
				"G":
					kind = Tile.GAP
				"X":
					kind = Tile.EXIT
				"S":
					kind = Tile.FLOOR
					player = {"x": x, "y": y, "fx": 1, "fy": 0}
				"P":
					kind = Tile.PLATE
				"B":
					kind = Tile.BELL
				"R":
					kind = Tile.GRATE
				"I":
					kind = Tile.SILL
				"A":
					kind = Tile.PANE
				"C":
					kind = Tile.CURTAIN
				"H":
					kind = Tile.SHADE
				"E":
					kind = Tile.SCREEN
				"Z":
					kind = Tile.GLAZE
				"M":
					kind = Tile.MICA
				"J":
					kind = Tile.BAIZE
				"K":
					kind = Tile.SCRIM
				"Q":
					kind = Tile.GAUZE
				"V":
					kind = Tile.VOILE
				"L":
					kind = Tile.LAWN
				"N":
					kind = Tile.MUSLIN
				"Y":
					kind = Tile.CAMBRIC
				"O":
					kind = Tile.HOLLAND
				"F":
					kind = Tile.BUCKRAM
				"T":
					kind = Tile.TICKING
				"D":
					kind = Tile.DENIM
				"U":
					kind = Tile.CANVAS
				"W":
					kind = Tile.DRILL
				"*":
					kind = Tile.TWILL
				"+":
					kind = Tile.DUCK
				"@":
					kind = Tile.NANKEEN
				"=":
					kind = Tile.JEAN
				"%":
					kind = Tile.LINSEY
				"&":
					kind = Tile.HUCK
				"^":
					kind = Tile.DIMITY
				"~":
					kind = Tile.OSNABURG
				";":
					kind = Tile.NAINSOOK
				"|":
					kind = Tile.LONGCLOTH
				"!":
					kind = Tile.ORGANDY
				"$":
					kind = Tile.TARLATAN
				"?":
					kind = Tile.PERCALE
				"`":
					kind = Tile.BATISTE
				">":
					kind = Tile.BROADCLOTH
				"<":
					kind = Tile.CHAMBRAY
				"/":
					kind = Tile.SEERSUCKER
				"{":
					kind = Tile.GINGHAM
				"}":
					kind = Tile.SHIRTING
				"[":
					kind = Tile.ZEPHYR
				"]":
					kind = Tile.POPLIN
				":":
					kind = Tile.SATEEN
				"_":
					kind = Tile.FAILLE
				"-":
					kind = Tile.GROSGRAIN
				"(":
					kind = Tile.TAFFETA
				")":
					kind = Tile.ORGANZA
				"'":
					kind = Tile.CHIFFON
				"q":
					kind = Tile.GEORGETTE
				"j":
					kind = Tile.NINON
				"k":
					kind = Tile.CHARMEUSE
				"v":
					kind = Tile.TULLE
				"z":
					kind = Tile.CREPON
				"y":
					kind = Tile.HABOTAI
				"u":
					kind = Tile.SURAH
				"a":
					kind = Tile.FOULARD
				"b":
					kind = Tile.PONGEE
				"c":
					kind = Tile.SHANTUNG
				"d":
					kind = Tile.DUPIONI
				"e":
					kind = Tile.BOMBAZINE
				"f":
					kind = Tile.TUSSAH
				"g":
					kind = Tile.RADZIMIR
				"h":
					kind = Tile.PEAU
				"i":
					kind = Tile.MAROCAIN
				"l":
					kind = Tile.DELAINE
				"m":
					kind = Tile.ALPACA
				"n":
					kind = Tile.CASHMERE
				"o":
					kind = Tile.SERGE
				"p":
					kind = Tile.KERSEY
				"r":
					kind = Tile.MELTON
				"s":
					kind = Tile.MERINO
				"t":
					kind = Tile.MOCKADO
				"w":
					kind = Tile.MOGADOR
				"x":
					kind = Tile.MOHAIR
				"0":
					kind = Tile.MOIRE
				"1":
					kind = Tile.MOLESKIN
				_:
					push_error("bad tile '%s'" % ch)
			tiles[y * width + x] = kind
	var lamp_list: Array = []
	for i in lamps.size():
		var src: Dictionary = lamps[i]
		var face: Vector2i = FACING[src["facing"]]
		lamp_list.append({
			"id": i,
			"x": int(src["x"]),
			"y": int(src["y"]),
			"facing": src["facing"],
			"fx": face.x,
			"fy": face.y,
			"radius": int(src["radius"]),
			"lit": bool(src.get("lit", true)),
		})
	var guard_list: Array = []
	for i in guards.size():
		var src: Dictionary = guards[i]
		var rail: Array = []
		for point in src["rail"]:
			rail.append(Vector2i(point))
		guard_list.append({
			"id": i,
			"x": int(src["x"]),
			"y": int(src["y"]),
			"vision": int(src.get("vision", 2)),
			"rail": rail,
			"rail_index": int(src.get("rail_index", 0)),
			"rail_dir": int(src.get("rail_dir", 1)),
			"alert": false,
			"ax": 0,
			"ay": 0,
			"holding": false,
		})
	var cold := {}
	for ty in height:
		for tx in width:
			if tiles[ty * width + tx] == Tile.TWILL or tiles[ty * width + tx] == Tile.DUCK or tiles[ty * width + tx] == Tile.NANKEEN or tiles[ty * width + tx] == Tile.JEAN or tiles[ty * width + tx] == Tile.LINSEY or tiles[ty * width + tx] == Tile.HUCK or tiles[ty * width + tx] == Tile.DIMITY or tiles[ty * width + tx] == Tile.OSNABURG or tiles[ty * width + tx] == Tile.NAINSOOK or tiles[ty * width + tx] == Tile.LONGCLOTH or tiles[ty * width + tx] == Tile.ORGANDY or tiles[ty * width + tx] == Tile.TARLATAN or tiles[ty * width + tx] == Tile.PERCALE or tiles[ty * width + tx] == Tile.BATISTE or tiles[ty * width + tx] == Tile.BROADCLOTH or tiles[ty * width + tx] == Tile.CHAMBRAY or tiles[ty * width + tx] == Tile.SEERSUCKER or tiles[ty * width + tx] == Tile.GINGHAM or tiles[ty * width + tx] == Tile.SHIRTING or tiles[ty * width + tx] == Tile.ZEPHYR or tiles[ty * width + tx] == Tile.POPLIN or tiles[ty * width + tx] == Tile.SATEEN or tiles[ty * width + tx] == Tile.FAILLE or tiles[ty * width + tx] == Tile.GROSGRAIN or tiles[ty * width + tx] == Tile.TAFFETA or tiles[ty * width + tx] == Tile.ORGANZA or tiles[ty * width + tx] == Tile.CHIFFON or tiles[ty * width + tx] == Tile.GEORGETTE or tiles[ty * width + tx] == Tile.NINON or tiles[ty * width + tx] == Tile.CHARMEUSE or tiles[ty * width + tx] == Tile.TULLE or tiles[ty * width + tx] == Tile.CREPON or tiles[ty * width + tx] == Tile.HABOTAI or tiles[ty * width + tx] == Tile.SURAH or tiles[ty * width + tx] == Tile.FOULARD or tiles[ty * width + tx] == Tile.PONGEE or tiles[ty * width + tx] == Tile.SHANTUNG or tiles[ty * width + tx] == Tile.DUPIONI or tiles[ty * width + tx] == Tile.BOMBAZINE or tiles[ty * width + tx] == Tile.TUSSAH or tiles[ty * width + tx] == Tile.RADZIMIR or tiles[ty * width + tx] == Tile.PEAU or tiles[ty * width + tx] == Tile.MAROCAIN or tiles[ty * width + tx] == Tile.DELAINE or tiles[ty * width + tx] == Tile.ALPACA or tiles[ty * width + tx] == Tile.CASHMERE or tiles[ty * width + tx] == Tile.SERGE or tiles[ty * width + tx] == Tile.KERSEY or tiles[ty * width + tx] == Tile.MELTON or tiles[ty * width + tx] == Tile.MERINO or tiles[ty * width + tx] == Tile.MOCKADO or tiles[ty * width + tx] == Tile.MOGADOR or tiles[ty * width + tx] == Tile.MOHAIR or tiles[ty * width + tx] == Tile.MOIRE or tiles[ty * width + tx] == Tile.MOLESKIN:
				cold[Vector2i(tx, ty)] = true
	return {
		"w": width,
		"h": height,
		"tiles": tiles,
		"player": player,
		"lamps": lamp_list,
		"guards": guard_list,
		"out": cold,
	}


static func clone(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func signature(state: Dictionary) -> String:
	var player: Dictionary = state["player"]
	var parts: PackedStringArray = PackedStringArray()
	parts.append("P:%d,%d,%d,%d" % [player["x"], player["y"], player["fx"], player["fy"]])
	for lamp in state["lamps"]:
		var lit_bit := 1 if lamp["lit"] else 0
		parts.append("L%d:%d,%d,%s,%d,%d" % [
			lamp["id"], lamp["x"], lamp["y"], lamp["facing"], lamp["radius"], lit_bit
		])
	for guard in state["guards"]:
		var rail_bits: PackedStringArray = PackedStringArray()
		for point in guard["rail"]:
			var cell: Vector2i = point
			rail_bits.append("%d,%d" % [cell.x, cell.y])
		var alert_bit := 1 if guard["alert"] else 0
		var hold_bit := 1 if guard["holding"] else 0
		parts.append("G%d:%d,%d,v%d,ri%d,rd%d,a%d,t%d,%d,h%d,rail%s" % [
			guard["id"], guard["x"], guard["y"], guard["vision"],
			guard["rail_index"], guard["rail_dir"],
			alert_bit, guard["ax"], guard["ay"],
			hold_bit, "+".join(rail_bits),
		])
	if state.has("out") and not state["out"].is_empty():
		var out_bits: PackedStringArray = PackedStringArray()
		for key in state["out"].keys():
			var cell: Vector2i = key
			out_bits.append("%d,%d" % [cell.x, cell.y])
		out_bits.sort()
		parts.append("O:" + "+".join(out_bits))
	return "|".join(parts)


static func tile_at(state: Dictionary, x: int, y: int) -> int:
	if x < 0 or y < 0 or x >= state["w"] or y >= state["h"]:
		return -1
	return state["tiles"][y * state["w"] + x]


static func is_win(state: Dictionary) -> bool:
	var player: Dictionary = state["player"]
	return tile_at(state, player["x"], player["y"]) == Tile.EXIT


static func in_diamond(lamp: Dictionary, x: int, y: int) -> bool:
	var dx := x - int(lamp["x"])
	var dy := y - int(lamp["y"])
	if absi(dx) + absi(dy) > int(lamp["radius"]):
		return false
	if dx * int(lamp["fx"]) + dy * int(lamp["fy"]) < 0:
		return false
	return true


static func lamp_lights(state: Dictionary, lamp: Dictionary) -> Array:
	var lit: Array = []
	if not lamp["lit"]:
		return lit
	var seen := {}
	var queue: Array = []
	var origin := Vector2i(lamp["x"], lamp["y"])
	var origin_kind := tile_at(state, origin.x, origin.y)
	if origin_kind != Tile.WALL and origin_kind != -1 and in_diamond(lamp, origin.x, origin.y):
		seen[origin] = true
		queue.append(origin)
	# A lamp standing on a sill, a shade, a baize, a scrim, or a gauze does not shine past that tile.
	# Every other lamp still seeds its neighbors. A grate and a pane let the flood through.
	if origin_kind != Tile.SILL and origin_kind != Tile.SHADE and origin_kind != Tile.BAIZE and origin_kind != Tile.SCRIM and origin_kind != Tile.GAUZE and origin_kind != Tile.VOILE and origin_kind != Tile.LAWN and origin_kind != Tile.MUSLIN and origin_kind != Tile.CAMBRIC and origin_kind != Tile.HOLLAND and origin_kind != Tile.BUCKRAM and origin_kind != Tile.TICKING and origin_kind != Tile.DENIM and origin_kind != Tile.CANVAS and origin_kind != Tile.DRILL and origin_kind != Tile.TWILL and origin_kind != Tile.DUCK and origin_kind != Tile.NANKEEN and origin_kind != Tile.JEAN and origin_kind != Tile.LINSEY and origin_kind != Tile.HUCK and origin_kind != Tile.DIMITY and origin_kind != Tile.OSNABURG and origin_kind != Tile.NAINSOOK and origin_kind != Tile.LONGCLOTH and origin_kind != Tile.ORGANDY and origin_kind != Tile.TARLATAN and origin_kind != Tile.PERCALE and origin_kind != Tile.BATISTE and origin_kind != Tile.BROADCLOTH and origin_kind != Tile.CHAMBRAY and origin_kind != Tile.SEERSUCKER and origin_kind != Tile.GINGHAM and origin_kind != Tile.SHIRTING and origin_kind != Tile.ZEPHYR and origin_kind != Tile.POPLIN and origin_kind != Tile.SATEEN and origin_kind != Tile.FAILLE and origin_kind != Tile.GROSGRAIN and origin_kind != Tile.TAFFETA and origin_kind != Tile.ORGANZA and origin_kind != Tile.CHIFFON and origin_kind != Tile.GEORGETTE and origin_kind != Tile.NINON and origin_kind != Tile.CHARMEUSE and origin_kind != Tile.TULLE and origin_kind != Tile.CREPON and origin_kind != Tile.HABOTAI and origin_kind != Tile.SURAH and origin_kind != Tile.FOULARD and origin_kind != Tile.PONGEE and origin_kind != Tile.SHANTUNG and origin_kind != Tile.DUPIONI and origin_kind != Tile.BOMBAZINE and origin_kind != Tile.TUSSAH and origin_kind != Tile.RADZIMIR and origin_kind != Tile.PEAU and origin_kind != Tile.MAROCAIN and origin_kind != Tile.DELAINE and origin_kind != Tile.ALPACA and origin_kind != Tile.CASHMERE and origin_kind != Tile.SERGE and origin_kind != Tile.KERSEY and origin_kind != Tile.MELTON and origin_kind != Tile.MERINO and origin_kind != Tile.MOCKADO and origin_kind != Tile.MOGADOR and origin_kind != Tile.MOHAIR and origin_kind != Tile.MOIRE and origin_kind != Tile.MOLESKIN:
		for dir in DIRS:
			var nxt: Vector2i = origin + dir
			var seed_kind := tile_at(state, nxt.x, nxt.y)
			if seed_kind == -1 or seed_kind == Tile.WALL:
				continue
			if not in_diamond(lamp, nxt.x, nxt.y):
				continue
			if seen.has(nxt):
				continue
			seen[nxt] = true
			queue.append(nxt)
	var head := 0
	while head < queue.size():
		var cell: Vector2i = queue[head]
		head += 1
		var cell_kind := tile_at(state, cell.x, cell.y)
		# A grate stays dark and lets the flood through. A pane does too, and the pane
		# itself is never lit. A sill is lit, and the flood stops there. A curtain is
		# lit, and the flood does not stop there, so tiles past it still light. A shade
		# stays dark, and the flood stops there, so tiles past it stay dark. A screen is
		# lit, and the flood does not stop there, so tiles past it still light. A glaze
		# is lit, and the flood does not stop there, so tiles past it still light. Sight
		# through a glaze is ordinary floor sight: open while the glaze is lit, and
		# closed while it is dark. A mica stays dark, and the flood does not stop
		# there, so tiles past it still light. A baize stays dark, and the flood
		# stops there, so tiles past it stay dark. A scrim is lit, and the flood
		# stops there, so tiles past it stay dark. A gauze is lit. A flood that
		# reaches the gauze from another tile passes through. A lamp standing on
		# the gauze does not shine past it. A voile is lit the same way. A flood
		# that reaches the voile from another tile passes through. A lamp
		# standing on the voile does not shine past it. A lawn is lit, and the
		# flood stops there, so a second lamp's light does not pass it. A muslin
		# is lit, and the flood stops there. A cambric is lit, and the flood
		# stops there. The early step onto the lit cambric still succeeds, and
		# a guard can enter it. A buckram is lit. A flood that reaches the
		# buckram from another tile passes through. A lamp standing on the
		# buckram does not shine past it. The early step onto the lit buckram
		# fails, and a guard can enter it. A ticking is lit. A flood that
		# reaches the ticking from another tile passes through. A lamp standing
		# on the ticking does not shine past it. The early step onto the lit
		# ticking succeeds. Sight stops, and a guard can enter it. A denim is
		# lit. A flood that reaches the denim from another tile passes through.
		# A lamp standing on the denim does not shine past it. The early step
		# onto the lit denim succeeds. A dark denim is refused. Sight passes,
		# and a guard can enter it. A canvas is lit until a step puts it out.
		# A flood that reaches the canvas from another tile passes through,
		# and it still passes after the canvas itself is dark. A lamp standing
		# on the canvas does not shine past it. The early step onto the lit
		# canvas succeeds and puts that cell out.
		var cloth_out: bool = (cell_kind == Tile.CANVAS or cell_kind == Tile.DRILL or cell_kind == Tile.TWILL or cell_kind == Tile.DUCK or cell_kind == Tile.NANKEEN or cell_kind == Tile.JEAN or cell_kind == Tile.LINSEY or cell_kind == Tile.HUCK or cell_kind == Tile.DIMITY or cell_kind == Tile.OSNABURG or cell_kind == Tile.NAINSOOK or cell_kind == Tile.LONGCLOTH or cell_kind == Tile.ORGANDY or cell_kind == Tile.TARLATAN or cell_kind == Tile.PERCALE or cell_kind == Tile.BATISTE or cell_kind == Tile.BROADCLOTH or cell_kind == Tile.CHAMBRAY or cell_kind == Tile.SEERSUCKER or cell_kind == Tile.GINGHAM or cell_kind == Tile.SHIRTING or cell_kind == Tile.ZEPHYR or cell_kind == Tile.POPLIN or cell_kind == Tile.SATEEN or cell_kind == Tile.FAILLE or cell_kind == Tile.GROSGRAIN or cell_kind == Tile.TAFFETA or cell_kind == Tile.ORGANZA or cell_kind == Tile.CHIFFON or cell_kind == Tile.GEORGETTE or cell_kind == Tile.NINON or cell_kind == Tile.CHARMEUSE or cell_kind == Tile.TULLE or cell_kind == Tile.CREPON or cell_kind == Tile.HABOTAI or cell_kind == Tile.SURAH or cell_kind == Tile.FOULARD or cell_kind == Tile.PONGEE or cell_kind == Tile.SHANTUNG or cell_kind == Tile.DUPIONI or cell_kind == Tile.BOMBAZINE or cell_kind == Tile.TUSSAH or cell_kind == Tile.RADZIMIR or cell_kind == Tile.PEAU or cell_kind == Tile.MAROCAIN or cell_kind == Tile.DELAINE or cell_kind == Tile.ALPACA or cell_kind == Tile.CASHMERE or cell_kind == Tile.SERGE or cell_kind == Tile.KERSEY or cell_kind == Tile.MELTON or cell_kind == Tile.MERINO or cell_kind == Tile.MOCKADO or cell_kind == Tile.MOGADOR or cell_kind == Tile.MOHAIR or cell_kind == Tile.MOIRE or cell_kind == Tile.MOLESKIN) and state.has("out") and state["out"].has(cell)
		if cell_kind != Tile.GRATE and cell_kind != Tile.PANE and cell_kind != Tile.SHADE and cell_kind != Tile.MICA and cell_kind != Tile.BAIZE and not cloth_out:
			lit.append(cell)
		if (cell_kind == Tile.GAUZE or cell_kind == Tile.VOILE or cell_kind == Tile.HOLLAND or cell_kind == Tile.BUCKRAM or cell_kind == Tile.TICKING or cell_kind == Tile.DENIM or cell_kind == Tile.CANVAS or cell_kind == Tile.DRILL or cell_kind == Tile.TWILL or cell_kind == Tile.DUCK or cell_kind == Tile.NANKEEN or cell_kind == Tile.JEAN or cell_kind == Tile.LINSEY or cell_kind == Tile.HUCK or cell_kind == Tile.DIMITY or cell_kind == Tile.OSNABURG or cell_kind == Tile.NAINSOOK or cell_kind == Tile.LONGCLOTH or cell_kind == Tile.ORGANDY or cell_kind == Tile.TARLATAN or cell_kind == Tile.PERCALE or cell_kind == Tile.BATISTE or cell_kind == Tile.BROADCLOTH or cell_kind == Tile.CHAMBRAY or cell_kind == Tile.SEERSUCKER or cell_kind == Tile.GINGHAM or cell_kind == Tile.SHIRTING or cell_kind == Tile.ZEPHYR or cell_kind == Tile.POPLIN or cell_kind == Tile.SATEEN or cell_kind == Tile.FAILLE or cell_kind == Tile.GROSGRAIN or cell_kind == Tile.TAFFETA or cell_kind == Tile.ORGANZA or cell_kind == Tile.CHIFFON or cell_kind == Tile.GEORGETTE or cell_kind == Tile.NINON or cell_kind == Tile.CHARMEUSE or cell_kind == Tile.TULLE or cell_kind == Tile.CREPON or cell_kind == Tile.HABOTAI or cell_kind == Tile.SURAH or cell_kind == Tile.FOULARD or cell_kind == Tile.PONGEE or cell_kind == Tile.SHANTUNG or cell_kind == Tile.DUPIONI or cell_kind == Tile.BOMBAZINE or cell_kind == Tile.TUSSAH or cell_kind == Tile.RADZIMIR or cell_kind == Tile.PEAU or cell_kind == Tile.MAROCAIN or cell_kind == Tile.DELAINE or cell_kind == Tile.ALPACA or cell_kind == Tile.CASHMERE or cell_kind == Tile.SERGE or cell_kind == Tile.KERSEY or cell_kind == Tile.MELTON or cell_kind == Tile.MERINO or cell_kind == Tile.MOCKADO or cell_kind == Tile.MOGADOR or cell_kind == Tile.MOHAIR or cell_kind == Tile.MOIRE or cell_kind == Tile.MOLESKIN) and cell == origin:
			continue
		if cell_kind == Tile.SILL or cell_kind == Tile.SHADE or cell_kind == Tile.BAIZE or cell_kind == Tile.SCRIM or cell_kind == Tile.LAWN or cell_kind == Tile.MUSLIN or cell_kind == Tile.CAMBRIC:
			continue
		for dir in DIRS:
			var nxt: Vector2i = cell + dir
			if seen.has(nxt):
				continue
			var flood_kind := tile_at(state, nxt.x, nxt.y)
			if flood_kind == -1 or flood_kind == Tile.WALL:
				continue
			if not in_diamond(lamp, nxt.x, nxt.y):
				continue
			seen[nxt] = true
			queue.append(nxt)
	return lit


static func light_map(state: Dictionary) -> Dictionary:
	var lit := {}
	for lamp in state["lamps"]:
		for cell in lamp_lights(state, lamp):
			lit[cell] = true
	return lit


static func watched_tiles(state: Dictionary, lit: Dictionary = {}) -> Dictionary:
	var lights := lit
	if lights.is_empty():
		lights = light_map(state)
	var watched := {}
	for guard in state["guards"]:
		var origin := Vector2i(guard["x"], guard["y"])
		var queue: Array = [{"cell": origin, "dist": 0}]
		var seen := {origin: true}
		var head := 0
		while head < queue.size():
			var item: Dictionary = queue[head]
			head += 1
			var cell: Vector2i = item["cell"]
			var dist: int = item["dist"]
			if dist > 0 and lights.has(cell):
				watched[cell] = true
			# A sill can be watched, but vision does not pass through it.
			# A curtain can be watched, but vision does not pass through it, even when
			# the curtain is lit and the tile past it is lit. A guard standing on a
			# curtain can still look out from it. A screen can be watched, but vision
			# does not pass through it, even when the screen is lit and the tile past
			# it is lit. A guard standing on a screen can still look out from it. A pane
			# is never lit, and vision passes. A lit glaze is ordinary lit floor for
			# vision, so sight passes to the lit tiles beyond it. A dark glaze is
			# ordinary dark floor, so sight stops there. A mica stays dark, and vision
			# passes, so a guard sees lit tiles beyond it. The mica cell itself is not
			# watched, because it is never lit. A baize stays dark, and vision
			# passes, so a guard sees lit tiles beyond it. The baize cell itself
			# is not watched, because it is never lit. A lit scrim is ordinary
			# lit floor for vision, so sight passes and the scrim itself can be
			# watched. A dark scrim is ordinary dark floor, so sight stops there.
			# A lit gauze is ordinary lit floor for vision, so sight passes and
			# the gauze itself can be watched. A dark gauze is ordinary dark
			# floor, so sight stops there.
			var kind := tile_at(state, cell.x, cell.y)
			if kind == Tile.SILL or ((kind == Tile.CURTAIN or kind == Tile.SCREEN or kind == Tile.TICKING or kind == Tile.DRILL or kind == Tile.TWILL or kind == Tile.DUCK or kind == Tile.NANKEEN or kind == Tile.JEAN or kind == Tile.LINSEY or kind == Tile.HUCK or kind == Tile.DIMITY or kind == Tile.OSNABURG or kind == Tile.NAINSOOK or kind == Tile.LONGCLOTH or kind == Tile.ORGANDY or kind == Tile.TARLATAN or kind == Tile.PERCALE or kind == Tile.BATISTE or kind == Tile.BROADCLOTH or kind == Tile.CHAMBRAY or kind == Tile.SEERSUCKER or kind == Tile.GINGHAM or kind == Tile.SHIRTING or kind == Tile.ZEPHYR or kind == Tile.POPLIN or kind == Tile.SATEEN or kind == Tile.FAILLE or kind == Tile.GROSGRAIN or kind == Tile.TAFFETA or kind == Tile.ORGANZA or kind == Tile.CHIFFON or kind == Tile.GEORGETTE or kind == Tile.NINON or kind == Tile.CHARMEUSE or kind == Tile.TULLE or kind == Tile.CREPON or kind == Tile.HABOTAI or kind == Tile.SURAH or kind == Tile.FOULARD or kind == Tile.PONGEE or kind == Tile.SHANTUNG or kind == Tile.DUPIONI or kind == Tile.BOMBAZINE or kind == Tile.TUSSAH or kind == Tile.RADZIMIR or kind == Tile.PEAU or kind == Tile.MAROCAIN or kind == Tile.DELAINE or kind == Tile.ALPACA or kind == Tile.CASHMERE or kind == Tile.SERGE or kind == Tile.KERSEY or kind == Tile.MELTON or kind == Tile.MERINO or kind == Tile.MOCKADO or kind == Tile.MOGADOR or kind == Tile.MOHAIR or kind == Tile.MOIRE or kind == Tile.MOLESKIN) and dist > 0):
				continue
			if dist >= int(guard["vision"]):
				continue
			var source_open := dist == 0 or lights.has(cell) or kind == Tile.PANE or kind == Tile.MICA or kind == Tile.BAIZE
			if not source_open:
				continue
			for dir in DIRS:
				var nxt: Vector2i = cell + dir
				if seen.has(nxt):
					continue
				var nxt_kind := tile_at(state, nxt.x, nxt.y)
				if nxt_kind == -1 or nxt_kind == Tile.WALL:
					continue
				if absi(nxt.x - origin.x) + absi(nxt.y - origin.y) > int(guard["vision"]):
					continue
				if not lights.has(nxt) and nxt_kind != Tile.PANE and nxt_kind != Tile.MICA and nxt_kind != Tile.BAIZE:
					continue
				seen[nxt] = true
				queue.append({"cell": nxt, "dist": dist + 1})
	return watched


static func is_player_watched(state: Dictionary) -> bool:
	var player: Dictionary = state["player"]
	return watched_tiles(state).has(Vector2i(player["x"], player["y"]))


static func shares_tile_with_guard(state: Dictionary) -> bool:
	var player: Dictionary = state["player"]
	for guard in state["guards"]:
		if guard["x"] == player["x"] and guard["y"] == player["y"]:
			return true
	return false


static func loss_reason(state: Dictionary, lit: Dictionary = {}) -> String:
	if shares_tile_with_guard(state):
		return "guard"
	var lights := lit if not lit.is_empty() else light_map(state)
	var player: Dictionary = state["player"]
	if watched_tiles(state, lights).has(Vector2i(player["x"], player["y"])):
		return "watched"
	return ""


static func guard_walkable(state: Dictionary, x: int, y: int) -> bool:
	var kind := tile_at(state, x, y)
	return kind == Tile.FLOOR or kind == Tile.EXIT or kind == Tile.PLATE or kind == Tile.BELL or kind == Tile.CURTAIN or kind == Tile.MUSLIN or kind == Tile.CAMBRIC or kind == Tile.HOLLAND or kind == Tile.BUCKRAM or kind == Tile.TICKING or kind == Tile.DENIM or kind == Tile.CANVAS or kind == Tile.DRILL or kind == Tile.TWILL or kind == Tile.DUCK or kind == Tile.NANKEEN or kind == Tile.JEAN or kind == Tile.LINSEY or kind == Tile.HUCK or kind == Tile.DIMITY or kind == Tile.OSNABURG or kind == Tile.NAINSOOK or kind == Tile.LONGCLOTH or kind == Tile.ORGANDY or kind == Tile.TARLATAN or kind == Tile.PERCALE or kind == Tile.BATISTE or kind == Tile.BROADCLOTH or kind == Tile.CHAMBRAY or kind == Tile.SEERSUCKER or kind == Tile.GINGHAM or kind == Tile.SHIRTING or kind == Tile.ZEPHYR or kind == Tile.POPLIN or kind == Tile.SATEEN or kind == Tile.FAILLE or kind == Tile.GROSGRAIN or kind == Tile.TAFFETA or kind == Tile.ORGANZA or kind == Tile.CHIFFON or kind == Tile.GEORGETTE or kind == Tile.NINON or kind == Tile.CHARMEUSE or kind == Tile.TULLE or kind == Tile.CREPON or kind == Tile.HABOTAI or kind == Tile.SURAH or kind == Tile.FOULARD or kind == Tile.PONGEE or kind == Tile.SHANTUNG or kind == Tile.DUPIONI or kind == Tile.BOMBAZINE or kind == Tile.TUSSAH or kind == Tile.RADZIMIR or kind == Tile.PEAU or kind == Tile.MAROCAIN or kind == Tile.DELAINE or kind == Tile.ALPACA or kind == Tile.CASHMERE or kind == Tile.SERGE or kind == Tile.KERSEY or kind == Tile.MELTON or kind == Tile.MERINO or kind == Tile.MOCKADO or kind == Tile.MOGADOR or kind == Tile.MOHAIR or kind == Tile.MOIRE or kind == Tile.MOLESKIN


static func bfs_path(state: Dictionary, sx: int, sy: int, gx: int, gy: int) -> Dictionary:
	var start := Vector2i(sx, sy)
	var goal := Vector2i(gx, gy)
	if start == goal:
		return {"step": start, "path": [start]}
	var queue: Array = [start]
	var parent := {start: Vector2i(-999, -999)}
	var head := 0
	while head < queue.size():
		var cell: Vector2i = queue[head]
		head += 1
		for dir in DIRS:
			var nxt: Vector2i = cell + dir
			if parent.has(nxt):
				continue
			if not guard_walkable(state, nxt.x, nxt.y):
				continue
			parent[nxt] = cell
			if nxt == goal:
				var path: Array = [goal]
				var cursor := cell
				while cursor != Vector2i(-999, -999):
					path.append(cursor)
					cursor = parent[cursor]
				path.reverse()
				return {"step": path[1], "path": path}
			queue.append(nxt)
	return {"step": start, "path": [start]}


static func _advance_rail(guard: Dictionary) -> void:
	var rail: Array = guard["rail"]
	if rail.size() < 2:
		return
	var here := Vector2i(guard["x"], guard["y"])
	var target: Vector2i = rail[guard["rail_index"]]
	if here != target:
		return
	var nxt: int = int(guard["rail_index"]) + int(guard["rail_dir"])
	if nxt < 0 or nxt >= rail.size():
		guard["rail_dir"] = -int(guard["rail_dir"])
		nxt = int(guard["rail_index"]) + int(guard["rail_dir"])
	guard["rail_index"] = nxt


static func plan_guard(state: Dictionary, guard: Dictionary) -> Dictionary:
	var ng: Dictionary = guard.duplicate(true)
	var step := Vector2i(ng["x"], ng["y"])
	var path: Array = [step]
	if ng["alert"]:
		var target := Vector2i(ng["ax"], ng["ay"])
		if step == target:
			ng["alert"] = false
			ng["holding"] = true
			return {"guard": ng, "step": step, "path": path}
		var found := bfs_path(state, step.x, step.y, target.x, target.y)
		step = found["step"]
		path = found["path"]
		ng["x"] = step.x
		ng["y"] = step.y
		if step == target:
			ng["alert"] = false
			ng["holding"] = true
		return {"guard": ng, "step": step, "path": path}
	if ng["holding"] or ng["rail"].size() < 2:
		return {"guard": ng, "step": step, "path": path}
	_advance_rail(ng)
	var waypoint: Vector2i = ng["rail"][ng["rail_index"]]
	var found_rail := bfs_path(state, ng["x"], ng["y"], waypoint.x, waypoint.y)
	step = found_rail["step"]
	path = found_rail["path"]
	ng["x"] = step.x
	ng["y"] = step.y
	return {"guard": ng, "step": step, "path": path}


static func planned_step(state: Dictionary, guard_index: int) -> Vector2i:
	return plan_guard(state, state["guards"][guard_index])["step"]


static func planned_path(state: Dictionary, guard_index: int) -> Array:
	return plan_guard(state, state["guards"][guard_index])["path"]


static func nearest_guard(state: Dictionary, lamp: Dictionary) -> int:
	var ids: Array = []
	for guard in state["guards"]:
		ids.append(int(guard["id"]))
	return nearest_guard_among(state, ids, int(lamp["x"]), int(lamp["y"]))


static func nearest_guard_among(state: Dictionary, ids: Array, x: int, y: int) -> int:
	var best := -1
	var best_dist := 1 << 30
	for id in ids:
		var guard: Dictionary = state["guards"][int(id)]
		var dist := absi(int(guard["x"]) - x) + absi(int(guard["y"]) - y)
		if dist < best_dist or (dist == best_dist and (best == -1 or int(id) < best)):
			best = int(id)
			best_dist = dist
	return best


static func guard_can_reach(state: Dictionary, guard: Dictionary, tx: int, ty: int) -> bool:
	var sx := int(guard["x"])
	var sy := int(guard["y"])
	if sx == tx and sy == ty:
		return true
	var found := bfs_path(state, sx, sy, tx, ty)
	var path: Array = found["path"]
	if path.size() < 2:
		return false
	var last: Vector2i = path[path.size() - 1]
	return last.x == tx and last.y == ty


static func bell_guards(state: Dictionary, x: int, y: int) -> Array:
	var ids: Array = []
	for guard in state["guards"]:
		if guard_can_reach(state, guard, x, y):
			ids.append(int(guard["id"]))
	return ids


static func apply(state: Dictionary, action: Dictionary, allow_toggle: bool = true) -> Dictionary:
	var kind := str(action.get("type", ""))
	if kind == "toggle" and not allow_toggle:
		return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "toggle")
	var st := state.duplicate(true)
	var player: Dictionary = st["player"]
	var pending_ids: Array = []
	var pending_target := Vector2i.ZERO
	var pending_report := -1
	if kind == "wait":
		pass
	elif kind == "move":
		var dx := int(action["dx"])
		var dy := int(action["dy"])
		var nx := int(player["x"]) + dx
		var ny := int(player["y"]) + dy
		var dest := tile_at(st, nx, ny)
		if dest == -1 or dest == Tile.WALL:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "wall")
		if dest == Tile.PANE:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "pane")
		var px := int(player["x"])
		var py := int(player["y"])
		if tile_at(state, px, py) == Tile.JEAN and light_map(state).has(Vector2i(px, py)):
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(state, px, py) == Tile.LINSEY:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(state, px, py) == Tile.HUCK:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.LONGCLOTH or tile_at(st, px, py) == Tile.ORGANDY:
			if st.has("out"):
				st["out"].erase(Vector2i(px, py))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.TARLATAN:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.BATISTE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.BROADCLOTH:
			if st.has("out"):
				st["out"].erase(Vector2i(px, py))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.ZEPHYR:
			if st.has("out"):
				st["out"].erase(Vector2i(px, py))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.POPLIN:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.SATEEN:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.FAILLE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		if tile_at(st, px, py) == Tile.GROSGRAIN:
			if st.has("out"):
				st["out"].erase(Vector2i(px, py))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "stay")
		var lit := light_map(st)
		var watch := watched_tiles(st, lit)
		if watch.has(Vector2i(nx, ny)):
			player["x"] = nx
			player["y"] = ny
			player["fx"] = dx
			player["fy"] = dy
			return _finish(st, Result.LOSS, -1, Vector2i(-1, -1), "watched")
		if dest == Tile.BATISTE:
			if st.has("out"):
				st["out"].erase(Vector2i(nx, ny))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		if dest == Tile.BROADCLOTH:
			if st.has("out"):
				st["out"].erase(Vector2i(nx, ny))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		if dest == Tile.CHAMBRAY:
			if st.has("out"):
				st["out"].erase(Vector2i(nx, ny))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		if dest == Tile.SEERSUCKER:
			if st.has("out"):
				st["out"].erase(Vector2i(nx, ny))
			return _finish(st, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		if dest == Tile.DUCK or dest == Tile.HUCK or dest == Tile.NAINSOOK or dest == Tile.LONGCLOTH or dest == Tile.PERCALE:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		if dest == Tile.DENIM:
			if not lit.has(Vector2i(nx, ny)):
				return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "dark")
		elif dest == Tile.GAP:
			if not lit.has(Vector2i(nx, ny)):
				return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "darkgap")
		elif dest == Tile.GRATE or dest == Tile.SHADE or dest == Tile.MICA or dest == Tile.BAIZE or dest == Tile.VOILE or dest == Tile.LAWN or dest == Tile.CAMBRIC or dest == Tile.HOLLAND or dest == Tile.TICKING or dest == Tile.CANVAS or dest == Tile.DRILL or dest == Tile.TWILL or dest == Tile.NANKEEN or dest == Tile.JEAN or dest == Tile.LINSEY or dest == Tile.DIMITY or dest == Tile.OSNABURG or dest == Tile.ORGANDY or dest == Tile.TARLATAN or dest == Tile.GINGHAM or dest == Tile.SHIRTING or dest == Tile.ZEPHYR or dest == Tile.POPLIN or dest == Tile.SATEEN or dest == Tile.FAILLE or dest == Tile.GROSGRAIN or dest == Tile.TAFFETA or dest == Tile.ORGANZA or dest == Tile.CHIFFON or dest == Tile.GEORGETTE or dest == Tile.NINON or dest == Tile.CHARMEUSE or dest == Tile.TULLE or dest == Tile.CREPON or dest == Tile.HABOTAI or dest == Tile.SURAH or dest == Tile.FOULARD or dest == Tile.PONGEE or dest == Tile.SHANTUNG or dest == Tile.DUPIONI or dest == Tile.BOMBAZINE or dest == Tile.TUSSAH or dest == Tile.RADZIMIR or dest == Tile.PEAU or dest == Tile.MAROCAIN or dest == Tile.DELAINE or dest == Tile.ALPACA or dest == Tile.CASHMERE or dest == Tile.SERGE or dest == Tile.KERSEY or dest == Tile.MELTON or dest == Tile.MERINO or dest == Tile.MOCKADO or dest == Tile.MOGADOR or dest == Tile.MOHAIR or dest == Tile.MOIRE or dest == Tile.MOLESKIN:
			pass
		elif dest == Tile.FLOOR or dest == Tile.EXIT or dest == Tile.PLATE or dest == Tile.BELL or dest == Tile.SILL or dest == Tile.CURTAIN or dest == Tile.SCREEN or dest == Tile.GLAZE or dest == Tile.SCRIM or dest == Tile.GAUZE or dest == Tile.MUSLIN or dest == Tile.BUCKRAM:
			if lit.has(Vector2i(nx, ny)):
				return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "lit")
		else:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "wall")
		for guard in st["guards"]:
			if guard["x"] == nx and guard["y"] == ny:
				player["x"] = nx
				player["y"] = ny
				player["fx"] = dx
				player["fy"] = dy
				return _finish(st, Result.LOSS, -1, Vector2i(-1, -1), "guard")
		player["x"] = nx
		player["y"] = ny
		player["fx"] = dx
		player["fy"] = dy
		if (dest == Tile.CANVAS or dest == Tile.DRILL) and lit.has(Vector2i(nx, ny)):
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(nx, ny)] = true
		elif dest == Tile.TWILL and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.JEAN and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.DIMITY and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.TARLATAN and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.SHIRTING and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.ZEPHYR and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.POPLIN and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.SATEEN and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.FAILLE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.GROSGRAIN and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.TAFFETA and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.ORGANZA and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.GEORGETTE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.CHARMEUSE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.CREPON and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.SURAH and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.PONGEE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.DUPIONI and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.TUSSAH and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.PEAU and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.DELAINE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.CASHMERE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.KERSEY and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.MERINO and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.MOGADOR and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		elif dest == Tile.MOIRE and st.has("out"):
			st["out"].erase(Vector2i(nx, ny))
		if tile_at(st, px, py) == Tile.DIMITY or tile_at(st, px, py) == Tile.OSNABURG or tile_at(st, px, py) == Tile.NAINSOOK:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.PERCALE and st.has("out"):
			st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.CHAMBRAY:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.SEERSUCKER and st.has("out"):
			st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.GINGHAM and st.has("out"):
			st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.SHIRTING and st.has("out"):
			st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.TAFFETA:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.ORGANZA:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.CHIFFON:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.GEORGETTE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.NINON:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.CHARMEUSE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.TULLE:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.CREPON:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.HABOTAI:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.SURAH:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.FOULARD:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.PONGEE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.SHANTUNG:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.DUPIONI:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.BOMBAZINE:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.TUSSAH:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.RADZIMIR:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.PEAU:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.MAROCAIN:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.DELAINE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.ALPACA:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.CASHMERE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.SERGE:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.KERSEY:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.MERINO:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.MOGADOR:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.MOIRE:
			if not st.has("out"):
				st["out"] = {}
			st["out"][Vector2i(px, py)] = true
		if tile_at(st, px, py) == Tile.MELTON:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.MOCKADO:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.MOHAIR:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if tile_at(st, px, py) == Tile.MOLESKIN:
			if light_map(state).has(Vector2i(px, py)):
				if not st.has("out"):
					st["out"] = {}
				st["out"][Vector2i(px, py)] = true
			elif st.has("out"):
				st["out"].erase(Vector2i(px, py))
		if dest == Tile.PLATE:
			var plate_guard := nearest_guard(st, {"x": nx, "y": ny})
			if plate_guard >= 0:
				pending_ids = [plate_guard]
				pending_target = Vector2i(nx, ny)
				pending_report = plate_guard
		elif dest == Tile.BELL:
			pending_target = Vector2i(nx, ny)
			pending_ids = bell_guards(st, nx, ny)
			pending_report = nearest_guard_among(st, pending_ids, nx, ny)
	elif kind == "toggle":
		var index := int(action["lamp"])
		var lamp_list: Array = st["lamps"]
		if index < 0 or index >= lamp_list.size():
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "lamp")
		var lamp: Dictionary = lamp_list[index]
		if absi(int(lamp["x"]) - int(player["x"])) + absi(int(lamp["y"]) - int(player["y"])) != 1:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "range")
		var here := tile_at(st, player["x"], player["y"])
		if here != Tile.FLOOR and here != Tile.EXIT and here != Tile.PLATE and here != Tile.BELL and here != Tile.GRATE and here != Tile.SILL and here != Tile.CURTAIN and here != Tile.SHADE and here != Tile.SCREEN and here != Tile.GLAZE and here != Tile.MICA and here != Tile.BAIZE and here != Tile.SCRIM and here != Tile.GAUZE and here != Tile.VOILE and here != Tile.LAWN and here != Tile.MUSLIN and here != Tile.CAMBRIC and here != Tile.HOLLAND and here != Tile.BUCKRAM and here != Tile.TICKING and here != Tile.DENIM and here != Tile.CANVAS and here != Tile.DRILL and here != Tile.TWILL and here != Tile.DUCK and here != Tile.NANKEEN and here != Tile.JEAN and here != Tile.LINSEY and here != Tile.HUCK and here != Tile.DIMITY and here != Tile.OSNABURG and here != Tile.NAINSOOK and here != Tile.LONGCLOTH and here != Tile.ORGANDY and here != Tile.TARLATAN and here != Tile.PERCALE and here != Tile.BATISTE and here != Tile.BROADCLOTH and here != Tile.CHAMBRAY and here != Tile.SEERSUCKER and here != Tile.GINGHAM and here != Tile.SHIRTING and here != Tile.ZEPHYR and here != Tile.POPLIN and here != Tile.SATEEN and here != Tile.FAILLE and here != Tile.GROSGRAIN and here != Tile.TAFFETA and here != Tile.ORGANZA and here != Tile.CHIFFON and here != Tile.GEORGETTE and here != Tile.NINON and here != Tile.CHARMEUSE and here != Tile.TULLE and here != Tile.CREPON and here != Tile.HABOTAI and here != Tile.SURAH and here != Tile.FOULARD and here != Tile.PONGEE and here != Tile.SHANTUNG and here != Tile.DUPIONI and here != Tile.BOMBAZINE and here != Tile.TUSSAH and here != Tile.RADZIMIR and here != Tile.PEAU and here != Tile.MAROCAIN and here != Tile.DELAINE and here != Tile.ALPACA and here != Tile.CASHMERE and here != Tile.SERGE and here != Tile.KERSEY and here != Tile.MELTON and here != Tile.MERINO and here != Tile.MOCKADO and here != Tile.MOGADOR and here != Tile.MOHAIR and here != Tile.MOIRE and here != Tile.MOLESKIN:
			return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "range")
		var was_lit: bool = lamp["lit"]
		lamp["lit"] = not was_lit
		player["fx"] = int(lamp["x"]) - int(player["x"])
		player["fy"] = int(lamp["y"]) - int(player["y"])
		if was_lit:
			var snuff_guard := nearest_guard(st, lamp)
			if snuff_guard >= 0:
				pending_ids = [snuff_guard]
				pending_target = Vector2i(lamp["x"], lamp["y"])
				pending_report = snuff_guard
	else:
		return _finish(state, Result.ILLEGAL, -1, Vector2i(-1, -1), "action")

	var lit_now := light_map(st)
	var why := loss_reason(st, lit_now)
	if why != "":
		return _finish(st, Result.LOSS, -1, Vector2i(-1, -1), why)
	if tile_at(st, player["x"], player["y"]) == Tile.EXIT:
		return _finish(st, Result.WIN, -1, Vector2i(-1, -1), "exit")

	for i in st["guards"].size():
		var planned := plan_guard(st, st["guards"][i])
		st["guards"][i] = planned["guard"]
	for id in pending_ids:
		var called: Dictionary = st["guards"][int(id)]
		called["alert"] = true
		called["ax"] = pending_target.x
		called["ay"] = pending_target.y
		called["holding"] = false
	var step := Vector2i(-1, -1)
	if pending_report >= 0:
		step = planned_step(st, pending_report)
	lit_now = light_map(st)
	why = loss_reason(st, lit_now)
	if why != "":
		return _finish(st, Result.LOSS, pending_report, step, why)
	return _finish(st, Result.OK, pending_report, step, "")


static func _finish(state: Dictionary, result: int, called: int, step: Vector2i, reason: String) -> Dictionary:
	return {
		"state": state,
		"result": result,
		"called": called,
		"step": step,
		"reason": reason,
	}
