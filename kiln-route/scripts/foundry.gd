extends RefCounted

## Shared constants for Kiln Route. Behavior is specified in README.md
## and locked by tests/run_tests.gd.

enum Mat { ORE, INGOT, PLATE }
enum Kind { BELT, KILN, PRESS, FILTER, SPLITTER, ROLLER, WEIR, BRIDGE, GRATE, HOOK, ARM, DROP, LIFT, DWELL, TWIN, PASS, SLIP, SHED, RAKE, HOE, HARROW, FORK, PRONG, SHARE, COULTER, MOLDBOARD, LANDSIDE, SLADE, HEEL, STILT, CLEVIS, BEAM, HAKE, SOLE, FROG, SHIN, POINT, THROAT, WREST, JOINTER, BRIDLE, TRASHBOARD, GAUGE, BREAST, HARDIE, FULLER, SWAGE, FLATTER, DRIFT, PUNCH, SETT, BOLSTER, SNAP, ANVIL, SLEDGE, BICK, PRITCHEL, MANDREL, STAKE, CREASER, ROUNDER, HEADER, CROSSPEEN, SETHAMMER, BALLPEEN, STRAIGHTPEEN, RAISING, PLANISHING, EMBOSSING, FLUTING, CHASING, SINKING, UPSETTING, DRAWING, SCARFING, SHOULDERING, RIVETING, WELDING, BRAZING, SOLDERING, TEMPERING, ANNEALING, NORMALIZING, QUENCHING, CARBURIZING, NITRIDING, SPHEROIDIZING, AUSTEMPERING, MARTEMPERING, CYANIDING, CARBONITRIDING, BORIDING, SHERARDIZING, CALORIZING, CHROMIZING, ALUMINIZING, SILICONIZING, VANADIZING, TITANIZING, NIOBIZING, STANNIZING, ZIRCONIZING, MANGANIZING, MOLYBDENIZING, PHOSPHATIZING, PLATINIZING, PALLADIZING, COBALTIZING, BORONIZING, TANTALIZING, BERYLLIZING, BERYLIZING, IRIDIZING, PARKERIZING, GALVANIZING, SULPHIDIZING, RUTHENIZING, ANODIZING, OXIDIZING, GRAPHITIZING, AUSTENITIZING, HOMOGENIZING, CADMIZING, SELENIZING, TELLURIZING, ARGENTIZING, AURIZING, NICKELIZING, COLUMBIZING, HAFNIZING, RHENIZING, INDIUMIZING, ANTIMONIZING, BISMUTHIZING, WOLFRAMIZING, TUNGSTENIZING, GERMANIZING, RHODIZING, OSMIZING, THALLIZING, YTTRIZING, SCANDIZING, TECHNETIZING, PROMETHIZING, LANTHANIZING, CERIZING, PRASEODYMIZING, NEODYMIZING, SAMARIZING, EUROPIZING, GADOLINIZING, TERBIZING, DYSPROSIZING, HOLMIZING, ERBIZING, THULIZING, YTTERBIZING, LUTETIZING, MERCURIZING, LEADIZING, POLONIZING, ASTATINIZING, RADONIZING, FRANCIZING, RADIZING }
enum Dir { EAST, SOUTH, WEST, NORTH }

## One simulated minute. Every room runs this many ticks.
const SIM_TICKS := 120
## Ticks from ore entry until an ingot can leave a kiln.
const KILN_DELAY := 2
## Ticks from the second ingot until a plate can leave a press.
const PRESS_DELAY := 1
## Ticks a dwell keeps an item after the arrival tick, before it may leave.
## A belt sends on the tick after arrival. This extra tick is the whole difference.
const DWELL_HOLD := 1
## The simulator has no RNG. Runs record this so equal seeds are obvious.
const SEED := 0

const VEC := [
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(-1, 0),
	Vector2i(0, -1),
]

const KIND_NAME := ["Belt", "Kiln", "Press", "Filter", "Splitter", "Roller", "Weir", "Bridge", "Grate", "Hook", "Arm", "Drop", "Lift", "Dwell", "Twin", "Pass", "Slip", "Shed", "Rake", "Hoe", "Harrow", "Fork", "Prong", "Share", "Coulter", "Moldboard", "Landside", "Slade", "Heel", "Stilt", "Clevis", "Beam", "Hake", "Sole", "Frog", "Shin", "Point", "Throat", "Wrest", "Jointer", "Bridle", "Trashboard", "Gauge", "Breast", "Hardie", "Fuller", "Swage", "Flatter", "Drift", "Punch", "Sett", "Bolster", "Snap", "Anvil", "Sledge", "Bick", "Pritchel", "Mandrel", "Stake", "Creaser", "Rounder", "Header", "Crosspeen", "Sethammer", "Ballpeen", "Straightpeen", "Raising", "Planishing", "Embossing", "Fluting", "Chasing", "Sinking", "Upsetting", "Drawing", "Scarfing", "Shouldering", "Riveting", "Welding", "Brazing", "Soldering", "Tempering", "Annealing", "Normalizing", "Quenching", "Carburizing", "Nitriding", "Spheroidizing", "Austempering", "Martempering", "Cyaniding", "Carbonitriding", "Boriding", "Sherardizing", "Calorizing", "Chromizing", "Aluminizing", "Siliconizing", "Vanadizing", "Titanizing", "Niobizing", "Stannizing", "Zirconizing", "Manganizing", "Molybdenizing", "Phosphatizing", "Platinizing", "Palladizing", "Cobaltizing", "Boronizing", "Tantalizing", "Beryllizing", "Berylizing", "Iridizing", "Parkerizing", "Galvanizing", "Sulphidizing", "Ruthenizing", "Anodizing", "Oxidizing", "Graphitizing", "Austenitizing", "Homogenizing", "Cadmizing", "Selenizing", "Tellurizing", "Argentizing", "Aurizing", "Nickelizing", "Columbizing", "Hafnizing", "Rhenizing", "Indiumizing", "Antimonizing", "Bismuthizing", "Wolframizing", "Tungstenizing", "Germanizing", "Rhodizing", "Osmizing", "Thallizing", "Yttrizing", "Scandizing", "Technetizing", "Promethizing", "Lanthanizing", "Cerizing", "Praseodymizing", "Neodymizing", "Samarizing", "Europizing", "Gadolinizing", "Terbizing", "Dysprosizing", "Holmizing", "Erbizing", "Thulizing", "Ytterbizing", "Lutetizing", "Mercurizing", "Leadizing", "Polonizing", "Astatinizing", "Radonizing", "Francizing", "Radizing"]
const MAT_NAME := ["Ore", "Ingot", "Plate"]
const DIR_NAME := ["East", "South", "West", "North"]

static func vec(dir: int) -> Vector2i:
	return VEC[dir & 3]

static func right(dir: int) -> int:
	return (dir + 1) & 3

static func left(dir: int) -> int:
	return (dir + 3) & 3

static func opposite(dir: int) -> int:
	return (dir + 2) & 3
