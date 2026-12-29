extends RefCounted
class_name BeamTracer

# Deterministic beam tracer for Harbor Glass.
#
# The result is a pure function of the chart, the piece state, and the tide.
# Cardinal directions only. y grows downward (south), matching the board.
#
# Mirrors
# -------
# A mirror is two-sided and has two distinct orientations.
#   rot 0 and 180, drawn "/":  N->E, E->N, S->W, W->S
#   rot 90 and 270, drawn "\": N->W, W->N, S->E, E->S
#
# Prism
# -----
# Rotation is clockwise, in degrees: 0, 90, 180, 270.
# rot 0:
#   A WHITE beam traveling N (entering from the south) is consumed.
#   RED leaves traveling W.
#   BLUE leaves traveling E.
#   Nothing continues traveling N. White is not passed through.
#   Any other color is absorbed.
#   White arriving from any other direction is absorbed.
# Clockwise quarter-turns rotate the entry, the red exit, and the blue exit together:
#   rot 90:  white traveling E -> red traveling N, blue traveling S
#   rot 180: white traveling S -> red traveling E, blue traveling W
#   rot 270: white traveling W -> red traveling S, blue traveling N
#
# Tinted pane
# -----------
# Rotation selects the pass color, not an axis.
#   rot 0 and 180: red passes, every other color stops.
#   rot 90 and 270: blue passes, every other color stops.
# A passing beam keeps its direction. White is neither red nor blue, so a pane
# always blocks white. The prism is what turns white into red and blue.
#
# Tide
# ----
# tide_phases[tide_index] is how many rows, counting up from the bottom, are
# under water. A cell is flooded when y >= rows - flood_count. A flooded cell
# stops a beam at the waterline unless it is a tide mirror, a shutter, a
# stain, a well, a siphon, a sluice, or a weir. Lanterns on a flooded cell do
# not emit. Mirrors, prisms, panes, and vanes there are shut and do not act. A
# well is not shut. A siphon is not shut. A sluice is not shut. A weir is not
# shut.
#
# Tide mirror
# -----------
# A tide mirror is not a meeting mirror and it does not replace one.
# It has the same two facings as a mirror, and it never changes color.
#   rot 0 and 180, drawn "/":  N->E, E->N, S->W, W->S
#   rot 90 and 270, drawn "\": N->W, W->N, S->E, E->S
# It reflects only while its own row is flooded. The beam may enter that
# flooded cell. The next flooded cell that is not itself a tide mirror, a
# shutter, a stain, a well, a siphon, a sluice, or a weir still stops the beam at the waterline,
# and a flooded lantern, mirror, prism, pane, vane, dock, or hull still follows
# its own rule. A flooded vane does not enter.
# While its row is dry, a beam that hits it keeps its direction and its color.
#
# Shutter
# -------
# A shutter is not a tide mirror and it does not replace one. It has no facing
# and it never reflects. Rotation is ignored.
# While its own row is dry, a beam that hits it stops.
# While that row is flooded, the beam may enter the cell and passes straight
# through in the same direction and the same color.
# The next flooded cell that is not itself a shutter, a tide mirror, a stain,
# a well, a siphon, a sluice, or a weir still stops the beam at the waterline.
#
# Stain
# -----
# A stain is not a shutter, a pane, or a prism, and it does not replace one.
# It has a color and no facing. Rotation is ignored.
#   rot 0 and 180: red
#   rot 90 and 270: blue
# A beam that hits it continues straight in the same direction, and its color
# becomes the stain's color. White becomes that color too. It does not split
# and it does not reflect. Clicking swaps red and blue. It does not rotate.
# It does this on a dry row and on a flooded row. On a flooded row the beam
# may enter that cell, the same way it may enter a shutter, and it leaves
# recolored. The next flooded cell that is not itself a stain, a shutter, a
# tide mirror, a well, a siphon, a sluice, or a weir still stops the beam.
#
# Vane
# ----
# A vane is not a stain, a mirror, or a shutter, and it does not replace one.
# It has a facing and it never changes color. It does not split.
#   rot 0: north, rot 90: east, rot 180: south, rot 270: west
# Clicking turns that facing clockwise: north, east, south, west.
# A beam already traveling in the facing passes straight and keeps its color.
# A beam that arrives from either side leaves traveling in the facing and
# keeps its color. The entry direction does not pick the exit. The facing does.
# A beam traveling against the facing is head-on. It stops.
# On a flooded row the vane is shut, the same way a mirror is shut. The beam
# stops at the waterline and does not enter the cell. Flood does not let it
# through: a vane is not a shutter, a tide mirror, a stain, a well, a siphon,
# a sluice, or a weir.
#
# Well
# ----
# A well is not a vane, a shutter, a stain, or a tide mirror, and it does not
# replace one. It has no facing. Rotation is ignored. Clicking does nothing.
# It does not split and it does not recolor.
# While its own row is dry, a beam that hits it stops. It does not pass.
# While that row is flooded, the beam may enter the cell and leaves traveling
# north, keeping its color, no matter which way it arrived. The arrival
# direction does not pick the exit.
# The next flooded cell that is not itself a well, a siphon, a sluice, a weir,
# a shutter, a tide mirror, or a stain still stops the beam at the waterline. A
# flooded vane, mirror, prism, pane, dock, or hull still follows its own rule.
# A flooded vane does not enter. A well does.
# A well costs a bounce when it sends the beam on, the same way a vane does.
#
# Siphon
# ------
# A siphon is not a well, a vane, a shutter, a stain, or a tide mirror, and it
# does not replace one. It has no facing. Rotation is ignored. Clicking does
# nothing. It does not split.
# While its own row is dry, a beam that hits it stops. It does not pass.
# While that row is flooded, the beam may enter the cell and always leaves
# north, keeping no memory of the arrival direction. The arrival direction
# does not pick the exit. That exit costs a bounce.
# On that north exit the color flips: red becomes blue, and blue becomes red.
# White stays white. The siphon does not paint white into another color.
# It is a flood carrier, the same way a well is. The next flooded cell that is
# not itself a siphon, a well, a sluice, a weir, a shutter, a tide mirror, or a
# stain still stops the beam at the waterline. A flooded vane does not enter. A
# siphon does.
# A well keeps the color. A siphon swaps red and blue. A stain sets one chosen
# color and goes straight, dry or flooded. A shutter keeps the arrival direction.
#
# Sluice
# ------
# A sluice is not a siphon, a well, a vane, a shutter, a stain, or a tide
# mirror, and it does not replace one. It has a facing.
#   rot 0: north, rot 90: east, rot 180: south, rot 270: west
# Clicking turns that facing clockwise. A hint uses that facing.
# While its own row is dry, a beam that hits it stops, whichever way it faces.
# While that row is flooded, the beam may enter from any side and always leaves
# along the facing. The arrival direction does not pick the exit. That exit
# costs a bounce. It does not swap colors. Red stays red, blue stays blue, and
# white stays white.
# It is a flood carrier, the same way a well and a siphon are. The next flooded
# cell that is not itself a sluice, a siphon, a well, a weir, a shutter, a tide
# mirror, or a stain still stops the beam at the waterline. A flooded vane does
# not enter. A sluice does.
# A north-facing sluice is not a well and it is not a siphon. A well has no
# facing and keeps the color. A siphon has no facing and swaps red with blue.
# A sluice keeps the color, and the exit follows the facing.
#
# Weir
# ----
# A weir is not a sluice, a siphon, a well, a vane, a shutter, a stain, or a
# tide mirror, and it does not replace one. It has a facing.
#   rot 0: north, rot 90: east, rot 180: south, rot 270: west
# Clicking turns that facing clockwise. A hint uses that facing.
# While its own row is dry, a beam that hits it stops, whichever way it faces.
# While that row is flooded, the beam may enter from any side and always leaves
# along the facing. The arrival direction does not pick the exit. That exit
# costs a bounce.
# It swaps red and blue. Red leaves blue. Blue leaves red. White stays white.
# It does not paint white into another color. It does not split.
# It is a flood carrier, the same way a sluice, a well, and a siphon are. The
# next flooded cell that is not itself a weir, a sluice, a siphon, a well, a
# shutter, a tide mirror, or a stain still stops the beam at the waterline. A
# flooded vane does not enter. A weir does.
# A sluice keeps the color and the exit follows the facing. A siphon swaps red
# with blue, has no facing, and leaves north. A well keeps the color, has no
# facing, and leaves north. A north-facing weir swaps the color and leaves
# north. That is the only facing on which its exit matches a siphon. Every
# other facing leaves on a different side.
#
# Lintel
# ------
# A lintel is not a weir, a sluice, a shutter, a stain, a vane, a well, or a
# siphon, and it does not replace one. It has no facing. Rotation is ignored.
# Clicking does nothing.
# While its own row is dry, a beam may enter from any side and passes straight
# through in the same direction and the same color. That pass costs no bounce.
# Red stays red, blue stays blue, and white stays white. It does not recolor,
# it does not turn, and it does not split.
# While that row is flooded, the beam stops at the waterline and does not
# enter the cell. A flooded lintel does not carry the beam. It is shut under
# water, the same way a vane is shut. A shutter is the opposite tide: dry
# stops, flooded passes straight. A weir and a sluice stop while dry and,
# while flooded, leave along a facing. A stain recolors on both tides.
#
# Mullion
# ------
# A mullion is not a lintel, a weir, a sluice, a shutter, a stain, a vane, a
# well, or a siphon, and it does not replace one. It has no facing. Rotation
# is ignored. Clicking does nothing.
# While its own row is dry, a beam traveling north or south may enter and
# passes straight through in the same direction and the same color. That pass
# costs no bounce. Red stays red, blue stays blue, and white stays white. It
# does not recolor, it does not turn, and it does not split.
# While its own row is dry, a beam traveling east or west stops at the mullion
# and does not enter the cell. It does not turn and it does not bounce.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded mullion does not carry the beam. It is shut under
# water, the same way a lintel and a vane are shut.
# A dry lintel passes every direction. A dry mullion passes only north and south.
#
# Transom
# -------
# A transom is not a mullion, a lintel, a weir, a sluice, a shutter, a stain,
# a vane, a well, or a siphon, and it does not replace one. It has no facing.
# Rotation is ignored. Clicking does nothing.
# While its own row is dry, a beam traveling east or west may enter and passes
# straight through in the same direction and the same color. That pass costs
# no bounce. Red stays red, blue stays blue, and white stays white. It does
# not recolor, it does not turn, and it does not split.
# While its own row is dry, a beam traveling north or south stops at the
# transom and does not enter the cell. It does not turn and it does not bounce.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded transom does not carry the beam. It is shut under
# water, the same way a mullion, a lintel, and a vane are shut.
# A dry mullion passes north and south and stops east and west. A dry lintel
# passes every direction. A dry transom passes only east and west.
#
# Casement
# --------
# A casement is not a transom, a mullion, a lintel, a weir, a sluice, a
# shutter, a stain, a vane, a well, or a siphon, and it does not replace one.
# It has a facing. Rotation changes the facing. Clicking cycles it the same
# way a vane, a sluice, and a weir are rotated: 0 north, 90 east, 180 south,
# 270 west.
# While its own row is dry, a beam traveling in the facing direction may enter
# and passes straight through in that same direction and the same color. That
# pass costs no bounce. Red stays red, blue stays blue, and white stays white.
# It does not recolor, it does not turn, and it does not split.
# While its own row is dry, a beam traveling any other direction, including
# the opposite of the facing, stops at the casement and does not enter the
# cell. It does not turn and it does not bounce.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded casement does not carry the beam. It is shut under
# water, the same way a transom, a mullion, a lintel, and a vane are shut.
# A dry transom passes both east and west, and rotation does nothing. A dry
# mullion passes both north and south, and rotation does nothing. A dry lintel
# passes every direction, and rotation does nothing. A dry casement passes
# only the one direction it faces.
#
# Jamb
# ----
# A jamb is not a casement, a transom, a mullion, a lintel, a weir, a sluice,
# a shutter, a stain, a vane, a well, or a siphon, and it does not replace one.
# It has a facing. Rotation changes the facing. Clicking cycles it the same
# way a casement is rotated: 0 north, 90 east, 180 south, 270 west.
# While its own row is dry and the facing is north or south, a beam traveling
# north or south passes straight through in the same direction and the same
# color. That pass costs no bounce. A beam traveling east or west stops at the
# edge and does not enter. It does not turn and it does not bounce.
# While its own row is dry and the facing is east or west, a beam traveling
# east or west passes straight through in the same direction and the same
# color. That pass costs no bounce. A beam traveling north or south stops at
# the edge and does not enter.
# It does not recolor, it does not turn, and it does not split. Red stays red,
# blue stays blue, and white stays white.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded jamb does not carry the beam. It is shut under
# water, the same way a casement is shut.
# A north casement passes north and refuses south. A north jamb passes both
# north and south. A mullion always passes north and south, and clicking does
# nothing. A jamb clicked once from north faces east and then passes east and
# west instead. A transom always passes east and west, and clicking does
# nothing. A jamb clicked once from east faces south and then passes north and
# south instead. A lintel passes the axis a jamb is blocking. A casement
# refuses the return trip a jamb allows.
#
# Astragal
# --------
# An astragal is not a jamb, a casement, a transom, a mullion, a lintel, a
# weir, a sluice, a shutter, a stain, a vane, a well, or a siphon, and it does
# not replace one. It has a facing. Rotation changes the facing. Clicking
# cycles it the same way a jamb is rotated: 0 north, 90 east, 180 south,
# 270 west.
# While its own row is dry, a beam traveling in the facing direction passes
# straight through, and a beam traveling in the next clockwise direction also
# passes straight through. North and east when it faces north. East and south
# when it faces east. South and west when it faces south. West and north when
# it faces west. Each pass keeps the same direction and the same color and
# costs no bounce.
# The other two directions stop at the edge and do not enter. A north astragal
# refuses south and west. It does not turn and it does not bounce.
# It does not recolor, it does not turn, and it does not split. Red stays red,
# blue stays blue, and white stays white.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded astragal does not carry the beam. It is shut under
# water, the same way a jamb is shut.
# A north casement passes north and refuses east. A north astragal passes east
# as well. A north jamb passes north and south and refuses east. A north
# astragal refuses south and passes east. A lintel passes the two directions
# an astragal is blocking. A mullion cannot be turned so that it passes east.
# A transom cannot be turned so that it passes north.
#
# Scotia
# ------
# A scotia is not an astragal, a jamb, a casement, a transom, a mullion, a
# lintel, a weir, a sluice, a shutter, a stain, a vane, a well, or a siphon,
# and it does not replace one. It has a facing. Rotation changes the facing.
# Clicking cycles it: 0 north, 90 east, 180 south, 270 west.
# While its own row is dry, the facing and the next counterclockwise direction
# pass straight through in the same direction and the same color, and that
# pass costs no bounce. Facing north, the open directions are north and west.
# The other two directions stop before they enter. While that row is flooded,
# every beam stops at the waterline.
#
# Torus
# -----
# A torus is not a scotia, an astragal, a casement, a jamb, a mullion, a
# transom, or a lintel, and it does not replace one. It is not a weir, a
# sluice, a shutter, a stain, a vane, a well, or a siphon either. It has a
# facing. Rotation changes the facing. Clicking cycles it the same way a
# scotia is rotated: 0 north, 90 east, 180 south, 270 west.
# While its own row is dry, a beam traveling opposite the facing passes
# straight through, and a beam traveling in the next clockwise direction from
# the facing also passes straight through. South and east when it faces north.
# West and south when it faces east. North and west when it faces south. East
# and north when it faces west. Each pass keeps the same direction and the same
# color and costs no bounce. It does not turn, it does not recolor, and it
# does not split.
# The other two directions stop at the edge and do not enter. A north torus
# refuses north and west. That stopped pair is what a north scotia passes.
# South and east, the open pair, is what a north scotia stops.
# It does not recolor. Red stays red, blue stays blue, and white stays white.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded torus does not carry the beam. It is shut under
# water, the same way a flooded scotia is shut.
# A north scotia passes north and west. A north astragal passes north and east.
# A north torus passes neither of those pairs. It passes south and east.
# A casement passes only the facing. A jamb passes both directions on its open
# axis. A mullion passes north and south. A transom passes east and west. A
# lintel passes every dry direction. None of those is the dry torus pair.
#
# Ogee
# ----
# An ogee is not a torus, a scotia, an astragal, a casement, a jamb, a mullion,
# a transom, or a lintel, and it does not replace one. It is not a weir, a
# sluice, a shutter, a stain, a vane, a well, or a siphon either. It has a
# facing. Rotation changes the facing. Clicking cycles it the same way a
# torus is rotated: 0 north, 90 east, 180 south, 270 west.
# While its own row is dry, a beam traveling opposite the facing passes
# straight through, and a beam traveling in the next counterclockwise direction
# from the facing also passes straight through. South and west when it faces
# north. North and west when it faces east. North and east when it faces south.
# East and south when it faces west. Each pass keeps the same direction and the
# same color and costs no bounce. It does not turn, it does not recolor, and it
# does not split.
# The other two directions stop at the edge and do not enter. A north ogee
# refuses north and east. That stopped pair is what a north astragal passes.
# South and west, the open pair, is what a north torus does not pass together:
# a north torus passes south and refuses west.
# It does not recolor. Red stays red, blue stays blue, and white stays white.
# While that row is flooded, every beam stops at the waterline and does not
# enter the cell. A flooded ogee does not carry the beam. It is shut under
# water, the same way a flooded torus is shut.
# A north torus passes south and east. A north scotia passes north and west.
# A north ogee passes neither of those pairs. It passes south and west.
# A casement passes only the facing. A jamb passes both directions on its open
# axis. A mullion passes north and south. A transom passes east and west. A
# lintel passes every dry direction. None of those is the dry ogee pair.
#
# Docks and boats
# ---------------
# A dock records every color that enters its cell. It is satisfied only when
# its required color is among those hits. A wrong color does not satisfy it.
# Extra colors do not cancel a hit that already has the required color.
# A boat is lit if any beam of any color enters its cell.
#
# Loops
# -----
# Each mirror, prism, pane, vane, well, siphon, sluice, and weir costs a bounce. Past MAX_BOUNCES the beam stops.
# A dry lintel does not cost a bounce. A flooded lintel is not entered.
# A dry mullion does not cost a bounce when it passes north or south. A dry
# east-west beam does not enter it. A flooded mullion is not entered.
# A dry transom does not cost a bounce when it passes east or west. A dry
# north-south beam does not enter it. A flooded transom is not entered.
# A dry casement does not cost a bounce when the beam is already traveling
# with its facing. Every other dry direction stops before the cell. A flooded
# casement is not entered.
# A dry jamb does not cost a bounce when the beam is traveling on its open
# axis. The other axis stops before the cell. A flooded jamb is not entered.
# A dry astragal does not cost a bounce when the beam is traveling with its
# facing or the next clockwise direction. The other two directions stop
# before the cell. A flooded astragal is not entered.
# A dry scotia does not cost a bounce when the beam is traveling with its
# facing or the next counterclockwise direction. The other two directions stop
# before the cell. A flooded scotia is not entered.
# A dry torus does not cost a bounce when the beam is traveling opposite its
# facing or in the next clockwise direction. The other two directions stop
# before the cell. A flooded torus is not entered.
# A dry ogee does not cost a bounce when the beam is traveling opposite its
# facing or in the next counterclockwise direction. The other two directions
# stop before the cell. A flooded ogee is not entered.
# A (cell, direction, color) triple is never entered twice, and each cast also
# stops after MAX_STEPS cells. Those caps are what make a mirror loop return.

const DIRS: PackedStringArray = ["N", "E", "S", "W"]
const MAX_BOUNCES := 16
const MAX_STEPS := 48
const MAX_SEGMENTS := 80

const VEC := {
	"N": Vector2i(0, -1),
	"E": Vector2i(1, 0),
	"S": Vector2i(0, 1),
	"W": Vector2i(-1, 0),
}

static func rotate_dir(dir: String, turns: int) -> String:
	var i := DIRS.find(dir)
	if i < 0:
		return "N"
	return DIRS[posmod(i + turns, 4)]

static func norm_rot(kind: String, rot: int) -> int:
	# A prism has four faces. A vane has four facings: 0 north, 90 east,
	# 180 south, 270 west. A sluice uses that same facing. A weir uses it too,
	# and the exit also swaps red with blue. Opposite facings are not the same piece.
	# A casement uses the same four facings. Only a beam already traveling that
	# way passes straight through. The other three directions stop outside.
	# A jamb uses the same four facings. North and south open the north-south
	# axis. East and west open the east-west axis. The stored facing still
	# walks through all four quarter-turns.
	# An astragal uses the same four facings. Each one is its own open pair:
	# the facing and the next clockwise direction. Opposite facings are not
	# the same piece.
	# A scotia uses the same four facings. Each one is its own open pair:
	# the facing and the next counterclockwise direction. That pair is the
	# mirror of the astragal, so a north scotia is not a north astragal.
	# A torus uses the same four facings. Each one is its own open pair:
	# the opposite of the facing and the next clockwise direction. A north
	# torus passes south and east, which a north scotia stops.
	# An ogee uses the same four facings. Each one is its own open pair:
	# the opposite of the facing and the next counterclockwise direction. A
	# north ogee passes south and west, which a north torus does not.
	# An ovolo uses the same four facings. Each one stops only the facing and
	# passes the other three directions. A north ovolo passes east, south, and
	# west, which a north ogee does not.
	# A cavetto uses the same four facings. Each one stops only the opposite
	# of the facing and passes the other three directions. A north cavetto
	# passes north, east, and west, which a north ovolo does not.
	# A cymatium uses the same four facings. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the next clockwise
	# heading pass. Opposite facings do not share either set.
	# A regula uses the same four facings. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the next counterclockwise
	# heading pass. Opposite facings do not share either set.
	# An apophyge uses the same four facings. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the opposite and the next counterclockwise
	# heading pass. Opposite facings do not share either set.
	# A plinth uses the same four facings. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the opposite pass.
	# Opposite dry facings do not share that set. Opposite flooded facings do.
	# A mutule uses the same four facings. Dry, the opposite and the next
	# clockwise heading pass. Flooded, every heading except the facing passes.
	# Opposite facings do not share either set.
	# A triglyph uses the same four facings. Dry, the facing and the opposite
	# pass. Opposite facings share that pair. Flooded, every heading passes.
	# An acroterion uses the same four facings. Dry, every heading passes, so
	# every facing shares that set. Flooded, the facing and the next clockwise
	# heading pass. Opposite flooded facings do not share that pair.
	# An antefix uses the same four facings. Dry, the two perpendicular headings
	# pass, so opposite facings share that pair. Flooded, only the
	# counterclockwise heading passes. Opposite flooded facings do not share it.
	# A metope uses the same four facings. Dry, only the facing passes. Flooded,
	# only the opposite passes. Opposite facings do not share either heading.
	# An antepagment uses the same four facings. Dry, the facing and the next
	# clockwise heading pass. Flooded, the facing and the next counterclockwise
	# heading pass. Opposite facings do not share either pair.
	# A diazoma uses the same four facings. Dry, the facing and the next
	# clockwise heading pass. Flooded, every heading except the next
	# counterclockwise one passes. Opposite facings do not share either set.
	# A sima uses the same four facings. Dry, the facing and the next clockwise
	# heading pass. Flooded, every heading except the next clockwise one
	# passes. Opposite facings do not share either set.
	# A chamfer uses the same four facings. Dry, the facing and the next
	# clockwise heading pass. Flooded, every heading passes. Opposite dry
	# facings do not share that pair. Every flooded facing shares that set.
	# A girdle uses the same four facings. Dry, the facing and the next
	# clockwise heading pass. Flooded, the opposite and the next clockwise
	# heading pass. Opposite facings do not share either pair.
	# A trochilus uses the same four facings. Dry, the facing and the next
	# clockwise heading pass. Flooded, the opposite and the next
	# counterclockwise heading pass. Opposite facings do not share either pair.
	# A talon uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, only the next counterclockwise
	# heading passes. Opposite facings do not share either set.
	# A bellcast uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, only the next clockwise heading
	# passes. Opposite facings do not share either set.
	# A bolection uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, only the facing passes.
	# Opposite facings do not share either set.
	# A nosing uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, only the opposite heading
	# passes. Opposite facings do not share either set.
	# An embrasure uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, the facing and the opposite
	# heading pass. Opposite dry facings do not share that pair. Opposite
	# flooded facings share that axis.
	# A splay uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, the next clockwise heading and
	# the next counterclockwise heading pass. Opposite dry facings do not
	# share that pair. Opposite flooded facings share that axis.
	# A reveal uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, every heading except the
	# opposite passes. Opposite facings do not share either set.
	# An arris uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, every heading except the
	# facing passes. Opposite facings do not share either set.
	# An ingo uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, the facing and the next
	# clockwise heading pass. Opposite facings do not share either set.
	# A scontion uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, the facing and the next
	# counterclockwise heading pass. Opposite facings do not share either set.
	# A scoinson uses the same four facings. Dry, the facing and the next
	# counterclockwise heading pass. Flooded, every heading except the next
	# counterclockwise heading passes. Opposite facings do not share either set.
	# A lining uses the same four facings, turned so rot zero faces west. Dry,
	# the facing and the next counterclockwise heading pass. Flooded, every
	# heading except the next counterclockwise heading passes. Opposite facings
	# do not share either set.
	# A backband uses the same four facings, turned so rot zero faces south.
	# Dry, the facing and the next counterclockwise heading pass. Flooded,
	# every heading except the next counterclockwise heading passes. Opposite
	# facings do not share either set.
	# A nogging uses the same four facings, turned so rot zero faces east.
	# Dry, the facing and the next counterclockwise heading pass. Flooded,
	# every heading except the next counterclockwise heading passes. Opposite
	# facings do not share either set.
	# A chambranle uses four facings. Rot zero faces north. Dry, the facing
	# and the next clockwise heading pass. Flooded, every heading except the
	# next clockwise heading passes. Opposite facings do not share either set.
	# A north-facing sima owns both masks.
	# A dwang uses the same four facings, turned so rot zero faces west. Dry,
	# the facing and the next clockwise heading pass. Flooded, every heading
	# except the next clockwise heading passes. Opposite facings do not share
	# either set. A west-facing chambranle owns both masks.
	# A cripple uses the same four facings, turned so rot zero faces south. Dry,
	# the facing and the next clockwise heading pass. Flooded, every heading
	# except the next clockwise heading passes. Opposite facings do not share
	# either set. A south-facing dwang owns both masks.
	# An ashlar uses the same four facings, turned so rot zero faces east. Dry,
	# the facing and the next clockwise heading pass. Flooded, every heading
	# except the next clockwise heading passes. Opposite facings do not share
	# either set. An east-facing cripple owns both masks.
	# A quoin uses four facings. Rot zero faces north. Dry, the facing and the
	# opposite heading pass. Flooded, every heading except the opposite heading
	# passes. Opposite facings share the dry set. Nobody owns both masks.
	# A perpend uses the same four facings, turned so rot zero faces west. Dry,
	# the facing and the opposite heading pass. Flooded, every heading except
	# the opposite heading passes. Opposite facings share the dry set. A
	# west-facing quoin owns both masks.
	# A closer uses the same four facings, turned so rot zero faces south. Dry,
	# the facing and the opposite heading pass. Flooded, every heading except
	# the opposite heading passes. Opposite facings share the dry set. A
	# south-facing quoin owns both masks.
	# A voussoir uses the same four facings, turned so rot zero faces east. Dry,
	# the facing and the opposite heading pass. Flooded, every heading except
	# the opposite heading passes. Opposite facings share the dry set. An
	# east-facing quoin owns both masks.
	# A kneeler uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing annulet shares only the dry mask. A north-facing
	# larmier shares only the flooded mask.
	# A skewback uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing kneeler matches both. A north-facing fascia shares
	# only the dry mask. A north-facing cill shares only the flooded mask.
	# A springer uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing skewback matches both. A north-facing ovolo shares
	# only the dry mask. A north-facing dentil shares only the flooded mask.
	# An intrados uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing springer matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# An extrados uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing kneeler matches both. A north-facing annulet shares
	# only the dry mask. A north-facing dentil shares only the flooded mask.
	# A keystone uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing skewback matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A dosseret uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing springer matches both. A north-facing hood shares
	# only the dry mask. A north-facing dentil shares only the flooded mask.
	# A spandrel uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing intrados matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A tympanum uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing kneeler matches both. A north-facing annulet shares
	# only the dry mask. A north-facing dentil shares only the flooded mask.
	# A respond uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing skewback matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A cordon uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing springer matches both. A north-facing hood shares
	# only the dry mask. A north-facing dentil shares only the flooded mask.
	# A corbel uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing intrados matches both. A north-facing drip shares
	# only the dry mask. A west-facing respond shares only the flooded mask.
	# A cartouche uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing extrados matches both. A north-facing annulet shares
	# only the dry mask. A south-facing cordon shares only the flooded mask.
	# A console uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing keystone matches both. A north-facing beak shares
	# only the dry mask. An east-facing corbel shares only the flooded mask.
	# A crossette uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A crocket uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing console shares only the flooded mask.
	# A dart uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing cavetto shares
	# only the dry mask. A south-facing cordon shares only the flooded mask.
	# An egg uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A fleuron uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing dart shares only the flooded mask.
	# A fret uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing egg shares only the flooded mask.
	# A frieze uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing echinus shares
	# only the dry mask. A south-facing fleuron shares only the flooded mask.
	# A fusarole uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. An east-facing fret shares only the flooded mask.
	# A gadroon uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing frieze shares only the flooded mask.
	# A gargoyle uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing fusarole shares only the flooded mask.
	# A geison uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing gadroon shares only the flooded mask.
	# A godroon uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. An east-facing gargoyle shares only the flooded mask.
	# A gola uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing geison shares only the flooded mask.
	# A gorge uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing godroon shares only the flooded mask.
	# A goutte uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing gola shares only the flooded mask.
	# A grecque uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. An east-facing gorge shares only the flooded mask.
	# A grille uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing goutte shares only the flooded mask.
	# A groin uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A guilloche uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing cordon shares only the flooded mask.
	# A helix uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# An interlace uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A diaper uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A knotwork uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing cordon shares only the flooded mask.
	# A strapwork uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A basketwork uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing cordon matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A pelta uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A rinceau uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing basketwork shares only the flooded mask.
	# A palmette uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A patera uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A rosette uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A roundel uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing basketwork shares only the flooded mask.
	# A boss uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing console matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A medallion uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A quatrefoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A cinquefoil uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing basketwork shares only the flooded mask.
	# A sexfoil uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A heptfoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# An octofoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A multifoil uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing basketwork shares only the flooded mask.
	# A polyfoil uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A north-facing beak shares
	# only the dry mask. A north-facing archivolt shares only the flooded mask.
	# A nonfoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A unifoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing polyfoil shares only the flooded mask.
	# A foilwork uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing annulet shares
	# only the dry mask. A south-facing nonfoil shares only the flooded mask.
	# A foilage uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A north-facing beak shares
	# only the dry mask. An east-facing octofoil shares only the flooded mask.
	# A trefoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A north-facing hood shares
	# only the dry mask. A north-facing cartouche shares only the flooded mask.
	# A bifoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. A north-facing drip shares
	# only the dry mask. A west-facing foilage shares only the flooded mask.
	# A hexafoil uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing foilwork matches
	# both. A north-facing annulet shares only the dry mask. A south-facing nonfoil
	# shares only the flooded mask.
	# A septfoil uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A west-facing foilage matches
	# both. A north-facing beak shares only the dry mask. An east-facing bifoil
	# shares only the flooded mask.
	# An octafoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A south-facing trefoil
	# matches both. A north-facing hood shares only the dry mask. A north-facing
	# hexafoil shares only the flooded mask.
	# A nonafoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. An east-facing bifoil matches
	# both. A north-facing drip shares only the dry mask. A west-facing foilage
	# shares only the flooded mask.
	# A decafoil uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing foilwork matches
	# both. A north-facing annulet shares only the dry mask. A south-facing nonfoil
	# shares only the flooded mask.
	# A hendecafoil uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A west-facing foilage matches
	# both. A north-facing beak shares only the dry mask. An east-facing bifoil
	# shares only the flooded mask.
	# A tridecafoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A south-facing octafoil matches
	# both. A north-facing hood shares only the dry mask. A north-facing hexafoil
	# shares only the flooded mask.
	# A hexadecafoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing corbel matches both. An east-facing nonafoil matches
	# both. A north-facing drip shares only the dry mask. A west-facing foilage
	# shares only the flooded mask.
	# An icosafoil uses four facings, with rot zero facing north. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A north-facing cartouche matches both. A north-facing decafoil matches
	# both. A north-facing annulet shares only the dry mask. A south-facing nonfoil
	# shares only the flooded mask.
	# An icositetrafoil uses four facings, with rot zero facing west. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A west-facing boss matches both. A west-facing hendecafoil matches
	# both. A north-facing beak shares only the dry mask. An east-facing bifoil
	# shares only the flooded mask.
	# An icosiheptafoil uses four facings, with rot zero facing south. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. A south-facing basketwork matches both. A south-facing tridecafoil matches
	# both. A north-facing hood shares only the dry mask. A north-facing icosafoil
	# shares only the flooded mask.
	# A triacontafoil uses four facings, with rot zero facing east. Dry, the facing
	# and both neighbors pass. Flooded, the facing and the opposite heading
	# pass. An east-facing hexadecafoil matches both. An east-facing nonafoil matches
	# both. A north-facing drip shares only the dry mask. A west-facing icositetrafoil
	# shares only the flooded mask.
	if kind == "prism" or kind == "vane" or kind == "sluice" or kind == "weir" or kind == "casement" or kind == "jamb" or kind == "astragal" or kind == "scotia" or kind == "torus" or kind == "ogee" or kind == "ovolo" or kind == "cavetto" or kind == "fillet" or kind == "corona" or kind == "bead" or kind == "quirk" or kind == "cyma" or kind == "fascia" or kind == "soffit" or kind == "drip" or kind == "beak" or kind == "hood" or kind == "throat" or kind == "larmier" or kind == "cill" or kind == "threshold" or kind == "impost" or kind == "architrave" or kind == "archivolt" or kind == "abacus" or kind == "rebate" or kind == "echinus" or kind == "annulet" or kind == "listel" or kind == "necking" or kind == "taenia" or kind == "baguette" or kind == "reglet" or kind == "billet" or kind == "reed" or kind == "staff" or kind == "thumb" or kind == "roll" or kind == "gutta" or kind == "dentil" or kind == "cymatium" or kind == "regula" or kind == "apophyge" or kind == "plinth" or kind == "mutule" or kind == "modillion" or kind == "triglyph" or kind == "acroterion" or kind == "antefix" or kind == "metope" or kind == "antepagment" or kind == "diazoma" or kind == "sima" or kind == "chamfer" or kind == "girdle" or kind == "trochilus" or kind == "talon" or kind == "bellcast" or kind == "bolection" or kind == "nosing" or kind == "embrasure" or kind == "splay" or kind == "reveal" or kind == "arris" or kind == "ingo" or kind == "scontion" or kind == "scoinson" or kind == "lining" or kind == "backband" or kind == "nogging" or kind == "chambranle" or kind == "dwang" or kind == "cripple" or kind == "ashlar" or kind == "quoin" or kind == "perpend" or kind == "closer" or kind == "voussoir" or kind == "kneeler" or kind == "skewback" or kind == "springer" or kind == "intrados" or kind == "extrados" or kind == "keystone" or kind == "dosseret" or kind == "spandrel" or kind == "tympanum" or kind == "respond" or kind == "cordon" or kind == "corbel" or kind == "cartouche" or kind == "console" or kind == "crossette" or kind == "crocket" or kind == "dart" or kind == "egg" or kind == "fleuron" or kind == "fret" or kind == "frieze" or kind == "fusarole" or kind == "gadroon" or kind == "gargoyle" or kind == "geison" or kind == "godroon" or kind == "gola" or kind == "gorge" or kind == "goutte" or kind == "grecque" or kind == "grille" or kind == "groin" or kind == "guilloche" or kind == "helix" or kind == "interlace" or kind == "diaper" or kind == "knotwork" or kind == "strapwork" or kind == "basketwork" or kind == "pelta" or kind == "rinceau" or kind == "palmette" or kind == "patera" or kind == "rosette" or kind == "roundel" or kind == "boss" or kind == "medallion" or kind == "quatrefoil" or kind == "cinquefoil" or kind == "sexfoil" or kind == "heptfoil" or kind == "octofoil" or kind == "multifoil" or kind == "polyfoil" or kind == "nonfoil" or kind == "unifoil" or kind == "foilwork" or kind == "foilage" or kind == "trefoil" or kind == "bifoil" or kind == "hexafoil" or kind == "septfoil" or kind == "octafoil" or kind == "nonafoil" or kind == "decafoil" or kind == "hendecafoil" or kind == "tridecafoil" or kind == "hexadecafoil" or kind == "icosafoil" or kind == "icositetrafoil" or kind == "icosiheptafoil" or kind == "triacontafoil":
		return posmod(rot, 360)
	# A shutter has no facing. Dry stops the beam; flooded water lets it pass.
	# A well has no facing either. Dry stops the beam; flooded water sends it north.
	# A siphon has no facing either. Dry stops the beam; flooded water sends it
	# north and swaps red with blue. White stays white.
	# A lintel has no facing either. Dry passes the beam straight through.
	# Flooded water stops the beam at the waterline.
	# A mullion has no facing either. Dry north-south passes straight through.
	# Dry east-west stops before the cell. Flooded water stops at the waterline.
	# A transom has no facing either. Dry east-west passes straight through.
	# Dry north-south stops before the cell. Flooded water stops at the waterline.
	if kind == "shutter" or kind == "well" or kind == "siphon" or kind == "lintel" or kind == "mullion" or kind == "transom":
		return 0
	# A stain has no facing. 0 is red and 90 is blue; 180 and 270 repeat them.
	if kind == "stain":
		return 0 if posmod(rot, 180) == 0 else 90
	# Mirrors, tide mirrors, and panes repeat every 180 degrees.
	return posmod(rot, 180)

static func turn_rot(kind: String, rot: int) -> int:
	if kind == "shutter" or kind == "well" or kind == "siphon" or kind == "lintel" or kind == "mullion" or kind == "transom":
		return 0
	# Clicking swaps the color. It does not walk through a facing.
	if kind == "stain":
		return 90 if norm_rot("stain", rot) == 0 else 0
	var turned := posmod(rot + 90, 360)
	return norm_rot(kind, turned)

static func reflect(rot: int, incoming: String) -> String:
	var slash := norm_rot("mirror", rot) == 0
	if slash:
		match incoming:
			"N":
				return "E"
			"E":
				return "N"
			"S":
				return "W"
			"W":
				return "S"
	else:
		match incoming:
			"N":
				return "W"
			"E":
				return "S"
			"S":
				return "E"
			"W":
				return "N"
	return incoming

static func prism_ports(rot: int) -> Dictionary:
	var turns := posmod(int(rot / 90), 4)
	return {
		"entry": rotate_dir("N", turns),
		"red": rotate_dir("W", turns),
		"blue": rotate_dir("E", turns),
	}

static func pane_color(rot: int) -> String:
	return "red" if norm_rot("pane", rot) == 0 else "blue"

static func stain_color(rot: int) -> String:
	return "red" if norm_rot("stain", rot) == 0 else "blue"

static func siphon_color(color: String) -> String:
	# The north exit swaps the two lantern colors. White is not painted.
	if color == "red":
		return "blue"
	if color == "blue":
		return "red"
	return color

static func vane_facing(rot: int) -> String:
	return rotate_dir("N", posmod(int(rot / 90.0), 4))

static func casement_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass follows this facing.
	return rotate_dir("N", posmod(int(norm_rot("casement", rot) / 90.0), 4))

static func jamb_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. North and south open one axis.
	# East and west open the other.
	return rotate_dir("N", posmod(int(norm_rot("jamb", rot) / 90.0), 4))

static func jamb_passes(rot: int, dir: String) -> bool:
	var facing := jamb_facing(rot)
	var north_south := facing == "N" or facing == "S"
	if north_south:
		return dir == "N" or dir == "S"
	return dir == "E" or dir == "W"

static func astragal_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass follows this facing
	# and the next clockwise direction.
	return rotate_dir("N", posmod(int(norm_rot("astragal", rot) / 90.0), 4))

static func astragal_passes(rot: int, dir: String) -> bool:
	var facing := astragal_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func scotia_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass follows this facing
	# and the next counterclockwise direction.
	return rotate_dir("N", posmod(int(norm_rot("scotia", rot) / 90.0), 4))

static func scotia_passes(rot: int, dir: String) -> bool:
	var facing := scotia_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func torus_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass is not this facing.
	return rotate_dir("N", posmod(int(norm_rot("torus", rot) / 90.0), 4))

static func torus_passes(rot: int, dir: String) -> bool:
	# Opposite the facing, and the next clockwise direction from the facing.
	# North opens south and east. That is the pair a north scotia stops.
	var facing := torus_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func ogee_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass is not this facing.
	return rotate_dir("N", posmod(int(norm_rot("ogee", rot) / 90.0), 4))

static func ogee_passes(rot: int, dir: String) -> bool:
	# Opposite the facing, and the next counterclockwise direction from the
	# facing. North opens south and west. That is not the north torus pair.
	var facing := ogee_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, -1)

static func ovolo_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry stop is this facing.
	return rotate_dir("N", posmod(int(norm_rot("ovolo", rot) / 90.0), 4))

static func ovolo_passes(rot: int, dir: String) -> bool:
	# Every direction except the facing. North stops north and passes east,
	# south, and west. That is not a casement, a jamb, a mullion, a transom,
	# a lintel, an astragal, a scotia, a torus, or an ogee.
	return dir != ovolo_facing(rot)

static func cavetto_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry stop is opposite this facing.
	return rotate_dir("N", posmod(int(norm_rot("cavetto", rot) / 90.0), 4))

static func cavetto_passes(rot: int, dir: String) -> bool:
	# Every direction except the opposite of the facing. North stops south and
	# passes north, east, and west. That is not an ovolo, an ogee, a torus, a
	# scotia, an astragal, a casement, a jamb, a mullion, a transom, or a lintel.
	return dir != rotate_dir(cavetto_facing(rot), 2)

static func fillet_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass is opposite this facing.
	return rotate_dir("N", posmod(int(norm_rot("fillet", rot) / 90.0), 4))

static func fillet_passes(rot: int, dir: String) -> bool:
	# Only the opposite of the facing. North passes south and stops north, east,
	# and west. That is not a cavetto, an ovolo, an ogee, a torus, a scotia, an
	# astragal, a casement, a jamb, a mullion, a transom, or a lintel.
	return dir == rotate_dir(fillet_facing(rot), 2)

static func corona_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry pass is perpendicular.
	return rotate_dir("N", posmod(int(norm_rot("corona", rot) / 90.0), 4))

static func corona_passes(rot: int, dir: String) -> bool:
	# The two directions perpendicular to the facing. North passes east and
	# west and stops north and south. Turned once, north and south pass.
	# That is not a transom, a mullion, a jamb, a fillet, a cavetto, an ovolo,
	# an ogee, a torus, a scotia, an astragal, a casement, or a lintel.
	var facing := corona_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func bead_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("bead", rot) / 90.0), 4))

static func bead_passes(rot: int, dir: String) -> bool:
	# Only the next clockwise direction. North passes only east. One click
	# faces east and passes only south. That is not a corona, a fillet, a
	# casement, an astragal, a jamb, a mullion, a transom, or a lintel.
	return dir == rotate_dir(bead_facing(rot), 1)

static func quirk_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("quirk", rot) / 90.0), 4))

static func quirk_passes(rot: int, dir: String) -> bool:
	# Only the next counterclockwise direction. North passes only west. One
	# click faces east and passes only north. That is not a bead, a corona, a
	# fillet, a casement, a scotia, a jamb, a mullion, a transom, or a lintel.
	return dir == rotate_dir(quirk_facing(rot), -1)

static func cyma_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("cyma", rot) / 90.0), 4))

static func cyma_passes(rot: int, dir: String) -> bool:
	# Only the facing. North passes only north. One click faces east and passes
	# only east. That is not a quirk, a bead, a fillet, an astragal, a scotia,
	# a jamb, a mullion, a transom, or a lintel.
	return dir == cyma_facing(rot)

static func fascia_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("fascia", rot) / 90.0), 4))

static func fascia_passes(rot: int, dir: String) -> bool:
	# Every direction except the next clockwise one. North passes north, south,
	# and west, and stops east. One click faces east and stops south. That is
	# not a cyma, an ovolo, a cavetto, a bead, a quirk, or a fillet.
	return dir != rotate_dir(fascia_facing(rot), 1)

static func soffit_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("soffit", rot) / 90.0), 4))

static func soffit_passes(rot: int, dir: String) -> bool:
	# Every direction except the next counterclockwise one. North passes north,
	# east, and south, and stops west. One click faces east and stops north.
	# That is the mirror of a fascia.
	return dir != rotate_dir(soffit_facing(rot), -1)

static func drip_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("drip", rot) / 90.0), 4))

static func drip_passes(rot: int, dir: String) -> bool:
	# Dry rule, the same as a soffit. Every direction except the next
	# counterclockwise one. North passes north, east, and south, and stops west.
	return dir != rotate_dir(drip_facing(rot), -1)

static func drip_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule, the dry stop flipped. Only the dry-stopped direction
	# passes. A flooded north drip passes only west.
	return dir == rotate_dir(drip_facing(rot), -1)

static func beak_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("beak", rot) / 90.0), 4))

static func beak_passes(rot: int, dir: String) -> bool:
	# Dry rule, the clockwise mirror of a drip. Every direction except the
	# next clockwise one. North passes north, south, and west, and stops east.
	return dir != rotate_dir(beak_facing(rot), 1)

static func beak_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule, the dry stop flipped. Only the dry-stopped direction
	# passes. A flooded north beak passes only east.
	return dir == rotate_dir(beak_facing(rot), 1)

static func hood_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("hood", rot) / 90.0), 4))

static func hood_passes(rot: int, dir: String) -> bool:
	# Dry rule. Every direction except the facing. North passes east, south,
	# and west, and stops north.
	return dir != hood_facing(rot)

static func hood_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule, the dry stop flipped. Only the facing passes. A flooded
	# north hood passes only north.
	return dir == hood_facing(rot)

static func throat_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings are not the same piece.
	return rotate_dir("N", posmod(int(norm_rot("throat", rot) / 90.0), 4))

static func throat_passes(rot: int, dir: String) -> bool:
	# Dry rule. Every direction except the opposite of the facing. North passes
	# north, east, and west, and stops south.
	return dir != rotate_dir(throat_facing(rot), 2)

static func throat_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule, the dry stop flipped. Only the opposite of the facing
	# passes. A flooded north throat passes only south.
	return dir == rotate_dir(throat_facing(rot), 2)

static func larmier_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings share the open
	# set, the same way a corona's opposite facings share an axis. The stored
	# facing still walks all four quarter-turns.
	return rotate_dir("N", posmod(int(norm_rot("larmier", rot) / 90.0), 4))

static func larmier_passes(rot: int, dir: String) -> bool:
	# Dry rule. The two directions perpendicular to the facing. North passes
	# east and west and stops north and south, the facing and the opposite.
	# A south larmier passes the same east and west. One click faces east and
	# passes north and south. That is the corona's dry pair, with a flood flip.
	var facing := larmier_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func larmier_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule, the dry stops flipped. Only the facing and the opposite
	# pass. A flooded north larmier passes only north and south. A flooded
	# corona stops both of those beams. A flooded throat passes only one of them.
	var facing := larmier_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cill_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings share the open
	# set, the same way a larmier's opposite facings share an axis. The stored
	# facing still walks all four quarter-turns.
	return rotate_dir("N", posmod(int(norm_rot("cill", rot) / 90.0), 4))

static func cill_passes(rot: int, dir: String) -> bool:
	# Dry rule, the larmier's polarity swap. The facing and the opposite.
	# North passes north and south and stops east and west. A south cill passes
	# the same north and south. One click faces east and passes east and west,
	# the axis a dry larmier stops.
	var facing := cill_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cill_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the two perpendicular directions pass. A flooded north
	# cill passes only east and west. A flooded south cill passes the same east
	# and west. That is the axis a dry larmier passes, and it is not a flooded
	# larmier, which passes the facing and the opposite.
	var facing := cill_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func threshold_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings do not share the
	# open set. The open set is tied to the facing, not to an axis.
	return rotate_dir("N", posmod(int(norm_rot("threshold", rot) / 90.0), 4))

static func threshold_passes(rot: int, dir: String) -> bool:
	# Dry rule, the throat with dry and flood swapped. Only the opposite of the
	# facing passes. North passes only south and stops north, east, and west.
	# One click faces east and only west passes. A dry fillet passes this same
	# beam and stays shut under water.
	return dir == rotate_dir(threshold_facing(rot), 2)

static func threshold_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every direction except the opposite passes. A flooded north
	# threshold passes north, east, and west, and stops south. One click faces
	# east and passes east, north, and south, and stops west. A flooded north
	# throat passes only south.
	return dir != rotate_dir(threshold_facing(rot), 2)

static func impost_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Opposite facings do not share the
	# open set. The open set is tied to the facing, not to an axis.
	return rotate_dir("N", posmod(int(norm_rot("impost", rot) / 90.0), 4))

static func impost_passes(rot: int, dir: String) -> bool:
	# Dry rule. Only the facing passes. North passes only north and stops east,
	# west, and south. One click faces east and only east passes. A dry cyma
	# passes this same beam and stays shut under water.
	return dir == impost_facing(rot)

static func impost_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every direction except the facing passes. A flooded north
	# impost passes south, east, and west, and stops north. One click faces
	# east and passes west, north, and south, and stops east. A flooded north
	# threshold passes north, east, and west, and stops south.
	return dir != impost_facing(rot)

static func architrave_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The dry open set is the
	# perpendicular axis, so opposite facings share it. The flooded open set
	# is only the facing, so opposite facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("architrave", rot) / 90.0), 4))

static func architrave_passes(rot: int, dir: String) -> bool:
	# Dry rule. Only the two perpendicular headings pass. North passes east
	# and west and stops north and south. One click faces east and only north
	# and south pass. A south architrave passes the same east and west.
	var facing := architrave_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func architrave_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the facing passes. A flooded north architrave passes
	# only north. East, west, and south stop. One click faces east and only
	# east passes. A flooded north impost passes every heading except north.
	return dir == architrave_facing(rot)

static func archivolt_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, the open set is the perpendicular
	# axis, so opposite facings share it.
	return rotate_dir("N", posmod(int(norm_rot("archivolt", rot) / 90.0), 4))

static func archivolt_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. A dry north throat passes north, east,
	# and west, and this piece passes none of them.
	return false

static func archivolt_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the two perpendicular headings pass. A flooded north
	# archivolt passes east and west and stops north and south. One click
	# faces east and only north and south pass. A flooded south archivolt
	# passes the same east and west. A flooded north cill passes that same
	# pair and, while dry, passes north and south.
	var facing := archivolt_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func abacus_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, only the facing passes, so opposite
	# facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("abacus", rot) / 90.0), 4))

static func abacus_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. A dry lintel passes every heading and
	# stays shut under water, so this piece does not repeat that pair.
	return false

static func abacus_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the facing passes. A flooded north abacus passes
	# only north. East, west, and south stop. One click faces east and only
	# east passes. A flooded north archivolt passes east and west instead.
	return dir == abacus_facing(rot)

static func rebate_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, only the opposite passes, so opposite
	# facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("rebate", rot) / 90.0), 4))

static func rebate_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state.
	return false

static func rebate_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the opposite of the facing passes. A flooded north
	# rebate passes only south. East, west, and north stop. One click faces
	# east and only west passes. A flooded north throat passes this same
	# south beam, and while dry it passes north, east, and west.
	return dir == rotate_dir(rebate_facing(rot), 2)

static func echinus_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading except the
	# opposite passes, so opposite facings do not share that set. Flooded,
	# only the next clockwise heading passes, so opposite facings do not
	# share that heading either.
	return rotate_dir("N", posmod(int(norm_rot("echinus", rot) / 90.0), 4))

static func echinus_passes(rot: int, dir: String) -> bool:
	# Dry rule. Every heading except the opposite. A dry north echinus passes
	# north, east, and west, and stops south. A dry fillet passes only south
	# and stays shut under water, so this piece does not repeat that pair.
	return dir != rotate_dir(echinus_facing(rot), 2)

static func echinus_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the next clockwise heading passes. A flooded north
	# echinus passes only east. North, west, and south stop. One click faces
	# east and only south passes. A flooded north rebate passes only south.
	# A flooded north abacus passes only north. A flooded north throat passes
	# only south.
	return dir == rotate_dir(echinus_facing(rot), 1)

static func annulet_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading except the
	# opposite passes, so opposite facings do not share that set. Flooded,
	# only the next counterclockwise heading passes, so opposite facings do
	# not share that heading either.
	return rotate_dir("N", posmod(int(norm_rot("annulet", rot) / 90.0), 4))

static func annulet_passes(rot: int, dir: String) -> bool:
	# Dry rule. Every heading except the opposite. A dry north annulet passes
	# north, east, and west, and stops south. A bead passes only east while
	# dry and stays shut under water. A quirk passes only west while dry and
	# stays shut under water. This piece does not repeat either pair.
	return dir != rotate_dir(annulet_facing(rot), 2)

static func annulet_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the next counterclockwise heading passes. A flooded
	# north annulet passes only west. North, east, and south stop. One click
	# faces east and only north passes. A flooded north echinus passes only
	# east. A flooded north rebate passes only south. A flooded north abacus
	# passes only north. A flooded north throat passes only south.
	return dir == rotate_dir(annulet_facing(rot), -1)

static func listel_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, the facing and the next clockwise
	# heading pass, so opposite facings do not share that pair.
	return rotate_dir("N", posmod(int(norm_rot("listel", rot) / 90.0), 4))

static func listel_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry cyma passes only the
	# facing and stays shut under water, so this piece does not repeat that pair.
	return false

static func listel_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next clockwise heading pass. A flooded
	# north listel passes north and east. West and south stop. One click faces
	# east and north and west stop, while east and south pass. A flooded north
	# annulet passes only west. A flooded north echinus passes only east. A
	# flooded north rebate passes only south. A flooded north abacus passes
	# only north. A flooded north throat passes only south.
	var facing := listel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func necking_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, the facing and the next
	# counterclockwise heading pass, so opposite facings do not share that pair.
	return rotate_dir("N", posmod(int(norm_rot("necking", rot) / 90.0), 4))

static func necking_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry scotia passes the
	# facing and the next counterclockwise heading and stays shut under water,
	# so this piece does not repeat that pair.
	return false

static func necking_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next counterclockwise heading pass. A
	# flooded north necking passes north and west. East and south stop. One
	# click faces east and only east and north pass. A flooded north listel
	# passes north and east. A flooded north annulet passes only west. A
	# flooded north echinus passes only east. A flooded north rebate passes
	# only south. A flooded north abacus passes only north. A flooded north
	# throat passes only south.
	var facing := necking_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func taenia_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, the facing and the opposite pass,
	# so opposite facings share that pair.
	return rotate_dir("N", posmod(int(norm_rot("taenia", rot) / 90.0), 4))

static func taenia_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry cill passes the
	# facing and the opposite, so this piece does not repeat that dry pair.
	return false

static func taenia_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite pass. A flooded north taenia
	# passes north and south. East and west stop. One click faces east and
	# only east and west pass. A flooded south taenia passes the same north
	# and south. A flooded north larmier passes this same pair and, while dry,
	# passes east and west. A flooded north listel passes north and east. A
	# flooded north necking passes north and west. A flooded north annulet
	# passes only west. A flooded north echinus passes only east. A flooded
	# north rebate passes only south. A flooded north abacus passes only north.
	# A flooded north throat passes only south.
	var facing := taenia_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func baguette_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, every heading except the opposite
	# passes, so opposite facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("baguette", rot) / 90.0), 4))

static func baguette_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. An archivolt stays shut
	# while dry and passes the perpendicular pair under water, so this piece
	# does not repeat that pair. A dry larmier passes the perpendicular pair,
	# so this piece does not copy that dry half either.
	return false

static func baguette_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite passes. A flooded north
	# baguette passes north, east, and west, and stops south. One click faces
	# east and passes east, north, and south, and stops west. A flooded south
	# baguette passes south, east, and west, and stops north. A flooded north
	# threshold passes this same set and, while dry, passes only south. A
	# flooded north taenia passes north and south. A flooded north listel
	# passes north and east. A flooded north necking passes north and west.
	# A flooded north annulet passes only west. A flooded north echinus passes
	# only east. A flooded north rebate passes only south. A flooded north
	# abacus passes only north. A flooded north throat passes only south.
	return dir != rotate_dir(baguette_facing(rot), 2)

static func reglet_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, every heading except the next
	# counterclockwise one passes, so opposite facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("reglet", rot) / 90.0), 4))

static func reglet_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry soffit passes every
	# heading except the next counterclockwise one and stays shut under water,
	# so this piece does not repeat that dry set.
	return false

static func reglet_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing, the opposite, and the next clockwise heading
	# pass. A flooded north reglet passes north, south, and east, and stops
	# west. One click faces east and east, west, and south pass while north
	# stops. A flooded south reglet passes south, north, and west, and stops
	# east. A dry soffit passes this same north set and stays shut under water.
	# A flooded north drip passes only west. A flooded north baguette passes
	# north, east, and west, and stops south. A flooded north listel passes
	# north and east. A flooded north necking passes north and west. A flooded
	# north taenia passes north and south. A flooded north annulet passes only
	# west. A flooded north echinus passes only east. A flooded north rebate
	# passes only south. A flooded north abacus passes only north. A flooded
	# north throat passes only south.
	return dir != rotate_dir(reglet_facing(rot), -1)

static func billet_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops, so
	# there is no dry open set. Flooded, every heading except the next
	# clockwise one passes, so opposite facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("billet", rot) / 90.0), 4))

static func billet_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry fascia passes every
	# heading except the next clockwise one and stays shut under water, so
	# this piece does not repeat that dry set.
	return false

static func billet_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing, the opposite, and the next counterclockwise
	# heading pass. A flooded north billet passes north, south, and west, and
	# stops east. One click faces east and east, west, and north pass while
	# south stops. A flooded south billet passes south, north, and east, and
	# stops west. A dry fascia passes this same north set and stays shut under
	# water. A flooded north beak passes only east. A flooded north reglet
	# passes north, south, and east, and stops west. A flooded north baguette
	# passes north, east, and west, and stops south. A flooded north listel
	# passes north and east. A flooded north necking passes north and west. A
	# flooded north taenia passes north and south. A flooded north annulet
	# passes only west. A flooded north echinus passes only east. A flooded
	# north rebate passes only south. A flooded north abacus passes only north.
	# A flooded north throat passes only south.
	return dir != rotate_dir(billet_facing(rot), 1)

static func reed_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops. Flooded,
	# every heading passes, so every facing shares that open set.
	return rotate_dir("N", posmod(int(norm_rot("reed", rot) / 90.0), 4))

static func reed_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A lintel passes every
	# heading while dry and stays shut under water, so this piece does not
	# repeat that dry set.
	return false

static func reed_flood_passes(_rot: int, _dir: String) -> bool:
	# Flooded rule. Every heading passes. A flooded north reed passes north,
	# east, south, and west. One click still passes every heading. A flooded
	# impost stops its facing, so it does not pass this set. A dry ovolo
	# passes every heading except its facing and stays shut under water. A
	# flooded north billet passes north, south, and west, and stops east. A
	# flooded north reglet passes north, south, and east, and stops west. A
	# flooded north baguette passes north, east, and west, and stops south. A
	# flooded north listel passes north and east. A flooded north necking
	# passes north and west. A flooded north taenia passes north and south. A
	# flooded north annulet passes only west. A flooded north echinus passes
	# only east. A flooded north rebate passes only south. A flooded north
	# abacus passes only north. A flooded north throat passes only south.
	return true

static func staff_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops. Flooded,
	# the opposite and the next clockwise heading pass, so opposite facings do
	# not share that set.
	return rotate_dir("N", posmod(int(norm_rot("staff", rot) / 90.0), 4))

static func staff_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry torus passes the
	# opposite and the next clockwise heading and stays shut under water, so
	# this piece does not repeat that dry set.
	return false

static func staff_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The opposite and the next clockwise heading pass. A flooded
	# north staff passes south and east, and stops north and west. One click
	# faces east and south and west pass while north and east stop. A flooded
	# south staff passes north and west, and stops south and east. A dry torus
	# passes this same north set and stays shut under water. An impost stays
	# open on every heading except its facing. A flooded north reed passes
	# every heading. A flooded north billet passes north, south, and west, and
	# stops east. A flooded north reglet passes north, south, and east, and
	# stops west. A flooded north baguette passes north, east, and west, and
	# stops south. A flooded north taenia passes north and south. A flooded
	# north necking passes north and west. A flooded north listel passes north
	# and east. A flooded north annulet passes only west. A flooded north
	# echinus passes only east. A flooded north rebate passes only south. A
	# flooded north abacus passes only north. A flooded north throat passes
	# only south.
	var facing := staff_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func thumb_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops. Flooded,
	# the opposite and the next counterclockwise heading pass, so opposite
	# facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("thumb", rot) / 90.0), 4))

static func thumb_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry ogee passes the
	# opposite and the next counterclockwise heading and stays shut under
	# water, so this piece does not repeat that dry set.
	return false

static func thumb_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The opposite and the next counterclockwise heading pass.
	# A flooded north thumb passes south and west, and stops north and east.
	# One clockwise click from north faces east, and north and west pass while
	# south and east stop. One click from south faces west, and east and south
	# pass while north and west stop. A flooded south thumb passes north and
	# east, and stops south and west. A dry ogee passes this same north set
	# and stays shut under water. A flooded north staff passes south and east,
	# and stops north and west. A flooded reed passes every heading. A flooded
	# north billet passes north, south, and west, and stops east. A flooded
	# north reglet passes north, south, and east, and stops west. A flooded
	# north baguette passes north, east, and west, and stops south. A flooded
	# north taenia passes north and south. A flooded north necking passes
	# north and west. A flooded north listel passes north and east. A flooded
	# north annulet passes only west. A flooded north echinus passes only east.
	# A flooded north rebate passes only south. A flooded north abacus passes
	# only north. A flooded north throat passes only south.
	var facing := thumb_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, -1)

static func roll_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading stops. Flooded,
	# every heading except the facing passes, so opposite facings do not share
	# that set.
	return rotate_dir("N", posmod(int(norm_rot("roll", rot) / 90.0), 4))

static func roll_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading stops. One click still stops every heading.
	# Opposite dry facings share that shut state. A dry ovolo passes every
	# heading except its facing and stays shut under water, so this piece does
	# not repeat that dry set.
	return false

static func roll_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the facing passes. A flooded north
	# roll passes south, east, and west, and stops north. One click faces east
	# and north, south, and west pass while east stops. A flooded south roll
	# passes north, east, and west, and stops south. Opposite flooded facings
	# do not share that set. A taenia stays shut while dry and passes its
	# facing and the opposite under water. A flooded north impost passes this
	# same set and, while dry, passes only north. A dry ovolo passes every
	# heading except north and stays shut under water. A flooded north thumb
	# passes south and west. A flooded north staff passes south and east. A
	# flooded reed passes every heading. A flooded north billet passes north,
	# south, and west, and stops east. A flooded north reglet passes north,
	# south, and east, and stops west. A flooded north baguette passes north,
	# east, and west, and stops south. A flooded north taenia passes north and
	# south. A flooded north necking passes north and west. A flooded north
	# listel passes north and east. A flooded north annulet passes only west.
	# A flooded north echinus passes only east. A flooded north rebate passes
	# only south. A flooded north abacus passes only north. A flooded north
	# throat passes only south.
	return dir != roll_facing(rot)

static func gutta_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, only the facing passes.
	# Flooded, the two perpendicular headings pass, so opposite facings share
	# that flooded set.
	return rotate_dir("N", posmod(int(norm_rot("gutta", rot) / 90.0), 4))

static func gutta_passes(rot: int, dir: String) -> bool:
	# Dry rule. Only the facing passes. North passes only north and stops east,
	# west, and south. One click faces east and only east passes. Opposite dry
	# facings do not share that beam. A dry cyma passes this same beam and
	# stays shut under water. A listel stays shut while dry and passes north
	# and east under water, so this piece does not repeat that pair.
	return dir == gutta_facing(rot)

static func gutta_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The two headings perpendicular to the facing pass. A flooded
	# north gutta passes east and west, and stops north and south. One click
	# faces east and only north and south pass. A flooded south gutta passes
	# the same east and west. Opposite flooded facings share that set. A dry
	# corona passes this same north pair and stays shut under water. An
	# archivolt stays shut while dry and passes east and west under water. An
	# architrave passes east and west while dry and only its facing under
	# water. A cill passes north and south while dry and east and west under
	# water. A flooded north listel passes north and east. A flooded north
	# roll passes south, east, and west, and stops north. A flooded north
	# thumb passes south and west. A flooded north staff passes south and east.
	# A flooded reed passes every heading. A flooded north taenia passes north
	# and south. A flooded north billet passes north, south, and west, and
	# stops east. A flooded north reglet passes north, south, and east, and
	# stops west. A flooded north baguette passes north, east, and west, and
	# stops south. A flooded north necking passes north and west. A flooded
	# north annulet passes only west. A flooded north echinus passes only east.
	# A flooded north rebate passes only south. A flooded north abacus passes
	# only north. A flooded north throat passes only south.
	var facing := gutta_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func dentil_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# counterclockwise heading pass. Flooded, the facing and the opposite pass,
	# so opposite flooded facings share that axis.
	return rotate_dir("N", posmod(int(norm_rot("dentil", rot) / 90.0), 4))

static func dentil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next counterclockwise heading pass. A dry
	# north dentil passes south and west, and stops north and east. One click
	# faces east and only west and north pass. Opposite dry facings do not
	# share that set. A dry ogee passes this same pair and stays shut under
	# water. A dry gutta passes only the facing, so this piece does not repeat
	# that beam. A listel stays shut while dry and passes north and east under
	# water.
	var facing := dentil_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, -1)

static func dentil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite pass. A flooded north dentil
	# passes north and south, and stops east and west. One click faces east
	# and only east and west pass. A flooded south dentil passes the same
	# north and south. Opposite flooded facings share that set. A flooded
	# north taenia passes this same pair and stays shut while dry. A dry cill
	# passes north and south and, under water, passes east and west. A flooded
	# north larmier passes north and south and, while dry, passes east and
	# west. A dry north gutta passes only north. A flooded north gutta passes
	# east and west. A flooded north roll passes south, east, and west. A
	# flooded north thumb passes south and west. A flooded north staff passes
	# south and east. A flooded reed passes every heading. A flooded north
	# billet passes north, south, and west, and stops east. A flooded north
	# reglet passes north, south, and east, and stops west. A flooded north
	# baguette passes north, east, and west, and stops south. A flooded north
	# necking passes north and west. A flooded north listel passes north and
	# east. A flooded north annulet passes only west. A flooded north echinus
	# passes only east. A flooded north rebate passes only south. A flooded
	# north abacus passes only north. A flooded north throat passes only south.
	var facing := dentil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cymatium_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the next clockwise
	# heading pass, so opposite flooded facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("cymatium", rot) / 90.0), 4))

static func cymatium_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next clockwise heading pass. A dry north
	# cymatium passes south and east, and stops north and west. One click faces
	# east and only south and west pass. Opposite dry facings do not share that
	# set. A dry torus passes this same pair and stays shut under water. No
	# straight dry set is still unused. A dry north dentil passes south and
	# west. A dry north gutta passes only the facing.
	var facing := cymatium_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func cymatium_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next clockwise heading pass. A flooded
	# north cymatium passes north and east, and stops south and west. One click
	# faces east and only east and south pass. A flooded south cymatium passes
	# south and west. Opposite flooded facings do not share that set. This is
	# not the dry set. A flooded north listel passes this same pair and stays
	# shut while dry. A flooded north staff passes south and east and stays
	# shut while dry. A dry torus passes south and east and stays shut under water.
	var facing := cymatium_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func regula_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the next counterclockwise
	# heading pass, so opposite flooded facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("regula", rot) / 90.0), 4))

static func regula_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next clockwise heading pass. A dry north
	# regula passes south and east, and stops north and west. One click faces
	# east and only south and west pass. Opposite dry facings do not share that
	# set. A dry torus passes this same pair and stays shut under water. A dry
	# cymatium passes this same pair. No straight dry set is still unused. A
	# dry north dentil passes south and west. A dry north gutta passes only north.
	var facing := regula_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func regula_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next counterclockwise heading pass. A
	# flooded north regula passes north and west, and stops south and east. One
	# click faces east and only east and north pass. A flooded south regula
	# passes south and east. Opposite flooded facings do not share that set.
	# This is not the dry set. A flooded north cymatium passes north and east.
	# A flooded north necking passes this same pair and stays shut while dry.
	# A dry scotia passes north and west and stays shut under water.
	var facing := regula_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func apophyge_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the opposite and the next counterclockwise
	# heading pass, so opposite flooded facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("apophyge", rot) / 90.0), 4))

static func apophyge_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next clockwise heading pass. A dry north
	# apophyge passes south and east, and stops north and west. One click faces
	# east and only south and west pass. Opposite dry facings do not share that
	# set. A dry torus, a dry cymatium, and a dry regula pass this same pair.
	# No straight dry set is still unused. A dry north dentil passes south and west.
	var facing := apophyge_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func apophyge_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The opposite and the next counterclockwise heading pass. A
	# flooded north apophyge passes south and west, and stops north and east.
	# One click faces east and only west and north pass. A flooded south
	# apophyge passes north and east. Opposite flooded facings do not share that
	# set. This is not the dry set, and it is not a flooded regula, which passes
	# north and west. A flooded north thumb passes this same pair and stays shut
	# while dry. A dry ogee and a dry dentil pass south and west.
	var facing := apophyge_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, -1)

static func plinth_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# clockwise heading pass. Flooded, the facing and the opposite pass, so
	# opposite flooded facings share that set.
	return rotate_dir("N", posmod(int(norm_rot("plinth", rot) / 90.0), 4))

static func plinth_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next clockwise heading pass. A dry north
	# plinth passes south and east, and stops north and west. One click faces
	# east and only south and west pass. Opposite dry facings do not share that
	# set. A dry torus, a dry cymatium, a dry regula, and a dry apophyge pass
	# this same pair. No straight dry set is still unused.
	var facing := plinth_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func plinth_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite pass. A flooded north plinth
	# passes north and south, and stops east and west. One click faces east and
	# only east and west pass. A flooded south plinth passes the same north and
	# south. Opposite flooded facings share that set. This is not the dry set.
	# A flooded north staff already passes south and east, so this piece does
	# not take that water. A flooded north apophyge passes south and west. A
	# flooded north regula passes north and west. A flooded north cymatium
	# passes north and east. A flooded north taenia passes this same pair and
	# stays shut while dry.
	var facing := plinth_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func mutule_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the opposite and the next
	# clockwise heading pass. Flooded, every heading except the facing passes,
	# so opposite flooded facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("mutule", rot) / 90.0), 4))

static func mutule_passes(rot: int, dir: String) -> bool:
	# Dry rule. The opposite and the next clockwise heading pass. A dry north
	# mutule passes south and east, and stops north and west. One click faces
	# east and only south and west pass. Opposite dry facings do not share that
	# set. A dry torus, a dry cymatium, a dry regula, a dry apophyge, and a dry
	# plinth pass this same pair. No straight dry set is still unused.
	var facing := mutule_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func mutule_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the facing passes. A flooded north
	# mutule passes east, south, and west, and stops north. One click faces
	# east and only north, south, and west pass. A flooded south mutule passes
	# north, east, and west. Opposite flooded facings do not share that set.
	# This is not the dry set. The two perpendiculars are already a molding: a
	# flooded north gutta, a flooded north cill, and a flooded north archivolt
	# pass east and west. No straight flooded set is still unused. A flooded
	# north roll passes this same water and stays shut while dry. An impost
	# passes it too. A flooded north plinth passes north and south. A flooded
	# north staff passes south and east. A flooded north apophyge passes south
	# and west. A flooded north regula passes north and west. A flooded north
	# cymatium passes north and east.
	var facing := mutule_facing(rot)
	return dir != facing

static func modillion_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, every heading except the
	# facing passes. Flooded, every heading except the opposite passes, so
	# opposite flooded facings do not share that set.
	return rotate_dir("N", posmod(int(norm_rot("modillion", rot) / 90.0), 4))

static func modillion_passes(rot: int, dir: String) -> bool:
	# Dry rule. Every heading except the facing passes. A dry north modillion
	# passes east, south, and west, and stops north. One click faces east and
	# only north, south, and west pass. Opposite dry facings do not share that
	# set. Every three-heading dry set, every single heading, and all four are
	# already passed by some molding on some facing. A dry ovolo and a dry hood
	# pass this same east, south, and west. A dry mutule passes only south and
	# east, so it misses. No straight pair is reused.
	var facing := modillion_facing(rot)
	return dir != facing

static func modillion_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite passes. A flooded north
	# modillion passes north, east, and west, and stops south. One click faces
	# east and only north, east, and south pass. A flooded south modillion
	# passes east, south, and west. Opposite flooded facings do not share that
	# set. This is not the mutule water: a flooded north mutule passes east,
	# south, and west. Every flooded set that is not a straight pair is already
	# taken. A flooded north threshold and a flooded north baguette pass north,
	# east, and west. A dry roll stops every heading, and a dry impost passes
	# only north, so both miss these charts. A flooded north roll and a flooded
	# north impost pass east, south, and west. A flooded north plinth passes
	# north and south. A flooded north apophyge passes south and west. A flooded
	# north regula passes north and west. A flooded north cymatium passes north
	# and east. A flooded north staff passes south and east. A flooded north
	# gutta, a flooded north cill, and a flooded north archivolt pass east and
	# west.
	var facing := modillion_facing(rot)
	return dir != rotate_dir(facing, 2)

static func triglyph_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. Dry, the facing and the opposite
	# pass, so opposite facings share that pair. Flooded, every heading passes.
	return rotate_dir("N", posmod(int(norm_rot("triglyph", rot) / 90.0), 4))

static func triglyph_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the opposite pass. A dry north triglyph passes
	# north and south, and stops east and west. One click faces east and only
	# east and west pass. A dry south triglyph passes the same north and south.
	# Every heading except the clockwise one is already taken: a dry fascia and
	# a dry beak pass north, south, and west, and a dry modillion passes that
	# same set while facing east. No unused dry set remains. Every three-heading
	# set is passed by a modillion, an ovolo, or a hood. Every single heading is
	# passed by a threshold. Every diagonal pair is passed by a mutule, a plinth,
	# an apophyge, a regula, or a cymatium. All four would also clear the starting
	# rotation. This straight pair is the set those moldings miss. A dry cill, a
	# dry mullion, a dry jamb, a dry corona, a dry larmier, and a dry architrave
	# already pass north and south.
	var facing := triglyph_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func triglyph_flood_passes(_rot: int, _dir: String) -> bool:
	# Flooded rule. Every heading passes. A flooded north triglyph passes north,
	# east, south, and west. One click still passes every heading. Every heading
	# except the counterclockwise one is already taken, and that set is not the
	# modillion water: a flooded north modillion passes north, east, and west.
	# No unused flooded set remains. A flooded reed already passes every heading
	# and stays shut while dry. A flooded modillion, mutule, threshold, and
	# baguette each stop one heading. A flooded plinth passes north and south.
	# A flooded apophyge passes south and west. A flooded regula passes north and
	# west. A flooded cymatium passes north and east. A flooded hood passes only
	# north. A dry ovolo stays shut under water.
	return true

static func acroterion_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("acroterion", rot) / 90.0), 4))

static func acroterion_passes(_rot: int, _dir: String) -> bool:
	# Dry rule. Every heading passes. A dry north acroterion passes north,
	# east, south, and west. Every other facing passes that same set. A dry
	# lintel already passes every heading and stays shut under water. No
	# molding owns this dry mask together with the flooded pair below.
	return true

static func acroterion_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next clockwise heading pass. A flooded
	# north acroterion passes north and east and stops south and west. One
	# click faces it east and only east and south pass. A flooded listel and a
	# flooded cymatium already pass north and east. A flooded reed passes
	# every heading. This pair is not the triglyph pair and not the modillion
	# pair. No single molding already owns both masks.
	var facing := acroterion_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func antefix_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("antefix", rot) / 90.0), 4))

static func antefix_passes(rot: int, dir: String) -> bool:
	# Dry rule. The two perpendicular headings pass. A dry north antefix passes
	# east and west and stops north and south. One click faces it east and only
	# north and south pass. A dry south antefix passes the same east and west.
	# A dry transom, corona, larmier, and architrave already pass east and west
	# while facing north. This is the next unowned pair after the acroterion
	# pair. No molding owns east and west together with only west under water.
	var facing := antefix_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func antefix_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the counterclockwise heading passes. A flooded north
	# antefix passes west and stops north, east, and south. One click faces it
	# east and only north passes. A flooded drip already passes only west while
	# facing north. A flooded listel passes north and east. This pair is not
	# the acroterion pair, the triglyph pair, or the modillion pair.
	var facing := antefix_facing(rot)
	return dir == rotate_dir(facing, -1)

static func metope_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("metope", rot) / 90.0), 4))

static func metope_passes(rot: int, dir: String) -> bool:
	# Dry rule. Only the facing passes. A dry north metope passes north and
	# stops east, south, and west. One click faces it east and only east
	# passes. A dry casement, cyma, impost, and gutta already pass only north.
	# This is the next unowned pair after the antefix pair. No molding owns
	# only north together with only south under water.
	return dir == metope_facing(rot)

static func metope_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the opposite passes. A flooded north metope passes
	# south and stops north, east, and west. One click faces it east and only
	# west passes. A flooded throat and a flooded rebate already pass only
	# south. This pair is not the antefix pair, the acroterion pair, the
	# triglyph pair, or the modillion pair.
	var facing := metope_facing(rot)
	return dir == rotate_dir(facing, 2)

static func antepagment_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("antepagment", rot) / 90.0), 4))

static func antepagment_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# antepagment passes north and east and stops south and west. One click
	# faces it east and only east and south pass. A dry astragal already passes
	# north and east. This is the next unowned pair after the metope pair. No
	# molding owns north and east together with north and west under water.
	var facing := antepagment_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func antepagment_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next counterclockwise heading pass. A
	# flooded north antepagment passes north and west and stops east and south.
	# One click faces it east and only east and north pass. A flooded necking
	# and a flooded regula already pass north and west. This pair is not the
	# metope pair, the antefix pair, the acroterion pair, the triglyph pair, or
	# the modillion pair.
	var facing := antepagment_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func diazoma_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("diazoma", rot) / 90.0), 4))

static func diazoma_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# diazoma passes north and east and stops south and west. One click faces
	# it east and only east and south pass. A dry astragal already passes north
	# and east. This is the next unowned pair after the antepagment pair. No
	# molding owns north and east together with north, east, and south under water.
	var facing := diazoma_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func diazoma_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next counterclockwise one passes.
	# A flooded north diazoma passes north, east, and south and stops west. One
	# click faces it east and east, south, and west pass while north stops. A
	# flooded reglet already passes north, east, and south. A dry soffit passes
	# that same set and stays shut under water. This pair is not the
	# antepagment pair, the metope pair, the antefix pair, the acroterion pair,
	# the triglyph pair, or the modillion pair.
	var facing := diazoma_facing(rot)
	return dir != rotate_dir(facing, -1)

static func sima_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("sima", rot) / 90.0), 4))

static func sima_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# sima passes north and east and stops south and west. One click faces it
	# east and only east and south pass. A dry astragal, a dry antepagment, and
	# a dry diazoma already pass north and east. This is the next unowned pair
	# after the diazoma pair. No molding owns north and east together with
	# north, south, and west under water.
	var facing := sima_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func sima_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next clockwise one passes. A
	# flooded north sima passes north, south, and west and stops east. One
	# click faces it east and north, east, and west pass while south stops. A
	# flooded billet already passes north, south, and west. This pair is not
	# the diazoma pair, the antepagment pair, the metope pair, the antefix
	# pair, the acroterion pair, the triglyph pair, or the modillion pair.
	var facing := sima_facing(rot)
	return dir != rotate_dir(facing, 1)

static func chamfer_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("chamfer", rot) / 90.0), 4))

static func chamfer_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# chamfer passes north and east and stops south and west. One click faces
	# it east and only east and south pass. A dry astragal, a dry antepagment,
	# a dry diazoma, and a dry sima already pass north and east. This is the
	# next unowned pair after the sima pair. No molding owns north and east
	# together with every heading under water.
	var facing := chamfer_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func chamfer_flood_passes(_rot: int, dir: String) -> bool:
	# Flooded rule. Every heading passes. A flooded north chamfer passes
	# north, east, south, and west. One click still passes every heading. A
	# flooded reed already passes every heading and stays shut while dry.
	# This pair is not the sima pair, the diazoma pair, the antepagment pair,
	# the metope pair, the antefix pair, the acroterion pair, the triglyph
	# pair, or the modillion pair.
	return dir == "N" or dir == "E" or dir == "S" or dir == "W"

static func girdle_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("girdle", rot) / 90.0), 4))

static func girdle_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# girdle passes north and east and stops south and west. One click faces
	# it east and only east and south pass. A dry astragal, a dry antepagment,
	# a dry diazoma, a dry sima, and a dry chamfer already pass north and east.
	# This is the next unowned pair after the chamfer pair. No molding owns
	# north and east together with east and south under water.
	var facing := girdle_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func girdle_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The opposite and the next clockwise heading pass. A
	# flooded north girdle passes east and south and stops north and west.
	# One click faces it east and only south and west pass. A flooded staff
	# already passes east and south. This pair is not the chamfer pair, the
	# sima pair, the diazoma pair, the antepagment pair, the metope pair, the
	# antefix pair, the acroterion pair, the triglyph pair, or the modillion
	# pair.
	var facing := girdle_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, 1)

static func trochilus_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("trochilus", rot) / 90.0), 4))

static func trochilus_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# trochilus passes north and east and stops south and west. One click
	# faces it east and only east and south pass. A dry astragal, a dry
	# antepagment, a dry diazoma, a dry sima, a dry chamfer, and a dry girdle
	# already pass north and east. This is the next unowned pair after the
	# girdle pair. No molding owns north and east together with south and west
	# under water.
	var facing := trochilus_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func trochilus_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The opposite and the next counterclockwise heading pass.
	# A flooded north trochilus passes south and west and stops north and east.
	# One click faces it east and only north and west pass. A flooded thumb and
	# a flooded apophyge already pass south and west. This pair is not the
	# girdle pair, the chamfer pair, the sima pair, the diazoma pair, the
	# antepagment pair, the metope pair, the antefix pair, the acroterion pair,
	# the triglyph pair, or the modillion pair.
	var facing := trochilus_facing(rot)
	return dir == rotate_dir(facing, 2) or dir == rotate_dir(facing, -1)

static func talon_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("talon", rot) / 90.0), 4))

static func talon_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north talon passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia already passes
	# north and west. This is the next unowned pair after the trochilus pair.
	# No molding owns north and west together with only west under water.
	var facing := talon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func talon_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the next counterclockwise heading passes. A flooded
	# north talon passes west and stops north, east, and south. One click
	# faces it east and only north passes. A flooded drip, a flooded annulet,
	# and a flooded antefix already pass only west. This pair is not the
	# trochilus pair, the girdle pair, the chamfer pair, the sima pair, the
	# diazoma pair, the antepagment pair, the metope pair, the antefix pair,
	# the acroterion pair, the triglyph pair, or the modillion pair.
	var facing := talon_facing(rot)
	return dir == rotate_dir(facing, -1)

static func bellcast_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("bellcast", rot) / 90.0), 4))

static func bellcast_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north bellcast passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia already passes
	# north and west. This is the next unowned pair after the talon pair. No
	# molding owns north and west together with only east under water.
	var facing := bellcast_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func bellcast_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the next clockwise heading passes. A flooded north
	# bellcast passes east and stops north, south, and west. One click faces
	# it east and only south passes. A flooded beak and a flooded echinus
	# already pass only east. This pair is not the talon pair, the trochilus
	# pair, the girdle pair, the chamfer pair, the sima pair, the diazoma pair,
	# the antepagment pair, the metope pair, the antefix pair, the acroterion
	# pair, the triglyph pair, or the modillion pair.
	var facing := bellcast_facing(rot)
	return dir == rotate_dir(facing, 1)

static func bolection_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("bolection", rot) / 90.0), 4))

static func bolection_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north bolection passes north and west and stops south and east. One
	# click faces it east and only north and east pass. A dry scotia, a dry
	# talon, and a dry bellcast already pass north and west. This is the next
	# unowned pair after the bellcast pair. No molding owns north and west
	# together with only north under water.
	var facing := bolection_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func bolection_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the facing passes. A flooded north bolection passes
	# north and stops east, south, and west. One click faces it east and only
	# east passes. A flooded hood, a flooded architrave, and a flooded abacus
	# already pass only north. This pair is not the bellcast pair and not the
	# talon pair.
	var facing := bolection_facing(rot)
	return dir == facing

static func nosing_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("nosing", rot) / 90.0), 4))

static func nosing_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north nosing passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon,
	# a dry bellcast, and a dry bolection already pass north and west. This
	# is the next unowned pair after the bolection pair. No molding owns
	# north and west together with only south under water.
	var facing := nosing_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func nosing_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Only the opposite heading passes. A flooded north nosing
	# passes south and stops north, east, and west. One click faces it east
	# and only west passes. A flooded throat, a flooded rebate, and a flooded
	# metope already pass only south. This pair is not the bolection pair,
	# the bellcast pair, or the talon pair.
	var facing := nosing_facing(rot)
	return dir == rotate_dir(facing, 2)

static func embrasure_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("embrasure", rot) / 90.0), 4))

static func embrasure_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north embrasure passes north and west and stops south and east. One
	# click faces it east and only north and east pass. A dry scotia, a dry
	# talon, a dry bellcast, a dry bolection, and a dry nosing already pass
	# north and west. This is the next unowned pair after the nosing pair.
	# No molding owns north and west together with north and south under water.
	var facing := embrasure_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func embrasure_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading pass. A flooded north
	# embrasure passes north and south and stops east and west. One click
	# faces it east and only east and west pass. A flooded larmier, a flooded
	# taenia, a flooded dentil, and a flooded plinth already pass north and
	# south. This pair is not the nosing pair, the bolection pair, the
	# bellcast pair, or the talon pair.
	var facing := embrasure_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func splay_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("splay", rot) / 90.0), 4))

static func splay_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north splay passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon,
	# a dry bellcast, a dry bolection, a dry nosing, and a dry embrasure
	# already pass north and west. This is the next unowned pair after the
	# embrasure pair. No molding owns north and west together with east and
	# west under water.
	var facing := splay_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func splay_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The next clockwise heading and the next counterclockwise
	# heading pass. A flooded north splay passes east and west and stops
	# north and south. One click faces it east and only north and south pass.
	# A flooded cill, a flooded archivolt, and a flooded gutta already pass
	# east and west. This pair is not the embrasure pair, the nosing pair,
	# the bolection pair, the bellcast pair, or the talon pair.
	var facing := splay_facing(rot)
	return dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func reveal_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("reveal", rot) / 90.0), 4))

static func reveal_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north reveal passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon,
	# a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, and a
	# dry splay already pass north and west. This is the next unowned pair
	# after the splay pair. No molding owns north and west together with
	# north, east, and west under water.
	var facing := reveal_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func reveal_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite passes. A flooded north
	# reveal passes north, east, and west and stops south. One click faces it
	# east and passes north, east, and south and stops west. A flooded
	# threshold, a flooded baguette, and a flooded modillion already pass
	# north, east, and west. This pair is not the splay pair, the embrasure
	# pair, the nosing pair, the bolection pair, the bellcast pair, or the
	# talon pair.
	var facing := reveal_facing(rot)
	return dir != rotate_dir(facing, 2)

static func arris_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("arris", rot) / 90.0), 4))

static func arris_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north arris passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon,
	# a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry
	# splay, and a dry reveal already pass north and west. This is the next
	# unowned pair after the reveal pair. No molding owns north and west
	# together with east, south, and west under water.
	var facing := arris_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func arris_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the facing passes. A flooded north
	# arris passes east, south, and west and stops north. One click faces it
	# east and passes north, south, and west and stops east. A flooded impost,
	# a flooded roll, and a flooded mutule already pass east, south, and west.
	# This pair is not the reveal pair, the splay pair, the embrasure pair,
	# the nosing pair, the bolection pair, the bellcast pair, or the talon pair.
	var facing := arris_facing(rot)
	return dir != facing

static func ingo_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("ingo", rot) / 90.0), 4))

static func ingo_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north ingo passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon,
	# a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry
	# splay, a dry reveal, and a dry arris already pass north and west. This
	# is the next unowned pair after the arris pair. No molding owns north
	# and west together with north and east under water.
	var facing := ingo_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func ingo_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next clockwise heading pass. A flooded
	# north ingo passes north and east and stops south and west. One click
	# faces it east and only east and south pass. A flooded listel, a flooded
	# cymatium, and a flooded acroterion already pass north and east. This
	# pair is not the arris pair, the reveal pair, the splay pair, the
	# embrasure pair, the nosing pair, the bolection pair, the bellcast pair,
	# or the talon pair.
	var facing := ingo_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func scontion_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("scontion", rot) / 90.0), 4))

static func scontion_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north scontion passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon, a
	# dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry
	# splay, a dry reveal, a dry arris, and a dry ingo already pass north and
	# west. This is the next unowned pair after the ingo pair. No molding owns
	# north and west together with north and west under water.
	var facing := scontion_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func scontion_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the next counterclockwise heading pass. A
	# flooded north scontion passes north and west and stops south and east.
	# One click faces it east and only north and east pass. A flooded necking,
	# a flooded regula, and a flooded antepagment already pass north and west.
	# This pair is not the ingo pair, the arris pair, the reveal pair, the
	# splay pair, the embrasure pair, the nosing pair, the bolection pair, the
	# bellcast pair, or the talon pair.
	var facing := scontion_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func scoinson_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("scoinson", rot) / 90.0), 4))

static func scoinson_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# north scoinson passes north and west and stops south and east. One click
	# faces it east and only north and east pass. A dry scotia, a dry talon, a
	# dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry
	# splay, a dry reveal, a dry arris, a dry ingo, and a dry scontion already
	# pass north and west. This is the next unowned pair after the scontion
	# pair. No molding owns north and west together with north, east, and
	# south under water.
	var facing := scoinson_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func scoinson_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next counterclockwise one passes.
	# A flooded north scoinson passes north, east, and south and stops west.
	# One click faces it east and east, south, and west pass while north
	# stops. A flooded reglet and a flooded diazoma already pass north, east,
	# and south. This pair is not the scontion pair, the ingo pair, the arris
	# pair, the reveal pair, the splay pair, the embrasure pair, the nosing
	# pair, the bolection pair, the bellcast pair, or the talon pair.
	var facing := scoinson_facing(rot)
	return dir != rotate_dir(facing, -1)

static func lining_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south.
	return rotate_dir("W", posmod(int(norm_rot("lining", rot) / 90.0), 4))

static func lining_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# west lining passes west and south and stops north and east. One click
	# faces it north and only north and west pass. A dry ogee and a dry dentil
	# already pass west and south. This is the scoinson rule with the facing
	# turned from north to west.
	var facing := lining_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func lining_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next counterclockwise one passes.
	# A flooded west lining passes west, north, and east and stops south. One
	# click faces it north and north, east, and south pass while west stops.
	# A flooded threshold, a flooded baguette, a flooded modillion, and a
	# flooded reveal already pass west, north, and east. A flooded reglet
	# facing west and a flooded diazoma facing west pass this same set.
	var facing := lining_facing(rot)
	return dir != rotate_dir(facing, -1)

static func backband_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east.
	return rotate_dir("S", posmod(int(norm_rot("backband", rot) / 90.0), 4))

static func backband_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# south backband passes south and east and stops north and west. One click
	# faces it west and only west and south pass. A dry torus, a dry cymatium,
	# a dry regula, a dry apophyge, a dry plinth, and a dry mutule already
	# pass south and east. This is the lining rule with the facing turned
	# from west to south.
	var facing := backband_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func backband_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next counterclockwise one passes.
	# A flooded south backband passes north, south, and west and stops east.
	# One click faces it west and west, north, and east pass while south stops.
	# A flooded billet and a flooded sima already pass north, south, and west.
	# A south-facing lining and a south-facing scoinson pass this same set.
	var facing := backband_facing(rot)
	return dir != rotate_dir(facing, -1)

static func nogging_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north.
	return rotate_dir("E", posmod(int(norm_rot("nogging", rot) / 90.0), 4))

static func nogging_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next counterclockwise heading pass. A dry
	# east nogging passes east and north and stops south and west. One click
	# faces it south and only south and east pass. A dry astragal, a dry
	# antepagment, a dry diazoma, a dry sima, a dry chamfer, a dry girdle, and
	# a dry trochilus already pass east and north. This is the backband rule
	# with the facing turned from south to east.
	var facing := nogging_facing(rot)
	return dir == facing or dir == rotate_dir(facing, -1)

static func nogging_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next counterclockwise one passes.
	# A flooded east nogging passes east, south, and west and stops north. One
	# click faces it south and north, south, and west pass while east stops.
	# A flooded impost, a flooded roll, a flooded arris, and a flooded mutule
	# already pass east, south, and west. An east-facing backband passes this
	# same set.
	var facing := nogging_facing(rot)
	return dir != rotate_dir(facing, -1)

static func chambranle_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west.
	return rotate_dir("N", posmod(int(norm_rot("chambranle", rot) / 90.0), 4))

static func chambranle_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry north
	# chambranle passes north and east and stops south and west. One click
	# faces it east and only east and south pass. A dry nogging already passes
	# north and east. A north-facing sima passes this same dry set.
	var facing := chambranle_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func chambranle_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next clockwise one passes. A
	# flooded north chambranle passes north, south, and west and stops east.
	# One click faces it east and north, east, and west pass while south stops.
	# A flooded nogging stops north, so it misses this mask. A north-facing
	# sima, a flooded billet, and a flooded backband pass this same set.
	var facing := chambranle_facing(rot)
	return dir != rotate_dir(facing, 1)

static func dwang_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south.
	return rotate_dir("W", posmod(int(norm_rot("dwang", rot) / 90.0), 4))

static func dwang_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry west
	# dwang passes west and north and stops south and east. One click faces
	# it north and only north and east pass. A dry scotia, a dry talon, a dry
	# bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay,
	# a dry reveal, a dry ingo, a dry scontion, and a dry scoinson already
	# pass west and north. This is the chambranle rule with the facing turned
	# from north to west.
	var facing := dwang_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func dwang_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next clockwise one passes. A
	# flooded west dwang passes west, east, and south and stops north. One
	# click faces it north and north, south, and west pass while east stops.
	# A flooded impost, a flooded roll, a flooded mutule, and a flooded
	# nogging already pass west, east, and south. A west-facing chambranle
	# passes this same set.
	var facing := dwang_facing(rot)
	return dir != rotate_dir(facing, 1)

static func cripple_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east.
	return rotate_dir("S", posmod(int(norm_rot("cripple", rot) / 90.0), 4))

static func cripple_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry south
	# cripple passes south and west and stops north and east. One click faces
	# it west and only west and north pass. A dry dentil, a dry ogee, and a
	# west-facing lining already pass south and west. This is the dwang rule
	# with the facing turned from west to south.
	var facing := cripple_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func cripple_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next clockwise one passes. A
	# flooded south cripple passes south, east, and north and stops west. One
	# click faces it west and west, east, and south pass while north stops.
	# A north-facing diazoma, a north-facing reglet, and a north-facing
	# scoinson already pass south, east, and north. A south-facing dwang
	# passes this same set.
	var facing := cripple_facing(rot)
	return dir != rotate_dir(facing, 1)

static func ashlar_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north.
	return rotate_dir("E", posmod(int(norm_rot("ashlar", rot) / 90.0), 4))

static func ashlar_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the next clockwise heading pass. A dry east
	# ashlar passes east and south and stops north and west. One click faces
	# it south and only south and west pass. A dry torus, a dry apophyge, a
	# dry cymatium, a dry mutule, a dry plinth, a dry regula, and a
	# south-facing backband already pass east and south. This is the cripple
	# rule with the facing turned from south to east.
	var facing := ashlar_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1)

static func ashlar_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the next clockwise one passes. A
	# flooded east ashlar passes east, north, and west and stops south. One
	# click faces it south and south, east, and north pass while west stops.
	# A north-facing baguette, a north-facing modillion, a north-facing
	# reveal, a north-facing threshold, and a west-facing lining already pass
	# east, north, and west. An east-facing cripple passes this same set.
	var facing := ashlar_facing(rot)
	return dir != rotate_dir(facing, 1)


static func quoin_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. Opposite facings
	# share the dry set.
	return rotate_dir("N", posmod(int(norm_rot("quoin", rot) / 90.0), 4))

static func quoin_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the opposite heading. A dry north quoin passes
	# north and south and stops east and west. One click faces it east and
	# only east and west pass. A north cill, a north jamb, and a north
	# triglyph already pass north and south.
	var facing := quoin_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func quoin_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite. A flooded north quoin
	# passes north, east, and west and stops south. One click faces it east
	# and north, east, and south pass while west stops. An east ashlar, a
	# north baguette, a north threshold, a north modillion, a north reveal,
	# and a west lining already pass north, east, and west.
	var facing := quoin_facing(rot)
	return dir != rotate_dir(facing, 2)


static func perpend_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. Opposite facings
	# share the dry set.
	return rotate_dir("W", posmod(int(norm_rot("perpend", rot) / 90.0), 4))

static func perpend_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the opposite heading. A dry west perpend passes
	# west and east and stops north and south. One click faces it north and
	# only north and south pass.
	var facing := perpend_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func perpend_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite. A flooded west perpend
	# passes west, north, and south and stops east. One click faces it north
	# and north, east, and west pass while south stops.
	var facing := perpend_facing(rot)
	return dir != rotate_dir(facing, 2)


static func closer_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. Opposite facings
	# share the dry set.
	return rotate_dir("S", posmod(int(norm_rot("closer", rot) / 90.0), 4))

static func closer_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the opposite heading. A dry south closer passes
	# south and north and stops east and west. One click faces it west and
	# only east and west pass.
	var facing := closer_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func closer_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite. A flooded south closer
	# passes south, east, and west and stops north. One click faces it west
	# and west, north, and south pass while east stops.
	var facing := closer_facing(rot)
	return dir != rotate_dir(facing, 2)


static func voussoir_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. Opposite facings
	# share the dry set.
	return rotate_dir("E", posmod(int(norm_rot("voussoir", rot) / 90.0), 4))

static func voussoir_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and the opposite heading. A dry east voussoir passes
	# east and west and stops north and south. One click faces it south and
	# only north and south pass.
	var facing := voussoir_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func voussoir_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. Every heading except the opposite. A flooded east voussoir
	# passes east, north, and south and stops west. One click faces it south
	# and south, east, and west pass while north stops.
	var facing := voussoir_facing(rot)
	return dir != rotate_dir(facing, 2)

static func kneeler_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("kneeler", rot) / 90.0), 4))

static func kneeler_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north kneeler passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := kneeler_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func kneeler_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# kneeler passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := kneeler_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func skewback_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("skewback", rot) / 90.0), 4))

static func skewback_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west skewback passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := skewback_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func skewback_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# skewback passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := skewback_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func springer_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("springer", rot) / 90.0), 4))

static func springer_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south springer passes
	# south, east, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := springer_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func springer_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# springer passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := springer_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func intrados_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("intrados", rot) / 90.0), 4))

static func intrados_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east intrados passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := intrados_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func intrados_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# intrados passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := intrados_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func extrados_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("extrados", rot) / 90.0), 4))

static func extrados_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north extrados passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := extrados_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func extrados_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# extrados passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := extrados_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func octofoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("octofoil", rot) / 90.0), 4))

static func octofoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east octofoil passes
	# east, south, and north and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := octofoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func octofoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# octofoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := octofoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func multifoil_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("multifoil", rot) / 90.0), 4))

static func multifoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north multifoil passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := multifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func multifoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# multifoil passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := multifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func polyfoil_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("polyfoil", rot) / 90.0), 4))

static func polyfoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west polyfoil passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := polyfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func polyfoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# polyfoil passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := polyfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func nonfoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("nonfoil", rot) / 90.0), 4))

static func nonfoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south nonfoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := nonfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func nonfoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# nonfoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while north and south stop.
	var facing := nonfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func unifoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("unifoil", rot) / 90.0), 4))

static func unifoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east unifoil passes
	# east, south, and north and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := unifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func unifoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# unifoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := unifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func foilwork_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("foilwork", rot) / 90.0), 4))

static func foilwork_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north foilwork passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := foilwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func foilwork_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# foilwork passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := foilwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func foilage_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("foilage", rot) / 90.0), 4))

static func foilage_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west foilage passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := foilage_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func foilage_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# foilage passes west and east and stops north and south. One click
	# faces it north and north and south pass while west and east stop.
	var facing := foilage_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func trefoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("trefoil", rot) / 90.0), 4))

static func trefoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south trefoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := trefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func trefoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# trefoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while south and north stop.
	var facing := trefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func bifoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("bifoil", rot) / 90.0), 4))

static func bifoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east bifoil passes
	# east, south, and north and stops west. One click faces it south and
	# south, west, and east pass.
	var facing := bifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func bifoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# bifoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := bifoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func hexafoil_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("hexafoil", rot) / 90.0), 4))

static func hexafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north hexafoil passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := hexafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func hexafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# hexafoil passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := hexafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func septfoil_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("septfoil", rot) / 90.0), 4))

static func septfoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west septfoil passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := septfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func septfoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# septfoil passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := septfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func octafoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("octafoil", rot) / 90.0), 4))

static func octafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south octafoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := octafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func octafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# octafoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while south and north stop.
	var facing := octafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func nonafoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("nonafoil", rot) / 90.0), 4))

static func nonafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east nonafoil passes
	# east, south, and north and stops west. One click faces it south and
	# south, west, and east pass.
	var facing := nonafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func nonafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# nonafoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := nonafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func decafoil_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("decafoil", rot) / 90.0), 4))

static func decafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north decafoil passes
	# north, east, and west and stops south. One click faces it east and
	# east, north, and south pass.
	var facing := decafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func decafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# decafoil passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := decafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func hendecafoil_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("hendecafoil", rot) / 90.0), 4))

static func hendecafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west hendecafoil passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := hendecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func hendecafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# hendecafoil passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := hendecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func tridecafoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("tridecafoil", rot) / 90.0), 4))

static func tridecafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south tridecafoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := tridecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func tridecafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# tridecafoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while south and north stop.
	var facing := tridecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func hexadecafoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("hexadecafoil", rot) / 90.0), 4))

static func hexadecafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east hexadecafoil passes
	# east, south, and north and stops west. One click faces it south and
	# south, west, and east pass.
	var facing := hexadecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func hexadecafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# hexadecafoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := hexadecafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func icosafoil_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("icosafoil", rot) / 90.0), 4))

static func icosafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north icosafoil passes
	# north, east, and west and stops south. One click faces it east and
	# east, north, and south pass.
	var facing := icosafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func icosafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# icosafoil passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := icosafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func icositetrafoil_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("icositetrafoil", rot) / 90.0), 4))

static func icositetrafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west icositetrafoil passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := icositetrafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func icositetrafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# icositetrafoil passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := icositetrafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func icosiheptafoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("icosiheptafoil", rot) / 90.0), 4))

static func icosiheptafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south icosiheptafoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := icosiheptafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func icosiheptafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# icosiheptafoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while north and south stop.
	var facing := icosiheptafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func triacontafoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("triacontafoil", rot) / 90.0), 4))

static func triacontafoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east triacontafoil passes
	# east, south, and north and stops west. One click faces it south and
	# south, west, and east pass.
	var facing := triacontafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func triacontafoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# triacontafoil passes east and west and stops south and north. One click
	# faces it south and south and north pass while east and west stop.
	var facing := triacontafoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func heptfoil_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("heptfoil", rot) / 90.0), 4))

static func heptfoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south heptfoil passes
	# south, west, and east and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := heptfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func heptfoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# heptfoil passes south and north and stops west and east. One click
	# faces it west and west and east pass while north and south stop.
	var facing := heptfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func sexfoil_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("sexfoil", rot) / 90.0), 4))

static func sexfoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west sexfoil passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := sexfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func sexfoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# sexfoil passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := sexfoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cinquefoil_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("cinquefoil", rot) / 90.0), 4))

static func cinquefoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north cinquefoil passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := cinquefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func cinquefoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# cinquefoil passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := cinquefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func quatrefoil_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("quatrefoil", rot) / 90.0), 4))

static func quatrefoil_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east quatrefoil passes
	# north, east, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := quatrefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func quatrefoil_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# quatrefoil passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := quatrefoil_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func medallion_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("medallion", rot) / 90.0), 4))

static func medallion_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south medallion passes
	# east, south, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := medallion_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func medallion_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# medallion passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := medallion_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func boss_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("boss", rot) / 90.0), 4))

static func boss_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west boss passes
	# north, south, and west and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := boss_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func boss_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# boss passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := boss_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func roundel_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("roundel", rot) / 90.0), 4))

static func roundel_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north roundel passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := roundel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func roundel_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# roundel passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := roundel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func rosette_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("rosette", rot) / 90.0), 4))

static func rosette_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east rosette passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := rosette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func rosette_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# rosette passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := rosette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func patera_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("patera", rot) / 90.0), 4))

static func patera_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south patera passes
	# south, east, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := patera_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func patera_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# patera passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := patera_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func palmette_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("palmette", rot) / 90.0), 4))

static func palmette_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west palmette passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := palmette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func palmette_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# palmette passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := palmette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func rinceau_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("rinceau", rot) / 90.0), 4))

static func rinceau_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north rinceau passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := rinceau_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func rinceau_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# rinceau passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := rinceau_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func pelta_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("pelta", rot) / 90.0), 4))

static func pelta_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east pelta passes
	# north, east, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := pelta_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func pelta_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# pelta passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := pelta_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func basketwork_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("basketwork", rot) / 90.0), 4))

static func basketwork_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south basketwork passes
	# east, south, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := basketwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func basketwork_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# basketwork passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := basketwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func strapwork_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("strapwork", rot) / 90.0), 4))

static func strapwork_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west strapwork passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := strapwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func strapwork_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# strapwork passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := strapwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func knotwork_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("knotwork", rot) / 90.0), 4))

static func knotwork_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north knotwork passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := knotwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func knotwork_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# knotwork passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := knotwork_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func diaper_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("diaper", rot) / 90.0), 4))

static func diaper_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east diaper passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := diaper_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func diaper_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# diaper passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := diaper_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func interlace_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("interlace", rot) / 90.0), 4))

static func interlace_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south interlace passes
	# east, south, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := interlace_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func interlace_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# interlace passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := interlace_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func helix_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("helix", rot) / 90.0), 4))

static func helix_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west helix passes west,
	# north, and south and stops east. One click faces it north and north,
	# east, and west pass.
	var facing := helix_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func helix_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# helix passes west and east and stops north and south. One click faces
	# it north and north and south pass while east and west stop.
	var facing := helix_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func guilloche_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("guilloche", rot) / 90.0), 4))

static func guilloche_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north guilloche passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := guilloche_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func guilloche_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# guilloche passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := guilloche_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func groin_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("groin", rot) / 90.0), 4))

static func groin_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east groin passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := groin_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func groin_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# groin passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := groin_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func grille_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("grille", rot) / 90.0), 4))

static func grille_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south grille passes
	# south, east, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := grille_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func grille_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# grille passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := grille_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func grecque_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("grecque", rot) / 90.0), 4))

static func grecque_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west grecque passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := grecque_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func grecque_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# grecque passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := grecque_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func goutte_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("goutte", rot) / 90.0), 4))

static func goutte_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north goutte passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := goutte_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func goutte_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# goutte passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := goutte_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func gorge_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("gorge", rot) / 90.0), 4))

static func gorge_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east gorge passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := gorge_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func gorge_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# gorge passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := gorge_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func gola_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("gola", rot) / 90.0), 4))

static func gola_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south gola passes
	# south, east, and west and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := gola_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func gola_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# gola passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := gola_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func godroon_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("godroon", rot) / 90.0), 4))

static func godroon_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west godroon passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := godroon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func godroon_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# godroon passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := godroon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func geison_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("geison", rot) / 90.0), 4))

static func geison_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north geison passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := geison_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func geison_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# geison passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := geison_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func gargoyle_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("gargoyle", rot) / 90.0), 4))

static func gargoyle_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east gargoyle passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := gargoyle_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func gargoyle_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# gargoyle passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := gargoyle_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func gadroon_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("gadroon", rot) / 90.0), 4))

static func gadroon_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south gadroon passes
	# south, east, and west and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := gadroon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func gadroon_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# gadroon passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := gadroon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func fusarole_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("fusarole", rot) / 90.0), 4))

static func fusarole_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west fusarole passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := fusarole_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func fusarole_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# fusarole passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := fusarole_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func frieze_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("frieze", rot) / 90.0), 4))

static func frieze_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north frieze passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := frieze_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func frieze_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# frieze passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := frieze_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func fret_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("fret", rot) / 90.0), 4))

static func fret_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east fret passes east,
	# north, and south and stops west. One click faces it south and east,
	# south, and west pass.
	var facing := fret_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func fret_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east fret
	# passes east and west and stops north and south. One click faces it
	# south and south and north pass while east and west stop.
	var facing := fret_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func fleuron_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("fleuron", rot) / 90.0), 4))

static func fleuron_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south fleuron passes
	# south, east, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := fleuron_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func fleuron_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# fleuron passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := fleuron_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func egg_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("egg", rot) / 90.0), 4))

static func egg_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west egg passes west,
	# north, and south and stops east. One click faces it north and north,
	# east, and west pass.
	var facing := egg_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func egg_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west egg
	# passes west and east and stops north and south. One click faces it
	# north and north and south pass while east and west stop.
	var facing := egg_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func dart_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("dart", rot) / 90.0), 4))

static func dart_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north dart passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := dart_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func dart_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# dart passes north and south and stops east and west. One click faces
	# it east and east and west pass while north and south stop.
	var facing := dart_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func crocket_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("crocket", rot) / 90.0), 4))

static func crocket_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east crocket passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := crocket_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func crocket_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# crocket passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := crocket_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func crossette_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("crossette", rot) / 90.0), 4))

static func crossette_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south crossette passes
	# south, east, and west and stops north. One click faces it west and
	# north, south, and west pass.
	var facing := crossette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func crossette_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# crossette passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := crossette_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func console_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("console", rot) / 90.0), 4))

static func console_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west console passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := console_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func console_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# console passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := console_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cartouche_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("cartouche", rot) / 90.0), 4))

static func cartouche_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north cartouche passes
	# north, east, and west and stops south. One click faces it east and
	# north, east, and south pass.
	var facing := cartouche_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func cartouche_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# cartouche passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := cartouche_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func corbel_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("corbel", rot) / 90.0), 4))

static func corbel_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east corbel passes
	# east, north, and south and stops west. One click faces it south and
	# east, south, and west pass.
	var facing := corbel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func corbel_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# corbel passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := corbel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func cordon_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("cordon", rot) / 90.0), 4))

static func cordon_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south cordon passes
	# south, east, and west and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := cordon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func cordon_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# cordon passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := cordon_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func respond_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("respond", rot) / 90.0), 4))

static func respond_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west respond passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := respond_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func respond_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# respond passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := respond_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func tympanum_facing(rot: int) -> String:
	# Rot zero faces north. 90 east, 180 south, 270 west. A half turn stops
	# a different heading.
	return rotate_dir("N", posmod(int(norm_rot("tympanum", rot) / 90.0), 4))

static func tympanum_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry north tympanum passes
	# north, east, and west and stops south. One click faces it east and
	# east, north, and south pass.
	var facing := tympanum_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func tympanum_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded north
	# tympanum passes north and south and stops east and west. One click
	# faces it east and east and west pass while north and south stop.
	var facing := tympanum_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func spandrel_facing(rot: int) -> String:
	# Rot zero faces east. 90 south, 180 west, 270 north. A half turn stops
	# a different heading.
	return rotate_dir("E", posmod(int(norm_rot("spandrel", rot) / 90.0), 4))

static func spandrel_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry east spandrel passes
	# east, north, and south and stops west. One click faces it south and
	# south, east, and west pass.
	var facing := spandrel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func spandrel_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded east
	# spandrel passes east and west and stops north and south. One click
	# faces it south and south and north pass while east and west stop.
	var facing := spandrel_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func dosseret_facing(rot: int) -> String:
	# Rot zero faces south. 90 west, 180 north, 270 east. A half turn stops
	# a different heading.
	return rotate_dir("S", posmod(int(norm_rot("dosseret", rot) / 90.0), 4))

static func dosseret_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry south dosseret passes
	# south, east, and west and stops north. One click faces it west and
	# west, north, and south pass.
	var facing := dosseret_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func dosseret_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded south
	# dosseret passes south and north and stops east and west. One click
	# faces it west and west and east pass while north and south stop.
	var facing := dosseret_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func keystone_facing(rot: int) -> String:
	# Rot zero faces west. 90 north, 180 east, 270 south. A half turn stops
	# a different heading.
	return rotate_dir("W", posmod(int(norm_rot("keystone", rot) / 90.0), 4))

static func keystone_passes(rot: int, dir: String) -> bool:
	# Dry rule. The facing and both neighbors. A dry west keystone passes
	# west, north, and south and stops east. One click faces it north and
	# north, east, and west pass.
	var facing := keystone_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 1) or dir == rotate_dir(facing, -1)

static func keystone_flood_passes(rot: int, dir: String) -> bool:
	# Flooded rule. The facing and the opposite heading. A flooded west
	# keystone passes west and east and stops north and south. One click
	# faces it north and north and south pass while east and west stop.
	var facing := keystone_facing(rot)
	return dir == facing or dir == rotate_dir(facing, 2)

static func sluice_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The exit follows this facing.
	return rotate_dir("N", posmod(int(rot / 90.0), 4))

static func weir_color(color: String) -> String:
	# The facing exit swaps the two lantern colors. White is not painted.
	if color == "red":
		return "blue"
	if color == "blue":
		return "red"
	return color

static func weir_facing(rot: int) -> String:
	# 0 north, 90 east, 180 south, 270 west. The exit follows this facing.
	return rotate_dir("N", posmod(int(rot / 90.0), 4))

static func flood_count(chart: Dictionary, state: Dictionary) -> int:
	var phases: Array = chart["tide_phases"]
	if phases.is_empty():
		return 0
	var idx := clampi(int(state["tide_index"]), 0, phases.size() - 1)
	return int(phases[idx])

static func is_flooded(chart: Dictionary, state: Dictionary, cell: Vector2i) -> bool:
	var n := flood_count(chart, state)
	if n <= 0:
		return false
	return cell.y >= int(chart["rows"]) - n

# One beam, used to prove a mirror cycle dies. `start` is the first cell entered.
static func cast_beam(chart: Dictionary, state: Dictionary, start: Vector2i, dir: String, color: String) -> Dictionary:
	var occupants := _occupants(chart, state)
	var segments: Array = []
	var visited := {}
	var prev: Vector2i = start - VEC[dir]
	_cast(chart, state, occupants, start, dir, color, 0, visited, {}, {}, segments, prev)
	return {"segments": segments}

static func trace(chart: Dictionary, state: Dictionary) -> Dictionary:
	var occupants := _occupants(chart, state)
	var dock_hits := {}
	for raw_dock in chart["docks"]:
		var dock: Dictionary = raw_dock
		dock_hits[str(dock["id"])] = []
	var boat_lit := {}
	for raw_boat in chart["boats"]:
		var boat: Dictionary = raw_boat
		boat_lit[str(boat["id"])] = false
	var segments: Array = []
	var visited := {}
	for raw_lantern in chart["lanterns"]:
		var lantern: Dictionary = raw_lantern
		var origin := Vector2i(int(lantern["x"]), int(lantern["y"]))
		if is_flooded(chart, state, origin):
			continue
		var dir := str(lantern["dir"])
		var nxt: Vector2i = origin + VEC[dir]
		_cast(chart, state, occupants, nxt, dir, str(lantern["color"]), 0, visited, dock_hits, boat_lit, segments, origin)
	return {
		"docks": dock_hits,
		"boats": boat_lit,
		"segments": segments,
		"flood": flood_count(chart, state),
	}

static func failure_notes(chart: Dictionary, state: Dictionary) -> PackedStringArray:
	var result := trace(chart, state)
	if _pieces_share_cell(chart, state):
		return PackedStringArray(["Two pieces stand on one cell."])
	var hull := false
	var dark := false
	var wrong := false
	var glowing := false
	for raw_boat in chart["boats"]:
		var boat: Dictionary = raw_boat
		if bool(result["boats"][str(boat["id"])]):
			hull = true
	for raw_dock in chart["docks"]:
		var dock: Dictionary = raw_dock
		var hits: Array = result["docks"][str(dock["id"])]
		if bool(dock.get("keep_dark", false)):
			if not hits.is_empty():
				glowing = true
			continue
		if hits.has(str(dock["color"])):
			continue
		if hits.is_empty():
			dark = true
		else:
			wrong = true
	var notes := PackedStringArray()
	if hull:
		notes.append("A sleeping hull is still in the light.")
	if glowing:
		notes.append("A dock is in the light.")
	if wrong:
		notes.append("A dock has the wrong color.")
	if dark:
		notes.append("A dock is still dark.")
	return notes

static func is_cleared(chart: Dictionary, state: Dictionary) -> bool:
	return failure_notes(chart, state).is_empty()

static func _pieces_share_cell(chart: Dictionary, state: Dictionary) -> bool:
	if not state.has("pieces"):
		return false
	var seen := {}
	var piece_state: Dictionary = state["pieces"]
	for raw_piece in chart["pieces"]:
		var piece: Dictionary = raw_piece
		var id := str(piece["id"])
		if not piece_state.has(id):
			continue
		var pst: Dictionary = piece_state[id]
		var cell := _socket_cell(piece, str(pst["socket"]))
		var key := "%d,%d" % [cell.x, cell.y]
		if seen.has(key):
			return true
		seen[key] = true
	return false

static func _occupants(chart: Dictionary, state: Dictionary) -> Dictionary:
	var map := {}
	for raw_obs in chart["obstacles"]:
		var cell: Vector2i = raw_obs
		map[cell] = {"kind": "obstacle", "id": "pile"}
	for raw_lantern in chart["lanterns"]:
		var lantern: Dictionary = raw_lantern
		map[Vector2i(int(lantern["x"]), int(lantern["y"]))] = {
			"kind": "lantern",
			"id": str(lantern["id"]),
		}
	for raw_dock in chart["docks"]:
		var dock: Dictionary = raw_dock
		map[Vector2i(int(dock["x"]), int(dock["y"]))] = {
			"kind": "dock",
			"id": str(dock["id"]),
			"color": str(dock["color"]),
			"pass_other": bool(dock.get("pass_other", false)),
		}
	for raw_boat in chart["boats"]:
		var boat: Dictionary = raw_boat
		map[Vector2i(int(boat["x"]), int(boat["y"]))] = {
			"kind": "boat",
			"id": str(boat["id"]),
		}
	for raw_fix in chart["fixtures"]:
		var fix: Dictionary = raw_fix
		map[Vector2i(int(fix["x"]), int(fix["y"]))] = {
			"kind": str(fix["kind"]),
			"id": str(fix["id"]),
			"rot": int(fix["rot"]),
		}
	var piece_state: Dictionary = state["pieces"]
	for raw_piece in chart["pieces"]:
		var piece: Dictionary = raw_piece
		var id := str(piece["id"])
		var pst: Dictionary = piece_state[id]
		var cell := _socket_cell(piece, str(pst["socket"]))
		map[cell] = {
			"kind": str(piece["kind"]),
			"id": id,
			"rot": int(pst["rot"]),
			"player": true,
		}
	return map

static func _socket_cell(piece: Dictionary, socket_id: String) -> Vector2i:
	for raw_sock in piece["sockets"]:
		var sock: Dictionary = raw_sock
		if str(sock["id"]) == socket_id:
			return Vector2i(int(sock["x"]), int(sock["y"]))
	return Vector2i(-1, -1)

static func _cast(
	chart: Dictionary,
	state: Dictionary,
	occupants: Dictionary,
	cell: Vector2i,
	dir: String,
	color: String,
	bounces: int,
	visited: Dictionary,
	dock_hits: Dictionary,
	boat_lit: Dictionary,
	segments: Array,
	prev: Vector2i
) -> void:
	var steps := 0
	while steps < MAX_STEPS:
		steps += 1
		if bounces > MAX_BOUNCES or segments.size() > MAX_SEGMENTS:
			return
		if not _in_bounds(chart, cell):
			return
		var key := "%d,%d,%s,%s" % [cell.x, cell.y, dir, color]
		if visited.has(key):
			return
		visited[key] = true
		var flooded := is_flooded(chart, state, cell)
		if flooded and not _flood_carries(occupants, cell):
			# A flooded drip is not a full carrier. Only the dry-stopped
			# direction enters. The other three stop at the waterline.
			if not _flooded_drip_passes(occupants, cell, dir) and not _flooded_beak_passes(occupants, cell, dir) and not _flooded_hood_passes(occupants, cell, dir) and not _flooded_throat_passes(occupants, cell, dir) and not _flooded_larmier_passes(occupants, cell, dir) and not _flooded_cill_passes(occupants, cell, dir) and not _flooded_threshold_passes(occupants, cell, dir) and not _flooded_impost_passes(occupants, cell, dir) and not _flooded_architrave_passes(occupants, cell, dir) and not _flooded_archivolt_passes(occupants, cell, dir) and not _flooded_abacus_passes(occupants, cell, dir) and not _flooded_rebate_passes(occupants, cell, dir) and not _flooded_echinus_passes(occupants, cell, dir) and not _flooded_annulet_passes(occupants, cell, dir) and not _flooded_listel_passes(occupants, cell, dir) and not _flooded_necking_passes(occupants, cell, dir) and not _flooded_taenia_passes(occupants, cell, dir) and not _flooded_baguette_passes(occupants, cell, dir) and not _flooded_reglet_passes(occupants, cell, dir) and not _flooded_billet_passes(occupants, cell, dir) and not _flooded_reed_passes(occupants, cell, dir) and not _flooded_staff_passes(occupants, cell, dir) and not _flooded_thumb_passes(occupants, cell, dir) and not _flooded_roll_passes(occupants, cell, dir) and not _flooded_gutta_passes(occupants, cell, dir) and not _flooded_dentil_passes(occupants, cell, dir) and not _flooded_cymatium_passes(occupants, cell, dir) and not _flooded_regula_passes(occupants, cell, dir) and not _flooded_apophyge_passes(occupants, cell, dir) and not _flooded_plinth_passes(occupants, cell, dir) and not _flooded_mutule_passes(occupants, cell, dir) and not _flooded_modillion_passes(occupants, cell, dir) and not _flooded_triglyph_passes(occupants, cell, dir) and not _flooded_acroterion_passes(occupants, cell, dir) and not _flooded_antefix_passes(occupants, cell, dir) and not _flooded_metope_passes(occupants, cell, dir) and not _flooded_antepagment_passes(occupants, cell, dir) and not _flooded_diazoma_passes(occupants, cell, dir) and not _flooded_sima_passes(occupants, cell, dir) and not _flooded_chamfer_passes(occupants, cell, dir) and not _flooded_girdle_passes(occupants, cell, dir) and not _flooded_trochilus_passes(occupants, cell, dir) and not _flooded_talon_passes(occupants, cell, dir) and not _flooded_bellcast_passes(occupants, cell, dir) and not _flooded_bolection_passes(occupants, cell, dir) and not _flooded_nosing_passes(occupants, cell, dir) and not _flooded_embrasure_passes(occupants, cell, dir) and not _flooded_splay_passes(occupants, cell, dir) and not _flooded_reveal_passes(occupants, cell, dir) and not _flooded_arris_passes(occupants, cell, dir) and not _flooded_ingo_passes(occupants, cell, dir) and not _flooded_scontion_passes(occupants, cell, dir) and not _flooded_scoinson_passes(occupants, cell, dir) and not _flooded_lining_passes(occupants, cell, dir) and not _flooded_backband_passes(occupants, cell, dir) and not _flooded_nogging_passes(occupants, cell, dir) and not _flooded_chambranle_passes(occupants, cell, dir) and not _flooded_dwang_passes(occupants, cell, dir) and not _flooded_cripple_passes(occupants, cell, dir) and not _flooded_ashlar_passes(occupants, cell, dir) and not _flooded_quoin_passes(occupants, cell, dir) and not _flooded_perpend_passes(occupants, cell, dir) and not _flooded_closer_passes(occupants, cell, dir) and not _flooded_voussoir_passes(occupants, cell, dir) and not _flooded_kneeler_passes(occupants, cell, dir) and not _flooded_skewback_passes(occupants, cell, dir) and not _flooded_springer_passes(occupants, cell, dir) and not _flooded_intrados_passes(occupants, cell, dir) and not _flooded_extrados_passes(occupants, cell, dir) and not _flooded_keystone_passes(occupants, cell, dir) and not _flooded_dosseret_passes(occupants, cell, dir) and not _flooded_spandrel_passes(occupants, cell, dir) and not _flooded_tympanum_passes(occupants, cell, dir) and not _flooded_respond_passes(occupants, cell, dir) and not _flooded_cordon_passes(occupants, cell, dir) and not _flooded_corbel_passes(occupants, cell, dir) and not _flooded_cartouche_passes(occupants, cell, dir) and not _flooded_console_passes(occupants, cell, dir) and not _flooded_crossette_passes(occupants, cell, dir) and not _flooded_crocket_passes(occupants, cell, dir) and not _flooded_dart_passes(occupants, cell, dir) and not _flooded_egg_passes(occupants, cell, dir) and not _flooded_fleuron_passes(occupants, cell, dir) and not _flooded_fret_passes(occupants, cell, dir) and not _flooded_frieze_passes(occupants, cell, dir) and not _flooded_fusarole_passes(occupants, cell, dir) and not _flooded_gadroon_passes(occupants, cell, dir) and not _flooded_gargoyle_passes(occupants, cell, dir) and not _flooded_geison_passes(occupants, cell, dir) and not _flooded_godroon_passes(occupants, cell, dir) and not _flooded_gola_passes(occupants, cell, dir) and not _flooded_gorge_passes(occupants, cell, dir) and not _flooded_goutte_passes(occupants, cell, dir) and not _flooded_grecque_passes(occupants, cell, dir) and not _flooded_grille_passes(occupants, cell, dir) and not _flooded_groin_passes(occupants, cell, dir) and not _flooded_guilloche_passes(occupants, cell, dir) and not _flooded_helix_passes(occupants, cell, dir) and not _flooded_interlace_passes(occupants, cell, dir) and not _flooded_diaper_passes(occupants, cell, dir) and not _flooded_knotwork_passes(occupants, cell, dir) and not _flooded_strapwork_passes(occupants, cell, dir) and not _flooded_basketwork_passes(occupants, cell, dir) and not _flooded_pelta_passes(occupants, cell, dir) and not _flooded_rinceau_passes(occupants, cell, dir) and not _flooded_palmette_passes(occupants, cell, dir) and not _flooded_patera_passes(occupants, cell, dir) and not _flooded_rosette_passes(occupants, cell, dir) and not _flooded_roundel_passes(occupants, cell, dir) and not _flooded_boss_passes(occupants, cell, dir) and not _flooded_medallion_passes(occupants, cell, dir) and not _flooded_quatrefoil_passes(occupants, cell, dir) and not _flooded_cinquefoil_passes(occupants, cell, dir) and not _flooded_sexfoil_passes(occupants, cell, dir) and not _flooded_heptfoil_passes(occupants, cell, dir) and not _flooded_octofoil_passes(occupants, cell, dir) and not _flooded_multifoil_passes(occupants, cell, dir) and not _flooded_polyfoil_passes(occupants, cell, dir) and not _flooded_nonfoil_passes(occupants, cell, dir) and not _flooded_unifoil_passes(occupants, cell, dir) and not _flooded_foilwork_passes(occupants, cell, dir) and not _flooded_foilage_passes(occupants, cell, dir) and not _flooded_trefoil_passes(occupants, cell, dir) and not _flooded_bifoil_passes(occupants, cell, dir) and not _flooded_hexafoil_passes(occupants, cell, dir) and not _flooded_septfoil_passes(occupants, cell, dir) and not _flooded_octafoil_passes(occupants, cell, dir) and not _flooded_nonafoil_passes(occupants, cell, dir) and not _flooded_decafoil_passes(occupants, cell, dir) and not _flooded_hendecafoil_passes(occupants, cell, dir) and not _flooded_tridecafoil_passes(occupants, cell, dir) and not _flooded_hexadecafoil_passes(occupants, cell, dir) and not _flooded_icosafoil_passes(occupants, cell, dir) and not _flooded_icositetrafoil_passes(occupants, cell, dir) and not _flooded_icosiheptafoil_passes(occupants, cell, dir) and not _flooded_triacontafoil_passes(occupants, cell, dir):
				segments.append(_boundary_seg(prev, cell, color))
				return
		# A dry mullion passes north and south. East and west stop on the edge
		# and never enter the cell. Flooded mullions already returned above.
		if _dry_mullion_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry transom passes east and west. North and south stop on the edge
		# and never enter the cell. Flooded transoms already returned above.
		if _dry_transom_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry casement passes only its facing. Every other direction stops
		# on the edge and never enters the cell. Flooded casements already
		# returned above.
		if _dry_casement_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry jamb passes both directions of its open axis. The other axis
		# stops on the edge and never enters the cell. Flooded jambs already
		# returned above.
		if _dry_jamb_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry astragal passes its facing and the next clockwise direction.
		# The other two directions stop on the edge and never enter the cell.
		# Flooded astragals already returned above.
		if _dry_astragal_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry scotia passes its facing and the next counterclockwise
		# direction. The other two directions stop on the edge and never enter
		# the cell. Flooded scotias already returned above.
		if _dry_scotia_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry torus passes the opposite of its facing and the next clockwise
		# direction. The other two directions stop on the edge and never enter
		# the cell. Flooded tori already returned above.
		if _dry_torus_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry ogee passes the opposite of its facing and the next
		# counterclockwise direction. The other two directions stop on the edge
		# and never enter the cell. Flooded ogees already returned above.
		if _dry_ogee_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry ovolo passes every direction except its facing. That facing
		# stops on the edge and never enters the cell. Flooded ovolos already
		# returned above.
		if _dry_ovolo_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cavetto passes every direction except the opposite of its
		# facing. That opposite direction stops on the edge and never enters
		# the cell. Flooded cavetti already returned above.
		if _dry_cavetto_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry fillet passes only the opposite of its facing. The facing and
		# both sides stop on the edge and never enter the cell. Flooded
		# fillets already returned above.
		if _dry_fillet_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry corona passes the two directions perpendicular to its facing.
		# The facing and the opposite stop on the edge and never enter the
		# cell. Flooded coronas already returned above.
		if _dry_corona_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry bead passes only the next clockwise direction. The other three
		# directions stop on the edge and never enter the cell. Flooded beads
		# already returned above.
		if _dry_bead_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry quirk passes only the next counterclockwise direction. The
		# other three directions stop on the edge and never enter the cell.
		# Flooded quirks already returned above.
		if _dry_quirk_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cyma passes only its facing. The other three directions stop
		# on the edge and never enter the cell. Flooded cymas already returned
		# above.
		if _dry_cyma_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry fascia passes every direction except the next clockwise one.
		# That clockwise direction stops on the edge and never enters the cell.
		# Flooded fascias already returned above.
		if _dry_fascia_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry soffit passes every direction except the next counterclockwise
		# one. That direction stops on the edge and never enters the cell.
		# Flooded soffits already returned above.
		if _dry_soffit_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry drip passes every direction except the next counterclockwise
		# one. That direction stops on the edge. A flooded drip already passed
		# the waterline gate above, and only its dry-stopped direction is here.
		if not flooded and _dry_drip_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry beak passes every direction except the next clockwise one.
		# That direction stops on the edge. A flooded beak already passed the
		# waterline gate above, and only its dry-stopped direction is here.
		if not flooded and _dry_beak_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry hood passes every direction except its facing. That direction
		# stops on the edge. A flooded hood already passed the waterline gate
		# above, and only its facing is here.
		if not flooded and _dry_hood_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry throat passes every direction except the opposite of its facing.
		# That direction stops on the edge. A flooded throat already passed the
		# waterline gate above, and only that opposite direction is here.
		if not flooded and _dry_throat_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry larmier passes the two directions perpendicular to its facing.
		# The facing and the opposite stop on the edge. A flooded larmier already
		# passed the waterline gate above, and only that axis is here.
		if not flooded and _dry_larmier_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cill passes the facing and the opposite. The two perpendicular
		# directions stop on the edge. A flooded cill already passed the
		# waterline gate above, and only that perpendicular pair is here.
		if not flooded and _dry_cill_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry threshold passes only the opposite of its facing. The other
		# three stop on the edge. A flooded threshold already passed the
		# waterline gate above, and every direction except that opposite is here.
		if not flooded and _dry_threshold_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry impost passes only its facing. The other three stop on the
		# edge. A flooded impost already passed the waterline gate above, and
		# every direction except that facing is here.
		if not flooded and _dry_impost_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry architrave passes the two perpendicular headings. The facing
		# and the opposite stop on the edge. A flooded architrave already
		# passed the waterline gate above, and only the facing is here.
		if not flooded and _dry_architrave_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry archivolt stops every heading on the edge. A flooded archivolt
		# already passed the waterline gate above, and only the two
		# perpendicular headings are here.
		if not flooded and _dry_archivolt_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry abacus stops every heading on the edge. A flooded abacus
		# already passed the waterline gate above, and only the facing is here.
		if not flooded and _dry_abacus_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry rebate stops every heading on the edge. A flooded rebate
		# already passed the waterline gate above, and only the opposite is here.
		if not flooded and _dry_rebate_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry echinus stops only the opposite on the edge. The other three
		# headings enter. A flooded echinus already passed the waterline gate,
		# and only the clockwise heading is here.
		if not flooded and _dry_echinus_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry annulet stops only the opposite on the edge. The other three
		# headings enter. A flooded annulet already passed the waterline gate,
		# and only the counterclockwise heading is here.
		if not flooded and _dry_annulet_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry listel stops every heading on the edge. A flooded listel
		# already passed the waterline gate, and only the facing and the
		# clockwise heading are here.
		if not flooded and _dry_listel_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry necking stops every heading on the edge. A flooded necking
		# already passed the waterline gate, and only the facing and the
		# counterclockwise heading are here.
		if not flooded and _dry_necking_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry taenia stops every heading on the edge. A flooded taenia
		# already passed the waterline gate, and only the facing and the
		# opposite are here.
		if not flooded and _dry_taenia_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry baguette stops every heading on the edge. A flooded baguette
		# already passed the waterline gate, and every heading except the
		# opposite is here.
		if not flooded and _dry_baguette_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry reglet stops every heading on the edge. A flooded reglet
		# already passed the waterline gate, and every heading except the
		# counterclockwise one is here.
		if not flooded and _dry_reglet_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry billet stops every heading on the edge. A flooded billet
		# already passed the waterline gate, and every heading except the
		# clockwise one is here.
		if not flooded and _dry_billet_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry reed stops every heading on the edge. A flooded reed already
		# passed the waterline gate, and every heading is here.
		if not flooded and _dry_reed_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry staff stops every heading on the edge. A flooded staff already
		# passed the waterline gate, and the opposite and clockwise headings
		# are here.
		if not flooded and _dry_staff_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry thumb stops every heading on the edge. A flooded thumb already
		# passed the waterline gate, and the opposite and counterclockwise
		# headings are here.
		if not flooded and _dry_thumb_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry roll stops every heading on the edge. A flooded roll already
		# passed the waterline gate, and every heading except the facing is here.
		if not flooded and _dry_roll_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry gutta stops every heading except the facing. A flooded gutta
		# already passed the waterline gate, and the two perpendicular headings
		# are here.
		if not flooded and _dry_gutta_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry dentil stops the facing and the clockwise heading. A flooded
		# dentil already passed the waterline gate, and the facing and the
		# opposite are here.
		if not flooded and _dry_dentil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cymatium stops the facing and the counterclockwise heading. A flooded
		# cymatium already passed the waterline gate, and the facing and the
		# clockwise heading are here.
		if not flooded and _dry_cymatium_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry regula stops the facing and the counterclockwise heading. A flooded
		# regula already passed the waterline gate, and the facing and the
		# counterclockwise heading are here.
		if not flooded and _dry_regula_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry apophyge stops the facing and the counterclockwise heading. A flooded
		# apophyge already passed the waterline gate, and the opposite and the
		# counterclockwise heading are here.
		if not flooded and _dry_apophyge_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry plinth stops the facing and the counterclockwise heading. A flooded
		# plinth already passed the waterline gate, and the facing and the
		# opposite are here.
		if not flooded and _dry_plinth_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry mutule stops the facing and the counterclockwise heading. A flooded
		# mutule already passed the waterline gate, and every heading except the
		# facing is here.
		if not flooded and _dry_mutule_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry modillion stops the facing. A flooded modillion already passed
		# the waterline gate, and every heading except the opposite is here.
		if not flooded and _dry_modillion_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry triglyph stops the two perpendicular headings. A flooded
		# triglyph already passed the waterline gate, and every heading is here.
		if not flooded and _dry_triglyph_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry acroterion passes every heading, so this stop never fires.
		# A flooded acroterion already passed the waterline gate when the
		# facing or the next clockwise heading is open.
		if not flooded and _dry_acroterion_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry antefix stops the facing and the opposite. A flooded antefix
		# already passed the waterline gate when the counterclockwise heading
		# is open.
		if not flooded and _dry_antefix_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry metope stops every heading except its facing. A flooded metope
		# already passed the waterline gate when the opposite is open.
		if not flooded and _dry_metope_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry antepagment stops the opposite and the counterclockwise heading.
		# A flooded antepagment already passed the waterline gate when the
		# facing or the counterclockwise heading is open.
		if not flooded and _dry_antepagment_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry diazoma stops the opposite and the counterclockwise heading.
		# A flooded diazoma already passed the waterline gate unless the
		# counterclockwise heading is the one being traced.
		if not flooded and _dry_diazoma_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry sima stops the opposite and the counterclockwise heading.
		# A flooded sima already passed the waterline gate unless the clockwise
		# heading is the one being traced.
		if not flooded and _dry_sima_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry chamfer stops the opposite and the counterclockwise heading.
		# A flooded chamfer already passed the waterline gate on every heading.
		if not flooded and _dry_chamfer_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry girdle stops the opposite and the counterclockwise heading.
		# A flooded girdle already passed the waterline gate when the opposite
		# or the clockwise heading is the one being traced.
		if not flooded and _dry_girdle_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry trochilus stops the opposite and the counterclockwise heading.
		# A flooded trochilus already passed the waterline gate when the
		# opposite or the counterclockwise heading is the one being traced.
		if not flooded and _dry_trochilus_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry talon stops the opposite and the clockwise heading. A flooded
		# talon already passed the waterline gate when the counterclockwise
		# heading is the one being traced.
		if not flooded and _dry_talon_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry bellcast stops the opposite and the clockwise heading. A
		# flooded bellcast already passed the waterline gate when the clockwise
		# heading is the one being traced.
		if not flooded and _dry_bellcast_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry bolection stops the opposite and the clockwise heading. A
		# flooded bolection already passed the waterline gate when the facing
		# is the one being traced.
		if not flooded and _dry_bolection_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry nosing stops the opposite and the clockwise heading. A flooded
		# nosing already passed the waterline gate when the opposite heading
		# is the one being traced.
		if not flooded and _dry_nosing_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry embrasure stops the opposite and the clockwise heading. A
		# flooded embrasure already passed the waterline gate when the facing
		# or the opposite heading is the one being traced.
		if not flooded and _dry_embrasure_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry splay stops the opposite and the clockwise heading. A flooded
		# splay already passed the waterline gate when a perpendicular heading
		# is the one being traced.
		if not flooded and _dry_splay_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry reveal stops the opposite and the clockwise heading. A flooded
		# reveal already passed the waterline gate when any heading except the
		# opposite is the one being traced.
		if not flooded and _dry_reveal_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry arris stops the opposite and the clockwise heading. A flooded
		# arris already passed the waterline gate when any heading except the
		# facing is the one being traced.
		if not flooded and _dry_arris_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry ingo stops the opposite and the clockwise heading. A flooded
		# ingo already passed the waterline gate when the facing or the next
		# clockwise heading is the one being traced.
		if not flooded and _dry_ingo_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry scontion stops the opposite and the clockwise heading. A
		# flooded scontion already passed the waterline gate when the facing
		# or the next counterclockwise heading is the one being traced.
		if not flooded and _dry_scontion_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry scoinson stops the opposite and the clockwise heading. A
		# flooded scoinson already passed the waterline gate when any heading
		# except the next counterclockwise one is the one being traced.
		if not flooded and _dry_scoinson_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry lining stops the opposite and the clockwise heading. A flooded
		# lining already passed the waterline gate when any heading except the
		# next counterclockwise one is the one being traced.
		if not flooded and _dry_lining_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry backband stops the opposite and the clockwise heading. A
		# flooded backband already passed the waterline gate when any heading
		# except the next counterclockwise one is the one being traced.
		if not flooded and _dry_backband_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry nogging stops the opposite and the clockwise heading. A flooded
		# nogging already passed the waterline gate when any heading except the
		# next counterclockwise one is the one being traced.
		if not flooded and _dry_nogging_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry chambranle stops the opposite and the counterclockwise heading.
		# A flooded chambranle already passed the waterline gate when any
		# heading except the next clockwise one is the one being traced.
		if not flooded and _dry_chambranle_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry dwang stops the opposite and the counterclockwise heading. A
		# flooded dwang already passed the waterline gate when any heading
		# except the next clockwise one is the one being traced.
		if not flooded and _dry_dwang_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cripple stops the opposite and the counterclockwise heading. A
		# flooded cripple already passed the waterline gate when any heading
		# except the next clockwise one is the one being traced.
		if not flooded and _dry_cripple_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry ashlar stops the opposite and the counterclockwise heading. A
		# flooded ashlar already passed the waterline gate when any heading
		# except the next clockwise one is the one being traced.
		if not flooded and _dry_ashlar_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry quoin stops the two perpendicular headings. A flooded quoin
		# already passed the waterline gate when any heading except the
		# opposite is the one being traced.
		if not flooded and _dry_quoin_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry perpend stops the two perpendicular headings. A flooded perpend
		# already passed the waterline gate when any heading except the
		# opposite is the one being traced.
		if not flooded and _dry_perpend_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry closer stops the two perpendicular headings. A flooded closer
		# already passed the waterline gate when any heading except the
		# opposite is the one being traced.
		if not flooded and _dry_closer_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry voussoir stops the two perpendicular headings. A flooded voussoir
		# already passed the waterline gate when any heading except the
		# opposite is the one being traced.
		if not flooded and _dry_voussoir_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry kneeler stops the opposite heading. A flooded kneeler already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_kneeler_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry skewback stops the opposite heading. A flooded skewback already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_skewback_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry springer stops the opposite heading. A flooded springer already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_springer_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry intrados stops the opposite heading. A flooded intrados already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_intrados_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry extrados stops the opposite heading. A flooded extrados already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_extrados_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry keystone stops the opposite heading. A flooded keystone already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_keystone_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry dosseret stops the opposite heading. A flooded dosseret already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_dosseret_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry spandrel stops the opposite heading. A flooded spandrel already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_spandrel_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry octofoil stops the opposite heading. A flooded octofoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_octofoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry multifoil stops the opposite heading. A flooded multifoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_multifoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry polyfoil stops the opposite heading. A flooded polyfoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_polyfoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry nonfoil stops the opposite heading. A flooded nonfoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_nonfoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry unifoil stops the opposite heading. A flooded unifoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_unifoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry foilwork stops the opposite heading. A flooded foilwork already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_foilwork_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry foilage stops the opposite heading. A flooded foilage already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_foilage_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry trefoil stops the opposite heading. A flooded trefoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_trefoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry bifoil stops the opposite heading. A flooded bifoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_bifoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry hexafoil stops the opposite heading. A flooded hexafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_hexafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry septfoil stops the opposite heading. A flooded septfoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_septfoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry octafoil stops the opposite heading. A flooded octafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_octafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry nonafoil stops the opposite heading. A flooded nonafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_nonafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry decafoil stops the opposite heading. A flooded decafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_decafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry hendecafoil stops the opposite heading. A flooded hendecafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_hendecafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry tridecafoil stops the opposite heading. A flooded tridecafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_tridecafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry hexadecafoil stops the opposite heading. A flooded hexadecafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_hexadecafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry icosafoil stops the opposite heading. A flooded icosafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_icosafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry icositetrafoil stops the opposite heading. A flooded icositetrafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_icositetrafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry icosiheptafoil stops the opposite heading. A flooded icosiheptafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_icosiheptafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry triacontafoil stops the opposite heading. A flooded triacontafoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_triacontafoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry heptfoil stops the opposite heading. A flooded heptfoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_heptfoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry sexfoil stops the opposite heading. A flooded sexfoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_sexfoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cinquefoil stops the opposite heading. A flooded cinquefoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_cinquefoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry quatrefoil stops the opposite heading. A flooded quatrefoil already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_quatrefoil_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry medallion stops the opposite heading. A flooded medallion already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_medallion_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry boss stops the opposite heading. A flooded boss already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_boss_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry roundel stops the opposite heading. A flooded roundel already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_roundel_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry rosette stops the opposite heading. A flooded rosette already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_rosette_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry patera stops the opposite heading. A flooded patera already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_patera_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry palmette stops the opposite heading. A flooded palmette already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_palmette_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry rinceau stops the opposite heading. A flooded rinceau already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_rinceau_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry pelta stops the opposite heading. A flooded pelta already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_pelta_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry basketwork stops the opposite heading. A flooded basketwork already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_basketwork_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry strapwork stops the opposite heading. A flooded strapwork already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_strapwork_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry knotwork stops the opposite heading. A flooded knotwork already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_knotwork_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry diaper stops the opposite heading. A flooded diaper already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_diaper_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry interlace stops the opposite heading. A flooded interlace already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_interlace_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry helix stops the opposite heading. A flooded helix already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_helix_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry guilloche stops the opposite heading. A flooded guilloche already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_guilloche_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry groin stops the opposite heading. A flooded groin already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_groin_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry grille stops the opposite heading. A flooded grille already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_grille_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry grecque stops the opposite heading. A flooded grecque already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_grecque_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry goutte stops the opposite heading. A flooded goutte already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_goutte_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry gorge stops the opposite heading. A flooded gorge already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_gorge_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry gola stops the opposite heading. A flooded gola already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_gola_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry godroon stops the opposite heading. A flooded godroon already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_godroon_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry geison stops the opposite heading. A flooded geison already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_geison_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry gargoyle stops the opposite heading. A flooded gargoyle already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_gargoyle_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry gadroon stops the opposite heading. A flooded gadroon already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_gadroon_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry fusarole stops the opposite heading. A flooded fusarole already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_fusarole_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry frieze stops the opposite heading. A flooded frieze already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_frieze_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry fret stops the opposite heading. A flooded fret already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_fret_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry fleuron stops the opposite heading. A flooded fleuron already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_fleuron_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry egg stops the opposite heading. A flooded egg already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_egg_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry dart stops the opposite heading. A flooded dart already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_dart_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry crocket stops the opposite heading. A flooded crocket already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_crocket_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry crossette stops the opposite heading. A flooded crossette already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_crossette_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry console stops the opposite heading. A flooded console already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_console_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cartouche stops the opposite heading. A flooded cartouche already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_cartouche_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry corbel stops the opposite heading. A flooded corbel already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_corbel_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry cordon stops the opposite heading. A flooded cordon already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_cordon_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry respond stops the opposite heading. A flooded respond already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_respond_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		# A dry tympanum stops the opposite heading. A flooded tympanum already
		# passed the waterline gate when the facing or the opposite heading is
		# the one being traced.
		if not flooded and _dry_tympanum_blocks(occupants, cell, dir):
			segments.append(_boundary_seg(prev, cell, color))
			return
		segments.append(_center_seg(prev, cell, color))
		if not occupants.has(cell):
			prev = cell
			cell = cell + VEC[dir]
			continue
		var occ: Dictionary = occupants[cell]
		var kind := str(occ["kind"])
		if kind == "dock":
			# A pass-other dock catches only its own color. Any other color
			# keeps going, so a turned beam cannot die on the pier.
			var want := str(occ.get("color", ""))
			if bool(occ.get("pass_other", false)) and color != want:
				prev = cell
				cell = cell + VEC[dir]
				continue
			_note_dock(dock_hits, str(occ["id"]), color)
			return
		if kind == "boat":
			boat_lit[str(occ["id"])] = true
			return
		if kind == "obstacle" or kind == "lantern":
			return
		if kind == "mirror":
			dir = reflect(int(occ["rot"]), dir)
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "tide_mirror":
			# Dry glass is open: direction and color stay as they are.
			if flooded:
				dir = reflect(int(occ["rot"]), dir)
				bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "shutter":
			# Dry glass is shut. Flooded glass is a straight gate: no turn, no tint.
			if not flooded:
				return
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "stain":
			# Straight through, dry or flooded. The color becomes the stain's.
			color = stain_color(int(occ["rot"]))
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "vane":
			# The facing picks the exit. A head-on beam stops. Color stays.
			var facing := vane_facing(int(occ["rot"]))
			if dir == rotate_dir(facing, 2):
				return
			dir = facing
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "well":
			# Dry mouth stops the beam. A flooded mouth always leaves north.
			if not flooded:
				return
			dir = "N"
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "siphon":
			# Dry tube stops the beam. A flooded tube always leaves north, and
			# that exit swaps red with blue. White stays white.
			if not flooded:
				return
			dir = "N"
			color = siphon_color(color)
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "sluice":
			# Dry gate stops the beam, whichever way it faces. A flooded gate
			# may be entered from any side and always leaves along its facing.
			# The color stays. That exit costs a bounce.
			if not flooded:
				return
			dir = sluice_facing(int(occ["rot"]))
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "weir":
			# Dry gate stops the beam, whichever way it faces. A flooded gate
			# may be entered from any side and always leaves along its facing.
			# That exit swaps red with blue. White stays white. It costs a bounce.
			if not flooded:
				return
			dir = weir_facing(int(occ["rot"]))
			color = weir_color(color)
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "lintel":
			# Dry stone passes the beam straight, same direction and same color.
			# That pass costs no bounce. A flooded lintel never reaches here:
			# the beam already stopped at the waterline.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "mullion":
			# Dry north-south passes straight, same direction and same color.
			# That pass costs no bounce. Dry east-west never reaches here.
			# A flooded mullion never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "transom":
			# Dry east-west passes straight, same direction and same color.
			# That pass costs no bounce. Dry north-south never reaches here.
			# A flooded transom never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "casement":
			# Dry facing passes straight, same direction and same color.
			# That pass costs no bounce. It does not turn and it does not split.
			# Every other dry direction never reaches here. A flooded casement
			# never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "jamb":
			# Dry open axis passes straight, same direction and same color.
			# That pass costs no bounce. It does not turn and it does not split.
			# The other dry axis never reaches here. A flooded jamb never
			# reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "astragal":
			# Dry facing and the next clockwise direction pass straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The other two
			# dry directions never reach here. A flooded astragal never
			# reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "scotia":
			# Dry facing and the next counterclockwise direction pass straight,
			# same direction and same color. That pass costs no bounce. It does
			# not turn, it does not recolor, and it does not split. The other
			# two dry directions never reach here. A flooded scotia never
			# reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "torus":
			# Dry opposite and the next clockwise direction pass straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The other two
			# dry directions never reach here. A flooded torus never reaches
			# here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "ogee":
			# Dry opposite and the next counterclockwise direction pass
			# straight, same direction and same color. That pass costs no
			# bounce. It does not turn, it does not recolor, and it does not
			# split. The other two dry directions never reach here. A flooded
			# ogee never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "ovolo":
			# Dry, every direction except the facing passes straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The facing
			# never reaches here. A flooded ovolo never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cavetto":
			# Dry, every direction except the opposite of the facing passes
			# straight, same direction and same color. That pass costs no
			# bounce. It does not turn, it does not recolor, and it does not
			# split. The opposite direction never reaches here. A flooded
			# cavetto never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "fillet":
			# Dry, only the opposite of the facing passes straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The facing and
			# both sides never reach here. A flooded fillet never reaches here
			# either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "corona":
			# Dry, the two perpendicular directions pass straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The facing and
			# the opposite never reach here. A flooded corona never reaches
			# here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "bead":
			# Dry, only the next clockwise direction passes straight, same
			# direction and same color. That pass costs no bounce. It does not
			# turn, it does not recolor, and it does not split. The other three
			# directions never reach here. A flooded bead never reaches here
			# either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "quirk":
			# Dry, only the next counterclockwise direction passes straight,
			# same direction and same color. That pass costs no bounce. It does
			# not turn, it does not recolor, and it does not split. The other
			# three directions never reach here. A flooded quirk never reaches
			# here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cyma":
			# Dry, only the facing passes straight, same direction and same
			# color. That pass costs no bounce. It does not turn, it does not
			# recolor, and it does not split. The other three directions never
			# reach here. A flooded cyma never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "fascia":
			# Dry, every direction except the next clockwise one passes
			# straight, same direction and same color. That pass costs no
			# bounce. It does not turn, it does not recolor, and it does not
			# split. The clockwise direction never reaches here. A flooded
			# fascia never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "soffit":
			# Dry, every direction except the next counterclockwise one passes
			# straight, same direction and same color. That pass costs no
			# bounce. It does not turn, it does not recolor, and it does not
			# split. The counterclockwise direction never reaches here. A
			# flooded soffit never reaches here either.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "drip":
			# Dry, every direction except the next counterclockwise one passes
			# straight. Flooded, only that stopped direction passes straight.
			# Same direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "beak":
			# Dry, every direction except the next clockwise one passes
			# straight. Flooded, only that stopped direction passes straight.
			# Same direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "hood":
			# Dry, every direction except the facing passes straight. Flooded,
			# only the facing passes straight. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "throat":
			# Dry, every direction except the opposite of the facing passes
			# straight. Flooded, only that opposite passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "larmier":
			# Dry, the two perpendicular directions pass straight. Flooded, only
			# the facing and the opposite pass straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cill":
			# Dry, the facing and the opposite pass straight. Flooded, only the
			# two perpendicular directions pass straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "threshold":
			# Dry, only the opposite of the facing passes straight. Flooded,
			# every direction except that opposite passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "impost":
			# Dry, only the facing passes straight. Flooded, every direction
			# except that facing passes straight. Same direction, same color,
			# no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "architrave":
			# Dry, the two perpendicular headings pass straight. Flooded, only
			# the facing passes straight. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "archivolt":
			# Dry, every heading already stopped on the edge. Flooded, the two
			# perpendicular headings pass straight. Same direction, same color,
			# no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "abacus":
			# Dry, every heading already stopped on the edge. Flooded, only
			# the facing passes straight. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "rebate":
			# Dry, every heading already stopped on the edge. Flooded, only
			# the opposite passes straight. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "echinus":
			# Dry, the opposite already stopped on the edge and the other
			# three headings pass straight. Flooded, only the clockwise
			# heading passes straight. Same direction, same color, no bounce,
			# no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "annulet":
			# Dry, the opposite already stopped on the edge and the other
			# three headings pass straight. Flooded, only the counterclockwise
			# heading passes straight. Same direction, same color, no bounce,
			# no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "listel":
			# Dry, every heading already stopped on the edge. Flooded, the
			# facing and the clockwise heading pass straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "necking":
			# Dry, every heading already stopped on the edge. Flooded, the
			# facing and the counterclockwise heading pass straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "taenia":
			# Dry, every heading already stopped on the edge. Flooded, the
			# facing and the opposite pass straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "baguette":
			# Dry, every heading already stopped on the edge. Flooded, every
			# heading except the opposite passes straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "reglet":
			# Dry, every heading already stopped on the edge. Flooded, every
			# heading except the counterclockwise one passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "billet":
			# Dry, every heading already stopped on the edge. Flooded, every
			# heading except the clockwise one passes straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "reed":
			# Dry, every heading already stopped on the edge. Flooded, every
			# heading passes straight. Same direction, same color, no bounce,
			# no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "staff":
			# Dry, every heading already stopped on the edge. Flooded, the
			# opposite and the clockwise heading pass straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "thumb":
			# Dry, every heading already stopped on the edge. Flooded, the
			# opposite and the counterclockwise heading pass straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "roll":
			# Dry, every heading already stopped on the edge. Flooded, every
			# heading except the facing passes straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "gutta":
			# Dry, the facing already reached this center and passes straight.
			# Flooded, the two perpendicular headings pass straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "dentil":
			# Dry, the opposite and the counterclockwise heading pass straight.
			# Flooded, the facing and the opposite pass straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cymatium":
			# Dry, the opposite and the clockwise heading pass straight.
			# Flooded, the facing and the clockwise heading pass straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "regula":
			# Dry, the opposite and the clockwise heading pass straight.
			# Flooded, the facing and the counterclockwise heading pass straight.
			# Same direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "apophyge":
			# Dry, the opposite and the clockwise heading pass straight.
			# Flooded, the opposite and the counterclockwise heading pass straight.
			# Same direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "plinth":
			# Dry, the opposite and the clockwise heading pass straight.
			# Flooded, the facing and the opposite pass straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "mutule":
			# Dry, the opposite and the clockwise heading pass straight.
			# Flooded, every heading except the facing passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "modillion":
			# Dry, every heading except the facing passes straight.
			# Flooded, every heading except the opposite passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "triglyph":
			# Dry, the facing and the opposite pass straight.
			# Flooded, every heading passes straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "acroterion":
			# Dry, every heading passes straight. Flooded, the facing and the
			# next clockwise heading pass straight. Same direction, same color,
			# no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "antefix":
			# Dry, the two perpendicular headings pass straight. Flooded, only
			# the counterclockwise heading passes straight. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "metope":
			# Dry, only the facing passes straight. Flooded, only the opposite
			# passes straight. Same direction, same color, no bounce, no turn,
			# no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "antepagment":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, the facing and the next counterclockwise heading pass
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "diazoma":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next counterclockwise one
			# passes straight. Same direction, same color, no bounce, no turn,
			# no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "sima":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next clockwise one passes
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "chamfer":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading passes straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "girdle":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, the opposite and the next clockwise heading pass
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "trochilus":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, the opposite and the next counterclockwise heading pass
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "talon":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, only the next counterclockwise heading passes
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "bellcast":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, only the next clockwise heading passes
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "bolection":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, only the facing passes straight. Same
			# direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "nosing":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, only the opposite heading passes straight.
			# Same direction, same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "embrasure":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, the facing and the opposite heading pass
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "splay":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, the next clockwise heading and the next
			# counterclockwise heading pass straight. Same direction, same
			# color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "reveal":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the opposite passes
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "arris":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the facing passes
			# straight. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "ingo":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, the facing and the next clockwise heading
			# pass straight. Same direction, same color, no bounce, no turn,
			# no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "scontion":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, the facing and the next counterclockwise
			# heading pass straight. Same direction, same color, no bounce,
			# no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "scoinson":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the next counterclockwise
			# heading passes straight. Same direction, same color, no bounce,
			# no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "lining":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the next counterclockwise
			# heading passes straight. Rot zero faces west. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "backband":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the next counterclockwise
			# heading passes straight. Rot zero faces south. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "nogging":
			# Dry, the facing and the next counterclockwise heading pass
			# straight. Flooded, every heading except the next counterclockwise
			# heading passes straight. Rot zero faces east. Same direction,
			# same color, no bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "chambranle":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next clockwise heading passes
			# straight. Rot zero faces north. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "dwang":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next clockwise heading passes
			# straight. Rot zero faces west. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cripple":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next clockwise heading passes
			# straight. Rot zero faces south. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "ashlar":
			# Dry, the facing and the next clockwise heading pass straight.
			# Flooded, every heading except the next clockwise heading passes
			# straight. Rot zero faces east. Same direction, same color, no
			# bounce, no turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "quoin":
			# Dry, the facing and the opposite heading pass straight. Flooded,
			# every heading except the opposite heading passes straight. Rot
			# zero faces north. Same direction, same color, no bounce, no
			# turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "perpend":
			# Dry, the facing and the opposite heading pass straight. Flooded,
			# every heading except the opposite heading passes straight. Rot
			# zero faces west. Same direction, same color, no bounce, no
			# turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "closer":
			# Dry, the facing and the opposite heading pass straight. Flooded,
			# every heading except the opposite heading passes straight. Rot
			# zero faces south. Same direction, same color, no bounce, no
			# turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "voussoir":
			# Dry, the facing and the opposite heading pass straight. Flooded,
			# every heading except the opposite heading passes straight. Rot
			# zero faces east. Same direction, same color, no bounce, no
			# turn, no recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "kneeler":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "skewback":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "octofoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "multifoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "polyfoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "nonfoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "unifoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "foilwork":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "foilage":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "trefoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "bifoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "hexafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "septfoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "octafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "nonafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "decafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "hendecafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "tridecafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "hexadecafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "icosafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "icositetrafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "icosiheptafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "triacontafoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "heptfoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "sexfoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cinquefoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "quatrefoil":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "medallion":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "boss":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "roundel":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "rosette":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "patera":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "palmette":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "rinceau":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "pelta":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "basketwork":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "strapwork":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "knotwork":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "diaper":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "interlace":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "helix":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "guilloche":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "groin":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "grille":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "grecque":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "goutte":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "gorge":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "gola":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "godroon":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "geison":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "gargoyle":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "gadroon":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "fusarole":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "frieze":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "fret":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "fleuron":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "egg":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "dart":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "crocket":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "crossette":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "console":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cartouche":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "corbel":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "cordon":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "respond":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "tympanum":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "spandrel":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "dosseret":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "keystone":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# west. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "extrados":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# north. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "intrados":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# east. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "springer":
			# Dry, the facing and both neighbors pass straight. Flooded, the
			# facing and the opposite heading pass straight. Rot zero faces
			# south. Same direction, same color, no bounce, no turn, no
			# recolor, no split.
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "pane":
			if color != pane_color(int(occ["rot"])):
				return
			bounces += 1
			prev = cell
			cell = cell + VEC[dir]
			continue
		if kind == "prism":
			var ports := prism_ports(int(occ["rot"]))
			if color == "white" and dir == str(ports["entry"]):
				var next_bounce := bounces + 1
				var red_dir := str(ports["red"])
				var blue_dir := str(ports["blue"])
				_cast(chart, state, occupants, cell + VEC[red_dir], red_dir, "red", next_bounce, visited, dock_hits, boat_lit, segments, cell)
				_cast(chart, state, occupants, cell + VEC[blue_dir], blue_dir, "blue", next_bounce, visited, dock_hits, boat_lit, segments, cell)
			return
		return

static func _flood_carries(occupants: Dictionary, cell: Vector2i) -> bool:
	# Tide mirrors reflect under water. Shutters pass straight through it.
	# A stain recolors and lets the beam leave. A well lets the beam enter
	# and leave north. A siphon lets the beam enter, leave north, and swap
	# red with blue. A sluice lets the beam enter and leave along its facing
	# without swapping colors. A weir lets the beam enter, leave along its
	# facing, and swap red with blue. A vane is shut under water, so the beam
	# stops at the waterline and does not enter that cell. A lintel is shut
	# under water the same way. A mullion is shut under water the same way.
	# A transom is shut under water the same way. A casement is shut under
	# water the same way, so _flood_carries stays false for it. A jamb is
	# shut under water the same way, so _flood_carries stays false for it.
	# An astragal is shut under water the same way, so _flood_carries stays
	# false for it. A scotia is shut under water the same way, so
	# _flood_carries stays false for it. A torus is shut under water the same
	# way, so _flood_carries stays false for it. An ogee is shut under water
	# the same way, so _flood_carries stays false for it. An ovolo is shut
	# under water the same way, so _flood_carries stays false for it. A
	# cavetto is shut under water the same way, so _flood_carries stays false
	# for it. A fillet is shut under water the same way, so _flood_carries
	# stays false for it. A corona is shut under water the same way, so
	# _flood_carries stays false for it. A bead is shut under water the same
	# way, so _flood_carries stays false for it. A quirk is shut under water
	# the same way, so _flood_carries stays false for it. A cyma is shut under
	# water the same way, so _flood_carries stays false for it. A fascia is
	# shut under water the same way, so _flood_carries stays false for it. A
	# soffit is shut under water the same way, so _flood_carries stays false
	# for it. A drip is not listed here either. Under water only its
	# dry-stopped direction enters, and that exception is the waterline gate.
	# A beak is not listed here either. Under water only its dry-stopped
	# direction enters, and that exception is the same gate.
	# A hood is not listed here either. Under water only its facing enters,
	# and that exception is the same gate.
	# A throat is not listed here either. Under water only the opposite of
	# its facing enters, and that exception is the same gate.
	# A larmier is not listed here either. Under water only the facing and
	# the opposite enter, and that exception is the same gate.
	# A cill is not listed here either. Under water only the two directions
	# perpendicular to its facing enter, and that exception is the same gate.
	# A threshold is not listed here either. Under water every direction
	# except the opposite of its facing enters, and that exception is the same gate.
	# An impost is not listed here either. Under water every direction except
	# its facing enters, and that exception is the same gate.
	# An architrave is not listed here either. Under water only its facing
	# enters, and that exception is the same gate.
	# An archivolt is not listed here either. Under water only the two
	# headings perpendicular to its facing enter, and that exception is the
	# same gate. While its row is dry, every heading stops.
	# An abacus is not listed here either. Under water only its facing
	# enters, and that exception is the same gate. While its row is dry,
	# every heading stops.
	# A rebate is not listed here either. Under water only the opposite of
	# its facing enters, and that exception is the same gate. While its row
	# is dry, every heading stops.
	# An echinus is not listed here either. Under water only the next
	# clockwise heading enters, and that exception is the same gate. While
	# its row is dry, only the opposite stops.
	# An annulet is not listed here either. Under water only the next
	# counterclockwise heading enters, and that exception is the same gate.
	# While its row is dry, only the opposite stops.
	# A listel is not listed here either. Under water the facing and the
	# next clockwise heading enter, and that exception is the same gate.
	# While its row is dry, every heading stops.
	# A necking is not listed here either. Under water the facing and the
	# next counterclockwise heading enter, and that exception is the same gate.
	# While its row is dry, every heading stops.
	# A taenia is not listed here either. Under water the facing and the
	# opposite enter, and that exception is the same gate. While its row is
	# dry, every heading stops.
	# A baguette is not listed here either. Under water every heading except
	# the opposite enters, and that exception is the same gate. While its row
	# is dry, every heading stops.
	# A reglet is not listed here either. Under water every heading except
	# the next counterclockwise one enters, and that exception is the same
	# gate. While its row is dry, every heading stops.
	# A billet is not listed here either. Under water every heading except
	# the next clockwise one enters, and that exception is the same gate.
	# While its row is dry, every heading stops.
	# A reed is not listed here either. Under water every heading enters,
	# and that exception is the same gate. While its row is dry, every
	# heading stops.
	# A staff is not listed here either. Under water the opposite and the
	# next clockwise heading enter, and that exception is the same gate.
	# While its row is dry, every heading stops.
	# A thumb is not listed here either. Under water the opposite and the
	# next counterclockwise heading enter, and that exception is the same
	# gate. While its row is dry, every heading stops.
	# A roll is not listed here either. Under water every heading except the
	# facing enters, and that exception is the same gate. While its row is
	# dry, every heading stops.
	# A gutta is not listed here either. Under water the two perpendicular
	# headings enter, and that exception is the same gate. While its row is
	# dry, only the facing passes.
	# A dentil is not listed here either. Under water the facing and the
	# opposite enter, and that exception is the same gate. While its row is
	# dry, the opposite and the next counterclockwise heading pass.
	# A cymatium is not listed here either. Under water the facing and the
	# next clockwise heading enter, and that exception is the same gate.
	# While its row is dry, the opposite and the next clockwise heading pass.
	# A regula is not listed here either. Under water the facing and the
	# next counterclockwise heading enter, and that exception is the same gate.
	# While its row is dry, the opposite and the next clockwise heading pass.
	# An apophyge is not listed here either. Under water the opposite and the
	# next counterclockwise heading enter, and that exception is the same gate.
	# While its row is dry, the opposite and the next clockwise heading pass.
	# A plinth is not listed here either. Under water the facing and the
	# opposite enter, and that exception is the same gate. While its row is
	# dry, the opposite and the next clockwise heading pass.
	# A mutule is not listed here either. Under water every heading except the
	# facing enters, and that exception is the same gate. While its row is
	# dry, the opposite and the next clockwise heading pass.
	# Every other flooded cell stops.
	if not occupants.has(cell):
		return false
	var occ: Dictionary = occupants[cell]
	var kind := str(occ["kind"])
	return kind == "tide_mirror" or kind == "shutter" or kind == "stain" or kind == "well" or kind == "siphon" or kind == "sluice" or kind == "weir"

static func _dry_mullion_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if dir != "E" and dir != "W":
		return false
	if not occupants.has(cell):
		return false
	return str(occupants[cell]["kind"]) == "mullion"

static func _dry_transom_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if dir != "N" and dir != "S":
		return false
	if not occupants.has(cell):
		return false
	return str(occupants[cell]["kind"]) == "transom"

static func _dry_casement_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "casement":
		return false
	return dir != casement_facing(int(occupants[cell]["rot"]))

static func _dry_jamb_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "jamb":
		return false
	return not jamb_passes(int(occupants[cell]["rot"]), dir)

static func _dry_astragal_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "astragal":
		return false
	return not astragal_passes(int(occupants[cell]["rot"]), dir)

static func _dry_scotia_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "scotia":
		return false
	return not scotia_passes(int(occupants[cell]["rot"]), dir)

static func _dry_torus_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "torus":
		return false
	return not torus_passes(int(occupants[cell]["rot"]), dir)

static func _dry_ogee_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ogee":
		return false
	return not ogee_passes(int(occupants[cell]["rot"]), dir)

static func _dry_ovolo_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ovolo":
		return false
	return not ovolo_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cavetto_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cavetto":
		return false
	return not cavetto_passes(int(occupants[cell]["rot"]), dir)

static func _dry_fillet_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fillet":
		return false
	return not fillet_passes(int(occupants[cell]["rot"]), dir)

static func _dry_corona_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "corona":
		return false
	return not corona_passes(int(occupants[cell]["rot"]), dir)

static func _dry_bead_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bead":
		return false
	return not bead_passes(int(occupants[cell]["rot"]), dir)

static func _dry_quirk_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "quirk":
		return false
	return not quirk_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cyma_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cyma":
		return false
	return not cyma_passes(int(occupants[cell]["rot"]), dir)

static func _dry_fascia_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fascia":
		return false
	return not fascia_passes(int(occupants[cell]["rot"]), dir)

static func _dry_soffit_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "soffit":
		return false
	return not soffit_passes(int(occupants[cell]["rot"]), dir)

static func _dry_drip_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "drip":
		return false
	return not drip_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_drip_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "drip":
		return false
	return drip_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_beak_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "beak":
		return false
	return not beak_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_beak_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "beak":
		return false
	return beak_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_hood_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hood":
		return false
	return not hood_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_hood_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hood":
		return false
	return hood_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_throat_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "throat":
		return false
	return not throat_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_throat_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "throat":
		return false
	return throat_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_larmier_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "larmier":
		return false
	return not larmier_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_larmier_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "larmier":
		return false
	return larmier_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cill_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cill":
		return false
	return not cill_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cill_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cill":
		return false
	return cill_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_threshold_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "threshold":
		return false
	return not threshold_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_threshold_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "threshold":
		return false
	return threshold_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_impost_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "impost":
		return false
	return not impost_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_impost_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "impost":
		return false
	return impost_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_architrave_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "architrave":
		return false
	return not architrave_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_architrave_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "architrave":
		return false
	return architrave_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_archivolt_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "archivolt":
		return false
	return not archivolt_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_archivolt_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "archivolt":
		return false
	return archivolt_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_abacus_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "abacus":
		return false
	return not abacus_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_abacus_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "abacus":
		return false
	return abacus_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_rebate_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rebate":
		return false
	return not rebate_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_rebate_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rebate":
		return false
	return rebate_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_echinus_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "echinus":
		return false
	return not echinus_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_echinus_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "echinus":
		return false
	return echinus_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_annulet_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "annulet":
		return false
	return not annulet_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_annulet_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "annulet":
		return false
	return annulet_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_listel_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "listel":
		return false
	return not listel_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_listel_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "listel":
		return false
	return listel_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_necking_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "necking":
		return false
	return not necking_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_necking_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "necking":
		return false
	return necking_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_taenia_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "taenia":
		return false
	return not taenia_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_taenia_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "taenia":
		return false
	return taenia_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_baguette_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "baguette":
		return false
	return not baguette_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_baguette_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "baguette":
		return false
	return baguette_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_reglet_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reglet":
		return false
	return not reglet_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_reglet_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reglet":
		return false
	return reglet_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_billet_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "billet":
		return false
	return not billet_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_billet_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "billet":
		return false
	return billet_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_reed_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reed":
		return false
	return not reed_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_reed_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reed":
		return false
	return reed_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_staff_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "staff":
		return false
	return not staff_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_staff_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "staff":
		return false
	return staff_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_thumb_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "thumb":
		return false
	return not thumb_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_thumb_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "thumb":
		return false
	return thumb_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_roll_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "roll":
		return false
	return not roll_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_roll_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "roll":
		return false
	return roll_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_gutta_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gutta":
		return false
	return not gutta_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_gutta_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gutta":
		return false
	return gutta_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_dentil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dentil":
		return false
	return not dentil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_dentil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dentil":
		return false
	return dentil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cymatium_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cymatium":
		return false
	return not cymatium_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cymatium_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cymatium":
		return false
	return cymatium_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_regula_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "regula":
		return false
	return not regula_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_regula_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "regula":
		return false
	return regula_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_apophyge_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "apophyge":
		return false
	return not apophyge_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_apophyge_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "apophyge":
		return false
	return apophyge_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_plinth_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "plinth":
		return false
	return not plinth_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_plinth_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "plinth":
		return false
	return plinth_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_mutule_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "mutule":
		return false
	return not mutule_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_mutule_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "mutule":
		return false
	return mutule_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_modillion_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "modillion":
		return false
	return not modillion_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_modillion_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "modillion":
		return false
	return modillion_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_triglyph_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "triglyph":
		return false
	return not triglyph_passes(int(occupants[cell]["rot"]), dir)

static func _dry_acroterion_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "acroterion":
		return false
	return not acroterion_passes(int(occupants[cell]["rot"]), dir)

static func _dry_antefix_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "antefix":
		return false
	return not antefix_passes(int(occupants[cell]["rot"]), dir)





static func _dry_octofoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "octofoil":
		return false
	return not octofoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_octofoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "octofoil":
		return false
	return octofoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_multifoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "multifoil":
		return false
	return not multifoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_multifoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "multifoil":
		return false
	return multifoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_polyfoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "polyfoil":
		return false
	return not polyfoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_polyfoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "polyfoil":
		return false
	return polyfoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_nonfoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nonfoil":
		return false
	return not nonfoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_nonfoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nonfoil":
		return false
	return nonfoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_unifoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "unifoil":
		return false
	return not unifoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_unifoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "unifoil":
		return false
	return unifoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_foilwork_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "foilwork":
		return false
	return not foilwork_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_foilwork_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "foilwork":
		return false
	return foilwork_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_foilage_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "foilage":
		return false
	return not foilage_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_foilage_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "foilage":
		return false
	return foilage_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_trefoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "trefoil":
		return false
	return not trefoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_trefoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "trefoil":
		return false
	return trefoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_bifoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bifoil":
		return false
	return not bifoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_bifoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bifoil":
		return false
	return bifoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_hexafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hexafoil":
		return false
	return not hexafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_hexafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hexafoil":
		return false
	return hexafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_septfoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "septfoil":
		return false
	return not septfoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_septfoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "septfoil":
		return false
	return septfoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_octafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "octafoil":
		return false
	return not octafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_octafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "octafoil":
		return false
	return octafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_nonafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nonafoil":
		return false
	return not nonafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_nonafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nonafoil":
		return false
	return nonafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_decafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "decafoil":
		return false
	return not decafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_decafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "decafoil":
		return false
	return decafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_hendecafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hendecafoil":
		return false
	return not hendecafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_hendecafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hendecafoil":
		return false
	return hendecafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_tridecafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "tridecafoil":
		return false
	return not tridecafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_tridecafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "tridecafoil":
		return false
	return tridecafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_hexadecafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hexadecafoil":
		return false
	return not hexadecafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_hexadecafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "hexadecafoil":
		return false
	return hexadecafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_icosafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icosafoil":
		return false
	return not icosafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_icosafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icosafoil":
		return false
	return icosafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_icositetrafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icositetrafoil":
		return false
	return not icositetrafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_icositetrafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icositetrafoil":
		return false
	return icositetrafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_icosiheptafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icosiheptafoil":
		return false
	return not icosiheptafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_icosiheptafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "icosiheptafoil":
		return false
	return icosiheptafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_triacontafoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "triacontafoil":
		return false
	return not triacontafoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_triacontafoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "triacontafoil":
		return false
	return triacontafoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_heptfoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "heptfoil":
		return false
	return not heptfoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_heptfoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "heptfoil":
		return false
	return heptfoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_sexfoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "sexfoil":
		return false
	return not sexfoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_sexfoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "sexfoil":
		return false
	return sexfoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cinquefoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cinquefoil":
		return false
	return not cinquefoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cinquefoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cinquefoil":
		return false
	return cinquefoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_quatrefoil_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "quatrefoil":
		return false
	return not quatrefoil_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_quatrefoil_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "quatrefoil":
		return false
	return quatrefoil_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_medallion_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "medallion":
		return false
	return not medallion_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_medallion_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "medallion":
		return false
	return medallion_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_boss_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "boss":
		return false
	return not boss_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_boss_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "boss":
		return false
	return boss_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_roundel_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "roundel":
		return false
	return not roundel_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_roundel_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "roundel":
		return false
	return roundel_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_rosette_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rosette":
		return false
	return not rosette_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_rosette_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rosette":
		return false
	return rosette_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_patera_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "patera":
		return false
	return not patera_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_patera_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "patera":
		return false
	return patera_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_palmette_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "palmette":
		return false
	return not palmette_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_palmette_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "palmette":
		return false
	return palmette_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_rinceau_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rinceau":
		return false
	return not rinceau_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_rinceau_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "rinceau":
		return false
	return rinceau_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_pelta_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "pelta":
		return false
	return not pelta_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_pelta_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "pelta":
		return false
	return pelta_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_basketwork_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "basketwork":
		return false
	return not basketwork_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_basketwork_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "basketwork":
		return false
	return basketwork_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_strapwork_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "strapwork":
		return false
	return not strapwork_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_strapwork_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "strapwork":
		return false
	return strapwork_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_knotwork_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "knotwork":
		return false
	return not knotwork_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_knotwork_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "knotwork":
		return false
	return knotwork_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_diaper_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "diaper":
		return false
	return not diaper_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_diaper_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "diaper":
		return false
	return diaper_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_interlace_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "interlace":
		return false
	return not interlace_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_interlace_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "interlace":
		return false
	return interlace_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_helix_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "helix":
		return false
	return not helix_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_helix_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "helix":
		return false
	return helix_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_guilloche_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "guilloche":
		return false
	return not guilloche_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_guilloche_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "guilloche":
		return false
	return guilloche_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_groin_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "groin":
		return false
	return not groin_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_groin_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "groin":
		return false
	return groin_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_grille_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "grille":
		return false
	return not grille_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_grille_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "grille":
		return false
	return grille_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_grecque_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "grecque":
		return false
	return not grecque_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_grecque_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "grecque":
		return false
	return grecque_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_goutte_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "goutte":
		return false
	return not goutte_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_goutte_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "goutte":
		return false
	return goutte_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_gorge_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gorge":
		return false
	return not gorge_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_gorge_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gorge":
		return false
	return gorge_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_gola_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gola":
		return false
	return not gola_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_gola_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gola":
		return false
	return gola_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_godroon_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "godroon":
		return false
	return not godroon_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_godroon_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "godroon":
		return false
	return godroon_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_geison_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "geison":
		return false
	return not geison_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_geison_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "geison":
		return false
	return geison_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_gargoyle_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gargoyle":
		return false
	return not gargoyle_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_gargoyle_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gargoyle":
		return false
	return gargoyle_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_gadroon_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gadroon":
		return false
	return not gadroon_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_gadroon_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "gadroon":
		return false
	return gadroon_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_fusarole_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fusarole":
		return false
	return not fusarole_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_fusarole_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fusarole":
		return false
	return fusarole_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_frieze_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "frieze":
		return false
	return not frieze_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_frieze_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "frieze":
		return false
	return frieze_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_fret_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fret":
		return false
	return not fret_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_fret_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fret":
		return false
	return fret_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_fleuron_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fleuron":
		return false
	return not fleuron_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_fleuron_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "fleuron":
		return false
	return fleuron_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_egg_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "egg":
		return false
	return not egg_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_egg_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "egg":
		return false
	return egg_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_dart_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dart":
		return false
	return not dart_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_dart_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dart":
		return false
	return dart_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_crocket_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "crocket":
		return false
	return not crocket_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_crocket_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "crocket":
		return false
	return crocket_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_crossette_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "crossette":
		return false
	return not crossette_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_crossette_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "crossette":
		return false
	return crossette_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_console_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "console":
		return false
	return not console_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_console_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "console":
		return false
	return console_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cartouche_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cartouche":
		return false
	return not cartouche_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cartouche_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cartouche":
		return false
	return cartouche_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_corbel_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "corbel":
		return false
	return not corbel_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_corbel_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "corbel":
		return false
	return corbel_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cordon_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cordon":
		return false
	return not cordon_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cordon_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cordon":
		return false
	return cordon_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_respond_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "respond":
		return false
	return not respond_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_respond_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "respond":
		return false
	return respond_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_tympanum_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "tympanum":
		return false
	return not tympanum_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_tympanum_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "tympanum":
		return false
	return tympanum_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_spandrel_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "spandrel":
		return false
	return not spandrel_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_spandrel_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "spandrel":
		return false
	return spandrel_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_dosseret_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dosseret":
		return false
	return not dosseret_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_dosseret_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dosseret":
		return false
	return dosseret_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_keystone_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "keystone":
		return false
	return not keystone_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_keystone_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "keystone":
		return false
	return keystone_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_extrados_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "extrados":
		return false
	return not extrados_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_extrados_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "extrados":
		return false
	return extrados_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_intrados_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "intrados":
		return false
	return not intrados_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_intrados_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "intrados":
		return false
	return intrados_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_springer_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "springer":
		return false
	return not springer_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_springer_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "springer":
		return false
	return springer_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_skewback_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "skewback":
		return false
	return not skewback_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_skewback_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "skewback":
		return false
	return skewback_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_kneeler_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "kneeler":
		return false
	return not kneeler_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_kneeler_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "kneeler":
		return false
	return kneeler_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_voussoir_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "voussoir":
		return false
	return not voussoir_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_voussoir_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "voussoir":
		return false
	return voussoir_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_closer_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "closer":
		return false
	return not closer_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_closer_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "closer":
		return false
	return closer_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_perpend_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "perpend":
		return false
	return not perpend_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_perpend_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "perpend":
		return false
	return perpend_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_quoin_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "quoin":
		return false
	return not quoin_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_quoin_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "quoin":
		return false
	return quoin_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_ashlar_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ashlar":
		return false
	return not ashlar_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_ashlar_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ashlar":
		return false
	return ashlar_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_cripple_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cripple":
		return false
	return not cripple_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_cripple_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "cripple":
		return false
	return cripple_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_dwang_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dwang":
		return false
	return not dwang_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_dwang_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "dwang":
		return false
	return dwang_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_chambranle_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "chambranle":
		return false
	return not chambranle_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_chambranle_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "chambranle":
		return false
	return chambranle_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_nogging_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nogging":
		return false
	return not nogging_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_nogging_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nogging":
		return false
	return nogging_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_backband_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "backband":
		return false
	return not backband_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_backband_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "backband":
		return false
	return backband_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_lining_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "lining":
		return false
	return not lining_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_lining_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "lining":
		return false
	return lining_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_scoinson_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "scoinson":
		return false
	return not scoinson_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_scoinson_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "scoinson":
		return false
	return scoinson_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_scontion_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "scontion":
		return false
	return not scontion_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_scontion_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "scontion":
		return false
	return scontion_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_ingo_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ingo":
		return false
	return not ingo_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_ingo_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "ingo":
		return false
	return ingo_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_arris_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "arris":
		return false
	return not arris_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_arris_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "arris":
		return false
	return arris_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_reveal_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reveal":
		return false
	return not reveal_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_reveal_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "reveal":
		return false
	return reveal_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_splay_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "splay":
		return false
	return not splay_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_splay_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "splay":
		return false
	return splay_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_embrasure_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "embrasure":
		return false
	return not embrasure_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_embrasure_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "embrasure":
		return false
	return embrasure_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_nosing_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nosing":
		return false
	return not nosing_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_nosing_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "nosing":
		return false
	return nosing_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_bolection_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bolection":
		return false
	return not bolection_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_bolection_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bolection":
		return false
	return bolection_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_bellcast_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bellcast":
		return false
	return not bellcast_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_bellcast_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "bellcast":
		return false
	return bellcast_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_talon_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "talon":
		return false
	return not talon_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_talon_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "talon":
		return false
	return talon_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_trochilus_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "trochilus":
		return false
	return not trochilus_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_trochilus_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "trochilus":
		return false
	return trochilus_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_girdle_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "girdle":
		return false
	return not girdle_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_girdle_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "girdle":
		return false
	return girdle_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_chamfer_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "chamfer":
		return false
	return not chamfer_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_chamfer_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "chamfer":
		return false
	return chamfer_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_sima_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "sima":
		return false
	return not sima_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_sima_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "sima":
		return false
	return sima_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_diazoma_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "diazoma":
		return false
	return not diazoma_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_diazoma_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "diazoma":
		return false
	return diazoma_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_antepagment_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "antepagment":
		return false
	return not antepagment_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_antepagment_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "antepagment":
		return false
	return antepagment_flood_passes(int(occupants[cell]["rot"]), dir)

static func _dry_metope_blocks(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "metope":
		return false
	return not metope_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_metope_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "metope":
		return false
	return metope_flood_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_antefix_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "antefix":
		return false
	return antefix_flood_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_acroterion_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "acroterion":
		return false
	return acroterion_flood_passes(int(occupants[cell]["rot"]), dir)

static func _flooded_triglyph_passes(occupants: Dictionary, cell: Vector2i, dir: String) -> bool:
	if not occupants.has(cell):
		return false
	if str(occupants[cell]["kind"]) != "triglyph":
		return false
	return triglyph_flood_passes(int(occupants[cell]["rot"]), dir)

static func _in_bounds(chart: Dictionary, cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.y >= 0 and cell.x < int(chart["cols"]) and cell.y < int(chart["rows"])

static func _note_dock(dock_hits: Dictionary, id: String, color: String) -> void:
	var hits: Array = dock_hits[id]
	if not hits.has(color):
		hits.append(color)

static func _center_seg(a: Vector2i, b: Vector2i, color: String) -> Dictionary:
	return {
		"x0": a.x + 0.5,
		"y0": a.y + 0.5,
		"x1": b.x + 0.5,
		"y1": b.y + 0.5,
		"color": color,
	}

static func _boundary_seg(a: Vector2i, b: Vector2i, color: String) -> Dictionary:
	# Stop on the shared edge so the beam does not enter the flooded cell.
	var mid := (Vector2(a) + Vector2(b)) * 0.5
	return {
		"x0": a.x + 0.5,
		"y0": a.y + 0.5,
		"x1": mid.x + 0.5,
		"y1": mid.y + 0.5,
		"color": color,
	}
