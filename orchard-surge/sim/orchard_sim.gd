extends RefCounted

## Fixed-timestep orchard combat. No SceneTree, no drawing, no input devices.
## Given the same seed and the same command each tick, the run is deterministic.
## The scene only reads this state and sends commands.
## Shroud moths stay hidden in ordinary light and ignore shots until a wick burns their tile.
## Rind moths stay hidden until a briar cracks their tile.
## Pitch moths stay hidden until a flare melts their tile.
## Frost moths stay hidden until a hearth thaws their tile.
## Web moths stay hidden until a shear cuts their tile.
## Glass moths stay hidden until a chime cracks their tile.
## Scale moths stay hidden until a rasp strips their tile.
## Mail moths stay hidden until a maul cracks their tile.
## Hide moths stay hidden until a bill splits their tile. A moth can carry more than one lock.
## Dusk moths stay sealed until a shade covers their tile. The shade is not a light.
## No other plant opens dusk. Outside the shade the dusk seals again.
## Veil moths stay sealed until a cowl covers their tile. The cowl is not a light.
## No other plant opens veil. Outside the cowl the veil seals again.
## Pall moths stay sealed until a hood covers their tile. The hood is not a light.
## No other plant opens pall. Outside the hood the pall seals again.
## Gloom moths stay sealed until a cloak covers their tile. The cloak is not a light.
## No other plant opens gloom. Outside the cloak the gloom seals again.
## Murk moths stay sealed until a cape covers their tile. The cape is not a light.
## No other plant opens murk. Outside the cape the murk seals again.
## Dread moths stay sealed until a shawl covers their tile. The shawl is not a light.
## No other plant opens dread. Outside the shawl the dread seals again.
## Woe moths stay sealed until a stole covers their tile. The stole is not a light.
## No other plant opens woe. Outside the stole the woe seals again.
## Blight moths stay sealed until a mantle covers their tile. The mantle is not a light.
## No other plant opens blight. Outside the mantle the blight seals again.
## Rot moths stay sealed until a tippet covers their tile. The tippet is not a light.
## No other plant opens rot. Outside the tippet the rot seals again.
## Mildew moths stay sealed until a wimple covers their tile. The wimple is not a light.
## No other plant opens mildew. Outside the wimple the mildew seals again.
## Rust moths stay sealed until an alb covers their tile. The alb is not a light.
## No other plant opens rust. Outside the alb the rust seals again.
## Scab moths stay sealed until an amice covers their tile. The amice is not a light.
## No other plant opens scab. Outside the amice the scab seals again.
## Spot moths stay sealed until an orphrey covers their tile. The orphrey is not a light.
## No other plant opens spot. Outside the orphrey the spot seals again.
## Scald moths stay sealed until a maniple covers their tile. The maniple is not a light.
## No other plant opens scald. Outside the maniple the scald seals again.

const Catalog = preload("res://sim/plant_catalog.gd")

const DT := Catalog.DT
const MAP_W := 15
const MAP_H := 11
const TILE := 48.0

const PHASE_PLANT := 0
const PHASE_WAVE := 1
const OUTCOME_RUNNING := 0
const OUTCOME_WON := 1
const OUTCOME_LOST := 2

const PLAYER_HP := 100
const PLAYER_SPEED := 130.0
const PLAYER_RADIUS := 12.0
const CONTACT_DAMAGE := 20
const HURT_TICKS := 12
const PEST_HP := 12
const PEST_SPEED := 42.0
const PEST_RADIUS := 11.0
const START_SEEDS := 54
const PLANT_TICKS := 240
const WAVE_COUNT := 109
const START_CELL := Vector2i(7, 5)
const PROJECTILE_RADIUS := 4.0
const PROJECTILE_LIFE := 75

# Nights 1–3 are the original waves. Nights 4 and 5 bring shroud moths, not a boss. Nights 1–79 omit curl_every; a missing key spawns no curl. Nights 1–81 omit mosaic_every; a missing key spawns no mosaic. Nights 1–83 omit yellows_every; a missing key spawns no yellows. Nights 1–85 omit mold_every; a missing key spawns no mold. Nights 1–87 omit anthracnose_every; a missing key spawns no anthracnose. Nights 1–89 omit botrytis_every; a missing key spawns no botrytis. Nights 1–91 omit monilia_every; a missing key spawns no monilia. Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 72 stays Bran and carries no curl. Night 73 stays Trub and carries no curl. Night 78 stays Boil, keeps wilt, and carries no curl. Night 79 stays Hop, keeps wilt, and carries no curl.
# Nights 6 and 7 bring rind moths. Night 7 sends rind and shroud on the same moths.
# Nights 8 and 9 bring pitch moths. Night 9 sends pitch, rind, and shroud together.
# Nights 10 and 11 bring frost moths. Night 11 sends frost, pitch, rind, and shroud together.
# Nights 12 and 13 bring web moths. Night 13 sends web, frost, pitch, rind, and shroud together.
# Nights 14 and 15 bring glass moths. Night 15 sends glass, web, frost, pitch, rind, and shroud together.
# Nights 16 and 17 bring scale moths. Night 17 sends scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 18 and 19 bring mail moths. Night 19 sends mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 20 and 21 bring hide moths. Night 21 sends hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 22 and 23 bring dusk moths. Night 23 sends dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 24 and 25 bring veil moths. Night 25 sends veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 26 and 27 bring pall moths. Night 27 sends pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 28 and 29 bring gloom moths. Night 29 sends gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 30 and 31 bring murk moths. Night 31 sends murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 32 and 33 bring dread moths. Night 33 sends dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 34 and 35 bring woe moths. Night 34 is woe alone. Night 35 sends woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 36 and 37 bring blight moths. Night 36 is blight alone. Night 37 sends blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 38 and 39 bring rot moths. Night 38 is rot alone. Night 39 sends rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 40 and 41 bring mildew moths. Night 40 is mildew alone. Night 41 sends mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 42 and 43 bring rust moths. Night 42 is rust alone. Night 43 sends rust, mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 44 and 45 bring scab moths. Night 44 is scab alone. Night 45 sends scab, rust, mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, rind, and shroud together.
# Nights 46 and 47 bring spot moths. Night 46 is spot alone. Night 47 sends spot together with every Blotch lock. The moth count stays 16; spot is a lock on every one of those moths.
# Nights 48 and 49 bring scald moths. Night 48 is scald alone. Night 49 sends scald together with every Scorch lock. The moth count stays 16; scald is a lock on every one of those moths.
# Nights 50 and 51 bring blister moths. Night 50 is blister alone. Night 51 sends blister together with every Sear lock. The moth count stays 16; blister is a lock on every one of those moths.
# Nights 52 and 53 bring char moths. Night 52 is char alone. Night 53 sends char together with every Weal lock. The moth count stays 16; char is a lock on every one of those moths.
# Nights 54 and 55 bring scorch moths. Night 54 is scorch alone. Night 55 sends scorch together with every Singe lock. The moth count stays 16; scorch is a lock on every one of those moths. Night 47 stays named Scorch and carries no scorch.
# Nights 56 and 57 bring sear moths. Night 56 is sear alone. Night 57 sends sear together with every Cinder lock. The moth count stays 16; sear is a lock on every one of those moths. Night 49 stays named Sear and carries no sear, so night 56 is named Parch.
# Nights 58 and 59 bring singe moths. Night 58 is singe alone. Night 59 sends singe together with every Ember lock. The moth count stays 16; singe is a lock on every one of those moths. Night 53 stays named Singe and carries no singe. Night 5 stays named Ash, so night 58 is named Soot.
# shroud_every / rind_every / pitch_every / frost_every / web_every / glass_every / scale_every / mail_every / hide_every / dusk_every / veil_every / pall_every / gloom_every / murk_every / dread_every / woe_every / blight_every / rot_every / mildew_every / rust_every / scab_every / spot_every / scald_every / blister_every / char_every / scorch_every / sear_every / singe_every / brand_every / scathe_every / cauter_every / blain_every / scurf_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included.
# Nights 1–21 omit dusk_every; a missing key spawns no dusk.
# Nights 1–23 omit veil_every; a missing key spawns no veil.
# Nights 1–25 omit pall_every; a missing key spawns no pall.
# Nights 1–27 omit gloom_every; a missing key spawns no gloom.
# Nights 1–29 omit murk_every; a missing key spawns no murk. Night 29 is still Cope and carries no murk.
# Nights 1–31 omit dread_every; a missing key spawns no dread. Night 31 is still Fell and carries no dread.
# Nights 1–33 omit woe_every; a missing key spawns no woe. Night 32 is still Dread and carries no woe. Night 33 is still Bane and carries no woe.
# Nights 1–35 omit blight_every; a missing key spawns no blight. Night 33 is still Bane and carries no blight. Night 34 is still Woe and carries no blight. Night 35 is still Hex and carries no blight.
# Nights 1–37 omit rot_every; a missing key spawns no rot. Night 36 is still Gall and carries no rot. Night 37 is still Canker and carries no rot.
# Nights 1–39 omit mildew_every; a missing key spawns no mildew. Night 36 is still Gall and carries no mildew. Night 37 is still Canker and carries no mildew. Night 38 is still Rot and carries no mildew. Night 39 is still Smut and carries no mildew.
# Nights 1–41 omit rust_every; a missing key spawns no rust. Night 40 is still Mildew and carries no rust. Night 41 is still Ergot and carries no rust.
# Nights 1–43 omit scab_every; a missing key spawns no scab. Night 42 is still Rust and carries no scab. Night 43 is still Brand and carries no scab.
# Nights 1–45 omit spot_every; a missing key spawns no spot. Night 44 is still Scab and carries no spot. Night 45 is still Blotch and carries no spot.
# Nights 1–47 omit scald_every; a missing key spawns no scald. Night 46 is still Spot and carries no scald. Night 47 is still Scorch and carries no scald.
# Nights 1–49 omit blister_every; a missing key spawns no blister. Night 48 is still Scald and carries no blister. Night 49 is still Sear and carries no blister.
# Nights 1–51 omit char_every; a missing key spawns no char. Night 50 is still Blister and carries no char. Night 51 is still Weal and carries no char.
# Nights 1–53 omit scorch_every; a missing key spawns no scorch. Night 47 is still Scorch and carries no scorch. Night 52 is still Char and carries no scorch. Night 53 is still Singe and carries no scorch.
# Nights 1–55 omit sear_every; a missing key spawns no sear. Night 49 is still Sear and carries no sear. Night 54 is still Scorch and keeps scorch. Night 55 is still Cinder, keeps scorch, and carries no sear.
# Nights 1–57 omit singe_every; a missing key spawns no singe. Night 5 is still Ash and carries no singe. Night 53 is still Singe and carries no singe. Night 56 is still Parch and keeps sear. Night 57 is still Ember and carries no singe. Night 55 is still Cinder, keeps scorch, and carries no sear and no singe.
# Nights 1–59 omit brand_every; a missing key spawns no brand. Night 43 is still named Brand and carries no brand lock. Night 58 is still Soot and keeps singe. Night 59 is still Coal, keeps singe, and carries no brand. Night 29 is still Cope and carries no singe.
# Nights 1–61 omit scathe_every; a missing key spawns no scathe. Night 60 stays Flake and keeps brand with no scathe. Night 61 stays Slag, keeps brand, and carries no scathe. Night 58 stays Soot. Night 59 stays Coal. Night 43 stays named Brand and carries no brand lock.
# Nights 1–63 omit cauter_every; a missing key spawns no cauter. Night 62 stays Clinker and keeps scathe with no cauter. Night 63 stays Dross, keeps scathe, and carries no cauter. Night 60 stays Flake. Night 61 stays Slag. Night 43 stays named Brand and carries no brand lock.
# Nights 1–65 omit blain_every; a missing key spawns no blain. Night 64 stays Skim and keeps cauter with no blain. Night 65 stays Sinter, keeps cauter, and carries no blain. Night 62 stays Clinker. Night 63 stays Dross. Night 16 stays named Scale. Night 43 stays named Brand and carries no brand lock.
# Nights 1–67 omit scurf_every; a missing key spawns no scurf. Night 66 stays Grit and keeps blain with no scurf. Night 67 stays Chaff, keeps blain, and carries no scurf. Night 64 stays Skim. Night 65 stays Sinter. Night 16 stays named Scale. Night 43 stays named Brand and carries no brand lock.
# Nights 70 and 71 bring smut moths. Night 70 is smut alone. Night 71 sends smut together with every Draff lock. The moth count stays 16; smut is a lock on every one of those moths. Night 39 stays named Smut and carries no smut lock.
# shroud_every / rind_every / pitch_every / frost_every / web_every / glass_every / scale_every / mail_every / hide_every / dusk_every / veil_every / pall_every / gloom_every / murk_every / dread_every / woe_every / blight_every / rot_every / mildew_every / rust_every / scab_every / spot_every / scald_every / blister_every / char_every / scorch_every / sear_every / singe_every / brand_every / scathe_every / cauter_every / blain_every / scurf_every / smut_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included.
# Nights 1–69 omit smut_every; a missing key spawns no smut. Night 39 stays named Smut and carries no smut lock. Night 68 stays Lees and carries no smut. Night 69 stays Draff, keeps scurf, and carries no smut. Night 66 stays Grit. Night 67 stays Chaff. Night 64 stays Skim. Night 65 stays Sinter. Night 16 stays named Scale. Night 43 stays named Brand and carries no brand lock.
# Nights 72 and 73 bring bunt moths. Night 72 is bunt alone. Night 73 sends bunt together with every Marc lock. The moth count stays 16; bunt is a lock on every one of those moths.
# shroud_every / rind_every / pitch_every / frost_every / web_every / glass_every / scale_every / mail_every / hide_every / dusk_every / veil_every / pall_every / gloom_every / murk_every / dread_every / woe_every / blight_every / rot_every / mildew_every / rust_every / scab_every / spot_every / scald_every / blister_every / char_every / scorch_every / sear_every / singe_every / brand_every / scathe_every / cauter_every / blain_every / scurf_every / smut_every / bunt_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included.
# Nights 1–71 omit bunt_every; a missing key spawns no bunt. Night 70 stays Husk and carries no bunt. Night 71 stays Marc, keeps smut, and carries no bunt. Night 68 stays Lees. Night 69 stays Draff. Night 39 stays named Smut and carries no smut lock. Night 16 stays named Scale. Night 43 stays named Brand and carries no brand lock.
# Nights 74 and 75 bring ergot moths. Night 74 is ergot alone. Night 75 sends ergot together with every Trub lock. The moth count stays 16; ergot is a lock on every one of those moths.
# shroud_every / rind_every / pitch_every / frost_every / web_every / glass_every / scale_every / mail_every / hide_every / dusk_every / veil_every / pall_every / gloom_every / murk_every / dread_every / woe_every / blight_every / rot_every / mildew_every / rust_every / scab_every / spot_every / scald_every / blister_every / char_every / scorch_every / sear_every / singe_every / brand_every / scathe_every / cauter_every / blain_every / scurf_every / smut_every / bunt_every / ergot_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included.
# Nights 1–73 omit ergot_every; a missing key spawns no ergot. Night 72 stays Bran and carries no ergot. Night 73 stays Trub, keeps bunt, and carries no ergot. Night 41 stays named Ergot and carries no ergot lock. Night 70 stays Husk. Night 71 stays Marc. Night 39 stays named Smut and carries no smut lock. Night 16 stays named Scale. Night 43 stays named Brand and carries no brand lock.
# Nights 76 and 77 bring canker moths. Night 76 is canker alone. Night 77 sends canker together with every Wort lock. The moth count stays 16; canker is a lock on every one of those moths.
# shroud_every / rind_every / pitch_every / frost_every / web_every / glass_every / scale_every / mail_every / hide_every / dusk_every / veil_every / pall_every / gloom_every / murk_every / dread_every / woe_every / blight_every / rot_every / mildew_every / rust_every / scab_every / spot_every / scald_every / blister_every / char_every / scorch_every / sear_every / singe_every / brand_every / scathe_every / cauter_every / blain_every / scurf_every / smut_every / bunt_every / ergot_every / canker_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included.
# Nights 1–75 omit canker_every; a missing key spawns no canker. Night 72 stays Bran and carries no canker. Night 73 stays Trub, keeps bunt, and carries no canker. Night 74 stays Grist and carries no canker. Night 75 stays Wort, keeps ergot, and carries no canker. Night 37 stays named Canker and carries no canker lock. Night 41 stays named Ergot and carries no ergot lock.
# Nights 78 and 79 bring wilt moths. Night 78 is wilt alone. Night 79 sends wilt together with every Sparge lock. The moth count stays 16; wilt is a lock on every one of those moths.
# Nights 80 and 81 bring curl moths. Night 80 is curl alone. Night 81 sends curl together with every Hop lock. The moth count stays 16; curl is a lock on every one of those moths.
# wilt_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing wilt_every spawns no wilt.
# curl_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing curl_every spawns no curl.
# Nights 82 and 83 bring mosaic moths. Night 82 is mosaic alone. Night 83 sends mosaic together with every Condition lock. The moth count stays 16; mosaic is a lock on every one of those moths.
# mosaic_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing mosaic_every spawns no mosaic.
# Nights 1–81 omit mosaic_every; a missing key spawns no mosaic. Night 80 stays Ferment, keeps curl, and carries no mosaic. Night 81 stays Condition, keeps curl, and carries no mosaic. Night 72 stays Bran and carries no mosaic. Night 73 stays Trub and carries no mosaic.
# Nights 84 and 85 bring yellows moths. Night 84 is yellows alone. Night 85 sends yellows together with every Keg lock. The moth count stays 16; yellows is a lock on every one of those moths.
# yellows_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing yellows_every spawns no yellows.
# Nights 1–83 omit yellows_every; a missing key spawns no yellows. Night 82 stays Lager, keeps mosaic, and carries no yellows. Night 83 stays Keg, keeps mosaic, and carries no yellows. Night 72 stays Bran and carries no yellows. Night 73 stays Trub and carries no yellows.
# Nights 86 and 87 bring mold moths. Night 86 is mold alone. Night 87 sends mold together with every Cask lock. The moth count stays 16; mold is a lock on every one of those moths.
# mold_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing mold_every spawns no mold.
# Nights 1–85 omit mold_every; a missing key spawns no mold. Nights 1–87 omit anthracnose_every; a missing key spawns no anthracnose. Nights 1–89 omit botrytis_every; a missing key spawns no botrytis. Nights 1–91 omit monilia_every; a missing key spawns no monilia. Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 84 stays Bottle, keeps yellows, and carries no mold. Night 85 stays Cask, keeps yellows, and carries no mold. Night 72 stays Bran and carries no mold. Night 73 stays Trub and carries no mold.
# Nights 88 and 89 bring anthracnose moths. Night 88 is anthracnose alone. Night 89 sends anthracnose together with every Kilderkin lock. The moth count stays 16; anthracnose is a lock on every one of those moths.
# anthracnose_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing anthracnose_every spawns no anthracnose.
# Nights 1–87 omit anthracnose_every; a missing key spawns no anthracnose. Nights 1–89 omit botrytis_every; a missing key spawns no botrytis. Nights 1–91 omit monilia_every; a missing key spawns no monilia. Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 86 stays Firkin, keeps mold, and carries no anthracnose. Night 87 stays Kilderkin, keeps mold, and carries no anthracnose. Night 72 stays Bran and carries no anthracnose. Night 73 stays Trub and carries no anthracnose.
# Nights 90 and 91 bring botrytis moths. Night 90 is botrytis alone. Night 91 sends botrytis together with every Hogshead lock. The moth count stays 16; botrytis is a lock on every one of those moths.
# botrytis_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing botrytis_every spawns no botrytis.
# Nights 1–89 omit botrytis_every; a missing key spawns no botrytis. Nights 1–91 omit monilia_every; a missing key spawns no monilia. Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 88 stays Barrel, keeps anthracnose, and carries no botrytis. Night 89 stays Hogshead, keeps anthracnose, and carries no botrytis. Night 72 stays Bran and carries no botrytis. Night 73 stays Trub and carries no botrytis.
# monilia_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing monilia_every spawns no monilia.
# Nights 1–91 omit monilia_every; a missing key spawns no monilia. Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 90 stays Puncheon, keeps botrytis, and carries no monilia. Night 91 stays Butt, keeps botrytis, and carries no monilia. Night 72 stays Bran and carries no monilia. Night 73 stays Trub and carries no monilia.
# gummosis_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing gummosis_every spawns no gummosis.
# Nights 1–93 omit gummosis_every; a missing key spawns no gummosis. Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 92 stays Pipe, keeps monilia, and carries no gummosis. Night 93 stays Leaguer, keeps monilia, and carries no gummosis. Night 72 stays Bran and carries no gummosis. Night 73 stays Trub and carries no gummosis.
# chlorosis_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing chlorosis_every spawns no chlorosis.
# Nights 1–95 omit chlorosis_every; a missing key spawns no chlorosis. Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 94 stays Tonneau, keeps gummosis, and carries no chlorosis. Night 95 stays Fuder, keeps gummosis, and carries no chlorosis. Night 72 stays Bran and carries no chlorosis. Night 73 stays Trub and carries no chlorosis.
# necrosis_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing necrosis_every spawns no necrosis.
# Nights 1–97 omit necrosis_every; a missing key spawns no necrosis. Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 96 stays Foudre, keeps chlorosis, and carries no necrosis. Night 97 stays Dolium, keeps chlorosis, and carries no necrosis. Night 72 stays Bran and carries no necrosis. Night 73 stays Trub and carries no necrosis.
# dieback_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing dieback_every spawns no dieback.
# Nights 1–99 omit dieback_every; a missing key spawns no dieback. Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 98 stays Pithos, keeps necrosis, and carries no dieback. Night 99 stays Qvevri, keeps necrosis, and carries no dieback. Night 72 stays Bran and carries no dieback. Night 73 stays Trub and carries no dieback.
# mottle_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing mottle_every spawns no mottle.
# mummy_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing mummy_every spawns no mummy.
# silverleaf_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing silverleaf_every spawns no silverleaf.
# blotch_every 0: none. 1: every spawn. N: every Nth spawn, the Nth included. A missing blotch_every spawns no blotch.
# Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 106 stays Terrine, keeps silverleaf, and carries no blotch. Night 107 stays Tian, keeps silverleaf, and carries no blotch. Night 72 stays Bran and carries no blotch. Night 73 stays Trub and carries no blotch.
# Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 104 stays Kame, keeps mummy, and carries no silverleaf. Night 105 stays Tapayan, keeps mummy, and carries no silverleaf. Night 72 stays Bran and carries no silverleaf. Night 73 stays Trub and carries no silverleaf.
# Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 102 stays Khum, keeps mottle, and carries no mummy. Night 103 stays Onggi, keeps mottle, and carries no mummy. Night 72 stays Bran and carries no mummy. Night 73 stays Trub and carries no mummy.
# Nights 1–101 omit mottle_every; a missing key spawns no mottle. Nights 1–103 omit mummy_every; a missing key spawns no mummy. Nights 1–105 omit silverleaf_every; a missing key spawns no silverleaf. Nights 1–107 omit blotch_every; a missing key spawns no blotch. Night 100 stays Karas, keeps dieback, and carries no mottle. Night 101 stays Tinaja, keeps dieback, and carries no mottle. Night 72 stays Bran and carries no mottle. Night 73 stays Trub and carries no mottle.
# Nights 1–77 omit wilt_every; a missing key spawns no wilt. Night 72 stays Bran and carries no wilt. Night 73 stays Trub and carries no wilt. Night 74 stays Grist and carries no wilt. Night 75 stays Wort and carries no wilt. Night 76 stays Mash and carries no wilt. Night 77 stays Sparge, keeps canker, and carries no wilt. Night 37 stays named Canker and carries no canker lock.
const WAVES := [
	{"count": 8, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": ""},
	{"count": 12, "interval": 66, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": ""},
	{"count": 22, "interval": 60, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": ""},
	{"count": 8, "interval": 78, "shroud_every": 1, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Shroud"},
	{"count": 16, "interval": 54, "shroud_every": 2, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Ash"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 1, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Rind"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Gall"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 1, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Pitch"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Tar"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 1, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Frost"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Rime"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 1, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Web"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Snare"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 1, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Glass"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 0, "mail_every": 0, "hide_every": 0, "name": "Pane"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 1, "mail_every": 0, "hide_every": 0, "name": "Scale"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 0, "hide_every": 0, "name": "Plate"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 1, "hide_every": 0, "name": "Mail"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 0, "name": "Armor"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 1, "name": "Hide"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "name": "Coat"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 1, "name": "Dusk"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "name": "Dim"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 1, "name": "Veil"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "name": "Mask"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 1, "name": "Pall"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "name": "Mantle"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 1, "name": "Gloom"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "name": "Cope"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 1, "name": "Murk"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "name": "Fell"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 1, "name": "Dread"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "name": "Bane"},
	{"count": 10, "interval": 72, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 1, "name": "Woe"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "name": "Hex"},
	{"count": 10, "interval": 78, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 1, "name": "Gall"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "name": "Canker"},
	{"count": 10, "interval": 84, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 1, "mildew_every": 0, "name": "Rot"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 0, "name": "Smut"},
	{"count": 10, "interval": 90, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 1, "rust_every": 0, "name": "Mildew"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 0, "name": "Ergot"},
	{"count": 10, "interval": 96, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 1, "name": "Rust"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "name": "Brand"},
	{"count": 10, "interval": 102, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 1, "name": "Scab"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "name": "Blotch"},
	{"count": 10, "interval": 108, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 1, "name": "Spot"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "name": "Scorch"},
	{"count": 10, "interval": 114, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 1, "name": "Scald"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "name": "Sear"},
	{"count": 10, "interval": 120, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 1, "name": "Blister"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "name": "Weal"},
	{"count": 10, "interval": 126, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 1, "name": "Char"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "name": "Singe"},
	{"count": 10, "interval": 132, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 1, "name": "Scorch"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "name": "Cinder"},
	{"count": 10, "interval": 138, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 1, "name": "Parch"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "name": "Ember"},
	{"count": 10, "interval": 144, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 1, "brand_every": 0, "name": "Soot"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 0, "name": "Coal"},
	{"count": 10, "interval": 150, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 1, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "name": "Flake"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "name": "Slag"},
	{"count": 10, "interval": 156, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 1, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "name": "Clinker"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "name": "Dross"},
	{"count": 10, "interval": 162, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 1, "blain_every": 0, "scurf_every": 0, "name": "Skim"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 0, "scurf_every": 0, "name": "Sinter"},
	{"count": 10, "interval": 168, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 1, "scurf_every": 0, "name": "Grit"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 0, "name": "Chaff"},
	{"count": 10, "interval": 174, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 1, "smut_every": 0, "name": "Lees"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 0, "name": "Draff"},
	{"count": 10, "interval": 180, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 1, "bunt_every": 0, "name": "Husk"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 0, "name": "Marc"},
	{"count": 10, "interval": 186, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 1, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Bran"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Trub"},
	{"count": 10, "interval": 192, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 1, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Grist"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Wort"},
	{"count": 10, "interval": 198, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 1, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Mash"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Sparge"},
	{"count": 10, "interval": 204, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 1, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Boil"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Hop"},
	{"count": 10, "interval": 210, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 1, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Ferment"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Condition"},
	{"count": 10, "interval": 216, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 1, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Lager"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Keg"},
	{"count": 10, "interval": 222, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 1, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Bottle"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Cask"},
	{"count": 10, "interval": 228, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 1, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Firkin"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Kilderkin"},
	{"count": 10, "interval": 234, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 1, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Barrel"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Hogshead"},
	{"count": 10, "interval": 240, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 1, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Puncheon"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Butt"},
	{"count": 10, "interval": 246, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 1, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Pipe"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Leaguer"},
	{"count": 10, "interval": 252, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 1, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Tonneau"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Fuder"},
	{"count": 10, "interval": 258, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 1, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Foudre"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Dolium"},
	{"count": 10, "interval": 264, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 1, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Pithos"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Qvevri"},
	{"count": 10, "interval": 270, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 1, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Karas"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 1, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Tinaja"},
	{"count": 10, "interval": 276, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 1, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Khum"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 1, "mottle_every": 1, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 0, "name": "Onggi"},
	{"count": 10, "interval": 282, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 1, "silverleaf_every": 0, "blotch_every": 0, "name": "Kame"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 1, "mottle_every": 1, "mummy_every": 1, "silverleaf_every": 0, "blotch_every": 0, "name": "Tapayan"},
	{"count": 10, "interval": 288, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 1, "blotch_every": 0, "name": "Terrine"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 1, "mottle_every": 1, "mummy_every": 1, "silverleaf_every": 1, "blotch_every": 0, "name": "Tian"},
	{"count": 10, "interval": 294, "shroud_every": 0, "rind_every": 0, "pitch_every": 0, "frost_every": 0, "web_every": 0, "glass_every": 0, "scale_every": 0, "mail_every": 0, "hide_every": 0, "dusk_every": 0, "veil_every": 0, "pall_every": 0, "gloom_every": 0, "murk_every": 0, "dread_every": 0, "woe_every": 0, "blight_every": 0, "rot_every": 0, "mildew_every": 0, "rust_every": 0, "scab_every": 0, "spot_every": 0, "scald_every": 0, "blister_every": 0, "char_every": 0, "scorch_every": 0, "sear_every": 0, "singe_every": 0, "brand_every": 0, "scathe_every": 0, "cauter_every": 0, "blain_every": 0, "scurf_every": 0, "smut_every": 0, "bunt_every": 0, "ergot_every": 0, "canker_every": 0, "wilt_every": 0, "curl_every": 0, "mosaic_every": 0, "yellows_every": 0, "mold_every": 0, "anthracnose_every": 0, "botrytis_every": 0, "monilia_every": 0, "gummosis_every": 0, "chlorosis_every": 0, "necrosis_every": 0, "dieback_every": 0, "mottle_every": 0, "mummy_every": 0, "silverleaf_every": 0, "blotch_every": 1, "name": "Uruli"},
	{"count": 16, "interval": 60, "shroud_every": 2, "rind_every": 1, "pitch_every": 1, "frost_every": 1, "web_every": 1, "glass_every": 1, "scale_every": 1, "mail_every": 1, "hide_every": 1, "dusk_every": 1, "veil_every": 1, "pall_every": 1, "gloom_every": 1, "murk_every": 1, "dread_every": 1, "woe_every": 1, "blight_every": 1, "rot_every": 1, "mildew_every": 1, "rust_every": 1, "scab_every": 1, "spot_every": 1, "scald_every": 1, "blister_every": 1, "char_every": 1, "scorch_every": 1, "sear_every": 1, "singe_every": 1, "brand_every": 1, "scathe_every": 1, "cauter_every": 1, "blain_every": 1, "scurf_every": 1, "smut_every": 1, "bunt_every": 1, "ergot_every": 1, "canker_every": 1, "wilt_every": 1, "curl_every": 1, "mosaic_every": 1, "yellows_every": 1, "mold_every": 1, "anthracnose_every": 1, "botrytis_every": 1, "monilia_every": 1, "gummosis_every": 1, "chlorosis_every": 1, "necrosis_every": 1, "dieback_every": 1, "mottle_every": 1, "mummy_every": 1, "silverleaf_every": 1, "blotch_every": 1, "name": "Wok"},
]


class Command:
	var move_x: int = 0
	var move_y: int = 0
	var plant_kind: int = -1
	var tile: Vector2i = Vector2i(-1, -1)


class Plant:
	var alive: bool = true
	var kind: int = 0
	var cell: Vector2i = Vector2i.ZERO
	var pos: Vector2 = Vector2.ZERO
	var damage: int = 0
	var fire_ticks: int = 1
	var cooldown: int = 0
	var light_radius: float = 0.0
	var weapon_range: float = 0.0
	var projectile_speed: float = 0.0
	var slow_factor: float = 1.0
	var slow_ticks: int = 0
	var splash_radius: float = 0.0
	var burns_shroud: bool = false
	var cracks_rind: bool = false
	var melts_pitch: bool = false
	var thaws_frost: bool = false
	var cuts_web: bool = false
	var cracks_glass: bool = false
	var strips_scale: bool = false
	var cracks_mail: bool = false
	var splits_hide: bool = false
	var shades_dusk: bool = false
	var cowls_veil: bool = false
	var hoods_pall: bool = false
	var cloaks_gloom: bool = false
	var capes_murk: bool = false
	var shawls_dread: bool = false
	var stoles_woe: bool = false
	var mantles_blight: bool = false
	var tippets_rot: bool = false
	var wimples_mildew: bool = false
	var albs_rust: bool = false
	var amices_scab: bool = false
	var orphreys_spot: bool = false
	var maniples_scald: bool = false
	var chasubles_blister: bool = false
	var dalmatics_char: bool = false
	var tunicles_scorch: bool = false
	var rochets_sear: bool = false
	var copes_singe: bool = false
	var surplices_brand: bool = false
	var cottas_scathe: bool = false
	var chimeres_cauter: bool = false
	var mozzettas_blain: bool = false
	var birettas_scurf: bool = false
	var zucchettos_smut: bool = false
	var cinctures_bunt: bool = false
	var vimpas_ergot: bool = false
	var sudariums_canker: bool = false
	var fanons_wilt: bool = false
	var orales_curl: bool = false
	var humerals_mosaic: bool = false
	var apparels_yellows: bool = false
	var rationals_mold: bool = false
	var almuces_anthracnose: bool = false
	var gremials_botrytis: bool = false
	var buskins_monilia: bool = false
	var mitres_gummosis: bool = false
	var sandals_chlorosis: bool = false
	var gloves_necrosis: bool = false
	var morses_dieback: bool = false
	var cassocks_mottle: bool = false
	var girdles_mummy: bool = false
	var faldas_silverleaf: bool = false
	var gaiters_blotch: bool = false
	var casts_light: bool = true


class Pest:
	var id: int = 0
	var pos: Vector2 = Vector2.ZERO
	var hp: int = 0
	var alive: bool = true
	var hidden: bool = true
	var shrouded: bool = false
	var rinded: bool = false
	var pitched: bool = false
	var frosted: bool = false
	var webbed: bool = false
	var glassed: bool = false
	var scaled: bool = false
	var mailed: bool = false
	var hided: bool = false
	var dusked: bool = false
	var veiled: bool = false
	var palled: bool = false
	var gloomed: bool = false
	var murked: bool = false
	var dreaded: bool = false
	var woed: bool = false
	var blighted: bool = false
	var rotted: bool = false
	var mildewed: bool = false
	var rusted: bool = false
	var scabbed: bool = false
	var spotted: bool = false
	var scalded: bool = false
	var blistered: bool = false
	var charred: bool = false
	var scorched: bool = false
	var seared: bool = false
	var singed: bool = false
	var branded: bool = false
	var scathed: bool = false
	var cautered: bool = false
	var blained: bool = false
	var scurfed: bool = false
	var smutted: bool = false
	var bunted: bool = false
	var ergoted: bool = false
	var cankered: bool = false
	var wilted: bool = false
	var curled: bool = false
	var mosaicked: bool = false
	var yellowsed: bool = false
	var molded: bool = false
	var anthracnosed: bool = false
	var botrytised: bool = false
	var moniliaed: bool = false
	var gummosised: bool = false
	var chlorosised: bool = false
	var necrosised: bool = false
	var diebacked: bool = false
	var mottled: bool = false
	var mummyed: bool = false
	var silverleafed: bool = false
	var blotched: bool = false
	var speed: float = 0.0
	var slow_factor: float = 1.0
	var slow_ticks: int = 0


class Projectile:
	var alive: bool = true
	var kind: int = 0
	var pos: Vector2 = Vector2.ZERO
	var dir: Vector2 = Vector2.RIGHT
	var speed: float = 0.0
	var damage: int = 0
	var target_id: int = -1
	var life: int = 0
	var splash_radius: float = 0.0
	var slow_factor: float = 1.0
	var slow_ticks: int = 0


var run_seed: int = 1
var tick: int = 0
var phase: int = PHASE_PLANT
var phase_ticks: int = 0
var wave: int = 0
var outcome: int = OUTCOME_RUNNING
var seeds: int = START_SEEDS
var player_hp: int = PLAYER_HP
var player_pos: Vector2 = Vector2.ZERO
var hurt_ticks: int = 0
var spawns_left: int = 0
var spawn_wait: int = 0
var spawn_interval: int = 0
var shots_fired: int = 0
var shrouds_spawned: int = 0
var shrouds_killed: int = 0
var rinds_spawned: int = 0
var rinds_killed: int = 0
var pitches_spawned: int = 0
var pitches_killed: int = 0
var frosts_spawned: int = 0
var frosts_killed: int = 0
var webs_spawned: int = 0
var webs_killed: int = 0
var glasses_spawned: int = 0
var glasses_killed: int = 0
var scales_spawned: int = 0
var scales_killed: int = 0
var mails_spawned: int = 0
var mails_killed: int = 0
var hides_spawned: int = 0
var hides_killed: int = 0
var dusks_spawned: int = 0
var dusks_killed: int = 0
var veils_spawned: int = 0
var veils_killed: int = 0
var palls_spawned: int = 0
var palls_killed: int = 0
var glooms_spawned: int = 0
var glooms_killed: int = 0
var murks_spawned: int = 0
var murks_killed: int = 0
var dreads_spawned: int = 0
var dreads_killed: int = 0
var woes_spawned: int = 0
var woes_killed: int = 0
var blights_spawned: int = 0
var blights_killed: int = 0
var rots_spawned: int = 0
var rots_killed: int = 0
var mildews_spawned: int = 0
var mildews_killed: int = 0
var rusts_spawned: int = 0
var rusts_killed: int = 0
var scabs_spawned: int = 0
var scabs_killed: int = 0
var spots_spawned: int = 0
var spots_killed: int = 0
var scalds_spawned: int = 0
var scalds_killed: int = 0
var blisters_spawned: int = 0
var blisters_killed: int = 0
var chars_spawned: int = 0
var chars_killed: int = 0
var scorches_spawned: int = 0
var scorches_killed: int = 0
var sears_spawned: int = 0
var sears_killed: int = 0
var singes_spawned: int = 0
var singes_killed: int = 0
var brands_spawned: int = 0
var brands_killed: int = 0
var scathes_spawned: int = 0
var scathes_killed: int = 0
var cauters_spawned: int = 0
var cauters_killed: int = 0
var blains_spawned: int = 0
var blains_killed: int = 0
var scurfs_spawned: int = 0
var scurfs_killed: int = 0
var smuts_spawned: int = 0
var smuts_killed: int = 0
var bunts_spawned: int = 0
var bunts_killed: int = 0
var ergots_spawned: int = 0
var ergots_killed: int = 0
var cankers_spawned: int = 0
var cankers_killed: int = 0
var wilts_spawned: int = 0
var wilts_killed: int = 0
var curls_spawned: int = 0
var curls_killed: int = 0
var mosaics_spawned: int = 0
var mosaics_killed: int = 0
var yellows_spawned: int = 0
var yellows_killed: int = 0
var molds_spawned: int = 0
var molds_killed: int = 0
var anthracnoses_spawned: int = 0
var anthracnoses_killed: int = 0
var botrytises_spawned: int = 0
var botrytises_killed: int = 0
var monilias_spawned: int = 0
var monilias_killed: int = 0
var gummosises_spawned: int = 0
var gummosises_killed: int = 0
var chlorosises_spawned: int = 0
var chlorosises_killed: int = 0
var necrosises_spawned: int = 0
var necrosises_killed: int = 0
var diebacks_spawned: int = 0
var diebacks_killed: int = 0
var mottles_spawned: int = 0
var mottles_killed: int = 0
var mummys_spawned: int = 0
var mummys_killed: int = 0
var silverleafs_spawned: int = 0
var silverleafs_killed: int = 0
var blotches_spawned: int = 0
var blotches_killed: int = 0
var plants: Array = []
var pests: Array = []
var projectiles: Array = []
var events: Array = []

var _rng := RandomNumberGenerator.new()
var _next_pest_id: int = 1


func _init(start_seed: int = 1) -> void:
	run_seed = start_seed
	_rng.seed = start_seed
	player_pos = tile_center(START_CELL.x, START_CELL.y)
	player_hp = PLAYER_HP
	seeds = START_SEEDS
	phase = PHASE_PLANT
	outcome = OUTCOME_RUNNING


func step(cmd: Command) -> void:
	if outcome != OUTCOME_RUNNING:
		return
	events.clear()
	tick += 1
	var started_wave := false
	if phase == PHASE_PLANT:
		_try_plant(cmd)
		phase_ticks += 1
		if phase_ticks >= PLANT_TICKS:
			_begin_wave()
			started_wave = true
	if phase == PHASE_WAVE and not started_wave:
		_move_player(cmd)
		_wave_spawns()
	_move_pests()
	_refresh_visibility()
	_plants_fire()
	_move_projectiles()
	_contact()
	if outcome == OUTCOME_RUNNING and phase == PHASE_WAVE and not started_wave:
		_maybe_end_wave()
	_cull()


func tile_center(tx: int, ty: int) -> Vector2:
	return Vector2((float(tx) + 0.5) * TILE, (float(ty) + 0.5) * TILE)


func cell_of(pos: Vector2) -> Vector2i:
	var tx := clampi(floori(pos.x / TILE), 0, MAP_W - 1)
	var ty := clampi(floori(pos.y / TILE), 0, MAP_H - 1)
	return Vector2i(tx, ty)


func tile_lit(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false)


func tile_burns_shroud(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, true, false, false, false, false, false, false, false, false, false)


func tile_cracks_rind(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, true, false, false, false, false, false, false, false, false)


func tile_melts_pitch(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, true, false, false, false, false, false, false, false)


func tile_thaws_frost(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, true, false, false, false, false, false, false)


func tile_cuts_web(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, true, false, false, false, false, false)


func tile_cracks_glass(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, true, false, false, false, false)


func tile_strips_scale(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, true, false, false, false)


func tile_cracks_mail(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, true, false, false)


func tile_splits_hide(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, true, false)


func tile_shades_dusk(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, true)


func tile_cowls_veil(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, true)


func tile_hoods_pall(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_cloaks_gloom(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_capes_murk(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_shawls_dread(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_stoles_woe(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_mantles_blight(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_tippets_rot(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_wimples_mildew(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_albs_rust(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_amices_scab(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_orphreys_spot(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_maniples_scald(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_chasubles_blister(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_dalmatics_char(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_tunicles_scorch(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_rochets_sear(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_copes_singe(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_surplices_brand(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_cottas_scathe(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_chimeres_cauter(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_mozzettas_blain(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_birettas_scurf(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)


func tile_zucchettos_smut(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
func tile_cinctures_bunt(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
func tile_vimpas_ergot(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
func tile_sudariums_canker(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
func tile_orales_curl(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_humerals_mosaic(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_apparels_yellows(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_rationals_mold(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_almuces_anthracnose(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_girdles_mummy(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_faldas_silverleaf(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_gaiters_blotch(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_cassocks_mottle(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_morses_dieback(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_gloves_necrosis(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_sandals_chlorosis(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_mitres_gummosis(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_buskins_monilia(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)

func tile_gremials_botrytis(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)








func tile_fanons_wilt(tx: int, ty: int) -> bool:
	return _tile_in_light(tx, ty, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)








func _tile_in_light(tx: int, ty: int, shroud_only: bool, rind_only: bool, pitch_only: bool, frost_only: bool, web_only: bool, glass_only: bool, scale_only: bool, mail_only: bool, hide_only: bool, dusk_only: bool, veil_only: bool = false, pall_only: bool = false, gloom_only: bool = false, murk_only: bool = false, dread_only: bool = false, woe_only: bool = false, blight_only: bool = false, rot_only: bool = false, mildew_only: bool = false, rust_only: bool = false, scab_only: bool = false, spot_only: bool = false, scald_only: bool = false, blister_only: bool = false, char_only: bool = false, scorch_only: bool = false, sear_only: bool = false, singe_only: bool = false, brand_only: bool = false, scathe_only: bool = false, cauter_only: bool = false, blain_only: bool = false, scurf_only: bool = false, smut_only: bool = false, bunt_only: bool = false, ergot_only: bool = false, canker_only: bool = false, wilt_only: bool = false, curl_only: bool = false, mosaic_only: bool = false, yellows_only: bool = false, mold_only: bool = false, anthracnose_only: bool = false, botrytis_only: bool = false, monilia_only: bool = false, gummosis_only: bool = false, chlorosis_only: bool = false, necrosis_only: bool = false, dieback_only: bool = false, mottle_only: bool = false, mummy_only: bool = false, silverleaf_only: bool = false, blotch_only: bool = false) -> bool:
	if tx < 0 or ty < 0 or tx >= MAP_W or ty >= MAP_H:
		return false
	var rect_min := Vector2(float(tx) * TILE, float(ty) * TILE)
	var rect_max := rect_min + Vector2(TILE, TILE)
	for plant in plants:
		var grown := plant as Plant
		if not grown.alive:
			continue
		if shroud_only and not grown.burns_shroud:
			continue
		if rind_only and not grown.cracks_rind:
			continue
		if pitch_only and not grown.melts_pitch:
			continue
		if frost_only and not grown.thaws_frost:
			continue
		if web_only and not grown.cuts_web:
			continue
		if glass_only and not grown.cracks_glass:
			continue
		if scale_only and not grown.strips_scale:
			continue
		if mail_only and not grown.cracks_mail:
			continue
		if hide_only and not grown.splits_hide:
			continue
		if dusk_only and not grown.shades_dusk:
			continue
		if veil_only and not grown.cowls_veil:
			continue
		if pall_only and not grown.hoods_pall:
			continue
		if gloom_only and not grown.cloaks_gloom:
			continue
		if murk_only and not grown.capes_murk:
			continue
		if dread_only and not grown.shawls_dread:
			continue
		if woe_only and not grown.stoles_woe:
			continue
		if blight_only and not grown.mantles_blight:
			continue
		if rot_only and not grown.tippets_rot:
			continue
		if mildew_only and not grown.wimples_mildew:
			continue
		if rust_only and not grown.albs_rust:
			continue
		if scab_only and not grown.amices_scab:
			continue
		if spot_only and not grown.orphreys_spot:
			continue
		if scald_only and not grown.maniples_scald:
			continue
		if blister_only and not grown.chasubles_blister:
			continue
		if char_only and not grown.dalmatics_char:
			continue
		if scorch_only and not grown.tunicles_scorch:
			continue
		if sear_only and not grown.rochets_sear:
			continue
		if singe_only and not grown.copes_singe:
			continue
		if brand_only and not grown.surplices_brand:
			continue
		if scathe_only and not grown.cottas_scathe:
			continue
		if cauter_only and not grown.chimeres_cauter:
			continue
		if blain_only and not grown.mozzettas_blain:
			continue
		if scurf_only and not grown.birettas_scurf:
			continue
		if smut_only and not grown.zucchettos_smut:
			continue
		if bunt_only and not grown.cinctures_bunt:
			continue
		if ergot_only and not grown.vimpas_ergot:
			continue
		if canker_only and not grown.sudariums_canker:
			continue
		if wilt_only and not grown.fanons_wilt:
			continue
		if curl_only and not grown.orales_curl:
			continue
		if mosaic_only and not grown.humerals_mosaic:
			continue
		if yellows_only and not grown.apparels_yellows:
			continue
		if mold_only and not grown.rationals_mold:
			continue
		if anthracnose_only and not grown.almuces_anthracnose:
			continue
		if botrytis_only and not grown.gremials_botrytis:
			continue
		if monilia_only and not grown.buskins_monilia:
			continue
		if gummosis_only and not grown.mitres_gummosis:
			continue
		if chlorosis_only and not grown.sandals_chlorosis:
			continue
		if necrosis_only and not grown.gloves_necrosis:
			continue
		if dieback_only and not grown.morses_dieback:
			continue
		if mottle_only and not grown.cassocks_mottle:
			continue
		if mummy_only and not grown.girdles_mummy:
			continue
		if silverleaf_only and not grown.faldas_silverleaf:
			continue
		if blotch_only and not grown.gaiters_blotch:
			continue
		var special := shroud_only or rind_only or pitch_only or frost_only or web_only or glass_only or scale_only or mail_only or hide_only or dusk_only or veil_only or pall_only or gloom_only or murk_only or dread_only or woe_only or blight_only or rot_only or mildew_only or rust_only or scab_only or spot_only or scald_only or blister_only or char_only or scorch_only or sear_only or singe_only or brand_only or scathe_only or cauter_only or blain_only or scurf_only or smut_only or bunt_only or ergot_only or canker_only or wilt_only or curl_only or mosaic_only or yellows_only or mold_only or anthracnose_only or botrytis_only or monilia_only or gummosis_only or chlorosis_only or necrosis_only or dieback_only or mottle_only or mummy_only or silverleaf_only or blotch_only
		if not special and not grown.casts_light:
			continue
		var source: Vector2 = grown.pos
		var closest := Vector2(
			clampf(source.x, rect_min.x, rect_max.x),
			clampf(source.y, rect_min.y, rect_max.y)
		)
		if source.distance_to(closest) <= grown.light_radius:
			return true
	return false


func is_plantable(cell: Vector2i) -> bool:
	if outcome != OUTCOME_RUNNING or phase != PHASE_PLANT or seeds <= 0:
		return false
	if not _in_orchard(cell):
		return false
	return _plant_on(cell) == null


func has_plant(kind: int) -> bool:
	return plant_of_kind(kind) != null


func plant_of_kind(kind: int):
	for plant in plants:
		if (plant as Plant).alive and (plant as Plant).kind == kind:
			return plant
	return null


func pest_by_id(pest_id: int):
	for pest in pests:
		if (pest as Pest).id == pest_id:
			return pest
	return null


func living_pest_count() -> int:
	var count := 0
	for pest in pests:
		if (pest as Pest).alive:
			count += 1
	return count


func pests_remaining() -> int:
	return living_pest_count() + spawns_left


func plant_seconds_left() -> float:
	if phase != PHASE_PLANT:
		return 0.0
	return maxf(float(PLANT_TICKS - phase_ticks), 0.0) * DT


func phase_text() -> String:
	if outcome == OUTCOME_WON:
		return "The orchard holds"
	if outcome == OUTCOME_LOST:
		return "The lights went out"
	if phase == PHASE_PLANT:
		var next_wave := mini(wave + 1, WAVE_COUNT)
		return "Planting — night %d%s in %.1fs" % [next_wave, _night_suffix(next_wave), plant_seconds_left()]
	return "Night %d of %d%s — %d pests left" % [wave, WAVE_COUNT, _night_suffix(wave), pests_remaining()]


func _night_suffix(index: int) -> String:
	if index < 1 or index > WAVES.size():
		return ""
	var name := str(WAVES[index - 1].get("name", ""))
	if name == "":
		return ""
	return " (%s)" % name


## Shared entry for wave spawns and the visibility test. Does not alter damage or health.
func spawn_pest(pos: Vector2, shrouded: bool = false, rinded: bool = false, pitched: bool = false, frosted: bool = false, webbed: bool = false, glassed: bool = false, scaled: bool = false, mailed: bool = false, hided: bool = false, dusked: bool = false, veiled: bool = false, palled: bool = false, gloomed: bool = false, murked: bool = false, dreaded: bool = false, woed: bool = false, blighted: bool = false, rotted: bool = false, mildewed: bool = false, rusted: bool = false, scabbed: bool = false, spotted: bool = false, scalded: bool = false, blistered: bool = false, charred: bool = false, scorched: bool = false, seared: bool = false, singed: bool = false, branded: bool = false, scathed: bool = false, cautered: bool = false, blained: bool = false, scurfed: bool = false, smutted: bool = false, bunted: bool = false, ergoted: bool = false, cankered: bool = false, wilted: bool = false, curled: bool = false, mosaicked: bool = false, yellowsed: bool = false, molded: bool = false, anthracnosed: bool = false, botrytised: bool = false, moniliaed: bool = false, gummosised: bool = false, chlorosised: bool = false, necrosised: bool = false, diebacked: bool = false, mottled: bool = false, mummyed: bool = false, silverleafed: bool = false, blotched: bool = false):
	var pest := Pest.new()
	pest.id = _next_pest_id
	_next_pest_id += 1
	pest.pos = pos
	pest.hp = PEST_HP
	pest.alive = true
	pest.speed = PEST_SPEED
	pest.slow_factor = 1.0
	pest.slow_ticks = 0
	pest.shrouded = shrouded
	pest.rinded = rinded
	pest.pitched = pitched
	pest.frosted = frosted
	pest.webbed = webbed
	pest.glassed = glassed
	pest.scaled = scaled
	pest.mailed = mailed
	pest.hided = hided
	pest.dusked = dusked
	pest.veiled = veiled
	pest.palled = palled
	pest.gloomed = gloomed
	pest.murked = murked
	pest.dreaded = dreaded
	pest.woed = woed
	pest.blighted = blighted
	pest.rotted = rotted
	pest.mildewed = mildewed
	pest.rusted = rusted
	pest.scabbed = scabbed
	pest.spotted = spotted
	pest.scalded = scalded
	pest.blistered = blistered
	pest.charred = charred
	pest.scorched = scorched
	pest.seared = seared
	pest.singed = singed
	pest.branded = branded
	pest.scathed = scathed
	pest.cautered = cautered
	pest.blained = blained
	pest.scurfed = scurfed
	pest.smutted = smutted
	pest.bunted = bunted
	pest.ergoted = ergoted
	pest.cankered = cankered
	pest.wilted = wilted
	pest.curled = curled
	pest.mosaicked = mosaicked
	pest.yellowsed = yellowsed
	pest.molded = molded
	pest.anthracnosed = anthracnosed
	pest.botrytised = botrytised
	pest.moniliaed = moniliaed
	pest.gummosised = gummosised
	pest.chlorosised = chlorosised
	pest.necrosised = necrosised
	pest.diebacked = diebacked
	pest.mottled = mottled
	pest.mummyed = mummyed
	pest.silverleafed = silverleafed
	pest.blotched = blotched
	if shrouded:
		shrouds_spawned += 1
	if rinded:
		rinds_spawned += 1
	if pitched:
		pitches_spawned += 1
	if frosted:
		frosts_spawned += 1
	if webbed:
		webs_spawned += 1
	if glassed:
		glasses_spawned += 1
	if scaled:
		scales_spawned += 1
	if mailed:
		mails_spawned += 1
	if hided:
		hides_spawned += 1
	if dusked:
		dusks_spawned += 1
	if veiled:
		veils_spawned += 1
	if palled:
		palls_spawned += 1
	if gloomed:
		glooms_spawned += 1
	if murked:
		murks_spawned += 1
	if dreaded:
		dreads_spawned += 1
	if woed:
		woes_spawned += 1
	if blighted:
		blights_spawned += 1
	if rotted:
		rots_spawned += 1
	if mildewed:
		mildews_spawned += 1
	if rusted:
		rusts_spawned += 1
	if scabbed:
		scabs_spawned += 1
	if spotted:
		spots_spawned += 1
	if scalded:
		scalds_spawned += 1
	if blistered:
		blisters_spawned += 1
	if charred:
		chars_spawned += 1
	if scorched:
		scorches_spawned += 1
	if seared:
		sears_spawned += 1
	if singed:
		singes_spawned += 1
	if branded:
		brands_spawned += 1
	if scathed:
		scathes_spawned += 1
	if cautered:
		cauters_spawned += 1
	if blained:
		blains_spawned += 1
	if scurfed:
		scurfs_spawned += 1
	if smutted:
		smuts_spawned += 1
	if bunted:
		bunts_spawned += 1
	if ergoted:
		ergots_spawned += 1
	if cankered:
		cankers_spawned += 1
	if wilted:
		wilts_spawned += 1
	if curled:
		curls_spawned += 1
	if mosaicked:
		mosaics_spawned += 1
	if yellowsed:
		yellows_spawned += 1
	if molded:
		molds_spawned += 1
	if anthracnosed:
		anthracnoses_spawned += 1
	if botrytised:
		botrytises_spawned += 1
	if moniliaed:
		monilias_spawned += 1
	if gummosised:
		gummosises_spawned += 1
	if chlorosised:
		chlorosises_spawned += 1
	if necrosised:
		necrosises_spawned += 1
	if diebacked:
		diebacks_spawned += 1
	if mottled:
		mottles_spawned += 1
	if mummyed:
		mummys_spawned += 1
	if silverleafed:
		silverleafs_spawned += 1
	if blotched:
		blotches_spawned += 1
	_apply_visibility(pest)
	pests.append(pest)
	return pest


func _begin_wave() -> void:
	wave += 1
	phase = PHASE_WAVE
	var spec: Dictionary = WAVES[wave - 1]
	spawns_left = int(spec["count"])
	spawn_interval = int(spec["interval"])
	spawn_wait = 0
	events.append({"type": "wave", "wave": wave})


func _maybe_end_wave() -> void:
	if spawns_left > 0 or living_pest_count() > 0:
		return
	if wave >= WAVE_COUNT:
		outcome = OUTCOME_WON
		events.append({"type": "won"})
	else:
		phase = PHASE_PLANT
		phase_ticks = 0
		events.append({"type": "plant_phase", "wave": wave + 1})


func _try_plant(cmd: Command) -> void:
	if cmd.plant_kind < 0:
		return
	var kind := cmd.plant_kind
	if phase != PHASE_PLANT or seeds <= 0 or kind < 0 or kind >= Catalog.COUNT:
		events.append({"type": "plant_rejected"})
		return
	if not _in_orchard(cmd.tile) or _plant_on(cmd.tile) != null:
		events.append({"type": "plant_rejected"})
		return
	var stats := Catalog.get_stats(kind)
	var plant := Plant.new()
	plant.kind = kind
	plant.cell = cmd.tile
	plant.pos = tile_center(cmd.tile.x, cmd.tile.y)
	plant.damage = int(stats["damage"])
	plant.fire_ticks = int(stats["fire_ticks"])
	plant.cooldown = 0
	plant.light_radius = float(stats["light_radius"])
	plant.weapon_range = float(stats["weapon_range"])
	plant.projectile_speed = float(stats["projectile_speed"])
	plant.slow_factor = float(stats["slow_factor"])
	plant.slow_ticks = int(stats["slow_ticks"])
	plant.splash_radius = float(stats["splash_radius"])
	plant.burns_shroud = bool(stats["burns_shroud"])
	plant.cracks_rind = bool(stats["cracks_rind"])
	plant.melts_pitch = bool(stats["melts_pitch"])
	plant.thaws_frost = bool(stats["thaws_frost"])
	plant.cuts_web = bool(stats["cuts_web"])
	plant.cracks_glass = bool(stats["cracks_glass"])
	plant.strips_scale = bool(stats["strips_scale"])
	plant.cracks_mail = bool(stats["cracks_mail"])
	plant.splits_hide = bool(stats["splits_hide"])
	plant.shades_dusk = bool(stats["shades_dusk"])
	plant.cowls_veil = bool(stats["cowls_veil"])
	plant.hoods_pall = bool(stats["hoods_pall"])
	plant.cloaks_gloom = bool(stats["cloaks_gloom"])
	plant.capes_murk = bool(stats["capes_murk"])
	plant.shawls_dread = bool(stats["shawls_dread"])
	plant.stoles_woe = bool(stats["stoles_woe"])
	plant.mantles_blight = bool(stats["mantles_blight"])
	plant.tippets_rot = bool(stats["tippets_rot"])
	plant.wimples_mildew = bool(stats["wimples_mildew"])
	plant.albs_rust = bool(stats["albs_rust"])
	plant.amices_scab = bool(stats["amices_scab"])
	plant.orphreys_spot = bool(stats["orphreys_spot"])
	plant.maniples_scald = bool(stats["maniples_scald"])
	plant.chasubles_blister = bool(stats["chasubles_blister"])
	plant.dalmatics_char = bool(stats["dalmatics_char"])
	plant.tunicles_scorch = bool(stats["tunicles_scorch"])
	plant.rochets_sear = bool(stats["rochets_sear"])
	plant.copes_singe = bool(stats["copes_singe"])
	plant.surplices_brand = bool(stats["surplices_brand"])
	plant.cottas_scathe = bool(stats["cottas_scathe"])
	plant.chimeres_cauter = bool(stats["chimeres_cauter"])
	plant.mozzettas_blain = bool(stats["mozzettas_blain"])
	plant.birettas_scurf = bool(stats["birettas_scurf"])
	plant.zucchettos_smut = bool(stats["zucchettos_smut"])
	plant.cinctures_bunt = bool(stats["cinctures_bunt"])
	plant.vimpas_ergot = bool(stats["vimpas_ergot"])
	plant.sudariums_canker = bool(stats["sudariums_canker"])
	plant.fanons_wilt = bool(stats["fanons_wilt"])
	plant.orales_curl = bool(stats["orales_curl"])
	plant.humerals_mosaic = bool(stats["humerals_mosaic"])
	plant.apparels_yellows = bool(stats["apparels_yellows"])
	plant.rationals_mold = bool(stats["rationals_mold"])
	plant.almuces_anthracnose = bool(stats["almuces_anthracnose"])
	plant.gremials_botrytis = bool(stats["gremials_botrytis"])
	plant.buskins_monilia = bool(stats["buskins_monilia"])
	plant.mitres_gummosis = bool(stats["mitres_gummosis"])
	plant.sandals_chlorosis = bool(stats["sandals_chlorosis"])
	plant.gloves_necrosis = bool(stats["gloves_necrosis"])
	plant.morses_dieback = bool(stats["morses_dieback"])
	plant.cassocks_mottle = bool(stats["cassocks_mottle"])
	plant.girdles_mummy = bool(stats["girdles_mummy"])
	plant.faldas_silverleaf = bool(stats["faldas_silverleaf"])
	plant.gaiters_blotch = bool(stats["gaiters_blotch"])
	plant.casts_light = bool(stats["casts_light"])
	plants.append(plant)
	seeds -= 1
	events.append({"type": "planted", "kind": kind, "x": cmd.tile.x, "y": cmd.tile.y})


func _move_player(cmd: Command) -> void:
	var direction := Vector2(float(cmd.move_x), float(cmd.move_y))
	if direction.length_squared() > 1.0:
		direction = direction.normalized()
	if direction == Vector2.ZERO:
		return
	player_pos += direction * PLAYER_SPEED * DT
	var margin := 14.0
	player_pos.x = clampf(player_pos.x, margin, MAP_W * TILE - margin)
	player_pos.y = clampf(player_pos.y, margin, MAP_H * TILE - margin)


func _wave_spawns() -> void:
	if spawns_left <= 0:
		return
	if spawn_wait > 0:
		spawn_wait -= 1
		return
	var edge := _rng.randi() % 4
	var cell := Vector2i.ZERO
	if edge == 0:
		cell = Vector2i(_rng.randi() % MAP_W, 0)
	elif edge == 1:
		cell = Vector2i(_rng.randi() % MAP_W, MAP_H - 1)
	elif edge == 2:
		cell = Vector2i(0, 1 + _rng.randi() % (MAP_H - 2))
	else:
		cell = Vector2i(MAP_W - 1, 1 + _rng.randi() % (MAP_H - 2))
	var spec: Dictionary = WAVES[wave - 1]
	var shroud_every := int(spec.get("shroud_every", 0))
	var rind_every := int(spec.get("rind_every", 0))
	var pitch_every := int(spec.get("pitch_every", 0))
	var frost_every := int(spec.get("frost_every", 0))
	var web_every := int(spec.get("web_every", 0))
	var glass_every := int(spec.get("glass_every", 0))
	var scale_every := int(spec.get("scale_every", 0))
	var mail_every := int(spec.get("mail_every", 0))
	var hide_every := int(spec.get("hide_every", 0))
	var dusk_every := int(spec.get("dusk_every", 0))
	var veil_every := int(spec.get("veil_every", 0))
	var pall_every := int(spec.get("pall_every", 0))
	var gloom_every := int(spec.get("gloom_every", 0))
	var murk_every := int(spec.get("murk_every", 0))
	var dread_every := int(spec.get("dread_every", 0))
	var woe_every := int(spec.get("woe_every", 0))
	var blight_every := int(spec.get("blight_every", 0))
	var rot_every := int(spec.get("rot_every", 0))
	var mildew_every := int(spec.get("mildew_every", 0))
	var rust_every := int(spec.get("rust_every", 0))
	var scab_every := int(spec.get("scab_every", 0))
	var spot_every := int(spec.get("spot_every", 0))
	var scald_every := int(spec.get("scald_every", 0))
	var blister_every := int(spec.get("blister_every", 0))
	var char_every := int(spec.get("char_every", 0))
	var scorch_every := int(spec.get("scorch_every", 0))
	var sear_every := int(spec.get("sear_every", 0))
	var singe_every := int(spec.get("singe_every", 0))
	var brand_every := int(spec.get("brand_every", 0))
	var scathe_every := int(spec.get("scathe_every", 0))
	var cauter_every := int(spec.get("cauter_every", 0))
	var blain_every := int(spec.get("blain_every", 0))
	var scurf_every := int(spec.get("scurf_every", 0))
	var smut_every := int(spec.get("smut_every", 0))
	var bunt_every := int(spec.get("bunt_every", 0))
	var ergot_every := int(spec.get("ergot_every", 0))
	var canker_every := int(spec.get("canker_every", 0))
	var wilt_every := int(spec.get("wilt_every", 0))
	var curl_every := int(spec.get("curl_every", 0))
	var mosaic_every := int(spec.get("mosaic_every", 0))
	var yellows_every := int(spec.get("yellows_every", 0))
	var mold_every := int(spec.get("mold_every", 0))
	var anthracnose_every := int(spec.get("anthracnose_every", 0))
	var botrytis_every := int(spec.get("botrytis_every", 0))
	var monilia_every := int(spec.get("monilia_every", 0))
	var gummosis_every := int(spec.get("gummosis_every", 0))
	var chlorosis_every := int(spec.get("chlorosis_every", 0))
	var necrosis_every := int(spec.get("necrosis_every", 0))
	var dieback_every := int(spec.get("dieback_every", 0))
	var mottle_every := int(spec.get("mottle_every", 0))
	var mummy_every := int(spec.get("mummy_every", 0))
	var silverleaf_every := int(spec.get("silverleaf_every", 0))
	var blotch_every := int(spec.get("blotch_every", 0))
	var index := int(spec["count"]) - spawns_left
	var shrouded := shroud_every > 0 and index % shroud_every == shroud_every - 1
	var rinded := rind_every > 0 and index % rind_every == rind_every - 1
	var pitched := pitch_every > 0 and index % pitch_every == pitch_every - 1
	var frosted := frost_every > 0 and index % frost_every == frost_every - 1
	var webbed := web_every > 0 and index % web_every == web_every - 1
	var glassed := glass_every > 0 and index % glass_every == glass_every - 1
	var scaled := scale_every > 0 and index % scale_every == scale_every - 1
	var mailed := mail_every > 0 and index % mail_every == mail_every - 1
	var hided := hide_every > 0 and index % hide_every == hide_every - 1
	var dusked := dusk_every > 0 and index % dusk_every == dusk_every - 1
	var veiled := veil_every > 0 and index % veil_every == veil_every - 1
	var palled := pall_every > 0 and index % pall_every == pall_every - 1
	var gloomed := gloom_every > 0 and index % gloom_every == gloom_every - 1
	var murked := murk_every > 0 and index % murk_every == murk_every - 1
	var dreaded := dread_every > 0 and index % dread_every == dread_every - 1
	var woed := woe_every > 0 and index % woe_every == woe_every - 1
	var blighted := blight_every > 0 and index % blight_every == blight_every - 1
	var rotted := rot_every > 0 and index % rot_every == rot_every - 1
	var mildewed := mildew_every > 0 and index % mildew_every == mildew_every - 1
	var rusted := rust_every > 0 and index % rust_every == rust_every - 1
	var scabbed := scab_every > 0 and index % scab_every == scab_every - 1
	var spotted := spot_every > 0 and index % spot_every == spot_every - 1
	var scalded := scald_every > 0 and index % scald_every == scald_every - 1
	var blistered := blister_every > 0 and index % blister_every == blister_every - 1
	var charred := char_every > 0 and index % char_every == char_every - 1
	var scorched := scorch_every > 0 and index % scorch_every == scorch_every - 1
	var seared := sear_every > 0 and index % sear_every == sear_every - 1
	var singed := singe_every > 0 and index % singe_every == singe_every - 1
	var branded := brand_every > 0 and index % brand_every == brand_every - 1
	var scathed := scathe_every > 0 and index % scathe_every == scathe_every - 1
	var cautered := cauter_every > 0 and index % cauter_every == cauter_every - 1
	var blained := blain_every > 0 and index % blain_every == blain_every - 1
	var scurfed := scurf_every > 0 and index % scurf_every == scurf_every - 1
	var smutted := smut_every > 0 and index % smut_every == smut_every - 1
	var bunted := bunt_every > 0 and index % bunt_every == bunt_every - 1
	var ergoted := ergot_every > 0 and index % ergot_every == ergot_every - 1
	var cankered := canker_every > 0 and index % canker_every == canker_every - 1
	var wilted := wilt_every > 0 and index % wilt_every == wilt_every - 1
	var curled := curl_every > 0 and index % curl_every == curl_every - 1
	var mosaicked := mosaic_every > 0 and index % mosaic_every == mosaic_every - 1
	var yellowsed := yellows_every > 0 and index % yellows_every == yellows_every - 1
	var molded := mold_every > 0 and index % mold_every == mold_every - 1
	var anthracnosed := anthracnose_every > 0 and index % anthracnose_every == anthracnose_every - 1
	var botrytised := botrytis_every > 0 and index % botrytis_every == botrytis_every - 1
	var moniliaed := monilia_every > 0 and index % monilia_every == monilia_every - 1
	var gummosised := gummosis_every > 0 and index % gummosis_every == gummosis_every - 1
	var chlorosised := chlorosis_every > 0 and index % chlorosis_every == chlorosis_every - 1
	var necrosised := necrosis_every > 0 and index % necrosis_every == necrosis_every - 1
	var diebacked := dieback_every > 0 and index % dieback_every == dieback_every - 1
	var mottled := mottle_every > 0 and index % mottle_every == mottle_every - 1
	var mummyed := mummy_every > 0 and index % mummy_every == mummy_every - 1
	var silverleafed := silverleaf_every > 0 and index % silverleaf_every == silverleaf_every - 1
	var blotched := blotch_every > 0 and index % blotch_every == blotch_every - 1
	spawn_pest(tile_center(cell.x, cell.y), shrouded, rinded, pitched, frosted, webbed, glassed, scaled, mailed, hided, dusked, veiled, palled, gloomed, murked, dreaded, woed, blighted, rotted, mildewed, rusted, scabbed, spotted, scalded, blistered, charred, scorched, seared, singed, branded, scathed, cautered, blained, scurfed, smutted, bunted, ergoted, cankered, wilted, curled, mosaicked, yellowsed, molded, anthracnosed, botrytised, moniliaed, gummosised, chlorosised, necrosised, diebacked, mottled, mummyed, silverleafed, blotched)
	spawns_left -= 1
	spawn_wait = spawn_interval


func _move_pests() -> void:
	for entry in pests:
		var pest := entry as Pest
		if not pest.alive:
			continue
		if pest.slow_ticks > 0:
			pest.slow_ticks -= 1
			if pest.slow_ticks <= 0:
				pest.slow_factor = 1.0
		var offset := player_pos - pest.pos
		var distance := offset.length()
		if distance <= 0.001:
			continue
		var step_len := pest.speed * pest.slow_factor * DT
		if step_len >= distance:
			pest.pos = player_pos
		else:
			pest.pos += offset * (step_len / distance)


func _refresh_visibility() -> void:
	for entry in pests:
		_apply_visibility(entry as Pest)


func _apply_visibility(pest: Pest) -> void:
	if not pest.alive:
		pest.hidden = true
		return
	var cell := cell_of(pest.pos)
	if pest.shrouded or pest.rinded or pest.pitched or pest.frosted or pest.webbed or pest.glassed or pest.scaled or pest.mailed or pest.hided or pest.dusked or pest.veiled or pest.palled or pest.gloomed or pest.murked or pest.dreaded or pest.woed or pest.blighted or pest.rotted or pest.mildewed or pest.rusted or pest.scabbed or pest.spotted or pest.scalded or pest.blistered or pest.charred or pest.scorched or pest.seared or pest.singed or pest.branded or pest.scathed or pest.cautered or pest.blained or pest.scurfed or pest.smutted or pest.bunted or pest.ergoted or pest.cankered or pest.wilted or pest.curled or pest.mosaicked or pest.yellowsed or pest.molded or pest.anthracnosed or pest.botrytised or pest.moniliaed or pest.gummosised or pest.chlorosised or pest.necrosised or pest.mummyed or pest.silverleafed or pest.blotched or pest.diebacked or pest.mottled:
		var open := true
		if pest.shrouded:
			open = open and tile_burns_shroud(cell.x, cell.y)
		if pest.rinded:
			open = open and tile_cracks_rind(cell.x, cell.y)
		if pest.pitched:
			open = open and tile_melts_pitch(cell.x, cell.y)
		if pest.frosted:
			open = open and tile_thaws_frost(cell.x, cell.y)
		if pest.webbed:
			open = open and tile_cuts_web(cell.x, cell.y)
		if pest.glassed:
			open = open and tile_cracks_glass(cell.x, cell.y)
		if pest.scaled:
			open = open and tile_strips_scale(cell.x, cell.y)
		if pest.mailed:
			open = open and tile_cracks_mail(cell.x, cell.y)
		if pest.hided:
			open = open and tile_splits_hide(cell.x, cell.y)
		if pest.dusked:
			open = open and tile_shades_dusk(cell.x, cell.y)
		if pest.veiled:
			open = open and tile_cowls_veil(cell.x, cell.y)
		if pest.palled:
			open = open and tile_hoods_pall(cell.x, cell.y)
		if pest.gloomed:
			open = open and tile_cloaks_gloom(cell.x, cell.y)
		if pest.murked:
			open = open and tile_capes_murk(cell.x, cell.y)
		if pest.dreaded:
			open = open and tile_shawls_dread(cell.x, cell.y)
		if pest.woed:
			open = open and tile_stoles_woe(cell.x, cell.y)
		if pest.blighted:
			open = open and tile_mantles_blight(cell.x, cell.y)
		if pest.rotted:
			open = open and tile_tippets_rot(cell.x, cell.y)
		if pest.mildewed:
			open = open and tile_wimples_mildew(cell.x, cell.y)
		if pest.rusted:
			open = open and tile_albs_rust(cell.x, cell.y)
		if pest.scabbed:
			open = open and tile_amices_scab(cell.x, cell.y)
		if pest.spotted:
			open = open and tile_orphreys_spot(cell.x, cell.y)
		if pest.scalded:
			open = open and tile_maniples_scald(cell.x, cell.y)
		if pest.blistered:
			open = open and tile_chasubles_blister(cell.x, cell.y)
		if pest.charred:
			open = open and tile_dalmatics_char(cell.x, cell.y)
		if pest.scorched:
			open = open and tile_tunicles_scorch(cell.x, cell.y)
		if pest.seared:
			open = open and tile_rochets_sear(cell.x, cell.y)
		if pest.singed:
			open = open and tile_copes_singe(cell.x, cell.y)
		if pest.branded:
			open = open and tile_surplices_brand(cell.x, cell.y)
		if pest.scathed:
			open = open and tile_cottas_scathe(cell.x, cell.y)
		if pest.cautered:
			open = open and tile_chimeres_cauter(cell.x, cell.y)
		if pest.blained:
			open = open and tile_mozzettas_blain(cell.x, cell.y)
		if pest.scurfed:
			open = open and tile_birettas_scurf(cell.x, cell.y)
		if pest.smutted:
			open = open and tile_zucchettos_smut(cell.x, cell.y)
		if pest.bunted:
			open = open and tile_cinctures_bunt(cell.x, cell.y)
		if pest.ergoted:
			open = open and tile_vimpas_ergot(cell.x, cell.y)
		if pest.cankered:
			open = open and tile_sudariums_canker(cell.x, cell.y)
		if pest.wilted:
			open = open and tile_fanons_wilt(cell.x, cell.y)
		if pest.mummyed:
			open = open and tile_girdles_mummy(cell.x, cell.y)
		if pest.silverleafed:
			open = open and tile_faldas_silverleaf(cell.x, cell.y)
		if pest.blotched:
			open = open and tile_gaiters_blotch(cell.x, cell.y)
		if pest.mottled:
			open = open and tile_cassocks_mottle(cell.x, cell.y)
		if pest.diebacked:
			open = open and tile_morses_dieback(cell.x, cell.y)
		if pest.necrosised:
			open = open and tile_gloves_necrosis(cell.x, cell.y)
		if pest.chlorosised:
			open = open and tile_sandals_chlorosis(cell.x, cell.y)
		if pest.gummosised:
			open = open and tile_mitres_gummosis(cell.x, cell.y)
		if pest.moniliaed:
			open = open and tile_buskins_monilia(cell.x, cell.y)
		if pest.botrytised:
			open = open and tile_gremials_botrytis(cell.x, cell.y)
		if pest.anthracnosed:
			open = open and tile_almuces_anthracnose(cell.x, cell.y)
		if pest.molded:
			open = open and tile_rationals_mold(cell.x, cell.y)
		if pest.yellowsed:
			open = open and tile_apparels_yellows(cell.x, cell.y)
		if pest.mosaicked:
			open = open and tile_humerals_mosaic(cell.x, cell.y)
		if pest.curled:
			open = open and tile_orales_curl(cell.x, cell.y)
		pest.hidden = not open
	else:
		pest.hidden = not tile_lit(cell.x, cell.y)


func _shroud_up(pest: Pest) -> bool:
	if not pest.shrouded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_burns_shroud(cell.x, cell.y)


func _rind_up(pest: Pest) -> bool:
	if not pest.rinded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cracks_rind(cell.x, cell.y)


func _pitch_up(pest: Pest) -> bool:
	if not pest.pitched:
		return false
	var cell := cell_of(pest.pos)
	return not tile_melts_pitch(cell.x, cell.y)


func _frost_up(pest: Pest) -> bool:
	if not pest.frosted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_thaws_frost(cell.x, cell.y)


func _web_up(pest: Pest) -> bool:
	if not pest.webbed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cuts_web(cell.x, cell.y)


func _glass_up(pest: Pest) -> bool:
	if not pest.glassed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cracks_glass(cell.x, cell.y)


func _scale_up(pest: Pest) -> bool:
	if not pest.scaled:
		return false
	var cell := cell_of(pest.pos)
	return not tile_strips_scale(cell.x, cell.y)


func _mail_up(pest: Pest) -> bool:
	if not pest.mailed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cracks_mail(cell.x, cell.y)


func _hide_up(pest: Pest) -> bool:
	if not pest.hided:
		return false
	var cell := cell_of(pest.pos)
	return not tile_splits_hide(cell.x, cell.y)


func _dusk_up(pest: Pest) -> bool:
	if not pest.dusked:
		return false
	var cell := cell_of(pest.pos)
	return not tile_shades_dusk(cell.x, cell.y)


func _veil_up(pest: Pest) -> bool:
	if not pest.veiled:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cowls_veil(cell.x, cell.y)


func _pall_up(pest: Pest) -> bool:
	if not pest.palled:
		return false
	var cell := cell_of(pest.pos)
	return not tile_hoods_pall(cell.x, cell.y)


func _gloom_up(pest: Pest) -> bool:
	if not pest.gloomed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cloaks_gloom(cell.x, cell.y)


func _murk_up(pest: Pest) -> bool:
	if not pest.murked:
		return false
	var cell := cell_of(pest.pos)
	return not tile_capes_murk(cell.x, cell.y)


func _dread_up(pest: Pest) -> bool:
	if not pest.dreaded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_shawls_dread(cell.x, cell.y)


func _woe_up(pest: Pest) -> bool:
	if not pest.woed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_stoles_woe(cell.x, cell.y)


func _blight_up(pest: Pest) -> bool:
	if not pest.blighted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_mantles_blight(cell.x, cell.y)


func _rot_up(pest: Pest) -> bool:
	if not pest.rotted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_tippets_rot(cell.x, cell.y)


func _mildew_up(pest: Pest) -> bool:
	if not pest.mildewed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_wimples_mildew(cell.x, cell.y)


func _rust_up(pest: Pest) -> bool:
	if not pest.rusted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_albs_rust(cell.x, cell.y)


func _scab_up(pest: Pest) -> bool:
	if not pest.scabbed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_amices_scab(cell.x, cell.y)


func _spot_up(pest: Pest) -> bool:
	if not pest.spotted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_orphreys_spot(cell.x, cell.y)


func _scald_up(pest: Pest) -> bool:
	if not pest.scalded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_maniples_scald(cell.x, cell.y)


func _blister_up(pest: Pest) -> bool:
	if not pest.blistered:
		return false
	var cell := cell_of(pest.pos)
	return not tile_chasubles_blister(cell.x, cell.y)


func _char_up(pest: Pest) -> bool:
	if not pest.charred:
		return false
	var cell := cell_of(pest.pos)
	return not tile_dalmatics_char(cell.x, cell.y)


func _scorch_up(pest: Pest) -> bool:
	if not pest.scorched:
		return false
	var cell := cell_of(pest.pos)
	return not tile_tunicles_scorch(cell.x, cell.y)


func _sear_up(pest: Pest) -> bool:
	if not pest.seared:
		return false
	var cell := cell_of(pest.pos)
	return not tile_rochets_sear(cell.x, cell.y)


func _singe_up(pest: Pest) -> bool:
	if not pest.singed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_copes_singe(cell.x, cell.y)


func _brand_up(pest: Pest) -> bool:
	if not pest.branded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_surplices_brand(cell.x, cell.y)


func _scathe_up(pest: Pest) -> bool:
	if not pest.scathed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cottas_scathe(cell.x, cell.y)


func _cauter_up(pest: Pest) -> bool:
	if not pest.cautered:
		return false
	var cell := cell_of(pest.pos)
	return not tile_chimeres_cauter(cell.x, cell.y)


func _blain_up(pest: Pest) -> bool:
	if not pest.blained:
		return false
	var cell := cell_of(pest.pos)
	return not tile_mozzettas_blain(cell.x, cell.y)


func _scurf_up(pest: Pest) -> bool:
	if not pest.scurfed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_birettas_scurf(cell.x, cell.y)


func _smut_up(pest: Pest) -> bool:
	if not pest.smutted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_zucchettos_smut(cell.x, cell.y)


func _bunt_up(pest: Pest) -> bool:
	if not pest.bunted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cinctures_bunt(cell.x, cell.y)


func _ergot_up(pest: Pest) -> bool:
	if not pest.ergoted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_vimpas_ergot(cell.x, cell.y)


func _mummy_up(pest: Pest) -> bool:
	if not pest.mummyed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_girdles_mummy(cell.x, cell.y)


func _silverleaf_up(pest: Pest) -> bool:
	if not pest.silverleafed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_faldas_silverleaf(cell.x, cell.y)


func _blotch_up(pest: Pest) -> bool:
	if not pest.blotched:
		return false
	var cell := cell_of(pest.pos)
	return not tile_gaiters_blotch(cell.x, cell.y)


func _mottle_up(pest: Pest) -> bool:
	if not pest.mottled:
		return false
	var cell := cell_of(pest.pos)
	return not tile_cassocks_mottle(cell.x, cell.y)


func _dieback_up(pest: Pest) -> bool:
	if not pest.diebacked:
		return false
	var cell := cell_of(pest.pos)
	return not tile_morses_dieback(cell.x, cell.y)


func _necrosis_up(pest: Pest) -> bool:
	if not pest.necrosised:
		return false
	var cell := cell_of(pest.pos)
	return not tile_gloves_necrosis(cell.x, cell.y)


func _chlorosis_up(pest: Pest) -> bool:
	if not pest.chlorosised:
		return false
	var cell := cell_of(pest.pos)
	return not tile_sandals_chlorosis(cell.x, cell.y)


func _gummosis_up(pest: Pest) -> bool:
	if not pest.gummosised:
		return false
	var cell := cell_of(pest.pos)
	return not tile_mitres_gummosis(cell.x, cell.y)


func _monilia_up(pest: Pest) -> bool:
	if not pest.moniliaed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_buskins_monilia(cell.x, cell.y)


func _botrytis_up(pest: Pest) -> bool:
	if not pest.botrytised:
		return false
	var cell := cell_of(pest.pos)
	return not tile_gremials_botrytis(cell.x, cell.y)

func _anthracnose_up(pest: Pest) -> bool:
	if not pest.anthracnosed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_almuces_anthracnose(cell.x, cell.y)

func _mold_up(pest: Pest) -> bool:
	if not pest.molded:
		return false
	var cell := cell_of(pest.pos)
	return not tile_rationals_mold(cell.x, cell.y)

func _yellows_up(pest: Pest) -> bool:
	if not pest.yellowsed:
		return false
	var cell := cell_of(pest.pos)
	return not tile_apparels_yellows(cell.x, cell.y)

func _mosaic_up(pest: Pest) -> bool:
	if not pest.mosaicked:
		return false
	var cell := cell_of(pest.pos)
	return not tile_humerals_mosaic(cell.x, cell.y)

func _curl_up(pest: Pest) -> bool:
	if not pest.curled:
		return false
	var cell := cell_of(pest.pos)
	return not tile_orales_curl(cell.x, cell.y)

func _wilt_up(pest: Pest) -> bool:
	if not pest.wilted:
		return false
	var cell := cell_of(pest.pos)
	return not tile_fanons_wilt(cell.x, cell.y)


func _canker_up(pest: Pest) -> bool:
	if not pest.cankered:
		return false
	var cell := cell_of(pest.pos)
	return not tile_sudariums_canker(cell.x, cell.y)


func _plants_fire() -> void:
	for entry in plants:
		var plant := entry as Plant
		if not plant.alive:
			continue
		if plant.cooldown > 0:
			plant.cooldown -= 1
			continue
		var target: Pest = _choose_target(plant)
		if target == null:
			continue
		var shot := Projectile.new()
		shot.kind = plant.kind
		shot.pos = plant.pos
		shot.speed = plant.projectile_speed
		shot.damage = plant.damage
		shot.target_id = target.id
		shot.life = PROJECTILE_LIFE
		shot.splash_radius = plant.splash_radius
		shot.slow_factor = plant.slow_factor
		shot.slow_ticks = plant.slow_ticks
		var aim := target.pos - plant.pos
		shot.dir = aim.normalized() if aim.length_squared() > 0.0001 else Vector2.RIGHT
		projectiles.append(shot)
		plant.cooldown = plant.fire_ticks
		shots_fired += 1


func _choose_target(plant: Plant) -> Pest:
	var best: Pest = null
	var best_player_distance := INF
	var best_id := 0
	for entry in pests:
		var pest := entry as Pest
		if not pest.alive or pest.hidden:
			continue
		if plant.pos.distance_to(pest.pos) > plant.weapon_range:
			continue
		var player_distance := player_pos.distance_to(pest.pos)
		if best == null or player_distance < best_player_distance - 0.001 or (absf(player_distance - best_player_distance) <= 0.001 and pest.id < best_id):
			best = pest
			best_player_distance = player_distance
			best_id = pest.id
	return best


func _move_projectiles() -> void:
	for entry in projectiles:
		var shot := entry as Projectile
		if not shot.alive:
			continue
		var target: Pest = pest_by_id(shot.target_id)
		if target != null and target.alive:
			var aim := target.pos - shot.pos
			if aim.length_squared() > 0.0001:
				shot.dir = aim.normalized()
		var dest := shot.pos + shot.dir * shot.speed * DT
		if target != null and target.alive:
			var reach := PROJECTILE_RADIUS + PEST_RADIUS
			if _segment_hits(shot.pos, dest, target.pos, reach):
				_impact(shot, target)
				continue
		shot.pos = dest
		shot.life -= 1
		if shot.life <= 0:
			shot.alive = false


func _impact(shot: Projectile, target: Pest) -> void:
	shot.alive = false
	var victims: Array = [target]
	if shot.splash_radius > 0.0:
		for entry in pests:
			var other := entry as Pest
			if other == target or not other.alive:
				continue
			if other.pos.distance_to(target.pos) <= shot.splash_radius:
				victims.append(other)
	for entry in victims:
		var pest := entry as Pest
		if pest.alive:
			_damage_pest(pest, shot)


func _damage_pest(pest: Pest, shot: Projectile) -> void:
	if _shroud_up(pest) or _rind_up(pest) or _pitch_up(pest) or _frost_up(pest) or _web_up(pest) or _glass_up(pest) or _scale_up(pest) or _mail_up(pest) or _hide_up(pest) or _dusk_up(pest) or _veil_up(pest) or _pall_up(pest) or _gloom_up(pest) or _murk_up(pest) or _dread_up(pest) or _woe_up(pest) or _blight_up(pest) or _rot_up(pest) or _mildew_up(pest) or _rust_up(pest) or _scab_up(pest) or _spot_up(pest) or _scald_up(pest) or _blister_up(pest) or _char_up(pest) or _scorch_up(pest) or _sear_up(pest) or _singe_up(pest) or _brand_up(pest) or _scathe_up(pest) or _cauter_up(pest) or _blain_up(pest) or _scurf_up(pest) or _smut_up(pest) or _bunt_up(pest) or _ergot_up(pest) or _canker_up(pest) or _wilt_up(pest) or _blotch_up(pest) or _silverleaf_up(pest) or _mummy_up(pest) or _mottle_up(pest) or _dieback_up(pest) or _necrosis_up(pest) or _chlorosis_up(pest) or _gummosis_up(pest) or _monilia_up(pest) or _botrytis_up(pest) or _anthracnose_up(pest) or _mold_up(pest) or _yellows_up(pest) or _mosaic_up(pest) or _curl_up(pest):
		return
	pest.hp -= shot.damage
	if shot.slow_ticks > 0:
		pest.slow_ticks = shot.slow_ticks
		pest.slow_factor = shot.slow_factor
	var hp_after := maxi(pest.hp, 0)
	events.append({
		"type": "hit",
		"damage": shot.damage,
		"pest_id": pest.id,
		"hp_after": hp_after,
		"kind": shot.kind,
	})
	if pest.hp <= 0:
		pest.hp = 0
		pest.alive = false
		if pest.shrouded:
			shrouds_killed += 1
		if pest.rinded:
			rinds_killed += 1
		if pest.pitched:
			pitches_killed += 1
		if pest.frosted:
			frosts_killed += 1
		if pest.webbed:
			webs_killed += 1
		if pest.glassed:
			glasses_killed += 1
		if pest.scaled:
			scales_killed += 1
		if pest.mailed:
			mails_killed += 1
		if pest.hided:
			hides_killed += 1
		if pest.dusked:
			dusks_killed += 1
		if pest.veiled:
			veils_killed += 1
		if pest.palled:
			palls_killed += 1
		if pest.gloomed:
			glooms_killed += 1
		if pest.murked:
			murks_killed += 1
		if pest.dreaded:
			dreads_killed += 1
		if pest.woed:
			woes_killed += 1
		if pest.blighted:
			blights_killed += 1
		if pest.rotted:
			rots_killed += 1
		if pest.mildewed:
			mildews_killed += 1
		if pest.rusted:
			rusts_killed += 1
		if pest.scabbed:
			scabs_killed += 1
		if pest.spotted:
			spots_killed += 1
		if pest.scalded:
			scalds_killed += 1
		if pest.blistered:
			blisters_killed += 1
		if pest.charred:
			chars_killed += 1
		if pest.scorched:
			scorches_killed += 1
		if pest.seared:
			sears_killed += 1
		if pest.singed:
			singes_killed += 1
		if pest.branded:
			brands_killed += 1
		if pest.scathed:
			scathes_killed += 1
		if pest.cautered:
			cauters_killed += 1
		if pest.blained:
			blains_killed += 1
		if pest.scurfed:
			scurfs_killed += 1
		if pest.smutted:
			smuts_killed += 1
		if pest.bunted:
			bunts_killed += 1
		if pest.ergoted:
			ergots_killed += 1
		if pest.cankered:
			cankers_killed += 1
		if pest.wilted:
			wilts_killed += 1
		if pest.curled:
			curls_killed += 1
		if pest.mosaicked:
			mosaics_killed += 1
		if pest.yellowsed:
			yellows_killed += 1
		if pest.molded:
			molds_killed += 1
		if pest.anthracnosed:
			anthracnoses_killed += 1
		if pest.botrytised:
			botrytises_killed += 1
		if pest.moniliaed:
			monilias_killed += 1
		if pest.gummosised:
			gummosises_killed += 1
		if pest.chlorosised:
			chlorosises_killed += 1
		if pest.necrosised:
			necrosises_killed += 1
		if pest.diebacked:
			diebacks_killed += 1
		if pest.mummyed:
			mummys_killed += 1
		if pest.silverleafed:
			silverleafs_killed += 1
		if pest.blotched:
			blotches_killed += 1
		if pest.mottled:
			mottles_killed += 1
		events.append({
			"type": "died",
			"x": pest.pos.x,
			"y": pest.pos.y,
			"hidden": pest.hidden,
			"id": pest.id,
		})


func _contact() -> void:
	if hurt_ticks > 0:
		hurt_ticks -= 1
	if hurt_ticks > 0:
		return
	var reach := PLAYER_RADIUS + PEST_RADIUS
	for entry in pests:
		var pest := entry as Pest
		if not pest.alive:
			continue
		if player_pos.distance_to(pest.pos) > reach:
			continue
		player_hp -= CONTACT_DAMAGE
		hurt_ticks = HURT_TICKS
		if player_hp <= 0:
			player_hp = 0
			outcome = OUTCOME_LOST
		events.append({"type": "hurt", "hp": player_hp})
		if outcome == OUTCOME_LOST:
			events.append({"type": "lost"})
		return


func _cull() -> void:
	var next_pests: Array = []
	for entry in pests:
		if (entry as Pest).alive:
			next_pests.append(entry)
	pests = next_pests
	var next_shots: Array = []
	for entry in projectiles:
		if (entry as Projectile).alive:
			next_shots.append(entry)
	projectiles = next_shots


func _in_orchard(cell: Vector2i) -> bool:
	# (14, 9) is the east file, one column past the old interior edge. It is plantable. West, north, and south borders stay closed.
	return cell.x >= 1 and cell.y >= 1 and cell.x <= MAP_W - 1 and cell.y <= MAP_H - 2


func _plant_on(cell: Vector2i):
	for entry in plants:
		var plant := entry as Plant
		if plant.alive and plant.cell == cell:
			return plant
	return null


func _segment_hits(start: Vector2, dest: Vector2, center: Vector2, radius: float) -> bool:
	var span := dest - start
	var length_sq := span.length_squared()
	var t := 0.0
	if length_sq > 0.000001:
		t = clampf((center - start).dot(span) / length_sq, 0.0, 1.0)
	var closest := start + span * t
	return closest.distance_squared_to(center) <= radius * radius
