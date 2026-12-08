extends RefCounted
class_name ChartBook

# South Lantern Quay holds six charts. North Glass Reach holds eight more.
# The Turning Basin holds the next eight. The Painted Lock holds eight more.
# The West Return holds eight more. The Meeting Glass holds eight more.
# The Tide Mirror holds eight more. The Shutter holds eight more.
# The Stain holds eight more. The Vane holds eight more.
# The Well holds eight more. The Siphon holds eight more.
# The Sluice holds eight more. The Weir holds eight more.
# The Lintel holds eight more. The Mullion holds eight more.
# The Transom holds eight more. The Casement holds eight more.
# The Jamb holds eight more. The Astragal holds eight more.
# The Scotia holds eight more. The Torus holds eight more.
# The Ogee holds eight more. The Ovolo holds eight more.
# The Cavetto holds eight more. The Fillet holds eight more.
# The Corona holds eight more. The Bead holds eight more. The Quirk holds eight more.
# The Cyma holds eight more. The Fascia holds eight more. The Soffit holds eight more.
# The Drip holds eight more. The Beak holds eight more. The Hood holds eight more.
# The Throat holds eight more. The Larmier holds eight more. The Cill holds eight more. The Threshold holds eight more. The Impost holds eight more. The Architrave holds eight more. The Archivolt holds eight more. The Abacus holds eight more. The Rebate holds eight more. The Echinus holds eight more. The Annulet holds eight more. The Listel holds eight more. The Necking holds eight more. The Taenia holds eight more. The Baguette holds eight more. The Reglet holds eight more. The Billet holds eight more. The Reed holds eight more. The Staff holds eight more. The Thumb holds eight more. The Roll holds eight more. The Gutta holds eight more. The Dentil holds eight more. The Cymatium holds eight more. The Regula holds eight more. The Apophyge holds eight more. The Plinth holds eight more. The Mutule holds eight more. The Modillion holds eight more. The Triglyph holds eight more. The Acroterion holds eight more. The Antefix holds eight more. The Metope holds eight more. The Antepagment holds eight more. The Diazoma holds eight more. The Sima holds eight more. The Chamfer holds eight more. The Girdle holds eight more. The Trochilus holds eight more. The Talon holds eight more. The Bellcast holds eight more. The Bolection holds eight more. The Nosing holds eight more. The Embrasure holds eight more. The Splay holds eight more. The Reveal holds eight more. The Arris holds eight more. The Ingo holds eight more. The Scontion holds eight more. The Scoinson holds eight more. The Lining holds eight more. The Backband holds eight more. The Nogging holds eight more. The Chambranle holds eight more. The Dwang holds eight more. The Cripple holds eight more. The Ashlar holds eight more. The Quoin holds eight more. The Perpend holds eight more. The Closer holds eight more. The Voussoir holds eight more. The Kneeler holds eight more. The Skewback holds eight more. The Springer holds eight more. The Intrados holds eight more. The Extrados holds the last eight.
# Piece rotations are degrees. Mirrors and panes use 0 or 90 (the other two
# facings repeat). Prisms use 0, 90, 180, and 270. A stain uses 0 for red and
# 90 for blue, and that number is a color, not a facing. A vane uses 0, 90,
# 180, and 270 for north, east, south, and west. A sluice uses those same
# four facings and keeps the color. A weir uses those same four facings and
# swaps red with blue. White stays white. A well has no facing.
# A siphon has no facing. Rotation is ignored.
# A lintel has no facing. Rotation is ignored. While its row is dry, a beam
# passes straight through in the same direction and the same color, and that
# pass costs no bounce. While that row is flooded, the beam stops at the
# waterline and does not enter.
# A mullion has no facing. Rotation is ignored. While its row is dry, a
# north-south beam passes straight through in the same direction and the same
# color, and that pass costs no bounce. An east-west beam stops and does not
# enter. While that row is flooded, every beam stops at the waterline.
# A transom has no facing. Rotation is ignored. While its row is dry, an
# east-west beam passes straight through in the same direction and the same
# color, and that pass costs no bounce. A north-south beam stops and does not
# enter. While that row is flooded, every beam stops at the waterline.
# A casement has a facing. Rotation changes it. While its row is dry, only a
# beam already traveling that way passes straight through in the same
# direction and the same color, and that pass costs no bounce. Every other
# direction stops and does not enter. While that row is flooded, every beam
# stops at the waterline.
# A jamb has a facing. Rotation changes it: 0 north, 90 east, 180 south,
# 270 west. While its row is dry, north or south opens the north-south axis
# and east or west opens the east-west axis. A beam on that axis passes
# straight through in the same direction and the same color, and that pass
# costs no bounce. The other axis stops and does not enter. While that row is
# flooded, every beam stops at the waterline.
# An astragal has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the facing and the next clockwise
# direction pass straight through in the same direction and the same color,
# and that pass costs no bounce. The other two directions stop and do not
# enter. While that row is flooded, every beam stops at the waterline.
# A scotia has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the facing and the next
# counterclockwise direction pass straight through in the same direction and
# the same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. The other two directions stop and do not
# enter. Facing north, the open directions are north and west. While that row
# is flooded, every beam stops at the waterline, the same way a flooded
# astragal stops. A north scotia is not a north astragal.
# A torus has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite of the facing and
# the next clockwise direction pass straight through in the same direction and
# the same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. The other two directions stop and do not
# enter. Facing north, the open directions are south and east, and the stopped
# directions are north and west. That is the pair a north scotia stops. While
# that row is flooded, every beam stops at the waterline, the same way a
# flooded scotia stops. A north torus is not a north scotia and not a north
# astragal. A casement passes only the facing. A jamb passes both directions
# on its open axis. A mullion passes north and south. A transom passes east
# and west. A lintel passes every dry direction.
# An ogee has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite of the facing and
# the next counterclockwise direction pass straight through in the same
# direction and the same color, and that pass costs no bounce. It does not
# turn, it does not recolor, and it does not split. The other two directions
# stop and do not enter. Facing north, the open directions are south and west,
# and the stopped directions are north and east. A north torus passes south
# and east, so a north ogee is not a north torus. While that row is flooded,
# every beam stops at the waterline, the same way a flooded torus stops.
# A casement passes only the facing. A jamb passes both directions on its open
# axis. A mullion passes north and south. A transom passes east and west. A
# lintel passes every dry direction.
# An ovolo has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every direction except the facing
# passes straight through in the same direction and the same color, and that
# pass costs no bounce. It does not turn, it does not recolor, and it does not
# split. The facing stops and does not enter. Facing north, the open directions
# are east, south, and west, and the stopped direction is north. A north ogee
# passes south and west and stops east, so a north ovolo is not a north ogee.
# A north torus passes south and east and stops west. While that row is
# flooded, every beam stops at the waterline, the same way a flooded ogee
# stops. A casement passes only the facing. A jamb passes both directions on
# its open axis. A mullion passes north and south. A transom passes east and
# west. A lintel passes every dry direction.
# A cavetto has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every direction except the
# opposite of the facing passes straight through in the same direction and the
# same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. The opposite direction stops and does not
# enter. Facing north, the open directions are north, east, and west, and the
# stopped direction is south. A north ovolo passes east, south, and west and
# stops north, so a north cavetto is not a north ovolo. While that row is
# flooded, every beam stops at the waterline, the same way a flooded ovolo
# stops. A casement passes only the facing. A jamb passes both directions on
# its open axis. A mullion passes north and south. A transom passes east and
# west. A lintel passes every dry direction.
# A fillet has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, only the opposite of the facing
# passes straight through in the same direction and the same color, and that
# pass costs no bounce. It does not turn, it does not recolor, and it does not
# split. The facing and both sides stop and do not enter. Facing north, south
# passes, and north, east, and west stop. A north cavetto passes north, east,
# and west and stops south, so a north fillet is not a north cavetto. A
# casement passes only the facing, so a north fillet is not a north casement.
# While that row is flooded, every beam stops at the waterline, the same way a
# flooded cavetto stops. A jamb passes both directions on its open axis. A
# mullion passes north and south. A transom passes east and west. A lintel
# passes every dry direction.
# A corona has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the two directions perpendicular
# to the facing pass straight through in the same direction and the same
# color, and that pass costs no bounce. It does not turn, it does not recolor,
# and it does not split. The facing and the opposite stop and do not enter.
# Facing north, east and west pass, and north and south stop. Turned once from
# north, north and south pass, and east and west stop. A transom stays east
# and west when clicked. A mullion stays north and south when clicked. A north
# jamb passes north and south, so a north corona is not a north jamb. A north
# fillet passes only south. While that row is flooded, every beam stops at the
# waterline, the same way a flooded fillet stops.
# A bead has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, only the next clockwise direction passes straight through in the
# same direction and the same color, and that pass costs no bounce. It does
# not turn, it does not recolor, and it does not split. The facing, the
# opposite, and the counterclockwise direction stop and do not enter. Facing
# north, only east passes. One click faces east and passes only south. Two
# clicks face south and pass only west. Three clicks face west and pass only
# north. A north casement passes only north. A north fillet passes only south.
# A north corona passes east and west. A north astragal passes north and east.
# While that row is flooded, every beam stops at the waterline, the same way a
# flooded corona stops.
# A quirk has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, only the next counterclockwise direction passes straight through in
# the same direction and the same color, and that pass costs no bounce. It does
# not turn, it does not recolor, and it does not split. The facing, the
# opposite, and the clockwise direction stop and do not enter. Facing north,
# only west passes. One click faces east and passes only north. Two clicks face
# south and pass only east. Three clicks face west and pass only south. A north
# bead passes only east. A north casement passes only north. A north fillet
# passes only south. A north corona passes east and west. A north scotia passes
# north and west. While that row is flooded, every beam stops at the waterline,
# the same way a flooded bead stops.
# A cyma has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, only the facing passes straight through in the same direction and
# the same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. The other three directions stop and do not
# enter. Facing north, only north passes. One click faces east and passes only
# east. Two clicks face south and pass only south. Three clicks face west and
# pass only west. A north quirk passes only west. A north bead passes only
# east. A north fillet passes only south. A north astragal passes north and
# east. A north scotia passes north and west. While that row is flooded, every
# beam stops at the waterline, the same way a flooded quirk stops.
# A fascia has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, every direction except the next clockwise one passes straight through
# in the same direction and the same color, and that pass costs no bounce. It
# does not turn, it does not recolor, and it does not split. The clockwise
# direction stops and does not enter. Facing north, east stops and north,
# south, and west pass. One click faces east and stops south. Two clicks face
# south and stop west. Three clicks face west and stop north. A north cyma
# passes only north. A north ovolo stops only north. A north cavetto stops only
# south. A north bead passes only east. While that row is flooded, every beam
# stops at the waterline, the same way a flooded cyma stops.
# A soffit has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, every direction except the next counterclockwise one passes straight
# through in the same direction and the same color, and that pass costs no
# bounce. It does not turn, it does not recolor, and it does not split. The
# counterclockwise direction stops and does not enter. Facing north, west
# stops and north, east, and south pass. One click faces east and stops north.
# Two clicks face south and stop east. Three clicks face west and stop south.
# A north fascia stops east and passes west. A north quirk passes only west.
# A north cyma passes only north. While that row is flooded, every beam stops
# at the waterline, the same way a flooded fascia stops.
# A drip has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, it uses the soffit's rule: every direction except the next
# counterclockwise one passes straight through in the same direction and the
# same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. Facing north, west stops and north, east,
# and south pass. One click faces east and, while dry, stops north. While that
# row is flooded, the dry rule flips. The one dry-stopped direction passes,
# and the three dry passes stop at the waterline and do not enter. A flooded
# north drip passes only west. A flooded soffit in that cell stops every beam.
# A beak is the clockwise mirror of a drip. It has a facing. Rotation changes
# it the same way: 0 north, 90 east, 180 south, 270 west. Opposite facings are
# not the same piece. While its row is dry, every direction except the next
# clockwise one passes straight through in the same direction and the same
# color, and that pass costs no bounce. It does not turn, it does not recolor,
# and it does not split. Facing north, east stops and north, south, and west
# pass. One click faces east and stops south. While that row is flooded, the
# dry rule flips. The one dry-stopped direction passes, and the three dry
# passes stop at the waterline and do not enter. A flooded north beak passes
# only east. A flooded drip passes only west. A flooded fascia stops every beam.
# A hood has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, every direction except the facing passes straight through in the
# same direction and the same color, and that pass costs no bounce. It does
# not turn, it does not recolor, and it does not split. Facing north, north
# stops and east, south, and west pass. One click faces east and stops east.
# While that row is flooded, the dry rule flips. Only the facing passes, and
# the other three stop at the waterline and do not enter. A flooded north
# hood passes only north. A flooded beak passes only east. A flooded drip
# passes only west. A dry cyma passes only the facing, so it misses these
# dry charts. An ovolo stops the facing while dry and stays shut under water.
# A throat has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings are not the same piece. While its row
# is dry, every direction except the opposite of the facing passes straight
# through in the same direction and the same color, and that pass costs no
# bounce. It does not turn, it does not recolor, and it does not split.
# Facing north, south stops and north, east, and west pass. One click faces
# east and stops west. While that row is flooded, the dry rule flips. Only
# that opposite direction passes, and the other three stop at the waterline
# and do not enter. A flooded north throat passes only south. A flooded hood
# passes only its facing, so a north hood stops this south beam. A cavetto
# stops the opposite while dry and stays shut under water.
# A larmier has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings share the open set. While its row is
# dry, the two directions perpendicular to the facing pass straight through in
# the same direction and the same color, and that pass costs no bounce. It
# does not turn, it does not recolor, and it does not split. Facing north,
# east and west pass, and north and south stop. One click faces east and
# passes north and south. While that row is flooded, the dry rule flips. Only
# the facing and the opposite pass, and the two perpendicular beams stop at
# the waterline and do not enter. A flooded north larmier passes only north
# and south. A flooded corona stops that axis. A flooded north throat passes
# only south, so it misses one of the two flooded beams. A dry corona passes
# the same east and west and stays shut under water.
# A cill has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings share the open set. While its row is
# dry, the facing and the opposite pass straight through in the same direction
# and the same color, and that pass costs no bounce. It does not turn, it
# does not recolor, and it does not split. Facing north, north and south pass,
# and east and west stop. One click faces east and passes east and west. While
# that row is flooded, the dry rule flips. Only the two perpendicular
# directions pass, and the facing and the opposite stop at the waterline and
# do not enter. A flooded north cill passes only east and west. A flooded
# north larmier passes only north and south. A flooded corona stays shut. A
# mullion passes north and south and has no flood flip onto east and west.
# A threshold has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings do not share the open set. While its
# row is dry, only the opposite of the facing passes straight through in the
# same direction and the same color, and that pass costs no bounce. It does
# not turn, it does not recolor, and it does not split. Facing north, only
# south passes, and north, east, and west stop. One click faces east and only
# west passes. While that row is flooded, the dry rule flips. Every direction
# except the opposite passes, and that opposite stops at the waterline and
# does not enter. A flooded north threshold passes north, east, and west, and
# stops south. A flooded north throat passes only south. A dry north throat
# passes north, east, and west. A dry north cill passes north and south. A
# dry north larmier passes east and west. A dry fillet passes only south and
# stays shut under water.
# An impost has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. Opposite facings do not share the open set. While its
# row is dry, only the facing passes straight through in the same direction
# and the same color, and that pass costs no bounce. It does not turn, it
# does not recolor, and it does not split. Facing north, only north passes,
# and east, west, and south stop. One click faces east and only east passes.
# While that row is flooded, the dry rule flips. Every direction except the
# facing passes, and that facing stops at the waterline and does not enter.
# A flooded north impost passes south, east, and west, and stops north. A dry
# north threshold passes only south. A flooded north threshold passes north,
# east, and west, and stops south. A dry fillet passes only south and stays
# shut under water. A dry cyma passes only north and stays shut under water.
# An architrave has a facing. Rotation changes it the same way: 0 north, 90
# east, 180 south, 270 west. While its row is dry, the two perpendicular
# headings pass straight through in the same direction and the same color,
# and that pass costs no bounce. It does not turn, it does not recolor, and
# it does not split. Facing north, east and west pass, and north and south
# stop. One click faces east and only north and south pass. A south
# architrave passes the same east and west. While that row is flooded, only
# the facing passes, and the other three stop at the waterline and do not
# enter. A flooded north architrave passes only north. One click faces east
# and only east passes. A flooded south architrave passes only south. A dry
# impost passes only the facing. A flooded impost passes every heading except
# the facing. A dry threshold passes only the opposite. A cyma stays shut
# under water. A dry corona passes the same perpendicular pair and stays shut
# under water.
# An archivolt has a facing. Rotation changes it the same way: 0 north, 90
# east, 180 south, 270 west. While its row is dry, every heading stops on
# the edge and the beam does not enter. While that row is flooded, the two
# perpendicular headings pass straight through in the same direction and the
# same color, and that pass costs no bounce. It does not turn, it does not
# recolor, and it does not split. A flooded north archivolt passes east and
# west and stops north and south. One click faces east and only north and
# south pass. A flooded south archivolt passes the same east and west. A dry
# north throat passes north, east, and west, and a flooded north throat
# passes only south. That pair is the throat's. A flooded north cill passes
# the same east and west, and while it is dry it passes north and south.
# An abacus has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. While that row is flooded, only the facing
# passes straight through in the same direction and the same color, and that
# pass costs no bounce. It does not turn, it does not recolor, and it does
# not split. A flooded north abacus passes only north. One click faces east
# and only east passes. A flooded south abacus passes only south. A dry lintel
# passes every heading and stays shut under water, so this piece does not
# repeat that pair. A flooded north archivolt passes east and west. A dry
# throat passes every heading except the opposite. A dry cyma passes only
# north and stays shut under water.
# A rebate has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, only the
# opposite of the facing passes straight through in the same direction and
# the same color, and that pass costs no bounce. It does not turn, it does
# not recolor, and it does not split. A flooded north rebate passes only
# south. East, west, and north stop. One click faces east and only west
# passes. A flooded south rebate passes only north. A flooded north abacus
# passes only north. A flooded north archivolt passes east and west. A dry
# throat passes every heading except the opposite, and a flooded north throat
# passes this same south beam.
# An echinus has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading except the opposite
# passes straight through. A dry north echinus passes north, east, and west,
# and stops south. One click faces east and stops only west. Opposite dry
# facings do not share that set. While that row is flooded, only the next
# clockwise heading passes, and that pass costs no bounce. A flooded north
# echinus passes only east. One click faces east and only south passes. A
# flooded south echinus passes only west. A dry fillet passes only south and
# stays shut under water, so this piece does not repeat that pair. A flooded
# north rebate passes only south. A flooded north abacus passes only north.
# A flooded north throat passes only south.
# An annulet has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading except the opposite
# passes straight through. A dry north annulet passes north, east, and west,
# and stops south. One click faces east and stops only west. Opposite dry
# facings do not share that set. While that row is flooded, only the next
# counterclockwise heading passes, and that pass costs no bounce. A flooded
# north annulet passes only west. One click faces east and only north passes.
# A flooded south annulet passes only east. A dry bead passes only east and
# stays shut under water. A dry quirk passes only west and stays shut under
# water. This piece does not repeat either pair. A flooded north echinus
# passes only east. A flooded north rebate passes only south. A flooded north
# abacus passes only north. A flooded north throat passes only south.
# A listel has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the facing and
# the next clockwise heading pass straight through, and that pass costs no
# bounce. A flooded north listel passes north and east. West and south stop.
# One click faces east and east and south pass. A flooded south listel passes
# south and west. A dry cyma passes only north and stays shut under water, so
# this piece does not repeat that pair. A flooded north annulet passes only
# west. A flooded north echinus passes only east. A flooded north rebate
# passes only south. A flooded north abacus passes only north. A flooded north
# throat passes only south.
# A necking has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the facing and
# the next counterclockwise heading pass straight through, and that pass costs
# no bounce. A flooded north necking passes north and west. East and south
# stop. One click faces east and only east and north pass. A flooded south
# necking passes south and east. A dry scotia passes north and west and stays
# shut under water, so this piece does not repeat that pair. A flooded north
# listel passes north and east. A flooded north annulet passes only west. A
# flooded north echinus passes only east. A flooded north rebate passes only
# south. A flooded north abacus passes only north. A flooded north throat
# passes only south.
# A taenia has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the facing and
# the opposite pass straight through, and that pass costs no bounce. A flooded
# north taenia passes north and south. East and west stop. One click faces
# east and only east and west pass. A flooded south taenia passes the same
# north and south. A dry cill passes north and south, so this piece does not
# repeat that dry pair. A flooded north larmier passes this same pair and,
# while dry, passes east and west. A flooded north listel passes north and
# east. A flooded north necking passes north and west. A flooded north annulet
# passes only west. A flooded north echinus passes only east. A flooded north
# rebate passes only south. A flooded north abacus passes only north. A flooded
# north throat passes only south.
# A baguette has a facing. Rotation changes it the same way: 0 north, 90
# east, 180 south, 270 west. While its row is dry, every heading stops on the
# edge and the beam does not enter. One click still stops every heading.
# Opposite dry facings share that shut state. While that row is flooded, every
# heading except the opposite passes straight through, and that pass costs no
# bounce. A flooded north baguette passes north, east, and west, and stops
# south. One click faces east and passes east, north, and south, and stops
# west. A flooded south baguette passes south, east, and west, and stops north.
# An archivolt stays shut while dry and passes east and west under water, so
# this piece does not repeat that pair. A dry larmier passes east and west, so
# this piece does not copy that dry half. A flooded north threshold passes
# north, east, and west and, while dry, passes only south. A flooded north
# taenia passes north and south. A flooded north listel passes north and east.
# A flooded north necking passes north and west. A flooded north annulet passes
# only west. A flooded north echinus passes only east. A flooded north rebate
# passes only south. A flooded north abacus passes only north. A flooded north
# throat passes only south.
# A reglet has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the facing,
# the opposite, and the next clockwise heading pass straight through, and that
# pass costs no bounce. A flooded north reglet passes north, south, and east,
# and stops west. One click faces east and east, west, and south pass while
# north stops. A flooded south reglet passes south, north, and west, and stops
# east. A dry soffit passes north, east, and south and stays shut under water,
# so this piece does not repeat that dry set. A flooded north drip passes only
# west. A flooded north baguette passes north, east, and west, and stops south.
# A flooded north listel passes north and east. A flooded north necking passes
# north and west. A flooded north taenia passes north and south. A flooded
# north annulet passes only west. A flooded north echinus passes only east. A
# flooded north rebate passes only south. A flooded north abacus passes only
# north. A flooded north throat passes only south.
# A billet has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the facing,
# the opposite, and the next counterclockwise heading pass straight through,
# and that pass costs no bounce. A flooded north billet passes north, south,
# and west, and stops east. One click faces east and east, west, and north
# pass while south stops. A flooded south billet passes south, north, and
# east, and stops west. A dry fascia passes north, south, and west and stays
# shut under water, so this piece is the flooded version of that set. A
# flooded north beak passes only east. A flooded north reglet passes north,
# south, and east, and stops west. A flooded north baguette passes north,
# east, and west, and stops south. A flooded north listel passes north and
# east. A flooded north necking passes north and west. A flooded north taenia
# passes north and south. A flooded north annulet passes only west. A flooded
# north echinus passes only east. A flooded north rebate passes only south. A
# flooded north abacus passes only north. A flooded north throat passes only
# south.
# A reed has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, every heading
# passes straight through, and that pass costs no bounce. One click still
# passes every heading. Every flooded facing shares that open set. A flooded
# impost stops its facing, so this piece does not repeat that set. A dry
# ovolo passes every heading except its facing and stays shut under water. A
# lintel passes every heading while dry and stays shut under water. A flooded
# north billet passes north, south, and west, and stops east. A flooded north
# reglet passes north, south, and east, and stops west. A flooded north
# baguette passes north, east, and west, and stops south. A flooded north
# listel passes north and east. A flooded north necking passes north and west.
# A flooded north taenia passes north and south. A flooded north annulet
# passes only west. A flooded north echinus passes only east. A flooded north
# rebate passes only south. A flooded north abacus passes only north. A
# flooded north throat passes only south.
# A staff has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the opposite
# and the next clockwise heading pass straight through, and that pass costs
# no bounce. A flooded north staff passes south and east, and stops north and
# west. One click faces east and south and west pass while north and east
# stop. A flooded south staff passes north and west, and stops south and east.
# Opposite flooded facings do not share that set. A dry torus passes south
# and east and stays shut under water, so this piece is the flooded version
# of that pair. An impost stays open on every heading except its facing. A
# threshold stays open on every heading except its opposite. A flooded reed
# passes every heading. A flooded north billet passes north, south, and west,
# and stops east. A flooded north reglet passes north, south, and east, and
# stops west. A flooded north baguette passes north, east, and west, and
# stops south. A flooded north taenia passes north and south. A flooded north
# necking passes north and west. A flooded north listel passes north and east.
# A flooded north annulet passes only west. A flooded north echinus passes
# only east. A flooded north rebate passes only south. A flooded north abacus
# passes only north. A flooded north throat passes only south.
# A thumb has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, the opposite
# and the next counterclockwise heading pass straight through, and that pass
# costs no bounce. A flooded north thumb passes south and west, and stops
# north and east. One click from south faces west, and east and south pass
# while north and west stop. A flooded south thumb passes north and east, and
# stops south and west. Opposite flooded facings do not share that set. A dry
# ogee passes south and west and stays shut under water, so this piece is the
# flooded version of that pair. A flooded north staff passes south and east,
# and stops north and west. A flooded reed passes every heading. A flooded
# north billet passes north, south, and west, and stops east. A flooded north
# reglet passes north, south, and east, and stops west. A flooded north
# baguette passes north, east, and west, and stops south. A flooded north
# taenia passes north and south. A flooded north necking passes north and west.
# A flooded north listel passes north and east. A flooded north annulet passes
# only west. A flooded north echinus passes only east. A flooded north rebate
# passes only south. A flooded north abacus passes only north. A flooded north
# throat passes only south.
# A roll has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading stops on the edge
# and the beam does not enter. One click still stops every heading. Opposite
# dry facings share that shut state. While that row is flooded, every heading
# except the facing passes straight through, and that pass costs no bounce.
# A flooded north roll passes south, east, and west, and stops north. One click
# faces east and north, south, and west pass while east stops. A flooded south
# roll passes north, east, and west, and stops south. Opposite flooded facings
# do not share that set. A taenia stays shut while dry and passes north and
# south under water. A flooded north impost passes south, east, and west and,
# while dry, passes only north. A dry ovolo passes every heading except its
# facing and stays shut under water. A flooded north thumb passes south and
# west. A flooded north staff passes south and east. A flooded reed passes
# every heading. A flooded north billet passes north, south, and west, and
# stops east. A flooded north reglet passes north, south, and east, and stops
# west. A flooded north baguette passes north, east, and west, and stops south.
# A flooded north necking passes north and west. A flooded north listel passes
# north and east. A flooded north annulet passes only west. A flooded north
# echinus passes only east. A flooded north rebate passes only south. A flooded
# north abacus passes only north. A flooded north throat passes only south.
# A gutta has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, only the facing passes straight
# through, and that pass costs no bounce. North passes only north. One click
# faces east and only east passes. Opposite dry facings do not share that
# beam. While that row is flooded, the two headings perpendicular to the
# facing pass straight through. A flooded north gutta passes east and west,
# and stops north and south. One click faces east and only north and south
# pass. A flooded south gutta passes the same east and west. Opposite flooded
# facings share that set. A listel stays shut while dry and passes north and
# east under water. A dry cyma passes only the facing and stays shut under
# water. A dry corona passes east and west and stays shut under water. An
# archivolt stays shut while dry and passes east and west under water. A
# flooded north roll passes south, east, and west, and stops north. A flooded
# north thumb passes south and west. A flooded north staff passes south and
# east. A flooded reed passes every heading. A flooded north taenia passes
# north and south. A flooded north billet passes north, south, and west, and
# stops east. A flooded north reglet passes north, south, and east, and stops
# west. A flooded north baguette passes north, east, and west, and stops
# south. A flooded north necking passes north and west. A flooded north
# annulet passes only west. A flooded north echinus passes only east. A
# flooded north rebate passes only south. A flooded north abacus passes only
# north. A flooded north throat passes only south.
# A dentil has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# counterclockwise heading pass straight through, and that pass costs no
# bounce. A dry north dentil passes south and west, and stops north and east.
# One click faces east and only west and north pass. Opposite dry facings do
# not share that set. While that row is flooded, the facing and the opposite
# pass straight through. A flooded north dentil passes north and south, and
# stops east and west. One click faces east and only east and west pass. A
# flooded south dentil passes the same north and south. Opposite flooded
# facings share that set. A dry north gutta passes only north. A flooded
# north taenia passes north and south and stays shut while dry. A dry ogee
# passes south and west and stays shut under water. A flooded north thumb
# passes south and west. A flooded north gutta passes east and west. A
# flooded north roll passes south, east, and west. A flooded north staff
# passes south and east. A flooded reed passes every heading. A flooded
# north billet passes north, south, and west, and stops east. A flooded
# north reglet passes north, south, and east, and stops west. A flooded
# north baguette passes north, east, and west, and stops south. A flooded
# north necking passes north and west. A flooded north listel passes north
# and east. A flooded north annulet passes only west. A flooded north
# echinus passes only east. A flooded north rebate passes only south. A
# flooded north abacus passes only north. A flooded north throat passes
# only south.
# A cymatium has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# clockwise heading pass straight through, and that pass costs no bounce. A
# dry north cymatium passes south and east, and stops north and west. One
# click faces east and only south and west pass. Opposite dry facings do not
# share that set. While that row is flooded, the facing and the next clockwise
# heading pass straight through. A flooded north cymatium passes north and
# east, and stops south and west. One click faces east and only east and south
# pass. A flooded south cymatium passes south and west. Opposite flooded
# facings do not share that set. A dry torus passes this same south and east
# and stays shut under water. No straight dry set is still unused, so this
# chapter keeps that pair and changes the water. A dry north dentil passes
# south and west. A dry north gutta passes only north. A flooded north listel
# passes north and east and stays shut while dry. A flooded north staff passes
# south and east and stays shut while dry.
# A regula has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# clockwise heading pass straight through, and that pass costs no bounce. A
# dry north regula passes south and east, and stops north and west. One
# click faces east and only south and west pass. Opposite dry facings do not
# share that set. While that row is flooded, the facing and the next
# counterclockwise heading pass straight through. A flooded north regula
# passes north and west, and stops south and east. One click faces east and
# only east and north pass. A flooded south regula passes south and east.
# Opposite flooded facings do not share that set. No straight dry set is
# still unused, so this chapter keeps the torus pair and changes the water.
# A dry torus passes this same south and east and stays shut under water. A
# dry cymatium passes this same south and east, and under water it passes
# north and east. A dry north dentil passes south and west. A dry north gutta
# passes only north. A flooded north necking passes north and west and stays
# shut while dry. A dry scotia passes north and west and stays shut under water.
# An apophyge has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# clockwise heading pass straight through, and that pass costs no bounce. A
# dry north apophyge passes south and east, and stops north and west. One
# click faces east and only south and west pass. Opposite dry facings do not
# share that set. While that row is flooded, the opposite and the next
# counterclockwise heading pass straight through. A flooded north apophyge
# passes south and west, and stops north and east. One click faces east and
# only west and north pass. A flooded south apophyge passes north and east.
# Opposite flooded facings do not share that set. No straight dry set is
# still unused, so this chapter keeps the torus pair and changes the water.
# A dry torus, a dry cymatium, and a dry regula pass this same south and east.
# The torus stays shut under water. A flooded regula passes north and west,
# which this piece does not pass. A flooded north thumb passes south and west
# and stays shut while dry. A dry ogee and a dry dentil pass south and west.
# A plinth has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# clockwise heading pass straight through, and that pass costs no bounce. A
# dry north plinth passes south and east, and stops north and west. One
# click faces east and only south and west pass. Opposite dry facings do not
# share that set. While that row is flooded, the facing and the opposite pass
# straight through. A flooded north plinth passes north and south, and stops
# east and west. One click faces east and only east and west pass. A flooded
# south plinth passes the same north and south. Opposite flooded facings share
# that set. No straight dry set is still unused, so this chapter keeps the
# torus pair and changes the water. A dry torus, a dry cymatium, a dry regula,
# and a dry apophyge pass this same south and east. The torus stays shut under
# water. A flooded north staff already passes south and east, so this chapter
# does not take that water. A flooded apophyge passes south and west. A flooded
# regula passes north and west. A flooded cymatium passes north and east.
# A mutule has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the opposite and the next
# clockwise heading pass straight through, and that pass costs no bounce. A
# dry north mutule passes south and east, and stops north and west. One
# click faces east and only south and west pass. Opposite dry facings do not
# share that set. While that row is flooded, every heading except the facing
# passes straight through. A flooded north mutule passes east, south, and
# west, and stops north. One click faces east and only north, south, and west
# pass. A flooded south mutule passes north, east, and west. Opposite flooded
# facings do not share that set. No straight dry set is still unused, so this
# chapter keeps the torus pair and changes the water. A dry torus, a dry
# cymatium, a dry regula, a dry apophyge, and a dry plinth pass this same
# south and east. The two perpendiculars under water are already a molding:
# a flooded north gutta, a flooded north cill, and a flooded north archivolt
# pass east and west. No straight flooded set is still unused. A flooded
# north roll passes east, south, and west and stays shut while dry. An impost
# passes that same water.
# A modillion has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, every heading except the facing
# passes straight through, and that pass costs no bounce. A dry north
# modillion passes east, south, and west, and stops north. One click faces
# east and only north, south, and west pass. Opposite dry facings do not share
# that set. While that row is flooded, every heading except the opposite
# passes straight through. A flooded north modillion passes north, east, and
# west, and stops south. One click faces east and only north, east, and south
# pass. A flooded south modillion passes east, south, and west. Opposite
# flooded facings do not share that set. Every three-heading dry set, every
# single heading, and all four are already passed by some molding on some
# facing, so this chapter takes the first dry rule. A dry ovolo and a dry hood
# pass east, south, and west. A dry mutule passes only south and east, so it
# misses. Every flooded set that is not a straight pair is already taken too.
# A flooded north threshold and a flooded north baguette pass north, east, and
# west. A flooded north mutule passes east, south, and west, which this water
# is not. A dry roll and a dry impost stop every heading or only one, so both
# miss these charts.
# A triglyph has a facing. Rotation changes it the same way: 0 north, 90 east,
# 180 south, 270 west. While its row is dry, the facing and the opposite pass
# straight through, and that pass costs no bounce. A dry north triglyph passes
# north and south, and stops east and west. One click faces east and only east
# and west pass. A dry south triglyph passes the same north and south. Opposite
# dry facings share that pair. While that row is flooded, every heading passes
# straight through. A flooded north triglyph passes north, east, south, and
# west. Every heading except the clockwise one is already a dry molding, and
# no unused dry set remains. A dry modillion passes east, south, and west, so
# it misses north and south. Every heading except the counterclockwise one is
# already flooded water, and no unused flooded set remains. A flooded reed
# passes every heading and stays shut while dry.
# See BeamTracer.
#
# Every chart starts away from its solution: a wrong rotation, a wrong socket,
# or both. Tide index picks an entry of tide_phases, which is the count of
# flooded rows measured up from the bottom.

const HARBOR := "South Lantern Quay"
const REACH := "North Glass Reach"
const BASIN := "The Turning Basin"
const PAINTED := "The Painted Lock"
const WEST := "The West Return"
const MEET := "The Meeting Glass"
const TIDE := "The Tide Mirror"
const SHUTTER := "The Shutter"
const STAIN := "The Stain"
const VANE := "The Vane"
const WELL := "The Well"
const SIPHON := "The Siphon"
const SLUICE := "The Sluice"
const WEIR := "The Weir"
const LINTEL := "The Lintel"
const MULLION := "The Mullion"
const TRANSOM := "The Transom"
const CASEMENT := "The Casement"
const JAMB := "The Jamb"
const ASTRAGAL := "The Astragal"
const SCOTIA := "The Scotia"
const TORUS := "The Torus"
const OGEE := "The Ogee"
const OVOLO := "The Ovolo"
const CAVETTO := "The Cavetto"
const FILLET := "The Fillet"
const CORONA := "The Corona"
const BEAD := "The Bead"
const QUIRK := "The Quirk"
const CYMA := "The Cyma"
const FASCIA := "The Fascia"
const SOFFIT := "The Soffit"
const DRIP := "The Drip"
const BEAK := "The Beak"
const HOOD := "The Hood"
const THROAT := "The Throat"
const LARMIER := "The Larmier"
const CILL := "The Cill"
const THRESHOLD := "The Threshold"
const IMPOST := "The Impost"
const ARCHITRAVE := "The Architrave"
const ARCHIVOLT := "The Archivolt"
const ABACUS := "The Abacus"
const REBATE := "The Rebate"
const ECHINUS := "The Echinus"
const ANNULET := "The Annulet"
const LISTEL := "The Listel"
const NECKING := "The Necking"
const TAENIA := "The Taenia"
const BAGUETTE := "The Baguette"
const REGLET := "The Reglet"
const BILLET := "The Billet"
const REED := "The Reed"
const STAFF := "The Staff"
const THUMB := "The Thumb"
const ROLL := "The Roll"
const GUTTA := "The Gutta"
const DENTIL := "The Dentil"
const CYMATIUM := "The Cymatium"
const REGULA := "The Regula"
const APOPHYGE := "The Apophyge"
const PLINTH := "The Plinth"
const MUTULE := "The Mutule"
const MODILLION := "The Modillion"
const TRIGLYPH := "The Triglyph"
const ACROTERION := "The Acroterion"
const ANTEFIX := "The Antefix"
const METOPE := "The Metope"
const ANTEPAGMENT := "The Antepagment"
const DIAZOMA := "The Diazoma"
const SIMA := "The Sima"
const CHAMFER := "The Chamfer"
const GIRDLE := "The Girdle"
const TROCHILUS := "The Trochilus"
const TALON := "The Talon"
const BELLCAST := "The Bellcast"
const BOLECTION := "The Bolection"
const NOSING := "The Nosing"
const EMBRASURE := "The Embrasure"
const SPLAY := "The Splay"
const REVEAL := "The Reveal"
const ARRIS := "The Arris"
const INGO := "The Ingo"
const SCONTION := "The Scontion"
const SCOINSON := "The Scoinson"
const LINING := "The Lining"
const BACKBAND := "The Backband"
const NOGGING := "The Nogging"
const CHAMBRANLE := "The Chambranle"
const DWANG := "The Dwang"
const CRIPPLE := "The Cripple"
const ASHLAR := "The Ashlar"
const QUOIN := "The Quoin"
const PERPEND := "The Perpend"
const CLOSER := "The Closer"
const VOUSSOIR := "The Voussoir"
const KNEELER := "The Kneeler"
const SKEWBACK := "The Skewback"
const SPRINGER := "The Springer"
const INTRADOS := "The Intrados"
const EXTRADOS := "The Extrados"

static func all() -> Array:
	var book: Array = []
	book.append_array(quay())
	book.append_array(reach())
	book.append_array(basin())
	book.append_array(painted())
	book.append_array(west())
	book.append_array(meet())
	book.append_array(tide())
	book.append_array(shutter())
	book.append_array(stain())
	book.append_array(vane())
	book.append_array(well())
	book.append_array(siphon())
	book.append_array(sluice())
	book.append_array(weir())
	book.append_array(lintel())
	book.append_array(mullion())
	book.append_array(transom())
	book.append_array(casement())
	book.append_array(jamb())
	book.append_array(astragal())
	book.append_array(scotia())
	book.append_array(torus())
	book.append_array(ogee())
	book.append_array(ovolo())
	book.append_array(cavetto())
	book.append_array(fillet())
	book.append_array(corona())
	book.append_array(bead())
	book.append_array(quirk())
	book.append_array(cyma())
	book.append_array(fascia())
	book.append_array(soffit())
	book.append_array(drip())
	book.append_array(beak())
	book.append_array(hood())
	book.append_array(throat())
	book.append_array(larmier())
	book.append_array(cill())
	book.append_array(threshold())
	book.append_array(impost())
	book.append_array(architrave())
	book.append_array(archivolt())
	book.append_array(abacus())
	book.append_array(rebate())
	book.append_array(echinus())
	book.append_array(annulet())
	book.append_array(listel())
	book.append_array(necking())
	book.append_array(taenia())
	book.append_array(baguette())
	book.append_array(reglet())
	book.append_array(billet())
	book.append_array(reed())
	book.append_array(staff())
	book.append_array(thumb())
	book.append_array(roll())
	book.append_array(gutta())
	book.append_array(dentil())
	book.append_array(cymatium())
	book.append_array(regula())
	book.append_array(apophyge())
	book.append_array(plinth())
	book.append_array(mutule())
	book.append_array(modillion())
	book.append_array(triglyph())
	book.append_array(acroterion())
	book.append_array(antefix())
	book.append_array(metope())
	book.append_array(antepagment())
	book.append_array(diazoma())
	book.append_array(sima())
	book.append_array(chamfer())
	book.append_array(girdle())
	book.append_array(trochilus())
	book.append_array(talon())
	book.append_array(bellcast())
	book.append_array(bolection())
	book.append_array(nosing())
	book.append_array(embrasure())
	book.append_array(splay())
	book.append_array(reveal())
	book.append_array(arris())
	book.append_array(ingo())
	book.append_array(scontion())
	book.append_array(scoinson())
	book.append_array(lining())
	book.append_array(backband())
	book.append_array(nogging())
	book.append_array(chambranle())
	book.append_array(dwang())
	book.append_array(cripple())
	book.append_array(ashlar())
	book.append_array(quoin())
	book.append_array(perpend())
	book.append_array(closer())
	book.append_array(voussoir())
	book.append_array(kneeler())
	book.append_array(skewback())
	book.append_array(springer())
	book.append_array(intrados())
	book.append_array(extrados())
	return book


static func quay() -> Array:
	return [chart_1(), chart_2(), chart_3(), chart_4(), chart_5(), chart_6()]


static func reach() -> Array:
	return [chart_7(), chart_8(), chart_9(), chart_10(), chart_11(), chart_12(), chart_13(), chart_14()]


static func basin() -> Array:
	return [chart_15(), chart_16(), chart_17(), chart_18(), chart_19(), chart_20(), chart_21(), chart_22()]


static func painted() -> Array:
	return [chart_23(), chart_24(), chart_25(), chart_26(), chart_27(), chart_28(), chart_29(), chart_30()]


static func west() -> Array:
	return [chart_31(), chart_32(), chart_33(), chart_34(), chart_35(), chart_36(), chart_37(), chart_38()]


static func meet() -> Array:
	return [chart_39(), chart_40(), chart_41(), chart_42(), chart_43(), chart_44(), chart_45(), chart_46()]


static func tide() -> Array:
	return [chart_47(), chart_48(), chart_49(), chart_50(), chart_51(), chart_52(), chart_53(), chart_54()]


static func shutter() -> Array:
	return [chart_55(), chart_56(), chart_57(), chart_58(), chart_59(), chart_60(), chart_61(), chart_62()]


static func stain() -> Array:
	return [chart_63(), chart_64(), chart_65(), chart_66(), chart_67(), chart_68(), chart_69(), chart_70()]


static func vane() -> Array:
	return [chart_71(), chart_72(), chart_73(), chart_74(), chart_75(), chart_76(), chart_77(), chart_78()]


static func well() -> Array:
	return [chart_79(), chart_80(), chart_81(), chart_82(), chart_83(), chart_84(), chart_85(), chart_86()]


static func siphon() -> Array:
	return [chart_87(), chart_88(), chart_89(), chart_90(), chart_91(), chart_92(), chart_93(), chart_94()]


static func sluice() -> Array:
	return [chart_95(), chart_96(), chart_97(), chart_98(), chart_99(), chart_100(), chart_101(), chart_102()]


static func weir() -> Array:
	return [chart_103(), chart_104(), chart_105(), chart_106(), chart_107(), chart_108(), chart_109(), chart_110()]


static func lintel() -> Array:
	return [chart_111(), chart_112(), chart_113(), chart_114(), chart_115(), chart_116(), chart_117(), chart_118()]


static func mullion() -> Array:
	return [chart_119(), chart_120(), chart_121(), chart_122(), chart_123(), chart_124(), chart_125(), chart_126()]


static func transom() -> Array:
	return [chart_127(), chart_128(), chart_129(), chart_130(), chart_131(), chart_132(), chart_133(), chart_134()]


static func casement() -> Array:
	return [chart_135(), chart_136(), chart_137(), chart_138(), chart_139(), chart_140(), chart_141(), chart_142()]


static func jamb() -> Array:
	return [chart_143(), chart_144(), chart_145(), chart_146(), chart_147(), chart_148(), chart_149(), chart_150()]


static func astragal() -> Array:
	return [chart_151(), chart_152(), chart_153(), chart_154(), chart_155(), chart_156(), chart_157(), chart_158()]


static func scotia() -> Array:
	return [chart_159(), chart_160(), chart_161(), chart_162(), chart_163(), chart_164(), chart_165(), chart_166()]


static func torus() -> Array:
	return [chart_167(), chart_168(), chart_169(), chart_170(), chart_171(), chart_172(), chart_173(), chart_174()]


static func ogee() -> Array:
	return [chart_175(), chart_176(), chart_177(), chart_178(), chart_179(), chart_180(), chart_181(), chart_182()]


static func ovolo() -> Array:
	return [chart_183(), chart_184(), chart_185(), chart_186(), chart_187(), chart_188(), chart_189(), chart_190()]


static func cavetto() -> Array:
	return [chart_191(), chart_192(), chart_193(), chart_194(), chart_195(), chart_196(), chart_197(), chart_198()]


static func fillet() -> Array:
	return [chart_199(), chart_200(), chart_201(), chart_202(), chart_203(), chart_204(), chart_205(), chart_206()]


static func corona() -> Array:
	return [chart_207(), chart_208(), chart_209(), chart_210(), chart_211(), chart_212(), chart_213(), chart_214()]


static func bead() -> Array:
	return [chart_215(), chart_216(), chart_217(), chart_218(), chart_219(), chart_220(), chart_221(), chart_222()]


static func quirk() -> Array:
	return [chart_223(), chart_224(), chart_225(), chart_226(), chart_227(), chart_228(), chart_229(), chart_230()]


static func cyma() -> Array:
	return [chart_231(), chart_232(), chart_233(), chart_234(), chart_235(), chart_236(), chart_237(), chart_238()]


static func fascia() -> Array:
	return [chart_239(), chart_240(), chart_241(), chart_242(), chart_243(), chart_244(), chart_245(), chart_246()]


static func soffit() -> Array:
	return [chart_247(), chart_248(), chart_249(), chart_250(), chart_251(), chart_252(), chart_253(), chart_254()]


static func drip() -> Array:
	return [chart_255(), chart_256(), chart_257(), chart_258(), chart_259(), chart_260(), chart_261(), chart_262()]


static func beak() -> Array:
	return [chart_263(), chart_264(), chart_265(), chart_266(), chart_267(), chart_268(), chart_269(), chart_270()]


static func hood() -> Array:
	return [chart_271(), chart_272(), chart_273(), chart_274(), chart_275(), chart_276(), chart_277(), chart_278()]


static func throat() -> Array:
	return [chart_279(), chart_280(), chart_281(), chart_282(), chart_283(), chart_284(), chart_285(), chart_286()]


static func larmier() -> Array:
	return [chart_287(), chart_288(), chart_289(), chart_290(), chart_291(), chart_292(), chart_293(), chart_294()]


static func cill() -> Array:
	return [chart_295(), chart_296(), chart_297(), chart_298(), chart_299(), chart_300(), chart_301(), chart_302()]


static func threshold() -> Array:
	return [chart_303(), chart_304(), chart_305(), chart_306(), chart_307(), chart_308(), chart_309(), chart_310()]


static func impost() -> Array:
	return [chart_311(), chart_312(), chart_313(), chart_314(), chart_315(), chart_316(), chart_317(), chart_318()]


static func architrave() -> Array:
	return [chart_319(), chart_320(), chart_321(), chart_322(), chart_323(), chart_324(), chart_325(), chart_326()]


static func archivolt() -> Array:
	return [chart_327(), chart_328(), chart_329(), chart_330(), chart_331(), chart_332(), chart_333(), chart_334()]


static func abacus() -> Array:
	return [chart_335(), chart_336(), chart_337(), chart_338(), chart_339(), chart_340(), chart_341(), chart_342()]


static func rebate() -> Array:
	return [chart_343(), chart_344(), chart_345(), chart_346(), chart_347(), chart_348(), chart_349(), chart_350()]


static func echinus() -> Array:
	return [chart_351(), chart_352(), chart_353(), chart_354(), chart_355(), chart_356(), chart_357(), chart_358()]


static func annulet() -> Array:
	return [chart_359(), chart_360(), chart_361(), chart_362(), chart_363(), chart_364(), chart_365(), chart_366()]


static func listel() -> Array:
	return [chart_367(), chart_368(), chart_369(), chart_370(), chart_371(), chart_372(), chart_373(), chart_374()]


static func necking() -> Array:
	return [chart_375(), chart_376(), chart_377(), chart_378(), chart_379(), chart_380(), chart_381(), chart_382()]


static func taenia() -> Array:
	return [chart_383(), chart_384(), chart_385(), chart_386(), chart_387(), chart_388(), chart_389(), chart_390()]


static func baguette() -> Array:
	return [chart_391(), chart_392(), chart_393(), chart_394(), chart_395(), chart_396(), chart_397(), chart_398()]


static func reglet() -> Array:
	return [chart_399(), chart_400(), chart_401(), chart_402(), chart_403(), chart_404(), chart_405(), chart_406()]


static func billet() -> Array:
	return [chart_407(), chart_408(), chart_409(), chart_410(), chart_411(), chart_412(), chart_413(), chart_414()]


static func reed() -> Array:
	return [chart_415(), chart_416(), chart_417(), chart_418(), chart_419(), chart_420(), chart_421(), chart_422()]


static func staff() -> Array:
	return [chart_423(), chart_424(), chart_425(), chart_426(), chart_427(), chart_428(), chart_429(), chart_430()]


static func thumb() -> Array:
	return [chart_431(), chart_432(), chart_433(), chart_434(), chart_435(), chart_436(), chart_437(), chart_438()]


static func roll() -> Array:
	return [chart_439(), chart_440(), chart_441(), chart_442(), chart_443(), chart_444(), chart_445(), chart_446()]


static func gutta() -> Array:
	return [chart_447(), chart_448(), chart_449(), chart_450(), chart_451(), chart_452(), chart_453(), chart_454()]


static func dentil() -> Array:
	return [chart_455(), chart_456(), chart_457(), chart_458(), chart_459(), chart_460(), chart_461(), chart_462()]


static func cymatium() -> Array:
	return [chart_463(), chart_464(), chart_465(), chart_466(), chart_467(), chart_468(), chart_469(), chart_470()]


static func regula() -> Array:
	return [chart_471(), chart_472(), chart_473(), chart_474(), chart_475(), chart_476(), chart_477(), chart_478()]


static func apophyge() -> Array:
	return [chart_479(), chart_480(), chart_481(), chart_482(), chart_483(), chart_484(), chart_485(), chart_486()]


static func plinth() -> Array:
	return [chart_487(), chart_488(), chart_489(), chart_490(), chart_491(), chart_492(), chart_493(), chart_494()]


static func mutule() -> Array:
	return [chart_495(), chart_496(), chart_497(), chart_498(), chart_499(), chart_500(), chart_501(), chart_502()]


static func modillion() -> Array:
	return [chart_503(), chart_504(), chart_505(), chart_506(), chart_507(), chart_508(), chart_509(), chart_510()]


static func triglyph() -> Array:
	return [chart_511(), chart_512(), chart_513(), chart_514(), chart_515(), chart_516(), chart_517(), chart_518()]


static func acroterion() -> Array:
	return [chart_519(), chart_520(), chart_521(), chart_522(), chart_523(), chart_524(), chart_525(), chart_526()]


static func antefix() -> Array:
	return [chart_527(), chart_528(), chart_529(), chart_530(), chart_531(), chart_532(), chart_533(), chart_534()]


static func metope() -> Array:
	return [chart_535(), chart_536(), chart_537(), chart_538(), chart_539(), chart_540(), chart_541(), chart_542()]


static func antepagment() -> Array:
	return [chart_543(), chart_544(), chart_545(), chart_546(), chart_547(), chart_548(), chart_549(), chart_550()]


static func diazoma() -> Array:
	return [chart_551(), chart_552(), chart_553(), chart_554(), chart_555(), chart_556(), chart_557(), chart_558()]


static func sima() -> Array:
	return [chart_559(), chart_560(), chart_561(), chart_562(), chart_563(), chart_564(), chart_565(), chart_566()]


static func chamfer() -> Array:
	return [chart_567(), chart_568(), chart_569(), chart_570(), chart_571(), chart_572(), chart_573(), chart_574()]


static func girdle() -> Array:
	return [chart_575(), chart_576(), chart_577(), chart_578(), chart_579(), chart_580(), chart_581(), chart_582()]


static func trochilus() -> Array:
	return [chart_583(), chart_584(), chart_585(), chart_586(), chart_587(), chart_588(), chart_589(), chart_590()]


static func talon() -> Array:
	return [chart_591(), chart_592(), chart_593(), chart_594(), chart_595(), chart_596(), chart_597(), chart_598()]


static func bellcast() -> Array:
	return [chart_599(), chart_600(), chart_601(), chart_602(), chart_603(), chart_604(), chart_605(), chart_606()]


static func bolection() -> Array:
	return [chart_607(), chart_608(), chart_609(), chart_610(), chart_611(), chart_612(), chart_613(), chart_614()]


static func nosing() -> Array:
	return [chart_615(), chart_616(), chart_617(), chart_618(), chart_619(), chart_620(), chart_621(), chart_622()]


static func embrasure() -> Array:
	return [chart_623(), chart_624(), chart_625(), chart_626(), chart_627(), chart_628(), chart_629(), chart_630()]


static func splay() -> Array:
	return [chart_631(), chart_632(), chart_633(), chart_634(), chart_635(), chart_636(), chart_637(), chart_638()]


static func reveal() -> Array:
	return [chart_639(), chart_640(), chart_641(), chart_642(), chart_643(), chart_644(), chart_645(), chart_646()]


static func arris() -> Array:
	return [chart_647(), chart_648(), chart_649(), chart_650(), chart_651(), chart_652(), chart_653(), chart_654()]


static func ingo() -> Array:
	return [chart_655(), chart_656(), chart_657(), chart_658(), chart_659(), chart_660(), chart_661(), chart_662()]


static func scontion() -> Array:
	return [chart_663(), chart_664(), chart_665(), chart_666(), chart_667(), chart_668(), chart_669(), chart_670()]


static func scoinson() -> Array:
	return [chart_671(), chart_672(), chart_673(), chart_674(), chart_675(), chart_676(), chart_677(), chart_678()]


static func lining() -> Array:
	return [chart_679(), chart_680(), chart_681(), chart_682(), chart_683(), chart_684(), chart_685(), chart_686()]


static func backband() -> Array:
	return [chart_687(), chart_688(), chart_689(), chart_690(), chart_691(), chart_692(), chart_693(), chart_694()]


static func nogging() -> Array:
	return [chart_695(), chart_696(), chart_697(), chart_698(), chart_699(), chart_700(), chart_701(), chart_702()]


static func chambranle() -> Array:
	return [chart_703(), chart_704(), chart_705(), chart_706(), chart_707(), chart_708(), chart_709(), chart_710()]


static func dwang() -> Array:
	return [chart_711(), chart_712(), chart_713(), chart_714(), chart_715(), chart_716(), chart_717(), chart_718()]


static func cripple() -> Array:
	return [chart_719(), chart_720(), chart_721(), chart_722(), chart_723(), chart_724(), chart_725(), chart_726()]


static func ashlar() -> Array:
	return [chart_727(), chart_728(), chart_729(), chart_730(), chart_731(), chart_732(), chart_733(), chart_734()]


static func quoin() -> Array:
	return [chart_735(), chart_736(), chart_737(), chart_738(), chart_739(), chart_740(), chart_741(), chart_742()]


static func perpend() -> Array:
	return [chart_743(), chart_744(), chart_745(), chart_746(), chart_747(), chart_748(), chart_749(), chart_750()]


static func closer() -> Array:
	return [chart_751(), chart_752(), chart_753(), chart_754(), chart_755(), chart_756(), chart_757(), chart_758()]


static func voussoir() -> Array:
	return [chart_759(), chart_760(), chart_761(), chart_762(), chart_763(), chart_764(), chart_765(), chart_766()]


static func kneeler() -> Array:
	return [chart_767(), chart_768(), chart_769(), chart_770(), chart_771(), chart_772(), chart_773(), chart_774()]


static func skewback() -> Array:
	return [chart_775(), chart_776(), chart_777(), chart_778(), chart_779(), chart_780(), chart_781(), chart_782()]


static func springer() -> Array:
	return [chart_783(), chart_784(), chart_785(), chart_786(), chart_787(), chart_788(), chart_789(), chart_790()]


static func intrados() -> Array:
	return [chart_791(), chart_792(), chart_793(), chart_794(), chart_795(), chart_796(), chart_797(), chart_798()]


static func extrados() -> Array:
	return [chart_799(), chart_800(), chart_801(), chart_802(), chart_803(), chart_804(), chart_805(), chart_806()]

static func chart_1() -> Dictionary:
	# One mirror. "/" sends the eastbound beam north into the dock.
	# "\" dumps it south into the flooded bottom row, where it stops.
	return {
		"id": "1",
		"title": "First Glass",
		"teach": "Turn the mirror (click it, or press R) so the beam lands on the dock. The tide line shuts any glass it covers. Lock Chart (Space) checks the beams. Hint (H) marks one wrong piece, three times.",
		"win": "The dock lamp takes the beam.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [1],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("D", 2, 0, "white")],
		"boats": [],
		"fixtures": [],
		"pieces": [_mirror("M", "Mirror", 2, 2, 90, 0)],
	}

static func chart_2() -> Dictionary:
	# Two mirrors route the beam up and then east, over the pilings.
	# The straight line from the lantern is open but ends in the pilings
	# only if a mirror is missing; the mirrors sit off that line and bend
	# around columns 2-4 on row 2.
	return {
		"id": "2",
		"title": "Around the Pilings",
		"teach": "Two mirrors. Bend the beam up, then east, around the pilings.",
		"win": "The beam clears the pilings.",
		"cols": 7,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [Vector2i(2, 2), Vector2i(3, 2), Vector2i(4, 2)],
		"lanterns": [_lantern("L", 0, 3, "E", "white")],
		"docks": [_dock("D", 6, 1, "white")],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_mirror("M1", "Lower mirror", 1, 3, 90, 0),
			_mirror("M2", "Upper mirror", 1, 1, 90, 0),
		],
	}

static func chart_3() -> Dictionary:
	# Tide phases flood 0, then the bottom row, then the bottom two rows.
	# The pivot starts on the low route: "\" into the fixed glass on row 4,
	# east to the fixed glass under the dock, then north. That route lights
	# the dock only while row 4 is dry.
	# At the high-water mark (phase index 2) row 4 is shut, so the pivot must
	# turn to "/" and the high mirror must send the beam east.
	# The lower lantern shines across row 4 into the hull until that row
	# floods, so a low tide cannot lock even when the high path is already set.
	return {
		"id": "3",
		"title": "High Water",
		"teach": "Raise the tide until the low quay floods. The lower route dies, so the beam has to take the high glass. Leave the hull dark.",
		"win": "High water, and the high glass still reaches the dock.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 2,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("S", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 7, 1, "white")],
		"boats": [_boat("B", 2, 4)],
		"fixtures": [
			_fixture("HL", "mirror", 3, 4, 90),
			_fixture("G", "mirror", 7, 4, 0),
		],
		"pieces": [
			_mirror("A", "Pivot mirror", 3, 3, 90, 0),
			_mirror("H", "High mirror", 3, 1, 90, 0),
		],
	}

static func chart_4() -> Dictionary:
	# "/" sends the beam north to the dock. "\" sends it south into the hull.
	return {
		"id": "4",
		"title": "Sleeping Hull",
		"teach": "Light the dock. The sleeping hull has to stay dark.",
		"win": "The dock is lit. The hull stays asleep.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("D", 1, 0, "white")],
		"boats": [_boat("B", 1, 3)],
		"fixtures": [],
		"pieces": [_mirror("M", "Mirror", 1, 2, 90, 0)],
	}

static func chart_5() -> Dictionary:
	# Prism at the high socket, rot 90: white traveling E splits.
	# Red leaves traveling N onto the red dock. Blue leaves traveling S
	# onto the blue dock. The low socket is off the lantern's row.
	# See BeamTracer.prism_ports for the exits.
	return {
		"id": "5",
		"title": "Split the White",
		"teach": "A prism splits white into red and blue. Move it into the working socket and turn it so each dock takes its color.",
		"win": "Red and blue rest on their own docks.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Bd", 2, 4, "blue"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["low", 2, 3], ["high", 2, 2]], "low", 0, "high", 90),
		],
	}

static func chart_6() -> Dictionary:
	# Combined chart.
	# Prism rot 90 splits the eastbound white beam: red goes north into the
	# mirror, blue goes south and dies on the flooded bottom row.
	# The mirror's "/" sends red east through a red pane to the red dock.
	# Its "\" sends red west into the hull.
	# The pane passes only its own color, so a blue pane stops the red beam.
	# A lower lantern on the bottom row bounces north into the same hull
	# until the tide covers that row. Low tide cannot lock.
	return {
		"id": "6",
		"title": "The Night Mark",
		"teach": "Raise the tide, keep the hull dark, and let red through the pane. The pane passes only its own color.",
		"win": "Tide, color, and a dark hull. The night mark holds.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 4, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [_dock("D", 6, 2, "red")],
		"boats": [_boat("B", 1, 2)],
		"fixtures": [
			_fixture("Fs", "mirror", 1, 5, 0),
		],
		"pieces": [
			_prism("P", "Prism", [["a", 2, 4]], "a", 0, "a", 90),
			_mirror("M", "Mirror", 2, 2, 90, 0),
			_pane("C", "Tinted pane", 4, 2, 90, 0),
		],
	}

static func chart_7() -> Dictionary:
	# Set prism, rot 90: white traveling east splits. Red goes north into
	# the red dock. Blue goes south through the pane. Only the blue face
	# lets blue reach the lower dock. The pane starts on red.
	return {
		"id": "7",
		"harbor": REACH,
		"title": "Blue Glass",
		"teach": "The set prism splits white. Red already climbs to its dock. Turn the pane so its face is blue, and blue can fall to the lower dock.",
		"win": "Red and blue rest on their own docks.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Bd", 2, 4, "blue"),
		],
		"boats": [],
		"fixtures": [
			_fixture("Px", "prism", 2, 1, 90),
		],
		"pieces": [
			_pane("C", "Lower pane", 2, 3, 0, 90),
		],
	}


static func chart_8() -> Dictionary:
	# Three tide marks. The mirror sits on the row high water covers.
	# "/" sends the eastbound beam north to the dock. "\" sends it south
	# into the flooded bottom, or into the hull while that row is dry.
	# A second lantern on the bottom row lights the hull until the first
	# mark of water shuts it. Only the middle mark clears.
	return {
		"id": "8",
		"harbor": REACH,
		"title": "Between the Marks",
		"teach": "Three marks on the clock. Low water leaves the hull in the east light. High water covers the mirror. Choose the middle, and aim the beam up to the dock.",
		"win": "Mid water, and the dock lamp takes the beam.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("S", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 3, 0, "white")],
		"boats": [_boat("B", 3, 4)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Mirror", 3, 3, 90, 0),
		],
	}


static func chart_9() -> Dictionary:
	# Same split as Blue Glass, aimed the other way. Blue falls toward a
	# hull. The red face of the pane stops blue, so the hull stays dark.
	# The blue face lets blue through and wakes the hull. Red still climbs.
	return {
		"id": "9",
		"harbor": REACH,
		"title": "The Red Shield",
		"teach": "Blue falls toward a sleeping hull. Turn the pane to red so that color stops. Red still climbs to its dock.",
		"win": "The dock takes red. The hull stays asleep.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 1, 1, "E", "white")],
		"docks": [_dock("Rd", 3, 0, "red")],
		"boats": [_boat("B", 3, 4)],
		"fixtures": [
			_fixture("Px", "prism", 3, 1, 90),
		],
		"pieces": [
			_pane("C", "Lower pane", 3, 3, 90, 0),
		],
	}


static func chart_10() -> Dictionary:
	# Prism rot 90. Red leaves north and must be bent east. Blue leaves
	# south and must pass a blue pane. Either wrong piece misses its dock.
	return {
		"id": "10",
		"harbor": REACH,
		"title": "Bend the Red",
		"teach": "Bend red along the top glass. The pane on the falling beam has to show blue, or that dock stays dark.",
		"win": "Red runs the top. Blue falls through.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [
			_dock("Rd", 4, 0, "red"),
			_dock("Bd", 2, 4, "blue"),
		],
		"boats": [],
		"fixtures": [
			_fixture("Px", "prism", 2, 1, 90),
		],
		"pieces": [
			_mirror("M", "Top mirror", 2, 0, 90, 0),
			_pane("C", "Lower pane", 2, 3, 0, 90),
		],
	}


static func chart_11() -> Dictionary:
	# Blue has to pass the pane and bend west along the row high water
	# covers. That row is dry at the middle mark and shut at high water.
	# The bottom lantern lights the hull whenever the bottom row is dry,
	# so low water cannot lock. Red climbs straight to its dock.
	return {
		"id": "11",
		"harbor": REACH,
		"title": "The Dry Step",
		"teach": "Blue must pass the pane and bend west on the low mirror. High water covers that mirror. Low water wakes the hull. The middle mark is the one that holds.",
		"win": "The middle mark holds both colors, and the hull stays dark.",
		"cols": 5,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Bd", 0, 4, "blue"),
		],
		"boats": [_boat("B", 3, 5)],
		"fixtures": [
			_fixture("Px", "prism", 2, 1, 90),
		],
		"pieces": [
			_pane("C", "Lower pane", 2, 3, 0, 90),
			_mirror("M", "Low mirror", 2, 4, 90, 0),
		],
	}


static func chart_12() -> Dictionary:
	# The prism has a socket off the lantern's row. Only the socket on that
	# row, turned to rot 90, splits the eastbound white beam. Red then has
	# to bend east, and blue has to pass the pane.
	return {
		"id": "12",
		"harbor": REACH,
		"title": "The Working Socket",
		"teach": "Move the prism onto the lantern's row and turn it until the beam splits. Bend red along the top. Let blue through the pane.",
		"win": "The prism sits in the working socket, and both docks take their color.",
		"cols": 7,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [
			_dock("Rd", 5, 0, "red"),
			_dock("Bd", 2, 4, "blue"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 4, 1], ["line", 2, 2]], "side", 0, "line", 90),
			_mirror("M", "Top mirror", 2, 0, 90, 0),
			_pane("C", "Lower pane", 2, 3, 0, 90),
		],
	}


static func chart_13() -> Dictionary:
	# Both colors leave the set prism and have to bend east through a pane
	# of their own color. The top mirror's other face sends red west into
	# the hull. The low mirror's other face sends blue west, off the dock.
	return {
		"id": "13",
		"harbor": REACH,
		"title": "Crossed Marks",
		"teach": "Each color has to bend, then pass a pane of its own color. The wrong bend on the top glass wakes the hull.",
		"win": "Both colors cross, and the hull stays asleep.",
		"cols": 7,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [
			_dock("Rd", 6, 0, "red"),
			_dock("Bd", 6, 4, "blue"),
		],
		"boats": [_boat("B", 1, 0)],
		"fixtures": [
			_fixture("Px", "prism", 3, 2, 90),
		],
		"pieces": [
			_mirror("Mr", "Top mirror", 3, 0, 90, 0),
			_pane("Cr", "Top pane", 5, 0, 90, 0),
			_mirror("Mb", "Low mirror", 3, 4, 0, 90),
			_pane("Cb", "Low pane", 5, 4, 0, 90),
		],
	}


static func chart_14() -> Dictionary:
	# Capstone. The working socket is on the lantern's row; the other socket
	# is not, so the prism there never sees the beam. Rot 90 splits white:
	# red bends east along the top, blue bends east through the blue pane.
	# Low water lets the bottom lantern wake the hull. High water covers the
	# low mirror, the pane, and the blue dock. Only the middle mark holds.
	return {
		"id": "14",
		"harbor": REACH,
		"title": "The Holding Line",
		"teach": "Move the prism onto the lantern's row, bend both colors, and leave the pane blue. Low water wakes the hull. High water covers the low glass. Hold the middle mark.",
		"win": "Tide, socket, and color. The reach holds.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Rd", 5, 0, "red"),
			_dock("Bd", 6, 4, "blue"),
		],
		"boats": [_boat("B", 4, 5)],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 3], ["line", 2, 2]], "side", 0, "line", 90),
			_mirror("Mr", "Top mirror", 2, 0, 90, 0),
			_mirror("Mb", "Low mirror", 2, 4, 0, 90),
			_pane("C", "Low pane", 4, 4, 0, 90),
		],
	}

static func chart_15() -> Dictionary:
	# Northbound white. Only rot 0 drinks it: red leaves west, blue leaves east.
	# rot 90, 180, and 270 absorb that beam.
	return {
		"id": "15",
		"harbor": BASIN,
		"title": "North Light",
		"teach": "This lantern shines north. Turn the prism so red faces the red dock and blue faces the blue dock.",
		"win": "Red and blue leave toward their own docks.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 2, 3, "N", "white")],
		"docks": [
			_dock("Rd", 0, 0, "red"),
			_dock("Bd", 4, 0, "blue"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["a", 2, 0]], "a", 90, "a", 0),
		],
	}

static func chart_16() -> Dictionary:
	# The prism is set at rot 0. Mirror rot 0 sends the eastbound beam north
	# into it. Mirror rot 90 sends the beam south off the board.
	return {
		"id": "16",
		"harbor": BASIN,
		"title": "Bend North",
		"teach": "The set prism already faces the two docks. Bend the east light north into it, or the beam never splits.",
		"win": "The east light climbs into the prism, and both docks take their color.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 3, "E", "white")],
		"docks": [
			_dock("Rd", 0, 0, "red"),
			_dock("Bd", 4, 0, "blue"),
		],
		"boats": [],
		"fixtures": [
			_fixture("Px", "prism", 2, 0, 0),
		],
		"pieces": [
			_mirror("M", "Mirror", 2, 3, 90, 0),
		],
	}

static func chart_17() -> Dictionary:
	# Mirror rot 90 sends the eastbound beam south. Prism rot 180 drinks a
	# southbound white beam: red leaves east through the pane, blue leaves
	# west. Mirror rot 0 sends the beam north into the hull. A blue pane
	# stops red. Prism rot 0 does not drink a southbound beam.
	return {
		"id": "17",
		"harbor": BASIN,
		"title": "The South Door",
		"teach": "Bend the beam south into the prism, and turn the prism so each mark faces its dock. Let red through the pane. The other bend wakes the hull.",
		"win": "Red crosses the pane. Blue runs west. The hull stays asleep.",
		"cols": 6,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [
			_dock("Bd", 0, 3, "blue"),
			_dock("Rd", 5, 3, "red"),
		],
		"boats": [_boat("H", 3, 0)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 1, 0, 90),
			_prism("P", "Prism", [["a", 3, 3]], "a", 0, "a", 180),
			_pane("C", "Red pane", 4, 3, 90, 0),
		],
	}

static func chart_18() -> Dictionary:
	# The south door sits on the row high water covers. On six rows, flood 2
	# shuts row 4: the prism, the pane, and both docks. Flood 0 leaves the
	# bottom lantern shining into the lower hull. Mirror rot 0 wakes the upper
	# hull at every mark. Only the middle mark clears.
	return {
		"id": "18",
		"harbor": BASIN,
		"title": "The Covered Row",
		"teach": "Bend the beam south into the prism and let red through the pane. The other bend wakes a hull. High water covers that glass. Low water wakes the lower hull. Hold the middle mark.",
		"win": "The middle mark holds both colors, and both hulls stay dark.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Bd", 0, 4, "blue"),
			_dock("Rd", 5, 4, "red"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("B", 4, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 1, 0, 90),
			_prism("P", "Prism", [["a", 3, 4]], "a", 90, "a", 180),
			_pane("C", "Red pane", 4, 4, 90, 0),
		],
	}

static func chart_19() -> Dictionary:
	# The side socket is off the beam. Only the socket under the mirror, at
	# rot 180, splits the southbound white beam. Red then passes the pane.
	# Mirror rot 0 wakes the hull.
	return {
		"id": "19",
		"harbor": BASIN,
		"title": "The Open Socket",
		"teach": "Move the prism onto the column the mirror feeds, and turn it so each mark faces its dock. Let red through the pane. The other bend wakes the hull.",
		"win": "The prism sits on the beam, and the hull stays asleep.",
		"cols": 6,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [
			_dock("Bd", 0, 3, "blue"),
			_dock("Rd", 5, 3, "red"),
		],
		"boats": [_boat("H", 3, 0)],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 2], ["line", 3, 3]], "side", 0, "line", 180),
			_mirror("M", "Feed mirror", 3, 1, 0, 90),
			_pane("C", "Red pane", 4, 3, 90, 0),
		],
	}

static func chart_20() -> Dictionary:
	# Mirror rot 0 bends the east light north into prism rot 0. Red leaves
	# west and climbs through a red pane. Blue leaves east and climbs through
	# a blue pane. Mirror rot 90 sends the white beam south into the hull.
	# Prism rot 180 does not drink a northbound beam.
	return {
		"id": "20",
		"harbor": BASIN,
		"title": "The Twin Climb",
		"teach": "Bend the east light north into the prism. Red leaves west and has to climb through a red pane. Blue leaves east and has to climb through a blue pane. The other face of the lower mirror wakes the hull.",
		"win": "Both colors climb, and the hull stays asleep.",
		"cols": 5,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 4, "E", "white")],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Bd", 4, 0, "blue"),
		],
		"boats": [_boat("B", 3, 5)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Lower mirror", 3, 4, 90, 0),
			_prism("P", "Prism", [["a", 3, 2]], "a", 90, "a", 0),
			_mirror("Mr", "Red mirror", 2, 2, 0, 90),
			_mirror("Mb", "Blue mirror", 4, 2, 90, 0),
			_pane("Cr", "Red pane", 2, 1, 90, 0),
			_pane("Cb", "Blue pane", 4, 1, 0, 90),
		],
	}

static func chart_21() -> Dictionary:
	# The working socket is on the row high water covers. The side socket is
	# off the beam. rot 180 splits the southbound white beam. Low water wakes
	# the lower hull. Mirror rot 0 wakes the upper hull. Only the middle mark,
	# with the prism on the beam, clears.
	return {
		"id": "21",
		"harbor": BASIN,
		"title": "The Middle Socket",
		"teach": "Move the prism onto the row the mirror feeds, and turn it so each mark faces its dock. Let red through the pane. High water covers that row. Low water wakes the lower hull. Hold the middle mark.",
		"win": "The middle mark, the working socket, and dark hulls.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Bd", 0, 4, "blue"),
			_dock("Rd", 5, 4, "red"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("B", 4, 5),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 2], ["line", 3, 4]], "side", 0, "line", 180),
			_mirror("M", "Feed mirror", 3, 1, 0, 90),
			_pane("C", "Red pane", 4, 4, 90, 0),
		],
	}

static func chart_22() -> Dictionary:
	# Capstone. The working socket is under the feed mirror. The side socket
	# never sees the beam. rot 180 splits southbound white: blue bends south
	# onto the low dock, red bends north through the pane. Low water lets the
	# bottom lantern wake the lower hull. High water covers the blue dock, so
	# red can still land while blue cannot. Feed mirror rot 0 wakes the upper
	# hull. Only the middle mark holds.
	return {
		"id": "22",
		"harbor": BASIN,
		"title": "The Basin Mark",
		"teach": "Move the prism onto the column under the mirror. Turn it so blue leaves west and red leaves east. Bend blue down onto the low dock. Bend red up through the pane. The other bend of the feed mirror wakes a hull. Low water wakes the lower hull. High water covers the low dock. Hold the middle mark.",
		"win": "Socket, color, and the middle mark. The basin holds.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rd", 4, 0, "red"),
			_dock("Bd", 2, 5, "blue"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("B", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 3], ["line", 3, 4]], "side", 0, "line", 180),
			_mirror("Mf", "Feed mirror", 3, 1, 0, 90),
			_mirror("Mw", "Blue mirror", 2, 4, 90, 0),
			_mirror("Me", "Red mirror", 4, 4, 90, 0),
			_pane("Cr", "Red pane", 4, 2, 90, 0),
		],
	}

static func chart_23() -> Dictionary:
	# A lantern that already burns red. It is not white, so no prism is
	# involved. The lower mirror's "/" sends it north. The upper mirror's "/"
	# sends that northbound beam east through a red pane. The lower mirror's
	# "\" sends red south into the hull. A blue pane stops red.
	return {
		"id": "23",
		"harbor": PAINTED,
		"title": "Red Already",
		"teach": "This lantern already burns red. It is not white. Bend it north, then east, and turn the pane red so that color can pass. The other bend of the lower mirror wakes the hull.",
		"win": "Red crosses its own pane. The hull stays asleep.",
		"cols": 6,
		"rows": 3,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "red")],
		"docks": [_dock("Rd", 5, 0, "red")],
		"boats": [_boat("H", 2, 2)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Lower mirror", 2, 1, 90, 0),
			_mirror("U", "Upper mirror", 2, 0, 90, 0),
			_pane("C", "Red pane", 4, 0, 90, 0),
		],
	}

static func chart_24() -> Dictionary:
	# The prism starts on the red lamp's row, so that beam is absorbed.
	# The working socket is one row up. Mirror rot 0 sends the eastbound
	# white beam north into prism rot 0: blue leaves east, red leaves west
	# off the board. Mirror rot 90 sends white south into the hull once the
	# prism has left the lower row. A blue pane stops the red lamp. Prism
	# rot 180 on the lower socket can feed the red dock from the split, but
	# blue then leaves west and never reaches the blue dock.
	return {
		"id": "24",
		"harbor": PAINTED,
		"title": "White Only",
		"teach": "A prism drinks white and nothing else. The red lamp dies if the prism sits on its row. Move the prism up, bend the white beam north into it, and turn it so blue leaves east. Leave the pane red. The other bend of the mirror wakes the hull.",
		"win": "The red lamp keeps its dock. Blue comes from the split.",
		"cols": 7,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lw", 0, 2, "E", "white"),
			_lantern("Lr", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Bd", 5, 1, "blue"),
			_dock("Rd", 6, 3, "red"),
		],
		"boats": [_boat("H", 2, 4)],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["line", 2, 3], ["high", 2, 1]], "line", 90, "high", 0),
			_mirror("M", "White mirror", 2, 2, 90, 0),
			_pane("C", "Red pane", 4, 3, 90, 0),
		],
	}

static func chart_25() -> Dictionary:
	# Set prism, rot 0, drinks northbound white: blue leaves east, red leaves
	# west through an empty cell. The red lamp bends north, then east through
	# a red pane. The lower red mirror's other face drops red into a hull.
	# The white mirror's other face drops white into a second hull.
	return {
		"id": "25",
		"harbor": PAINTED,
		"title": "The Side Lamp",
		"teach": "Bend the red lamp north, then east through the red pane. Bend the white beam north into the set prism so blue leaves east. Either wrong bend wakes a hull.",
		"win": "The lamp and the split each take a dock. Both hulls stay dark.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 1, "E", "red"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [
			_dock("Rd", 6, 0, "red"),
			_dock("Bd", 6, 2, "blue"),
		],
		"boats": [
			_boat("H", 2, 3),
			_boat("B", 3, 5),
		],
		"fixtures": [
			_fixture("Px", "prism", 3, 2, 0),
		],
		"pieces": [
			_mirror("Mr", "Red mirror", 2, 1, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 0, 90, 0),
			_pane("C", "Red pane", 4, 0, 90, 0),
			_mirror("Mw", "White mirror", 3, 4, 90, 0),
		],
	}

static func chart_26() -> Dictionary:
	# The lamp socket sits on the red beam after it has been bent east, so
	# the prism swallows that red. The high socket is where the white mirror
	# sends a northbound beam into rot 0. The lower red mirror's other face
	# reaches a hull. The white mirror's other face reaches the other hull.
	# A blue pane stops the lamp. The south face of a prism left on the lamp
	# row can feed the red dock, but its blue leaves west, away from the blue dock.
	return {
		"id": "26",
		"harbor": PAINTED,
		"title": "Off the Red Row",
		"teach": "Bend the red lamp north and east through the pane. Move the prism off that glass and down onto the white beam. Bend the white beam north, and turn the prism so blue leaves east. The other bend of either mirror wakes a hull.",
		"win": "The prism is off the lamp, and both docks take their color.",
		"cols": 7,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 1, "E", "red"),
			_lantern("Lw", 0, 3, "E", "white"),
		],
		"docks": [
			_dock("Rd", 5, 0, "red"),
			_dock("Bd", 5, 2, "blue"),
		],
		"boats": [
			_boat("B", 1, 4),
			_boat("H", 2, 4),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 2, 0], ["high", 2, 2]], "lamp", 90, "high", 0),
			_mirror("Mr", "Lower red mirror", 1, 1, 90, 0),
			_mirror("Mu", "Upper red mirror", 1, 0, 90, 0),
			_mirror("Mw", "White mirror", 2, 3, 90, 0),
			_pane("C", "Red pane", 3, 0, 90, 0),
		],
	}

static func chart_27() -> Dictionary:
	# The red lamp, its mirror, and nothing else of that path sit on the row
	# high water covers. The set prism is above that line and drinks a
	# northbound white beam. Low water lets the bottom lantern wake the hull.
	# The white mirror's other face hits the upper red mirror from the south
	# and never reaches the prism. Only the middle mark clears.
	return {
		"id": "27",
		"harbor": PAINTED,
		"title": "The Covered Lamp",
		"teach": "Bend the red lamp north, then east through the red pane. Bend white north into the set prism so blue leaves east. Low water wakes the hull. High water covers the red lamp. Hold the middle mark.",
		"win": "The middle mark holds the lamp and the split.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lw", 0, 2, "E", "white"),
			_lantern("Lr", 0, 4, "E", "red"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Bd", 5, 1, "blue"),
			_dock("Rd", 5, 3, "red"),
		],
		"boats": [_boat("H", 2, 5)],
		"fixtures": [
			_fixture("Px", "prism", 2, 1, 0),
		],
		"pieces": [
			_mirror("Mw", "White mirror", 2, 2, 90, 0),
			_mirror("Mr", "Red mirror", 2, 4, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 3, 90, 0),
			_pane("C", "Red pane", 4, 3, 90, 0),
		],
	}

static func chart_28() -> Dictionary:
	# South face. The lamp socket is on the red row, so the prism swallows
	# that beam. The working socket is under the mirror. Mirror rot 90 sends
	# white south into prism rot 180: blue leaves west, red leaves east
	# through a red pane. Mirror rot 0 wakes the upper hull. Without the
	# prism on the column, the southbound white beam wakes the lower hull.
	return {
		"id": "28",
		"harbor": PAINTED,
		"title": "The South Socket",
		"teach": "Move the prism off the red lamp and onto the column under the mirror. Turn the mirror south into it, and turn the prism so red leaves east and blue leaves west. Both panes stay red. The north bend wakes a hull.",
		"win": "The red lamp keeps its dock. The south face splits white.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lw", 0, 1, "E", "white"),
			_lantern("Lr", 0, 5, "E", "red"),
		],
		"docks": [
			_dock("Bd", 0, 3, "blue"),
			_dock("Rs", 7, 3, "red"),
			_dock("Rl", 6, 5, "red"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("B", 3, 4),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["line", 2, 5], ["south", 3, 3]], "line", 0, "south", 180),
			_mirror("Mw", "White mirror", 3, 1, 0, 90),
			_pane("Cr", "Split pane", 5, 3, 90, 0),
			_pane("Cp", "Lamp pane", 4, 5, 90, 0),
		],
	}

static func chart_29() -> Dictionary:
	# The working socket is on the row high water covers. The lamp socket is
	# on the dry red row, off the white column, so the two beams only cross
	# in an empty cell. Low water lets the bottom lantern wake the hull.
	# Mirror rot 0 wakes the upper hull. Only the middle mark, with the
	# prism on the south beam, clears.
	return {
		"id": "29",
		"harbor": PAINTED,
		"title": "The Dry Lamp",
		"teach": "Move the prism off the red lamp and down onto the column the mirror feeds. Turn that mirror south, and turn the prism so blue leaves west and red leaves east through the pane. Leave the lamp pane red. Low water wakes the hull. High water covers the lower glass. Hold the middle mark.",
		"win": "The lamp stays dry. The middle mark holds the split.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lw", 0, 1, "E", "white"),
			_lantern("Lr", 0, 3, "E", "red"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 3, "red"),
			_dock("Bd", 0, 5, "blue"),
			_dock("Rs", 7, 5, "red"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("B", 4, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 2, 3], ["south", 3, 5]], "lamp", 90, "south", 180),
			_mirror("Mw", "White mirror", 3, 1, 0, 90),
			_pane("Cp", "Lamp pane", 4, 3, 90, 0),
			_pane("Cr", "Split pane", 5, 5, 90, 0),
		],
	}

static func chart_30() -> Dictionary:
	# Capstone. The lamp bends north, then east, and crosses the white column
	# in an empty cell. The prism's lamp socket swallows that red before the
	# bend. The working socket is on the row high water covers. Mirror rot 90
	# sends white south into prism rot 180: blue leaves west through a blue
	# pane, red leaves east through a red pane. The white mirror's other face
	# wakes the upper hull. The lamp mirror's other face wakes the side hull.
	# Low water lets the bottom lantern wake the lower hull. Only the middle
	# mark holds.
	return {
		"id": "30",
		"harbor": PAINTED,
		"title": "The Painted Mark",
		"teach": "Move the prism off the red lamp and onto the column under the mirror. Bend the lamp north, then east through the red pane. Bend white south into the prism. Blue leaves west through the blue pane. Red leaves east through the red pane. The other bend of either mirror wakes a hull. Low water wakes the lower hull. High water covers the prism row. Hold the middle mark.",
		"win": "Lamp, split, and the middle mark. The lock holds.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lw", 0, 1, "E", "white"),
			_lantern("Lr", 0, 3, "E", "red"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 2, "red"),
			_dock("Bd", 0, 5, "blue"),
			_dock("Rs", 7, 5, "red"),
		],
		"boats": [
			_boat("H", 3, 0),
			_boat("R", 2, 4),
			_boat("B", 4, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 1, 3], ["line", 3, 5]], "lamp", 90, "line", 180),
			_mirror("Mw", "White mirror", 3, 1, 0, 90),
			_mirror("Mr", "Lamp mirror", 2, 3, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 2, 90, 0),
			_pane("Cp", "Lamp pane", 4, 2, 90, 0),
			_pane("Cb", "Blue pane", 1, 5, 0, 90),
			_pane("Cr", "Split pane", 5, 5, 90, 0),
		],
	}

static func chart_31() -> Dictionary:
	# West face. rot 270 drinks white traveling west: blue leaves north, red
	# leaves south. rot 0, 90, and 180 absorb that beam.
	return {
		"id": "31",
		"harbor": WEST,
		"title": "West Light",
		"teach": "This lantern shines west. Turn the prism so blue climbs to the blue dock and red falls to the red dock.",
		"win": "Blue climbs. Red falls.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 4, 2, "W", "white")],
		"docks": [
			_dock("Bd", 2, 0, "blue"),
			_dock("Rd", 2, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["a", 2, 2]], "a", 90, "a", 270),
		],
	}

static func chart_32() -> Dictionary:
	# Two mirrors fold an eastbound beam back west into a set prism at rot 270.
	# The first mirror's other face sends the beam north into the hull.
	# A single mirror cannot turn a beam around.
	return {
		"id": "32",
		"harbor": WEST,
		"title": "Bend West",
		"teach": "Two mirrors turn the east light around. The set prism drinks a beam coming back from the west. Blue climbs. Red falls. The other bend of the first mirror wakes the hull.",
		"win": "The east light comes back, and both docks take their color.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [
			_dock("Bd", 1, 0, "blue"),
			_dock("Rd", 1, 4, "red"),
		],
		"boats": [_boat("H", 3, 0)],
		"fixtures": [
			_fixture("Px", "prism", 1, 3, 270),
		],
		"pieces": [
			_mirror("A", "First mirror", 3, 1, 0, 90),
			_mirror("B", "Second mirror", 3, 3, 90, 0),
		],
	}

static func chart_33() -> Dictionary:
	# Same fold as Bend West, with the prism and the red pane left for the
	# player. The upper mirror's other face wakes the hull. The east face of
	# the prism absorbs a westbound beam, so the colors cannot be swapped.
	return {
		"id": "33",
		"harbor": WEST,
		"title": "The Long Return",
		"teach": "Turn both mirrors so the east light comes back west. Turn the prism so blue climbs and red falls through the red pane. The other bend of the upper mirror wakes the hull.",
		"win": "The long return lands both colors, and the hull stays asleep.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [
			_dock("Bd", 2, 0, "blue"),
			_dock("Rd", 2, 6, "red"),
		],
		"boats": [_boat("H", 4, 0)],
		"fixtures": [],
		"pieces": [
			_mirror("A", "Upper mirror", 4, 2, 0, 90),
			_mirror("B", "Lower mirror", 4, 4, 90, 0),
			_prism("P", "Prism", [["a", 2, 4]], "a", 90, "a", 270),
			_pane("C", "Red pane", 2, 5, 90, 0),
		],
	}

static func chart_34() -> Dictionary:
	# The red lamp bends north, then east through a red pane. A separate white
	# beam folds south and west into prism rot 270. Each feed mirror's other
	# face wakes its own hull. The second mirrors, turned the other way, miss
	# their docks.
	return {
		"id": "34",
		"harbor": WEST,
		"title": "The Returning Lamp",
		"teach": "Bend the red lamp north, then east through the red pane. Bend the white beam south, then west into the prism, and turn it so blue climbs and red falls. The other bend of either feed mirror wakes a hull.",
		"win": "The lamp and the west face each take their docks.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 1, "E", "red"),
			_lantern("Lw", 0, 3, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 0, "red"),
			_dock("Bd", 3, 2, "blue"),
			_dock("Rw", 3, 6, "red"),
		],
		"boats": [
			_boat("Hr", 2, 2),
			_boat("Ha", 5, 2),
		],
		"fixtures": [],
		"pieces": [
			_mirror("Mr", "Lamp mirror", 2, 1, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 0, 90, 0),
			_pane("Cp", "Lamp pane", 4, 0, 90, 0),
			_mirror("Ma", "White mirror", 5, 3, 0, 90),
			_mirror("Mb", "West mirror", 5, 5, 90, 0),
			_prism("P", "Prism", [["a", 3, 5]], "a", 90, "a", 270),
		],
	}

static func chart_35() -> Dictionary:
	# The lamp socket sits on the red beam after the pane, so the prism
	# swallows that red. The west socket is where the folded white beam
	# arrives. Either feed mirror's other face wakes a hull.
	return {
		"id": "35",
		"harbor": WEST,
		"title": "Off the West Row",
		"teach": "Move the prism off the red lamp. Bend the lamp north, then east through the red pane. Bend white south, then west into the prism, and turn it so blue climbs and red falls. The other bend of either feed mirror wakes a hull.",
		"win": "The prism is off the lamp, and the west face splits.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 1, "E", "red"),
			_lantern("Lw", 0, 3, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 0, "red"),
			_dock("Bd", 4, 2, "blue"),
			_dock("Rw", 4, 7, "red"),
		],
		"boats": [
			_boat("Hr", 2, 2),
			_boat("Ha", 6, 2),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 5, 0], ["west", 4, 6]], "lamp", 90, "west", 270),
			_mirror("Mr", "Lamp mirror", 2, 1, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 0, 90, 0),
			_pane("Cp", "Lamp pane", 4, 0, 90, 0),
			_mirror("Ma", "White mirror", 6, 3, 0, 90),
			_mirror("Mb", "West mirror", 6, 6, 90, 0),
		],
	}

static func chart_36() -> Dictionary:
	# The west prism and the mirror that turns the beam west sit on the row
	# high water covers. Red from that face falls into the flooded bottom row.
	# Blue climbs through a blue pane. Low water lets the bottom lantern wake
	# the lower hull. The red lamp stays above the tide.
	return {
		"id": "36",
		"harbor": WEST,
		"title": "The Covered Return",
		"teach": "Bend the red lamp north, then east through the red pane. Bend white south, then west into the prism, so blue climbs through the blue pane. Red from that face falls into the water. The other bend of either feed mirror wakes a hull. Low water wakes the lower hull. High water covers the prism row. Hold the middle mark.",
		"win": "The middle mark holds the lamp and the climbing blue.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 1, "E", "red"),
			_lantern("Lw", 0, 3, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 0, "red"),
			_dock("Bd", 4, 2, "blue"),
		],
		"boats": [
			_boat("Hr", 2, 2),
			_boat("Ha", 6, 2),
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("Mr", "Lamp mirror", 2, 1, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 0, 90, 0),
			_pane("Cp", "Lamp pane", 4, 0, 90, 0),
			_mirror("Ma", "White mirror", 6, 3, 0, 90),
			_mirror("Mb", "West mirror", 6, 5, 90, 0),
			_prism("P", "Prism", [["a", 4, 5]], "a", 90, "a", 270),
			_pane("Cb", "Blue pane", 4, 4, 0, 90),
		],
	}

static func chart_37() -> Dictionary:
	# A set prism at rot 180 drinks the southbound white beam: blue leaves
	# west, red leaves east through a red pane. A second white beam folds
	# west into the player's prism at rot 270. The red lamp runs straight
	# through its own pane. Each feed mirror's other face wakes a hull.
	return {
		"id": "37",
		"harbor": WEST,
		"title": "The South Face",
		"teach": "Bend one white beam south into the set prism and let red through the pane. Blue from that face runs west. Bend the other white beam south, then west, and turn that prism so blue climbs and red falls. Leave the lamp pane red. The other bend of either feed mirror wakes a hull.",
		"win": "South face and west face, and the lamp keeps its dock.",
		"cols": 8,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ls", 0, 1, "E", "white"),
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Bs", 1, 4, "blue"),
			_dock("Rs", 6, 4, "red"),
			_dock("Rl", 7, 2, "red"),
			_dock("Bw", 4, 6, "blue"),
			_dock("Rw", 4, 8, "red"),
		],
		"boats": [
			_boat("Hs", 3, 0),
			_boat("Ha", 7, 4),
		],
		"fixtures": [
			_fixture("Fx", "prism", 3, 4, 180),
		],
		"pieces": [
			_mirror("Ms", "South mirror", 3, 1, 0, 90),
			_pane("Cs", "South pane", 5, 4, 90, 0),
			_mirror("Ma", "White mirror", 7, 5, 0, 90),
			_mirror("Mb", "West mirror", 7, 7, 90, 0),
			_prism("P", "West prism", [["a", 4, 7]], "a", 90, "a", 270),
			_pane("Cl", "Lamp pane", 5, 2, 90, 0),
		],
	}

static func chart_38() -> Dictionary:
	# Capstone. The lamp socket swallows the red lamp. The west socket is on
	# the row high water covers, so red from that face falls into the bottom
	# row and blue climbs to a dry dock. A set prism on the south door splits
	# the other white beam. Low water lets the bottom lantern wake the lower
	# hull. Only the middle mark, with the prism on the west beam, clears.
	return {
		"id": "38",
		"harbor": WEST,
		"title": "The Return Mark",
		"teach": "Move the prism off the red lamp and onto the returning beam. Leave the lamp pane red. Bend one white beam south into the set prism and let red through that pane. Bend the other white beam south, then west, so blue climbs. Red from the west face falls into the water. The other bend of either feed mirror wakes a hull. Low water wakes the lower hull. High water covers the west row. Hold the middle mark.",
		"win": "Lamp, south face, and the middle mark. The return holds.",
		"cols": 8,
		"rows": 9,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ls", 0, 1, "E", "white"),
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 0, 5, "E", "white"),
			_lantern("S", 0, 8, "E", "white"),
		],
		"docks": [
			_dock("Bs", 1, 4, "blue"),
			_dock("Rs", 6, 4, "red"),
			_dock("Rl", 7, 2, "red"),
			_dock("Bw", 4, 6, "blue"),
		],
		"boats": [
			_boat("Hs", 3, 0),
			_boat("Ha", 7, 4),
			_boat("Hb", 5, 8),
		],
		"fixtures": [
			_fixture("Fx", "prism", 3, 4, 180),
		],
		"pieces": [
			_prism("P", "Prism", [["lamp", 6, 2], ["west", 4, 7]], "lamp", 90, "west", 270),
			_mirror("Ms", "South mirror", 3, 1, 0, 90),
			_pane("Cs", "South pane", 5, 4, 90, 0),
			_mirror("Ma", "White mirror", 7, 5, 0, 90),
			_mirror("Mb", "West mirror", 7, 7, 90, 0),
			_pane("Cl", "Lamp pane", 5, 2, 90, 0),
		],
	}

static func chart_39() -> Dictionary:
	# One mirror, two arrivals. rot 0 ("/") sends eastbound red north and
	# northbound white east. rot 90 ("\") sends each beam back along the
	# other lamp's corridor, into that lamp, where the light stops.
	return {
		"id": "39",
		"harbor": MEET,
		"title": "Two Lamps",
		"teach": "One mirror can take two lamps. The red lamp comes from the west and the white lamp comes up from the south. Turn the mirror so red climbs and white runs east. The other face sends each beam into the other lamp.",
		"win": "Both lamps leave the one glass.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 4, "N", "white"),
		],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Dw", 4, 2, "white"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
		],
	}

static func chart_40() -> Dictionary:
	# The meeting mirror preserves color. Red still has to pass a red pane.
	# White is still white, so only the set east face splits it: red climbs,
	# blue falls. A blue pane stops the red lamp and leaves the split.
	return {
		"id": "40",
		"harbor": MEET,
		"title": "Still White",
		"teach": "The meeting mirror turns both lamps and does not change their color. Red climbs through the red pane. White runs east, still white, into the set prism, so red climbs and blue falls. The other face sends each beam into the other lamp.",
		"win": "Red keeps its color. White splits on the set prism.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 4, "N", "white"),
		],
		"docks": [
			_dock("Rd", 2, 0, "red"),
			_dock("Rs", 4, 0, "red"),
			_dock("Bd", 4, 4, "blue"),
		],
		"boats": [],
		"fixtures": [
			_fixture("Px", "prism", 4, 2, 90),
		],
		"pieces": [
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_pane("C", "Red pane", 2, 1, 90, 0),
		],
	}

static func chart_41() -> Dictionary:
	# Same meeting as Two Lamps. The upper mirror's "/" sends the climbing
	# red east. Its "\" sends red west into the hull. The prism's east face
	# drinks the white beam. Any other face absorbs it.
	return {
		"id": "41",
		"harbor": MEET,
		"title": "The Joined Bend",
		"teach": "Turn the meeting mirror so red climbs and white runs east. Bend red east through the red pane. Turn the prism so red climbs and blue falls through the blue pane. The other bend of the upper mirror wakes the hull.",
		"win": "Both lamps bend, the split lands, and the hull stays asleep.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 5, "N", "white"),
		],
		"docks": [
			_dock("Rd", 6, 1, "red"),
			_dock("Rs", 5, 0, "red"),
			_dock("Bd", 5, 5, "blue"),
		],
		"boats": [
			_boat("H", 0, 1),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_pane("C", "Red pane", 4, 1, 90, 0),
			_pane("Cb", "Blue pane", 5, 4, 0, 90),
			_prism("P", "Prism", [["a", 5, 2]], "a", 0, "a", 90),
		],
	}

static func chart_42() -> Dictionary:
	# The lamp socket sits on the red beam, so the prism swallows that red.
	# The line socket is where white leaves the meeting mirror. Only the east
	# face splits it. With the prism elsewhere, white runs on into the hull.
	return {
		"id": "42",
		"harbor": MEET,
		"title": "Off the Glass",
		"teach": "Move the prism off the red lamp and onto the white beam. Turn the meeting mirror so red climbs and white runs east. Bend red through the red pane, and turn the blue pane so blue can fall. The other bend of the upper mirror wakes a hull. White that misses the prism wakes the other hull.",
		"win": "The prism is off the lamp, and both colors leave the meeting glass.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 5, "N", "white"),
		],
		"docks": [
			_dock("Rd", 7, 1, "red"),
			_dock("Rs", 5, 0, "red"),
			_dock("Bd", 5, 5, "blue"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Hw", 7, 2),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 5, 1], ["line", 5, 2]], "lamp", 90, "line", 90),
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 3, 1, 90, 0),
			_pane("Cb", "Blue pane", 5, 4, 0, 90),
		],
	}

static func chart_43() -> Dictionary:
	# The blue dock sits on the row high water covers. The bottom lantern
	# lights the lower hull whenever that row is dry. Red stays above the
	# tide. Only the middle mark clears.
	return {
		"id": "43",
		"harbor": MEET,
		"title": "The Covered Meeting",
		"teach": "Turn the meeting mirror so red climbs and white runs east. Bend red through the red pane. Turn the prism so blue falls through the blue pane. The other bend of the upper mirror wakes a hull. Low water wakes the lower hull. High water covers the blue dock. Hold the middle mark.",
		"win": "The middle mark holds the meeting and the split.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 4, "N", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rd", 6, 1, "red"),
			_dock("Rs", 5, 0, "red"),
			_dock("Bd", 5, 5, "blue"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Hb", 4, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 4, 1, 90, 0),
			_pane("Cb", "Blue pane", 5, 4, 0, 90),
			_prism("P", "Prism", [["a", 5, 2]], "a", 0, "a", 90),
		],
	}

static func chart_44() -> Dictionary:
	# White leaves the meeting mirror going east. Two more mirrors fold it
	# south and then west into prism rot 270: blue climbs, red falls. The east
	# face absorbs that returning beam. Each feed mirror's other face wakes a hull.
	return {
		"id": "44",
		"harbor": MEET,
		"title": "The West Meeting",
		"teach": "Turn the meeting mirror so red climbs and white runs east. Bend red east through the red pane. Fold white south, then west, and turn the prism so blue climbs and red falls. Leave each pane on its own color. The other bend of the upper mirror, the east mirror, or the west mirror wakes a hull.",
		"win": "The meeting feeds the west face, and the hulls stay asleep.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 3, "N", "white"),
		],
		"docks": [
			_dock("Rd", 6, 1, "red"),
			_dock("Bd", 4, 0, "blue"),
			_dock("Rw", 4, 6, "red"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Ha", 5, 0),
			_boat("Hb", 7, 4),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 3, 1, 90, 0),
			_mirror("A", "East mirror", 5, 2, 0, 90),
			_mirror("B", "West mirror", 5, 4, 90, 0),
			_prism("P", "West prism", [["a", 4, 4]], "a", 90, "a", 270),
			_pane("Cb", "Blue pane", 4, 3, 0, 90),
			_pane("Cr", "Red pane", 4, 5, 90, 0),
		],
	}

static func chart_45() -> Dictionary:
	# The lamp socket swallows the red lamp. The south socket drinks white
	# traveling south: rot 180 sends blue west and red east. The south mirror's
	# other face sends white north into a hull. Without the prism, white falls
	# on into the lower hull.
	return {
		"id": "45",
		"harbor": MEET,
		"title": "The South Meeting",
		"teach": "Move the prism off the red lamp and onto the column under the south mirror. Turn the meeting mirror so red climbs and white runs east. Bend red through the red pane. Turn the south mirror so white falls into the prism, and turn the prism so blue leaves west and red leaves east. The other bend of the upper mirror or the south mirror wakes a hull.",
		"win": "The prism is off the lamp. The south face splits.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 5, "N", "white"),
		],
		"docks": [
			_dock("Rd", 7, 1, "red"),
			_dock("Bd", 3, 4, "blue"),
			_dock("Rs", 7, 4, "red"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Ha", 5, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 4, 1], ["south", 5, 4]], "lamp", 90, "south", 180),
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 3, 1, 90, 0),
			_mirror("S", "South mirror", 5, 2, 0, 90),
			_pane("Cb", "Blue pane", 4, 4, 0, 90),
			_pane("Cr", "Red pane", 6, 4, 90, 0),
		],
	}

static func chart_46() -> Dictionary:
	# Capstone. The lamp socket swallows the red lamp. The west socket is on
	# the row high water covers, so red from that face falls into the bottom
	# row and blue climbs to a dry dock. A set south face splits the other
	# white beam. Low water lets the bottom lantern wake the lower hull.
	# Only the middle mark, with the prism on the west beam, clears.
	return {
		"id": "46",
		"harbor": MEET,
		"title": "The Meeting Mark",
		"teach": "Move the prism off the red lamp and onto the returning beam. Turn the meeting mirror so red climbs and white runs east. Bend red east through the red pane. Fold white south, then west, so blue climbs through the blue pane. Red from that face falls into the water. Bend the other white beam south into the set prism. Blue leaves west through the blue pane. Red leaves east through the red pane. The other bend of the upper mirror, the east mirror, the west mirror, or the south mirror wakes a hull. Low water wakes the lower hull. High water covers the west row. Hold the middle mark.",
		"win": "Lamp, south face, west climb, and the middle mark. The meeting holds.",
		"cols": 8,
		"rows": 9,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 2, 3, "N", "white"),
			_lantern("Ls", 0, 4, "E", "white"),
			_lantern("S", 0, 8, "E", "white"),
		],
		"docks": [
			_dock("Rd", 7, 1, "red"),
			_dock("Bd", 4, 4, "blue"),
			_dock("Bs", 1, 5, "blue"),
			_dock("Rs", 7, 5, "red"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Ha", 6, 0),
			_boat("Hs", 3, 0),
			_boat("Hw", 2, 7),
			_boat("He", 7, 7),
			_boat("Hb", 6, 8),
		],
		"fixtures": [
			_fixture("Fx", "prism", 3, 5, 180),
		],
		"pieces": [
			_prism("P", "Prism", [["lamp", 5, 1], ["west", 4, 7]], "lamp", 90, "west", 270),
			_mirror("M", "Meeting mirror", 2, 2, 90, 0),
			_mirror("U", "Upper mirror", 2, 1, 90, 0),
			_mirror("A", "East mirror", 6, 2, 0, 90),
			_mirror("B", "West mirror", 6, 7, 90, 0),
			_mirror("Ms", "South mirror", 3, 4, 0, 90),
			_pane("Cp", "Lamp pane", 4, 1, 90, 0),
			_pane("Cb", "West pane", 4, 6, 0, 90),
			_pane("Cs", "South pane", 5, 5, 90, 0),
			_pane("Csb", "South blue pane", 2, 5, 0, 90),
		],
	}

static func chart_47() -> Dictionary:
	# Two tide mirrors on the bottom row. Flood 1 covers that row, so a
	# southbound beam reflects east, then north, onto the dock.
	# The first glass at rot 90 sends S east. The second at rot 0 sends E north.
	# While the row is dry both glasses pass a beam straight through: the upper
	# mirror's beam falls off the board, and the lower lamp reaches the hull.
	# The upper mirror's other face sends its beam north into the hull.
	return {
		"id": "47",
		"harbor": TIDE,
		"title": "Wet Glass",
		"teach": "A tide mirror reflects only while its own row is flooded. Turn the upper mirror so the beam falls, then turn the two tide mirrors so the beam runs east and climbs to the dock. On the wrong tide the row is dry: the beam passes straight through, the dock stays dark, and the lower lamp wakes the hull.",
		"win": "The flooded glass climbs to the dock.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 4, "E", "white"),
		],
		"docks": [
			_dock("D", 3, 3, "white"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 4),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 4, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 4, 90, 0),
			_mirror("M", "Upper mirror", 2, 1, 0, 90),
		],
	}

static func chart_48() -> Dictionary:
	# Same corner as Wet Glass, fed by a red lamp. Reflection keeps the color,
	# so only the red face of the pane lets the climb reach the dock.
	# A blue pane stops that red. Dry water passes the beam through, and the
	# lower lamp wakes the hull.
	return {
		"id": "48",
		"harbor": TIDE,
		"title": "Still Red",
		"teach": "The tide mirror does not change color. Red falls onto the flooded glass and is still red when it climbs through the red pane. The other face of the upper mirror wakes the hull. While the row is dry the beam passes straight through and the lower lamp wakes the hull.",
		"win": "Red climbs through its own pane.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "red"),
			_lantern("S", 0, 4, "E", "white"),
		],
		"docks": [
			_dock("Rd", 3, 0, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 4),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 4, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 4, 90, 0),
			_mirror("M", "Upper mirror", 2, 2, 0, 90),
			_pane("C", "Red pane", 3, 3, 90, 0),
		],
	}

static func chart_49() -> Dictionary:
	# The climb is bent east by a normal mirror. rot 0 sends the northbound
	# beam east through the red pane. rot 90 sends it west into the hull.
	# The feed mirror's other face wakes the upper hull. Dry water wakes the
	# lower hull, because the tide mirrors pass the lower lamp straight through.
	return {
		"id": "49",
		"harbor": TIDE,
		"title": "The Wet Bend",
		"teach": "Turn the tide mirrors so red climbs, then bend it east through the red pane. The other bend of the upper mirror wakes a hull. While the row is dry the beam passes straight through and the lower lamp wakes the hull.",
		"win": "Red bends east, and the hulls stay asleep.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Rd", 6, 1, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hw", 0, 1),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 5, 90, 0),
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_mirror("N", "Upper mirror", 3, 1, 90, 0),
			_pane("C", "Red pane", 4, 1, 90, 0),
		],
	}

static func chart_50() -> Dictionary:
	# The side socket never sees the beam. On the line, rot 0 drinks the
	# northbound white beam: red leaves west, blue leaves east. Any other face
	# absorbs it. Without the prism, white runs on into the hull. Dry water
	# lets the lower lamp pass the tide mirrors and wake the lower hull.
	return {
		"id": "50",
		"harbor": TIDE,
		"title": "Off the Tide",
		"teach": "Move the prism onto the column the tide mirrors feed, and turn it so red leaves west and blue leaves east. The other bend of the feed mirror wakes a hull. White that misses the prism wakes the other hull. While the row is dry the beam passes straight through and the lower lamp wakes the hull.",
		"win": "The prism sits on the climb, and both docks take their color.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Rd", 0, 2, "red"),
			_dock("Bd", 5, 2, "blue"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hw", 3, 0),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 4], ["line", 3, 2]], "side", 90, "line", 0),
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 5, 90, 0),
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
		],
	}

static func chart_51() -> Dictionary:
	# The dock sits on the row high water covers. Flood 1 leaves that row dry
	# and covers the tide mirrors, so the beam can reflect and still land.
	# Flood 2 covers the dock and the cell the feed beam has to cross.
	# Flood 0 lets the lower lamp pass straight through and wake the hull.
	return {
		"id": "51",
		"harbor": TIDE,
		"title": "The Clear Row",
		"teach": "Turn the tide mirrors so the beam runs east and climbs to the dock. The other bend of the feed mirror wakes a hull. Low water is the wrong tide: the row is dry, the beam passes straight through, and the lower lamp wakes the hull. High water covers the dock. Hold the middle mark.",
		"win": "The middle mark holds the climb.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("D", 3, 5, "white"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
		],
	}

static func chart_52() -> Dictionary:
	# The second tide mirror sends white north into a mirror that turns it west.
	# Prism rot 270 drinks that westbound beam: blue climbs through the blue
	# pane, red falls onto the low dock. The east face absorbs the returning
	# beam. The other face of the feed mirror or the west mirror wakes a hull.
	return {
		"id": "52",
		"harbor": TIDE,
		"title": "The West Tide",
		"teach": "Turn the tide mirrors so white climbs, then bend it west into the prism. Blue climbs through the blue pane. Red falls to the low dock. The other bend of the feed mirror or the west mirror wakes a hull. While the row is dry the beam passes straight through and the lower lamp wakes the hull.",
		"win": "Blue climbs. Red falls. The hulls stay asleep.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 5, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Bd", 1, 0, "blue"),
			_dock("Rd", 1, 4, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Ha", 6, 3),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("M", "Feed mirror", 2, 5, 0, 90),
			_mirror("A", "West mirror", 3, 3, 0, 90),
			_prism("P", "West prism", [["a", 1, 3]], "a", 90, "a", 270),
			_pane("Cb", "Blue pane", 1, 1, 0, 90),
		],
	}

static func chart_53() -> Dictionary:
	# White climbs into a mirror that sends it east, then a mirror that sends
	# it south into prism rot 180. Blue leaves west through the blue pane.
	# Red leaves east through the red pane. The other face of each of those
	# bends wakes a hull. Dry water lets the lower lamp pass straight through.
	return {
		"id": "53",
		"harbor": TIDE,
		"title": "The South Tide",
		"teach": "Turn the tide mirrors so white climbs. Bend it east, then south into the prism, so blue leaves west and red leaves east. Leave each pane on its own color. The other bend of the feed mirror, the east mirror, or the south mirror wakes a hull. While the row is dry the lower lamp wakes the hull.",
		"win": "Blue runs west. Red runs east. The hulls stay asleep.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 5, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Bd", 0, 4, "blue"),
			_dock("Rs", 7, 4, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("He", 0, 3),
			_boat("Hf", 5, 0),
			_boat("Hb", 6, 6),
		],
		"fixtures": [],
		"pieces": [
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("M", "Feed mirror", 2, 5, 0, 90),
			_mirror("E", "East mirror", 3, 3, 90, 0),
			_mirror("F", "South mirror", 5, 3, 0, 90),
			_prism("P", "South prism", [["a", 5, 4]], "a", 90, "a", 180),
			_pane("Cb", "Blue pane", 4, 4, 0, 90),
			_pane("Cr", "Red pane", 6, 4, 90, 0),
		],
	}

static func chart_54() -> Dictionary:
	# Capstone. The lamp socket swallows the red lamp. The west socket is on
	# the row high water covers: blue from that face climbs through the blue
	# pane, and red falls into the flooded bottom row. The tide mirrors sit on
	# the bottom row, so only the middle mark both floods them and leaves the
	# west row dry. Low water lets the lower lamp pass straight through and
	# wake the hull. Each feed mirror's other face wakes a hull of its own.
	return {
		"id": "54",
		"harbor": TIDE,
		"title": "The Tide Mark",
		"teach": "Move the prism off the red lamp and onto the returning beam. Bend the red lamp north, then east through the red pane. Turn the tide mirrors so white climbs, bend it east and south, then west, so blue climbs through the blue pane. Red from that face falls into the water. The other bend of the lamp mirror, the upper mirror, the feed mirror, the east mirror, the south mirror, or the west mirror wakes a hull. Low water wakes the lower hull. High water covers the west row. Hold the middle mark.",
		"win": "Lamp, west climb, and the middle mark. The tide holds.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 0, 4, "E", "white"),
			_lantern("S", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 1, "red"),
			_dock("Bd", 1, 3, "blue"),
		],
		"boats": [
			_boat("Hu", 0, 1),
			_boat("Hm", 2, 3),
			_boat("Ha", 5, 0),
			_boat("He", 7, 6),
			_boat("Hb", 6, 7),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 5, 1], ["west", 1, 6]], "lamp", 90, "west", 270),
			_mirror("Mr", "Lamp mirror", 2, 2, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 4, 1, 90, 0),
			_mirror("M", "Feed mirror", 2, 4, 0, 90),
			_tide_mirror("T", "Tide mirror", 2, 7, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 7, 90, 0),
			_mirror("A", "East mirror", 3, 5, 90, 0),
			_mirror("C", "South mirror", 5, 5, 0, 90),
			_mirror("D", "West mirror", 5, 6, 90, 0),
			_pane("Cb", "Blue pane", 1, 5, 0, 90),
		],
	}

static func chart_55() -> Dictionary:
	# Two shutters sit on the row above the tide mirrors. Flood 2 covers both
	# rows. The feed mirror sends the beam south into the first shutter. While
	# that row is flooded the shutter passes it, the tide mirrors turn it east
	# and north, and the second shutter lets it climb to the dock.
	# While the row is dry the first shutter stops the beam. The lower lamp
	# still passes the dry tide mirrors and wakes the hull.
	# A tide mirror cannot stand in for a shutter: under water it would turn
	# the beam instead of letting it continue.
	return {
		"id": "55",
		"harbor": SHUTTER,
		"title": "The Dry Gate",
		"teach": "A shutter stops a beam while its own row is dry. While that row is flooded, the beam passes straight through and keeps its color. It does not reflect. Turn the mirror so the beam falls, then turn the tide mirrors so the beam runs east and climbs through the second shutter to the dock. On the wrong tide the shutter is dry: the beam stops, the dock stays dark, and the lower lamp wakes the hull.",
		"win": "The open shutter lets the beam climb.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("D", 3, 3, "white"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 1, 0, 90),
			_shutter("G", "Shutter", 2, 4),
			_shutter("U", "Upper shutter", 3, 4),
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 5, 90, 0),
		],
	}

static func chart_56() -> Dictionary:
	# Same gate as The Dry Gate, fed by a red lamp. The pass keeps the color,
	# so only the red face of the pane lets the climb reach the dock. A blue
	# pane stops that red. The shutter does not turn the beam aside.
	return {
		"id": "56",
		"harbor": SHUTTER,
		"title": "Straight Red",
		"teach": "The shutter does not change color, and it does not reflect. Red falls through the flooded shutter and is still red when it climbs through the red pane. A blue pane stops that red. The other face of the mirror wakes the hull. While the row is dry the shutter stops the beam.",
		"win": "Red climbs through its own pane.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "red"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Rd", 3, 1, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 4),
			_shutter("U", "Upper shutter", 3, 4),
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 5, 90, 0),
			_pane("C", "Red pane", 3, 2, 90, 0),
		],
	}

static func chart_57() -> Dictionary:
	# The climb comes back through the upper shutter, then a normal mirror
	# bends it east through a red pane. That mirror's other face sends the
	# beam west into a hull. Dry water stops the beam on the shutter, and the
	# lower lamp wakes the hull beyond the tide mirrors.
	return {
		"id": "57",
		"harbor": SHUTTER,
		"title": "The Open Bend",
		"teach": "Turn the tide mirrors and leave both shutters on the flooded row so red climbs, then bend it east through the red pane. The other bend of the upper mirror wakes a hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull.",
		"win": "Red bends east, and the hulls stay asleep.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 4, "E", "red"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rd", 6, 2, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hw", 0, 2),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 4, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_shutter("U", "Upper shutter", 3, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("N", "Upper mirror", 3, 2, 90, 0),
			_pane("C", "Red pane", 5, 2, 90, 0),
		],
	}

static func chart_58() -> Dictionary:
	# The side socket never sees the climb. On the line, rot 0 drinks the
	# northbound white beam: red leaves west, blue leaves east. Any other face
	# absorbs it. Without the prism, white runs on into the hull. A dry shutter
	# stops the beam before the tide mirrors can turn it.
	return {
		"id": "58",
		"harbor": SHUTTER,
		"title": "Off the Gate",
		"teach": "Move the prism onto the column the shutters feed, and turn it so red leaves west and blue leaves east. The other bend of the feed mirror wakes a hull. White that misses the prism wakes the other hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull.",
		"win": "The prism sits on the climb, and both docks take their color.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 4, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rd", 1, 2, "red"),
			_dock("Bd", 5, 2, "blue"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hw", 3, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 6, 3], ["line", 3, 2]], "side", 90, "line", 0),
			_mirror("M", "Feed mirror", 2, 4, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_shutter("U", "Upper shutter", 3, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
		],
	}

static func chart_59() -> Dictionary:
	# The dock sits on the row high water covers. Flood 2 leaves that row dry
	# and covers the shutters and the tide mirrors, so the beam can pass and
	# still land. Flood 3 covers the dock. Flood 0 stops the beam on the dry
	# shutter, and the lower lamp wakes the hull.
	return {
		"id": "59",
		"harbor": SHUTTER,
		"title": "The Held Gate",
		"teach": "Turn the tide mirrors so the beam climbs through the shutters to the dock. The other bend of the feed mirror wakes a hull. Low water is the wrong tide: the shutter is dry, the beam stops, and the lower lamp wakes the hull. High water covers the dock. Hold the middle mark.",
		"win": "The middle mark holds the open gate.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("D", 3, 4, "white"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_shutter("U", "Upper shutter", 3, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
		],
	}

static func chart_60() -> Dictionary:
	# The gate returns white to a mirror that sends it west. Prism rot 270
	# drinks that westbound beam: blue climbs through the blue pane, red falls
	# onto the low dock. The east face absorbs the returning beam.
	return {
		"id": "60",
		"harbor": SHUTTER,
		"title": "The West Gate",
		"teach": "Turn the tide mirrors so white climbs through the shutters, then bend it west into the prism. Blue climbs through the blue pane. Red falls to the low dock. The other bend of the feed mirror or the west mirror wakes a hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull.",
		"win": "Blue climbs. Red falls. The hulls stay asleep.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 4, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Bd", 1, 0, "blue"),
			_dock("Rd", 1, 3, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Ha", 5, 2),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 4, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_shutter("U", "Upper shutter", 3, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("A", "West mirror", 3, 2, 0, 90),
			_prism("P", "West prism", [["a", 1, 2]], "a", 90, "a", 270),
			_pane("Cb", "Blue pane", 1, 1, 0, 90),
		],
	}

static func chart_61() -> Dictionary:
	# White climbs through the gate into a mirror that sends it east, then a
	# mirror that sends it south into prism rot 180. Blue leaves west through
	# the blue pane. Red leaves east through the red pane.
	return {
		"id": "61",
		"harbor": SHUTTER,
		"title": "The South Gate",
		"teach": "Turn the tide mirrors so white climbs through the shutters. Bend it east, then south into the prism, so blue leaves west and red leaves east. Leave each pane on its own color. The other bend of the feed mirror, the east mirror, or the south mirror wakes a hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull.",
		"win": "Blue runs west. Red runs east. The hulls stay asleep.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 4, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Bd", 0, 3, "blue"),
			_dock("Rs", 7, 3, "red"),
		],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("He", 0, 2),
			_boat("Hf", 5, 0),
			_boat("Hb", 6, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 4, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_shutter("U", "Upper shutter", 3, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_mirror("E", "East mirror", 3, 2, 90, 0),
			_mirror("F", "South mirror", 5, 2, 0, 90),
			_prism("P", "South prism", [["a", 5, 3]], "a", 90, "a", 180),
			_pane("Cb", "Blue pane", 4, 3, 0, 90),
			_pane("Cr", "Red pane", 6, 3, 90, 0),
		],
	}

static func chart_62() -> Dictionary:
	# Capstone. The lamp socket swallows the red lamp. The west socket sits on
	# the row high water covers: blue from that face climbs through the blue
	# pane, and red falls into the flooded gate row. The shutters sit above
	# the tide mirrors, so only the middle mark both floods them and leaves
	# the west row dry. Low water stops the white beam on the dry shutter and
	# lets the lower lamp wake the hull.
	return {
		"id": "62",
		"harbor": SHUTTER,
		"title": "The Shutter Mark",
		"teach": "Move the prism off the red lamp and onto the west row. Bend the red lamp north, then east through the red pane. Turn the tide mirrors so white falls through the shutters, runs east, and comes back west, so blue climbs through the blue pane. Red from that face falls into the water. The other bend of the lamp mirror, the upper mirror, the feed mirror, the east mirror, the south mirror, or the west mirror wakes a hull. Low water stops the beam on the dry shutter and wakes the lower hull. High water covers the west row. Hold the middle mark.",
		"win": "Lamp, west climb, and the middle mark. The gate holds.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Lr", 0, 2, "E", "red"),
			_lantern("Lw", 1, 4, "E", "white"),
			_lantern("S", 6, 7, "E", "white"),
		],
		"docks": [
			_dock("Rl", 6, 1, "red"),
			_dock("Bd", 0, 3, "blue"),
		],
		"boats": [
			_boat("Hu", 1, 1),
			_boat("Hm", 2, 3),
			_boat("Hw", 4, 3),
			_boat("Ha", 7, 0),
			_boat("He", 8, 5),
			_boat("Hb", 8, 7),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["lamp", 5, 1], ["west", 0, 5]], "lamp", 90, "west", 270),
			_mirror("Mr", "Lamp mirror", 2, 2, 90, 0),
			_mirror("Mu", "Upper mirror", 2, 1, 90, 0),
			_pane("Cp", "Lamp pane", 4, 1, 90, 0),
			_mirror("M", "Feed mirror", 4, 4, 0, 90),
			_shutter("G", "Shutter", 4, 6),
			_shutter("U", "Upper shutter", 5, 6),
			_tide_mirror("T", "Tide mirror", 4, 7, 0, 90),
			_tide_mirror("B", "East tide mirror", 5, 7, 90, 0),
			_mirror("H", "East mirror", 5, 3, 90, 0),
			_mirror("F", "South mirror", 7, 3, 0, 90),
			_mirror("D", "West mirror", 7, 5, 90, 0),
			_pane("Cb", "Blue pane", 0, 4, 0, 90),
		],
	}

static func chart_63() -> Dictionary:
	# White runs east through a stain onto a red dock. Red leaves red and
	# keeps the same direction. Blue leaves blue, so the dock fails. A pane
	# would stop the white beam. A prism would split it instead of passing
	# one red beam straight through.
	return {
		"id": "63",
		"harbor": STAIN,
		"title": "The Red Stain",
		"teach": "A stain has a color, red or blue, and no facing. A beam that hits it keeps going straight, and the beam's color becomes the stain's color. White becomes red. It does not split, and it does not reflect. Click the stain so it is red. Swapping it to blue fails the dock. A pane stops white instead of turning it red. A prism splits white and does not pass one red beam straight through.",
		"win": "White leaves the stain as red.",
		"cols": 5,
		"rows": 3,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "white")],
		"docks": [_dock("D", 4, 1, "red")],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_stain("K", "Stain", 2, 1, 90, 0),
		],
	}

static func chart_64() -> Dictionary:
	# The stain sits on a dry row and the dock is the first flooded cell at
	# the high mark. Dry recolors white to red and lands. High water covers
	# the dock. A shutter in the stain's cell would stop the dry beam.
	return {
		"id": "64",
		"harbor": STAIN,
		"title": "Dry Color",
		"teach": "The stain recolors the beam while its own row is dry. White becomes red and runs south onto the red dock. A shutter in that cell would stop the beam. Raise the tide and the dock is under water, so the recolored beam dies on the waterline. Hold the dry mark.",
		"win": "The dry stain turns the beam red.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 2, 0, "S", "white")],
		"docks": [_dock("Rd", 2, 2, "red")],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_stain("K", "Stain", 2, 1, 90, 0),
		],
	}

static func chart_65() -> Dictionary:
	# Blue becomes red at the stain, then the red pane lets it through.
	# Left blue, that same pane stops the beam. A blue pane would pass the
	# unclicked stain and still miss the red dock.
	return {
		"id": "65",
		"harbor": STAIN,
		"title": "Blue to Red",
		"teach": "A blue beam hits the stain and leaves red, then passes the red pane. Left blue, the red pane stops it. The stain does not split the beam, and it does not reflect.",
		"win": "Blue goes in. Red comes out.",
		"cols": 6,
		"rows": 3,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 1, "E", "blue")],
		"docks": [_dock("Rd", 5, 1, "red")],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_stain("K", "Stain", 2, 1, 90, 0),
			_pane("C", "Red pane", 3, 1, 0, 0),
		],
	}

static func chart_66() -> Dictionary:
	# The stain starts blue. One click makes it red, and the mirror's "/"
	# sends that red north onto the dock. The other face of the mirror sends
	# the beam south into the hull. Leaving the stain blue fails the dock.
	return {
		"id": "66",
		"harbor": STAIN,
		"title": "The Swap",
		"teach": "The stain starts blue. Click it to red. The beam keeps going straight, and the mirror turns that red onto the dock. The unclicked stain leaves blue on the dock. The other face of the mirror wakes the hull.",
		"win": "The stain is red, and the dock takes it.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Rd", 4, 0, "red")],
		"boats": [_boat("Hm", 4, 3)],
		"fixtures": [],
		"pieces": [
			_stain("K", "Stain", 2, 2, 90, 0),
			_mirror("M", "Mirror", 4, 2, 90, 0),
		],
	}

static func chart_67() -> Dictionary:
	# Prism rot 90 drinks the eastbound white beam. Red climbs to the north
	# dock. Blue falls into the stain, which must be red so the south dock
	# takes red. Any other prism face absorbs the beam. Leaving the stain
	# blue satisfies the north dock and misses the south one.
	return {
		"id": "67",
		"harbor": STAIN,
		"title": "One Color",
		"teach": "The prism splits white. Red climbs to the red dock. Blue falls through the stain, which turns it red for the lower dock. Leaving the stain unclicked leaves that dock blue. The other faces of the prism absorb the beam.",
		"win": "Both docks take red. The stain did the second one.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [
			_dock("Rn", 2, 0, "red"),
			_dock("Rs", 2, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["a", 2, 2]], "a", 0, "a", 90),
			_stain("K", "Stain", 2, 3, 90, 0),
		],
	}

static func chart_68() -> Dictionary:
	# Flood 2 opens the shutter. White falls through it, the tide mirrors
	# turn it, and the stain on the flooded row makes it red before the
	# climb. Dry water stops on the shutter and the lower lamp wakes the
	# hull. A shutter in the stain's cell would pass white and miss.
	return {
		"id": "68",
		"harbor": STAIN,
		"title": "After the Gate",
		"teach": "A shutter stops the beam while its row is dry. Raise the tide and the shutter lets the beam through. The stain beyond it turns white into red. The shutter alone would deliver white and miss the red dock. The other bend of the feed mirror wakes a hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull.",
		"win": "The gate opens, and the stain turns the beam red.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [_dock("Rd", 4, 2, "red")],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 4),
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_stain("K", "Stain", 3, 5, 90, 0),
			_tide_mirror("B", "East tide mirror", 4, 5, 90, 0),
			_shutter("U", "Upper shutter", 4, 4),
		],
	}

static func chart_69() -> Dictionary:
	# Phases 0, 2, and 3. Flood 2 covers the shutter, the stain, and the tide
	# mirrors, and leaves the dock dry. Flood 3 covers the dock. Flood 0
	# stops on the dry shutter and the lower lamp wakes the hull. The stain
	# is under water at the middle mark and still recolors.
	return {
		"id": "69",
		"harbor": STAIN,
		"title": "The Held Stain",
		"teach": "Turn the tide mirrors so white falls through the shutter, and the stain on the flooded row turns it red before it climbs to the dock. Low water is the wrong tide: the shutter is dry, the beam stops, and the lower lamp wakes the hull. High water covers the dock. The stain still recolors at the middle mark. Hold the middle mark.",
		"win": "The middle mark holds, and the stain still colors the beam.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [_dock("Rd", 4, 4, "red")],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_stain("K", "Stain", 3, 6, 90, 0),
			_tide_mirror("B", "East tide mirror", 4, 6, 90, 0),
			_shutter("U", "Upper shutter", 4, 5),
		],
	}

static func chart_70() -> Dictionary:
	# The side socket lets white run into a hull. On the line, prism rot 90
	# sends red north and blue south through the gate. The stain must be
	# clicked to red so the lower dock takes red. Only the middle mark both
	# opens the shutter and leaves that dock dry.
	return {
		"id": "70",
		"harbor": STAIN,
		"title": "The Stain Mark",
		"teach": "Move the prism onto the white beam so red climbs and blue falls through the shutter. Click the stain so that blue becomes red before it climbs to the lower dock. The other socket lets white wake the hull. The other faces of the prism absorb the beam. Low water is the wrong tide: the shutter is dry and the lower lamp wakes the hull. High water covers the lower dock. Hold the middle mark.",
		"win": "Prism, stain, and the middle mark. The color holds.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rn", 2, 0, "red"),
			_dock("Rs", 4, 4, "red"),
		],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hb", 6, 6),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_shutter("G", "Shutter", 2, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_stain("K", "Stain", 3, 6, 90, 0),
			_tide_mirror("B", "East tide mirror", 4, 6, 90, 0),
			_shutter("U", "Upper shutter", 4, 5),
		],
	}

static func chart_71() -> Dictionary:
	# A northbound beam meets the vane. East sends it onto the dock.
	# North passes straight into the upper hull. West sends it into the
	# side hull. South is head-on, so the beam stops. A stain would keep
	# going north and would not make the east turn.
	return {
		"id": "71",
		"harbor": VANE,
		"title": "The East Vane",
		"teach": "A vane has a facing: east, south, west, or north. Click it and the facing turns clockwise. It does not recolor, and it does not split. A beam going north hits this vane faced east and leaves east onto the dock, still white. Faced north, the same beam passes north and wakes the hull. Faced west, it leaves west and wakes the other hull. Faced south, the beam is head-on and stops. A stain cannot replace it, because a stain does not turn the beam.",
		"win": "The east vane lands the beam.",
		"cols": 5,
		"rows": 4,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 2, 3, "N", "white")],
		"docks": [_dock("D", 4, 2, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Hw", 0, 2),
		],
		"fixtures": [],
		"pieces": [
			_vane("V", "Vane", 2, 2, 0, 90),
		],
	}

static func chart_72() -> Dictionary:
	# The stain must be red. The vane then turns that red beam north.
	# Left facing east, the vane is aligned with the beam and the dock
	# stays dark. Left facing south, the beam wakes the hull.
	return {
		"id": "72",
		"harbor": VANE,
		"title": "After the Color",
		"teach": "A stain turns the white beam red, then the vane turns that red beam north onto the red dock. The color stays red. Leaving the vane unrotated, faced east, the beam passes straight and misses the dock. Faced south, it wakes the hull.",
		"win": "Red leaves the vane and the dock takes it.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Rd", 3, 0, "red")],
		"boats": [_boat("Hs", 3, 4)],
		"fixtures": [],
		"pieces": [
			_stain("K", "Stain", 2, 2, 90, 0),
			_vane("V", "Vane", 3, 2, 90, 0),
		],
	}

static func chart_73() -> Dictionary:
	# Dry is the solution. The southbound beam turns east onto the dock.
	# Flood covers the vane's row, so the beam stops at the waterline.
	# A shutter in that cell would stop while dry and open under water.
	return {
		"id": "73",
		"harbor": VANE,
		"title": "Dry Turn",
		"teach": "The vane turns the beam on the dry phase, and that dry phase is the solution. The beam comes south, the vane faces east, and the dock takes it. Flood shuts the vane: the beam stops at the waterline and does not enter the cell. A shutter cannot replace it. A shutter does not turn the beam, so while the row is dry it stops, and under water it opens and lets the beam pass. The vane stays shut under water.",
		"win": "The dry turn holds.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 2, 1, "S", "white")],
		"docks": [_dock("D", 4, 3, "white")],
		"boats": [_boat("Hs", 2, 4)],
		"fixtures": [],
		"pieces": [
			_vane("V", "Vane", 2, 3, 0, 90),
		],
	}

static func chart_74() -> Dictionary:
	# Two side entries must both leave east. A mirror sends them opposite
	# ways, so one of them wakes the west hull no matter which way it faces.
	# The vane starts on west. Quarter turns walk it to north, then east.
	return {
		"id": "74",
		"harbor": VANE,
		"title": "The Quarter",
		"teach": "The vane starts facing west. Click it until it faces east. The unclicked vane sends both beams into the hull. A beam from the south and a beam from the north both leave east: the entry does not pick the exit, the facing does. A mirror cannot replace it. A mirror's exit depends on the entry, and a mirror has only two facings, so each mirror facing turns one of these beams into the hull.",
		"win": "Both beams leave east.",
		"cols": 5,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ls", 2, 4, "N", "white"),
			_lantern("Ln", 2, 0, "S", "white"),
		],
		"docks": [_dock("D", 4, 2, "white")],
		"boats": [_boat("Hw", 0, 2)],
		"fixtures": [],
		"pieces": [
			_vane("V", "Vane", 2, 2, 270, 90),
		],
	}

static func chart_75() -> Dictionary:
	# The straight shot wakes the hull. South, then east, walks the beam
	# under the hull and into the dock. Either vane left on its start
	# facing misses.
	return {
		"id": "75",
		"harbor": VANE,
		"title": "Two Bends",
		"teach": "Two vanes turn one beam around the hull and into the dock. The first faces south. The second faces east. Either vane left unrotated misses: the first, left facing east, wakes the hull, and the second, left facing north, stops the beam.",
		"win": "The beam clears the hull.",
		"cols": 6,
		"rows": 5,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("D", 5, 4, "white")],
		"boats": [_boat("H", 4, 2)],
		"fixtures": [],
		"pieces": [
			_vane("V1", "First vane", 2, 2, 90, 180),
			_vane("V2", "Second vane", 2, 4, 0, 90),
		],
	}

static func chart_76() -> Dictionary:
	# Flood 2 opens the shutters and the tide mirrors. The vane sits on the
	# dry row above that water and turns the climb east. Low water stops on
	# the dry shutter, and the lower lamp wakes the hull. A vane moved onto
	# the flooded climb would be shut.
	return {
		"id": "76",
		"harbor": VANE,
		"title": "Above the Gate",
		"teach": "A shutter stops the beam while its row is dry. Raise the tide and the shutter lets the beam through. A vane on the dry row above the water turns that beam onto the dock. A vane placed on the flooded row would be shut, and the beam would stop at the waterline. The other bend of the feed mirror wakes a hull. While the row is dry the shutter stops the beam and the lower lamp wakes the hull. Leaving the vane facing north wakes the hull above it.",
		"win": "The gate opens, and the vane above it turns the beam.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 5, "E", "white"),
		],
		"docks": [_dock("D", 5, 3, "white")],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Ha", 3, 0),
			_boat("Hb", 5, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 4),
			_tide_mirror("T", "Tide mirror", 2, 5, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 5, 90, 0),
			_shutter("U", "Upper shutter", 3, 4),
			_vane("V", "Vane", 3, 3, 0, 90),
		],
	}

static func chart_77() -> Dictionary:
	# Phases 0, 2, and 3. Flood 2 leaves row 4 dry, so the vane there still
	# turns. Flood 3 covers that row and the dock. Flood 0 stops on the dry
	# shutter and the lower lamp wakes the hull.
	return {
		"id": "77",
		"harbor": VANE,
		"title": "The Held Vane",
		"teach": "Phases are low water, the middle mark, and high water. The solution is the middle mark. Low water is the wrong tide: the shutter is dry, the beam stops, and the lower lamp wakes the hull. High water covers the dock. The vane on the dry row still turns the beam at the middle mark. Leaving it facing north wakes the hull. The other bend of the feed mirror wakes a hull. Hold the middle mark.",
		"win": "The middle mark holds, and the vane still turns the beam.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [_dock("D", 5, 4, "white")],
		"boats": [
			_boat("Hm", 2, 0),
			_boat("Ha", 3, 0),
			_boat("Hb", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 2, 0, 90),
			_shutter("G", "Shutter", 2, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_tide_mirror("B", "East tide mirror", 3, 6, 90, 0),
			_shutter("U", "Upper shutter", 3, 5),
			_vane("V", "Vane", 3, 4, 0, 90),
		],
	}

static func chart_78() -> Dictionary:
	# The side socket lets white wake the hull. On the line, the prism
	# splits. Red climbs. Blue falls through the gate, the stain turns it
	# red, and the vane on the last dry row turns that red onto the dock.
	# Only the middle mark opens the gate and leaves the dock dry.
	return {
		"id": "78",
		"harbor": VANE,
		"title": "The Vane Mark",
		"teach": "Move the prism onto the white beam so red climbs and blue falls through the shutter. Click the stain so that blue becomes red. Rotate the vane so the red beam turns onto the lower dock. The other socket lets white wake the hull. The other faces of the prism absorb the beam. Leaving the vane facing north wakes the hull. Low water is the wrong tide: the shutter is dry and the lower lamp wakes the hull. High water covers the lower dock. Hold the middle mark.",
		"win": "Prism, stain, vane, and the middle mark. The turn holds.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("S", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Rn", 2, 0, "red"),
			_dock("Rs", 6, 4, "red"),
		],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hb", 6, 6),
			_boat("Ha", 4, 0),
		],
		"fixtures": [],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_shutter("G", "Shutter", 2, 5),
			_tide_mirror("T", "Tide mirror", 2, 6, 0, 90),
			_stain("K", "Stain", 3, 6, 90, 0),
			_tide_mirror("B", "East tide mirror", 4, 6, 90, 0),
			_shutter("U", "Upper shutter", 4, 5),
			_vane("V", "Vane", 4, 4, 0, 90),
		],
	}

static func chart_79() -> Dictionary:
	# Flood 2 covers the bottom two rows. The mirror drops the beam onto the
	# tide mirror, which turns it west through the shutter into the well.
	# The well leaves north onto the dock. Dry, the tide mirror lets the
	# main beam fall into the hull, and the lower lamp stops in the well.
	return {
		"id": "79",
		"harbor": WELL,
		"title": "The North Well",
		"teach": "A flooded well sends the beam north onto the dock. It keeps the beam's color, and it does not split. While that row is dry, a beam that hits the well stops and does not pass. A shutter in that cell passes in the arrival direction and misses the dock. A vane is shut by the flood: the beam stops at the waterline and does not enter the cell. Turn the mirror and raise the tide.",
		"win": "The north well lands the beam.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 5, 3, "W", "white"),
			_lantern("S", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 2, 0, "white")],
		"boats": [
			_boat("Hn", 4, 0),
			_boat("Hs", 4, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_well("W", "Well", 2, 4),
		],
	}

static func chart_80() -> Dictionary:
	# The flood is fixed over the bottom two rows. The beam arrives from the
	# east, traveling west, and the well still leaves north. A shutter keeps
	# going west into the trap, which lifts that miss onto a hull.
	return {
		"id": "80",
		"harbor": WELL,
		"title": "Side Entry",
		"teach": "The beam arrives from the east and still leaves north. The arrival direction does not pick the exit. The well keeps the color, and it does not split. A shutter keeps going west. A stain keeps going west. A vane is shut by the flood and the beam stops at the waterline.",
		"win": "The beam leaves north.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "white")],
		"docks": [_dock("D", 2, 0, "white")],
		"boats": [
			_boat("Hn", 4, 0),
			_boat("Ht", 1, 0),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("R", "tide_mirror", 1, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_well("W", "Well", 2, 4),
		],
	}

static func chart_81() -> Dictionary:
	# White falls through the fixed glass onto the stain. The stain paints
	# the beam, and the flooded well carries that color north. The well
	# does not paint it again.
	return {
		"id": "81",
		"harbor": WELL,
		"title": "After the Color",
		"teach": "A stain recolors the white beam, then the flooded well carries that color north onto the matching dock. The well does not recolor, and it does not split. Blue does not satisfy the red dock. A shutter would keep the arrival direction. A vane is shut by the flood.",
		"win": "The color climbs north.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "white")],
		"docks": [_dock("Rd", 2, 0, "red")],
		"boats": [],
		"fixtures": [
			_fixture("M", "mirror", 4, 3, 0),
			_fixture("T", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_stain("K", "Stain", 3, 4, 90, 0),
			_well("W", "Well", 2, 4),
		],
	}

static func chart_82() -> Dictionary:
	# Dry is the solution. The lower lamp runs east into the well and stops,
	# short of the eastern hull. Flood turns the southbound feed west into
	# the well, and the well lifts that beam onto the northern hull.
	return {
		"id": "82",
		"harbor": WELL,
		"title": "Dry Stop",
		"teach": "The solution is the dry phase. The well stops a beam that would reach the hull. It does not pass. The flood phase lifts that beam north onto the hull and fails. A stain would let the dry beam pass. Water shuts a vane, so a vane cannot make the flood lift.",
		"win": "The dry well holds the hull dark.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 0, 1, "E", "white"),
			_lantern("Lf", 4, 2, "S", "white"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 6, 0, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Ht", 1, 0),
			_boat("He", 5, 4),
			_boat("Hs", 2, 5),
			_boat("Hm", 6, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("K", "stain", 3, 4, 0),
			_fixture("R", "tide_mirror", 1, 4, 90),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 6, 1, 90, 0),
			_well("W", "Well", 2, 4),
		],
	}

static func chart_83() -> Dictionary:
	# The flood is fixed. The beam enters the southern well from the side and
	# leaves north. A tide mirror turns that climb east into the northern
	# well, which leaves north onto the dock. A shutter in either cell keeps
	# the arrival direction and misses.
	return {
		"id": "83",
		"harbor": WELL,
		"title": "Two Wells",
		"teach": "Two flooded wells, one a row north of the other, climb the beam two rows onto the dock. The arrival direction does not pick the exit. Replacing either well with a shutter keeps the beam on its old direction. A vane is shut by the flood. A stain does not turn the beam north.",
		"win": "Two wells climb to the dock.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [3],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 6, 3, "W", "white")],
		"docks": [_dock("D", 4, 3, "white")],
		"boats": [_boat("Hn", 5, 0)],
		"fixtures": [
			_fixture("G54", "shutter", 5, 4, 0),
			_fixture("T55", "tide_mirror", 5, 5, 0),
			_fixture("G45", "shutter", 4, 5, 0),
			_fixture("G35", "shutter", 3, 5, 0),
			_fixture("T24", "tide_mirror", 2, 4, 0),
			_fixture("G34", "shutter", 3, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 5, 3, 90, 0),
			_well("W1", "South well", 2, 5),
			_well("W2", "North well", 4, 4),
		],
	}

static func chart_84() -> Dictionary:
	# Flood 2 covers the well and leaves the dock's row dry. The well lifts
	# the beam out of the water onto that dry row. Low water stops the lower
	# lamp in the well and drops the feed into the hull.
	return {
		"id": "84",
		"harbor": WELL,
		"title": "Above the Gate",
		"teach": "The well lifts the beam out of the flood onto the dry row. Low water stops: a dry well does not pass, and the falling beam wakes the hull. The solution flood reaches the well and does not cover the dock. A shutter passes in the arrival direction. A vane stops at the waterline.",
		"win": "The beam climbs out of the flood.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("S", 5, 4, "W", "white"),
		],
		"docks": [_dock("D", 3, 2, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_well("W", "Well", 3, 4),
		],
	}

static func chart_85() -> Dictionary:
	# Phases flood 0, 2, and 3 rows. Flood 2 covers the well and leaves the
	# dock dry. Flood 3 covers the dock. Low water stops on the dry well.
	return {
		"id": "85",
		"harbor": WELL,
		"title": "The Held Well",
		"teach": "Three tide phases. Only the middle flood clears. Low water stops on the dry well, and the falling beam wakes the hull. High water covers the dock. The wrong tide fails. A shutter does not lift the beam. A vane is shut when the well's row is flooded.",
		"win": "The middle mark holds the well.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("S", 5, 5, "W", "white"),
		],
		"docks": [_dock("D", 3, 4, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Hs", 2, 6),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 5, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_well("W", "Well", 3, 5),
		],
	}

static func chart_86() -> Dictionary:
	# The prism must sit on the white beam. Red leaves north and misses the
	# dock. Blue falls through the gate into the well and climbs north onto
	# the blue dock. Low water lets that blue fall into the hull.
	return {
		"id": "86",
		"harbor": WELL,
		"title": "The Well Mark",
		"teach": "Move the prism onto the white beam. One color climbs north through the well onto the dock. The other color does not satisfy that dock. The well does not recolor, and it does not split. Low water is the wrong tide. The other socket lets white wake the hull. A shutter keeps the arrival direction. A vane stops at the waterline.",
		"win": "One color climbs. The other does not.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Bd", 4, 0, "blue")],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 4, 90),
			_fixture("G", "shutter", 3, 4, 0),
		],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_well("W", "Well", 4, 4),
		],
	}

static func chart_87() -> Dictionary:
	# Flood 2 covers the siphon's row. The stain is clicked from blue to red.
	# The siphon flips that red to blue and sends it north onto the blue dock.
	# Low water lets the feed fall through the dry tide mirror into the hull,
	# and the lower lamp stops in the dry siphon.
	return {
		"id": "87",
		"harbor": SIPHON,
		"title": "The North Siphon",
		"teach": "Click the stain from blue to red. A flooded siphon flips that red to blue and sends it north onto the blue dock. It does not split. While that row is dry, a beam that hits the siphon stops, and low water lights a hull. A well in that cell keeps the red and does not satisfy the blue dock. A shutter keeps the arrival direction. A vane stops at the waterline.",
		"win": "Red climbs north as blue.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 5, 3, "W", "white"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [_dock("Bd", 2, 0, "blue")],
		"boats": [
			_boat("Hn", 4, 0),
			_boat("Hs", 4, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_stain("K", "Stain", 3, 4, 90, 0),
			_siphon("S", "Siphon", 2, 4),
		],
	}

static func chart_88() -> Dictionary:
	# The only phase floods the bottom two rows. Red arrives from the east,
	# traveling west, and the siphon still leaves north as blue.
	return {
		"id": "88",
		"harbor": SIPHON,
		"title": "Side Entry",
		"teach": "The beam arrives traveling west, already red, and still leaves north as blue. The arrival direction does not pick the exit. A shutter keeps going west as red and misses the dock. A well keeps the red. A vane is shut by the flood and the beam stops at the waterline.",
		"win": "The side entry leaves north as blue.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "red")],
		"docks": [_dock("Bd", 2, 0, "blue")],
		"boats": [
			_boat("Hn", 4, 0),
			_boat("Ht", 1, 0),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("R", "tide_mirror", 1, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_siphon("S", "Siphon", 2, 4),
		],
	}

static func chart_89() -> Dictionary:
	# White through the siphon stays white. A well keeps white too, so a well
	# in this cell also clears. A shutter misses north. A red stain fails.
	return {
		"id": "89",
		"harbor": SIPHON,
		"title": "White Through",
		"teach": "White enters the siphon and leaves north still white onto the white dock. The siphon does not paint white into another color. A well also keeps white and also clears this chart. A shutter misses north. A stain set to red fails the white dock.",
		"win": "White climbs north, still white.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "white")],
		"docks": [_dock("D", 2, 0, "white")],
		"boats": [
			_boat("Hn", 4, 0),
			_boat("Ht", 1, 0),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("R", "tide_mirror", 1, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_siphon("S", "Siphon", 2, 4),
		],
	}

static func chart_90() -> Dictionary:
	# Dry is the solution. The eastbound lamp stops in the siphon, short of
	# the eastern hull. Flood turns the southbound feed west into the siphon,
	# and the siphon lifts that beam onto the northern hull. Any color lights
	# a hull, so the flip does not save the flood.
	return {
		"id": "90",
		"harbor": SIPHON,
		"title": "Dry Stop",
		"teach": "The solution is the dry phase. The dry siphon stops an eastbound beam short of a hull. It does not pass. The flood lifts a beam north onto a hull, and any color lights a hull, so the flood fails. A dry shutter and a head-on vane also stop that dry beam. A stain lets the dry beam pass and lights the hull. A well stops that same dry beam.",
		"win": "The dry siphon holds the hull dark.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 0, 1, "E", "white"),
			_lantern("Lf", 4, 2, "S", "white"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 6, 0, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Ht", 1, 0),
			_boat("He", 5, 4),
			_boat("Hs", 2, 5),
			_boat("Hm", 6, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("K", "stain", 3, 4, 0),
			_fixture("R", "tide_mirror", 1, 4, 90),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 6, 1, 90, 0),
			_siphon("S", "Siphon", 2, 4),
		],
	}

static func chart_91() -> Dictionary:
	# Flood 3 covers y >= 4. Red enters the south siphon and leaves north as
	# blue. A tide mirror turns that climb east into the north siphon, which
	# leaves north as red onto the dry dock. One flip leaves blue on that dock.
	return {
		"id": "91",
		"harbor": SIPHON,
		"title": "Two Siphons",
		"teach": "Red enters the south siphon, leaves north as blue, enters the north siphon, and leaves north as red onto the dry red dock. One siphon alone leaves the wrong color on that dock. Replacing either siphon with a well fails. A shutter keeps the arrival direction. A vane is shut by the flood. A stain does not turn the beam north.",
		"win": "Two siphons restore the red.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [3],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 6, 3, "W", "red")],
		"docks": [_dock("Rd", 4, 3, "red")],
		"boats": [_boat("Hn", 5, 0)],
		"fixtures": [
			_fixture("G54", "shutter", 5, 4, 0),
			_fixture("T55", "tide_mirror", 5, 5, 0),
			_fixture("G45", "shutter", 4, 5, 0),
			_fixture("G35", "shutter", 3, 5, 0),
			_fixture("T24", "tide_mirror", 2, 4, 0),
			_fixture("G34", "shutter", 3, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 5, 3, 90, 0),
			_siphon("S1", "South siphon", 2, 5),
			_siphon("S2", "North siphon", 4, 4),
		],
	}

static func chart_92() -> Dictionary:
	# Flood 2 covers the siphon and leaves the dock's row dry. Red climbs out
	# of the water as blue. Low water stops the lower lamp in the dry siphon
	# and drops the feed into the hull.
	return {
		"id": "92",
		"harbor": SIPHON,
		"title": "Above the Gate",
		"teach": "The flood covers the siphon and leaves the dock on the drier row dry. Red becomes blue on that dock. Low water stops in the dry siphon. A well keeps the red. A shutter passes in the arrival direction. A vane stops at the waterline.",
		"win": "Blue climbs out of the flood.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 4, "W", "white"),
		],
		"docks": [_dock("Bd", 3, 2, "blue")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_siphon("S", "Siphon", 3, 4),
		],
	}

static func chart_93() -> Dictionary:
	# Phases flood 0, 2, and 3 rows on a 7-row quay. Flood 2 covers the siphon
	# (y >= 5) and leaves the dock one row north dry. Flood 3 covers that dock.
	# The stain on the row between the mirror and the tide mirror lets high
	# water still reach the siphon, so the stop is the dock's waterline.
	return {
		"id": "93",
		"harbor": SIPHON,
		"title": "The Held Siphon",
		"teach": "Three tide phases. Only the middle flood clears. The siphon is flooded and the dock one row north is dry. Red flips to blue onto that dock. Low water stops on the dry siphon, and the falling beam wakes the hull. High water covers the dock, so the beam stops at the waterline and the dock is not hit. A well keeps the red. A shutter does not send the beam north. A vane is shut when the siphon's row is flooded.",
		"win": "The middle mark holds the siphon.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 5, "W", "white"),
		],
		"docks": [_dock("Bd", 3, 4, "blue")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Hs", 2, 6),
		],
		"fixtures": [
			_fixture("K", "stain", 2, 4, 0),
			_fixture("T", "tide_mirror", 2, 5, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_siphon("S", "Siphon", 3, 5),
		],
	}

static func chart_94() -> Dictionary:
	# The prism must sit on the white beam, facing the east entry. Red leaves
	# north, is turned east and then south, and a flooded tide mirror turns it
	# west into the siphon. That red leaves north as blue. Blue leaves south
	# and dies on the waterline of an empty flooded cell. It does not enter
	# the siphon.
	return {
		"id": "94",
		"harbor": SIPHON,
		"title": "The Siphon Mark",
		"teach": "Move the prism from the side socket onto the line. Only the red port enters the siphon. That red leaves north as blue onto the blue dock. The blue port does not enter the siphon. The siphon does not split. Low water is the wrong tide. A well in the siphon cell carries red and misses the blue dock. A shutter keeps the arrival direction. A vane stops at the waterline.",
		"win": "The red port climbs north as blue.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Bd", 3, 0, "blue")],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hs", 4, 5),
		],
		"fixtures": [
			_fixture("Na", "mirror", 2, 1, 0),
			_fixture("Nb", "mirror", 4, 1, 90),
			_fixture("T", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_siphon("S", "Siphon", 3, 4),
		],
	}

static func chart_95() -> Dictionary:
	# Flood 2 covers the sluice. White falls through the stain, which is
	# clicked to red, and arrives traveling south. An east-facing sluice
	# keeps that red and sends it east. The tide mirror on that cell turns
	# the exit north onto the dry red dock. A north-facing sluice sends the
	# beam back up the column and misses the dock. Low water stops in the
	# dry gate, and the lower lamp wakes the south hull.
	return {
		"id": "95",
		"harbor": SLUICE,
		"title": "The East Sluice",
		"teach": "Tide index 1 floods the lowest two rows. Click the stain from blue to red and face the sluice east. Red enters traveling south and leaves east still red. The flooded glass turns that exit onto the red dock. A north-facing sluice sends it north and misses that dock. A siphon sends it north as blue. A well sends it north as red. A shutter keeps going south. While the row is dry the sluice stops, and the lower lamp wakes the hull.",
		"win": "Red leaves the east sluice and the dock takes it.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("Lw", 0, 5, "E", "white"),
		],
		"docks": [_dock("Rd", 4, 3, "red")],
		"boats": [_boat("Hb", 5, 5)],
		"fixtures": [
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 2, 0, 90),
			_stain("K", "Stain", 3, 3, 90, 0),
			_sluice("U", "Sluice", 3, 4, 0, 90),
		],
	}

static func chart_96() -> Dictionary:
	# The only phase floods the bottom two rows. Red arrives traveling west.
	# A south-facing sluice still leaves south as red. The flooded glass turns
	# that south exit onto the dry red dock. A north exit misses it.
	return {
		"id": "96",
		"harbor": SLUICE,
		"title": "Side Entry",
		"teach": "The only phase floods the lowest two rows. The beam arrives traveling west, already red. A south-facing sluice still leaves south as red, and the flooded glass carries that exit onto the red dock. The arrival direction does not pick the exit. A siphon leaves north as blue. A well leaves north as red. A north-facing sluice misses the dock. A shutter keeps going west.",
		"win": "The side entry leaves south as red.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "red")],
		"docks": [_dock("Rd", 1, 3, "red")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Ht", 0, 0),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("A", "tide_mirror", 2, 5, 0),
			_fixture("B", "tide_mirror", 1, 5, 90),
			_fixture("G14", "shutter", 1, 4, 0),
			_fixture("R", "tide_mirror", 0, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_sluice("U", "Sluice", 2, 4, 0, 180),
		],
	}

static func chart_97() -> Dictionary:
	# White through an east-facing sluice stays white and reaches the east
	# dock. A siphon keeps white but leaves north. A red stain fails the dock.
	return {
		"id": "97",
		"harbor": SLUICE,
		"title": "White Through",
		"teach": "Flood 2. White enters an east-facing sluice and leaves east still white onto the white dock. The sluice does not paint white into another color. A siphon keeps white but leaves north and misses the east dock. A well leaves north as white and misses that dock. A stain set to red fails the white dock. A shutter keeps the arrival direction.",
		"win": "White leaves east, still white.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("D", 4, 3, "white")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Ht", 1, 0),
		],
		"fixtures": [
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 2, 0, 90),
			_sluice("U", "Sluice", 3, 4, 0, 90),
		],
	}

static func chart_98() -> Dictionary:
	# Dry is the solution. The eastbound lamp stops in the sluice, short of
	# the route that would reach the east hull. The dock mirror sends another
	# beam south onto a dock on the bottom rows. Every dry facing stops the
	# eastbound beam, so each of them clears. Index 1 floods the sluice and
	# covers that dock: the dock beam dies on the waterline. East still wakes
	# the east hull. North still wakes the north hull.
	return {
		"id": "98",
		"harbor": SLUICE,
		"title": "Dry Stop",
		"teach": "The solution is low water, flood 0. The dry sluice stops an eastbound beam short of the east hull, and the dock mirror lights the white dock. Rotating the dry sluice still stops that beam. Index 1 floods the gate and covers the dock, so the flood fails. An east-facing sluice then sends the beam east onto the east hull. A north-facing sluice at that tide sends it north instead. Any color lights a hull. A dry siphon, a dry well, and a dry shutter stop that same beam and also clear. A head-on vane also stops it. A stain lets the dry beam pass and wakes the hull past the gate.",
		"win": "The dry sluice holds the hulls dark.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 3, 2, "E", "white"),
			_lantern("Lf", 0, 2, "E", "white"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 5, 4, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("He", 3, 3),
			_boat("Hp", 4, 4),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("F", "mirror", 1, 2, 90),
			_fixture("R", "tide_mirror", 1, 4, 90),
			_fixture("C", "tide_mirror", 3, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 5, 2, 0, 90),
			_sluice("U", "Sluice", 2, 4, 90, 0),
		],
	}

static func chart_99() -> Dictionary:
	# Flood 3. Red enters the south sluice and leaves north still red, then
	# enters the east-facing sluice and leaves east still red onto the dry dock.
	return {
		"id": "99",
		"harbor": SLUICE,
		"title": "Two Sluices",
		"teach": "Flood 3. Red enters a north-facing sluice, leaves north still red, enters an east-facing sluice, and leaves east still red onto the dry red dock. A siphon in the first cell leaves blue on the dock. A siphon in the second cell turns the kept red into blue and sends it north, missing the east dock. A well in the second cell sends red north and misses the east dock. A well in the first cell keeps the red and also clears. A north-facing sluice in the second cell misses the east dock.",
		"win": "Two sluices keep the red and land it east.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [3],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 6, 3, "W", "red")],
		"docks": [_dock("Rd", 4, 3, "red")],
		"boats": [_boat("Hn", 3, 0)],
		"fixtures": [
			_fixture("G54", "shutter", 5, 4, 0),
			_fixture("T55", "tide_mirror", 5, 5, 0),
			_fixture("G45", "shutter", 4, 5, 0),
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 5, 3, 90, 0),
			_sluice("U1", "South sluice", 3, 5, 90, 0),
			_sluice("U2", "East sluice", 3, 4, 0, 90),
		],
	}

static func chart_100() -> Dictionary:
	# Flood 2 covers the sluice and leaves the dock's row dry. Red leaves
	# east and the tide mirror lifts it onto that dock. Low water falls
	# through the dry tide mirror into the south hull, and the lower lamp
	# stops in the dry sluice.
	return {
		"id": "100",
		"harbor": SLUICE,
		"title": "Above the Gate",
		"teach": "Tide index 1, flood 2. The flood covers the sluice and leaves the dock on the drier row dry. An east-facing sluice keeps red on the east dock. A siphon turns that red blue and sends it north. Low water stops in the dry sluice and wakes the south hull. A north-facing sluice misses the east dock. A well sends the red north. A shutter keeps going east and also clears. A stain set to red also clears. A stain set to blue misses the red dock.",
		"win": "Red climbs out of the flood to the east.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 4, "W", "white"),
		],
		"docks": [_dock("Rd", 4, 3, "red")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 4, 90),
			_fixture("C", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_sluice("U", "Sluice", 3, 4, 0, 90),
		],
	}

static func chart_101() -> Dictionary:
	# Rows 7. Flood 2 covers y >= 5. The sluice is flooded and the dock one
	# column east, on the row above the flood, is dry. Flood 3 covers that dock.
	return {
		"id": "101",
		"harbor": SLUICE,
		"title": "The Held Sluice",
		"teach": "Tide index 1, flood 2, with the flood line at y >= 5. The sluice is flooded and the dock one column east, on the dry row above that water, is dry. An east-facing sluice keeps red on that dry dock. Index 0 stops on the dry sluice and wakes the south hull. Index 2 covers the dock, so the beam stops at the dock's waterline and the dock is not hit. A north-facing sluice at index 1 misses the east dock. A siphon sends the red north as blue. A well sends it north as red. A shutter keeps going east and also clears. A stain set to red also clears. A stain set to blue misses the red dock.",
		"win": "The middle mark holds the sluice.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 5, "W", "white"),
		],
		"docks": [_dock("Rd", 4, 4, "red")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Hs", 2, 6),
		],
		"fixtures": [
			_fixture("K", "stain", 2, 4, 0),
			_fixture("T", "tide_mirror", 2, 5, 90),
			_fixture("C", "tide_mirror", 4, 5, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_sluice("U", "Sluice", 3, 5, 0, 90),
		],
	}

static func chart_102() -> Dictionary:
	# The prism must sit on the white beam. Red is turned south, then east
	# into the sluice. That red leaves east still red. The tide mirror on the
	# east cell lifts it onto the dry red dock. Blue dies on an empty flooded
	# cell and never enters the sluice.
	return {
		"id": "102",
		"harbor": SLUICE,
		"title": "The Sluice Mark",
		"teach": "Tide index 1, flood 2. Move the prism from the side socket onto the line. Only the red port enters the east-facing sluice. That red leaves east still red onto the red dock. The blue port dies on an empty flooded cell and does not enter. A siphon in that cell sends red north as blue and misses the red dock. A well sends red north and misses the red dock. Low water is the wrong tide. The sluice does not split. A shutter keeps going east and also clears. A stain set to red also clears. A stain set to blue misses the red dock.",
		"win": "The red port leaves east, still red.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Rd", 6, 3, "red")],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hs", 4, 5),
		],
		"fixtures": [
			_fixture("Na", "mirror", 2, 1, 0),
			_fixture("Nb", "mirror", 4, 1, 90),
			_fixture("T", "tide_mirror", 4, 4, 90),
			_fixture("C", "tide_mirror", 6, 4, 0),
		],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_sluice("U", "Sluice", 5, 4, 0, 90),
		],
	}

static func chart_103() -> Dictionary:
	# Flood 2 covers the weir. White falls through the stain, which is clicked
	# to red, and arrives traveling south. An east-facing weir swaps that red
	# to blue and sends it east. The tide mirror lifts the exit onto the dry
	# blue dock. An east-facing sluice keeps the red and misses that dock.
	return {
		"id": "103",
		"harbor": WEIR,
		"title": "The East Weir",
		"teach": "Tide index 1 floods the lowest two rows. Click the stain from blue to red and face the weir east. Red arrives traveling south and leaves east as blue. The flooded glass lifts that exit onto the dry blue dock. An east-facing sluice leaves red and misses the blue dock. A north-facing weir sends it north as blue and misses. A siphon leaves north as blue. A well leaves north as red. A shutter keeps going south. Low water stops in the dry weir and lights the south hull.",
		"win": "Blue leaves the east weir and the dock takes it.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("Lw", 0, 5, "E", "white"),
		],
		"docks": [_dock("Bd", 4, 3, "blue")],
		"boats": [_boat("Hb", 5, 5)],
		"fixtures": [
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 2, 0, 90),
			_stain("K", "Stain", 3, 3, 90, 0),
			_weir("R", "Weir", 3, 4, 0, 90),
		],
	}

static func chart_104() -> Dictionary:
	# The only phase floods the bottom two rows. Red arrives traveling west.
	# A south-facing weir leaves south as blue. The flooded glass carries that
	# exit onto the dry blue dock. A sluice on the same facing leaves red.
	return {
		"id": "104",
		"harbor": WEIR,
		"title": "Side Entry",
		"teach": "The only phase floods the lowest two rows. The beam arrives traveling west, already red. A south-facing weir leaves south as blue, and the flooded glass carries that exit onto the dry blue dock. A sluice leaves south as red and misses. A siphon leaves north as blue and lights the north hull. A well leaves north as red. A shutter keeps going west. A north-facing weir misses the dock.",
		"win": "The side entry leaves south as blue.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 5, 3, "W", "red")],
		"docks": [_dock("Bd", 1, 3, "blue")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("Ht", 0, 0),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 4, 4, 0),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("A", "tide_mirror", 2, 5, 0),
			_fixture("B", "tide_mirror", 1, 5, 90),
			_fixture("G14", "shutter", 1, 4, 0),
			_fixture("R", "tide_mirror", 0, 4, 90),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 4, 3, 90, 0),
			_weir("R", "Weir", 2, 4, 0, 180),
		],
	}

static func chart_105() -> Dictionary:
	# White through an east-facing weir stays white and reaches the east dock.
	# An east-facing sluice keeps white on the same path and also clears.
	return {
		"id": "105",
		"harbor": WEIR,
		"title": "White Through",
		"teach": "Flood 2. White enters an east-facing weir and leaves east still white onto the white dock. The weir does not paint white into another color. A sluice also keeps white and also clears this chart. A siphon keeps white and leaves north, missing the dock. A well leaves north as white and misses. A stain set to red misses the white dock. A north-facing weir misses.",
		"win": "White leaves east, still white.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("D", 4, 3, "white")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Ht", 1, 0),
		],
		"fixtures": [
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 3, 2, 0, 90),
			_weir("R", "Weir", 3, 4, 0, 90),
		],
	}

static func chart_106() -> Dictionary:
	# Dry is the solution. The eastbound lamp stops in the weir, short of the
	# hull past the gate. Every dry facing stops that beam. Index 1 floods the
	# weir and the dock, so every flooded facing fails.
	return {
		"id": "106",
		"harbor": WEIR,
		"title": "Dry Stop",
		"teach": "Tide index 0, flood 0. The dry weir stops an eastbound beam short of the hull past the gate, and the dock mirror lights the white dock. All four dry facings clear. A dry sluice, a dry siphon, a dry well, a dry shutter, and a head-on west-facing vane also stop that dry beam and also clear. Index 1 floods the weir and covers the dock. An east-facing weir then sends the beam onto the east hull. A north-facing weir sends it north onto the north hull. South and west at that tide also fail, because the dock is under the waterline.",
		"win": "The dry weir holds the hulls dark.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 3, 2, "E", "white"),
			_lantern("Lf", 0, 2, "E", "white"),
			_lantern("Lw", 0, 4, "E", "white"),
		],
		"docks": [_dock("D", 5, 4, "white")],
		"boats": [
			_boat("Hn", 2, 0),
			_boat("He", 3, 3),
			_boat("Hp", 4, 4),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("F", "mirror", 1, 2, 90),
			_fixture("R", "tide_mirror", 1, 4, 90),
			_fixture("C", "tide_mirror", 3, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 5, 2, 0, 90),
			_weir("R", "Weir", 2, 4, 90, 0),
		],
	}

static func chart_107() -> Dictionary:
	# Flood 3. Red enters the north-facing weir and leaves north as blue, then
	# the east-facing weir swaps it back to red and sends it onto the dry dock.
	# A siphon in the first cell also leaves blue, so the second weir restores
	# red and that substitute clears. A well in the first cell keeps red, and
	# the second weir turns it blue, so that substitute misses.
	return {
		"id": "107",
		"harbor": WEIR,
		"title": "Two Weirs",
		"teach": "Flood 3. Red enters a north-facing weir, leaves north as blue, enters an east-facing weir, and leaves east as red onto the dry red dock. A sluice in the first cell leaves red, and the second weir turns that red blue, so the dock misses. A sluice in the second cell sends the blue east still blue and misses. A siphon in the second cell sends the beam north and misses. A well in the second cell sends it north and misses. A north-facing weir in the second cell misses the east dock. A siphon in the first cell also leaves blue, and the second weir turns that blue back to red, so that substitute also clears. A well in the first cell keeps the red, and the second weir turns it blue, so the dock misses.",
		"win": "Two weirs restore the red and land it east.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [3],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [_lantern("L", 6, 3, "W", "red")],
		"docks": [_dock("Rd", 4, 3, "red")],
		"boats": [_boat("Hn", 3, 0)],
		"fixtures": [
			_fixture("G54", "shutter", 5, 4, 0),
			_fixture("T55", "tide_mirror", 5, 5, 0),
			_fixture("G45", "shutter", 4, 5, 0),
			_fixture("E", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 5, 3, 90, 0),
			_weir("R1", "South weir", 3, 5, 90, 0),
			_weir("R2", "East weir", 3, 4, 0, 90),
		],
	}

static func chart_108() -> Dictionary:
	# Flood 2 covers the weir and leaves the dock's row dry. Red leaves east
	# as blue, and the tide mirror lifts it onto that dock. A blue stain on
	# the same cell also paints blue and also clears.
	return {
		"id": "108",
		"harbor": WEIR,
		"title": "Above the Gate",
		"teach": "Tide index 1, flood 2. The flood covers the weir and leaves the dock on the drier row dry. An east-facing weir turns red to blue on the east dock. A sluice keeps red and misses the blue dock. A siphon turns that red blue and sends it north. A well sends red north. Low water stops in the dry weir and wakes the south hull. A north-facing weir misses the east dock. A stain set to blue also clears. A stain set to red misses the blue dock.",
		"win": "Blue climbs out of the flood to the east.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 4, "W", "white"),
		],
		"docks": [_dock("Bd", 4, 3, "blue")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Hs", 2, 5),
		],
		"fixtures": [
			_fixture("T", "tide_mirror", 2, 4, 90),
			_fixture("C", "tide_mirror", 4, 4, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_weir("R", "Weir", 3, 4, 0, 90),
		],
	}

static func chart_109() -> Dictionary:
	# Rows 7. Flood 2 covers y >= 5. The weir is flooded and the dock one
	# column east, on the row above the flood, is dry. Flood 3 covers that dock.
	return {
		"id": "109",
		"harbor": WEIR,
		"title": "The Held Weir",
		"teach": "Tide index 1, flood 2, with the flood line at y >= 5. The weir is flooded. The dock one column east, on the dry row above that water, is dry. An east-facing weir turns red to blue on that dock. Index 0 stops on the dry weir and wakes the south hull. Index 2 covers the dock, so the beam stops at the dock's waterline and the dock is not hit. A north-facing weir at index 1 misses the east dock. A sluice keeps red and misses the blue dock. A siphon sends red north as blue. A well sends red north. A stain set to blue also clears. A stain set to red misses the blue dock.",
		"win": "The middle mark holds the weir.",
		"cols": 6,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "red"),
			_lantern("Lw", 5, 5, "W", "white"),
		],
		"docks": [_dock("Bd", 4, 4, "blue")],
		"boats": [
			_boat("Hn", 3, 0),
			_boat("Hs", 2, 6),
		],
		"fixtures": [
			_fixture("K", "stain", 2, 4, 0),
			_fixture("T", "tide_mirror", 2, 5, 90),
			_fixture("C", "tide_mirror", 4, 5, 0),
		],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_weir("R", "Weir", 3, 5, 0, 90),
		],
	}

static func chart_110() -> Dictionary:
	# The prism must sit on the white beam. Red is turned south, then east
	# into the weir. That red leaves east as blue. Blue dies on an empty
	# flooded cell. A blue stain on the weir cell also clears.
	return {
		"id": "110",
		"harbor": WEIR,
		"title": "The Weir Mark",
		"teach": "Tide index 1, flood 2. Move the prism from the side socket onto the line. Only the red port enters the east-facing weir, and that red leaves east as blue onto the blue dock. The blue port dies on an empty flooded cell. A sluice sends red east still red and misses. A siphon sends red north as blue and misses. A well sends red north and misses. Low water wakes the south hull. The side socket wakes the west hull. A stain set to blue also clears. A stain set to red misses the blue dock.",
		"win": "The red port leaves east as blue.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0, 2],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [_lantern("L", 0, 2, "E", "white")],
		"docks": [_dock("Bd", 6, 3, "blue")],
		"boats": [
			_boat("Hw", 6, 2),
			_boat("Hs", 4, 5),
		],
		"fixtures": [
			_fixture("Na", "mirror", 2, 1, 0),
			_fixture("Nb", "mirror", 4, 1, 90),
			_fixture("T", "tide_mirror", 4, 4, 90),
			_fixture("C", "tide_mirror", 6, 4, 0),
		],
		"pieces": [
			_prism("P", "Prism", [["side", 5, 0], ["line", 2, 2]], "side", 0, "line", 90),
			_weir("R", "Weir", 5, 4, 0, 90),
		],
	}

static func chart_111() -> Dictionary:
	# Tide index 0, flood 0. White travels east and blue travels south. Both
	# pass straight through the dry lintel onto the matching dock. A dry
	# shutter, weir, sluice, well, or siphon stops in that cell.
	return {
		"id": "111",
		"harbor": LINTEL,
		"title": "The Dry Lintel",
		"teach": "Tide index 0, flood 0. A beam passes straight through the dry lintel onto the matching dock. White stays white and blue stays blue. A shutter, a weir, a sluice, a well, or a siphon in that cell stops and misses the dock. A stain changes the color and misses the dock.",
		"win": "The dry lintel lets both colors pass straight.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("B", 3, 0, "S", "blue"),
			_lantern("T", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("W", 5, 2, "white"),
			_dock("Bd", 3, 4, "blue"),
		],
		"boats": [_boat("H", 2, 1)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 2, 5, 0, 90),
			_lintel("N", "Lintel", 3, 2),
		],
	}


static func chart_112() -> Dictionary:
	# Flood 2. The dock lamp never enters the lintel. The south lamp stops
	# on the lintel's waterline. A shutter there passes and wakes a hull.
	return {
		"id": "112",
		"harbor": LINTEL,
		"title": "The Wet Stop",
		"teach": "The lintel's row is flooded. The beam stops there and does not enter. The dock that must light is reached without entering that cell. A shutter in that cell passes and the chart fails.",
		"win": "The dock is lit, and the flooded lintel holds the beam.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("B", 0, 3, "E", "white"),
		],
		"docks": [_dock("W", 4, 0, "white")],
		"boats": [
			_boat("He", 5, 3),
			_boat("Hw", 6, 1),
			_boat("Hs", 6, 3),
		],
		"fixtures": [
			_fixture("F", "mirror", 2, 3, 90),
			_fixture("T", "tide_mirror", 2, 4, 90),
			_fixture("G", "shutter", 3, 4, 0),
			_fixture("E", "tide_mirror", 5, 4, 0),
			_fixture("S", "tide_mirror", 4, 5, 90),
			_fixture("Gs", "shutter", 5, 5, 0),
			_fixture("S2", "tide_mirror", 6, 5, 0),
			_fixture("Gn", "shutter", 6, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 4, 1, 90, 0),
			_lintel("N", "Lintel", 4, 4),
		],
	}


static func chart_113() -> Dictionary:
	# White and blue pass straight through one dry lintel. A stain paints
	# both and misses the dock that wanted the other color. Red is the same
	# pass: the rule test recolors the white lamp.
	return {
		"id": "113",
		"harbor": LINTEL,
		"title": "Color Kept",
		"teach": "The dry lintel keeps red, blue, and white. White and blue pass straight onto their docks. A stain in that cell changes the color and misses the dock.",
		"win": "Both colors come through unchanged.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("B", 4, 0, "S", "blue"),
			_lantern("T", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("W", 6, 3, "white"),
			_dock("Bd", 4, 6, "blue"),
		],
		"boats": [_boat("H", 2, 2)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 2, 6, 0, 90),
			_lintel("N", "Lintel", 4, 3),
		],
	}


static func chart_114() -> Dictionary:
	# Two straight passes. A mirror turns both aside. A vane can keep only
	# one direction, so the other dock goes dark.
	return {
		"id": "114",
		"harbor": LINTEL,
		"title": "No Turn",
		"teach": "The dry lintel does not change direction. White goes straight east and blue goes straight south. A mirror or a vane in that cell turns the beam and misses the dock straight ahead.",
		"win": "Both beams leave the lintel the way they entered.",
		"cols": 6,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("B", 3, 0, "S", "blue"),
			_lantern("T", 0, 1, "E", "white"),
		],
		"docks": [
			_dock("W", 5, 3, "white"),
			_dock("Bd", 3, 5, "blue"),
		],
		"boats": [_boat("H", 5, 2)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 1, 90, 0),
			_lintel("N", "Lintel", 3, 3),
		],
	}


static func chart_115() -> Dictionary:
	# Flood 2 covers y >= 4. The lintel is on that line. The dock is on a
	# dry row and is lit by the high lamp. A shutter would carry the low
	# beam onto a dry hull.
	return {
		"id": "115",
		"harbor": LINTEL,
		"title": "Above the Flood",
		"teach": "The flood covers the lintel and leaves the dock's row dry. The beam stops at the lintel. The dock is lit without entering that cell. A shutter would carry the beam onto a hull on the dry row, and that hull must stay dark.",
		"win": "The high dock is lit, and the flooded lintel stops the low beam.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("B", 0, 3, "E", "white"),
		],
		"docks": [_dock("W", 5, 0, "white")],
		"boats": [
			_boat("He", 4, 3),
			_boat("Hn", 3, 3),
			_boat("Hs", 5, 3),
		],
		"fixtures": [
			_fixture("F", "mirror", 1, 3, 90),
			_fixture("T", "tide_mirror", 1, 4, 90),
			_fixture("G", "shutter", 2, 4, 0),
			_fixture("Te", "tide_mirror", 4, 4, 0),
			_fixture("Ss", "tide_mirror", 3, 5, 90),
			_fixture("Gs", "shutter", 4, 5, 0),
			_fixture("S2", "tide_mirror", 5, 5, 0),
			_fixture("Gn", "shutter", 5, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 5, 1, 90, 0),
			_lintel("N", "Lintel", 3, 4),
		],
	}


static func chart_116() -> Dictionary:
	# Both lintels are dry. The eastbound beam passes through both. A weir
	# in the first cell stops because that row is dry.
	return {
		"id": "116",
		"harbor": LINTEL,
		"title": "Two Lintels",
		"teach": "Both lintels are dry. The beam passes straight through both onto the dock. A weir in the first cell stops, because that row is dry, and the chart fails.",
		"win": "The beam walks through both dry lintels.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 2, "E", "white"),
			_lantern("Ba", 2, 0, "S", "blue"),
			_lantern("Bb", 4, 0, "S", "blue"),
			_lantern("T", 0, 1, "E", "white"),
		],
		"docks": [
			_dock("W", 6, 2, "white"),
			_dock("Da", 2, 5, "blue"),
			_dock("Db", 4, 5, "blue"),
		],
		"boats": [_boat("H", 5, 0)],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 1, 0, 90),
			_lintel("N1", "First lintel", 2, 2),
			_lintel("N2", "Second lintel", 4, 2),
		],
	}


static func chart_117() -> Dictionary:
	# Rows 7. Index 1 floods y >= 5. The lintel is on that line. The dock
	# one column east sits on the dry row and is lit by the high lamp.
	return {
		"id": "117",
		"harbor": LINTEL,
		"title": "The Held Lintel",
		"teach": "Tide index 1, flood 2, with the flood line at y >= 5. The lintel is flooded. The dock one column ahead, on the dry row, is lit without entering the lintel. A shutter in that cell misses it and wakes the hull. Index 0 wakes the south hull. Index 2 covers the dock.",
		"win": "The middle mark holds the lintel and the dry dock.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 0, 4, "E", "white"),
			_lantern("Lt", 3, 3, "S", "white"),
			_lantern("Lb", 0, 6, "E", "white"),
			_lantern("Lm", 0, 0, "E", "white"),
		],
		"docks": [_dock("W", 4, 4, "white")],
		"boats": [
			_boat("Hs", 5, 4),
			_boat("Hb", 2, 6),
			_boat("Hm", 2, 1),
		],
		"fixtures": [
			_fixture("T1", "tide_mirror", 3, 6, 90),
			_fixture("G1", "shutter", 4, 6, 0),
			_fixture("T2", "tide_mirror", 5, 6, 0),
			_fixture("G2", "shutter", 5, 5, 0),
		],
		"pieces": [
			_mirror("M", "North mirror", 2, 0, 90, 0),
			_lintel("N", "Lintel", 3, 5),
		],
	}


static func chart_118() -> Dictionary:
	# The lintel and the shutter trade places. The shutter starts on the
	# line and stops the beam. On the line, the dry lintel passes straight.
	# Stacking both pieces on one cell does not clear.
	return {
		"id": "118",
		"harbor": LINTEL,
		"title": "The Lintel Mark",
		"teach": "Move the lintel from the side socket onto the line, and move the shutter off that line. Only the straight dry pass hits the dock. The socket it starts in does not. A shutter left on the line stops the beam.",
		"win": "The lintel stands on the line, and both colors pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 3, "E", "white"),
			_lantern("B", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("W", 6, 3, "white"),
			_dock("Bd", 3, 6, "blue"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_movable("N", "Lintel", "lintel", [["side", 5, 0], ["line", 3, 3]], "side", "line"),
			_movable("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 0]], "line", "side"),
		],
	}


static func chart_119() -> Dictionary:
	# Tide index 0, flood 0. White travels south through the dry mullion.
	# Blue travels east and stops on the edge. The dock catches only white,
	# so a vane that turns blue south runs on into the hull.
	return {
		"id": "119",
		"harbor": MULLION,
		"title": "The Dry Mullion",
		"teach": "Tide index 0, flood 0. A north-south beam passes straight through the dry mullion onto its dock, and an east-west beam stops. White stays white and blue stays blue. A lintel lets the east-west beam through and misses. A shutter, weir, sluice, well, siphon, stain, mirror, or vane in that cell also misses.",
		"win": "The dry mullion passes white south and stops blue.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 3, 0, "S", "white"),
			_lantern("B", 0, 2, "E", "blue"),
			_lantern("T", 0, 6, "E", "white"),
		],
		"docks": [_dock("Wd", 3, 4, "white", true)],
		"boats": [
			_boat("Hs", 3, 6),
			_boat("He", 6, 2),
			_boat("Hn", 2, 1),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 2, 6, 0, 90),
			_mullion("U", "Mullion", 3, 2),
		],
	}


static func chart_120() -> Dictionary:
	# Rows 7, flood 2, so y >= 5 is under water. The mullion is on that line.
	# The low beam arrives from the south, traveling north, and stops. The
	# high lamp lights the dock without entering the mullion.
	return {
		"id": "120",
		"harbor": MULLION,
		"title": "The Wet Stop",
		"teach": "The mullion's row is flooded. The north-south beam stops there and does not enter. The dock that must light is reached without entering that cell. A shutter in that cell passes and the chart fails. A flooded lintel, vane, or mirror still stops at the waterline and still clears. A south-facing weir or sluice retraces into the lamp and still clears.",
		"win": "The dock is lit, and the flooded mullion holds the northbound beam.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("H", 0, 1, "E", "white"),
			_lantern("L", 0, 4, "S", "white"),
		],
		"docks": [_dock("W", 4, 0, "white")],
		"boats": [
			_boat("Hn", 3, 4),
			_boat("He", 4, 4),
			_boat("Hw", 2, 4),
		],
		"fixtures": [
			_fixture("S0", "shutter", 0, 5, 0),
			_fixture("T0", "tide_mirror", 0, 6, 90),
			_fixture("S1", "shutter", 1, 6, 0),
			_fixture("S2", "shutter", 2, 6, 0),
			_fixture("T1", "tide_mirror", 3, 6, 0),
			_fixture("Te", "tide_mirror", 4, 5, 0),
			_fixture("Tw", "tide_mirror", 2, 5, 90),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 4, 1, 90, 0),
			_mullion("U", "Mullion", 3, 5),
		],
	}


static func chart_121() -> Dictionary:
	# White travels south and blue travels north through one dry mullion.
	# Each dock keeps its own color and lets the other color through, so the
	# two beams can cross. Red travels east and stops.
	return {
		"id": "121",
		"harbor": MULLION,
		"title": "Color Kept",
		"teach": "The dry mullion keeps red, blue, and white. The north-south beams pass straight onto their docks. The east-west beam stops. A stain changes the color and misses. A lintel lets the east-west beam through and misses. Each dock holds its own color and lets the other color through.",
		"win": "White and blue come through unchanged, and red stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 3, 0, "S", "white"),
			_lantern("B", 3, 6, "N", "blue"),
			_lantern("R", 0, 3, "E", "red"),
			_lantern("T", 0, 2, "E", "white"),
		],
		"docks": [
			_dock("Bd", 3, 1, "blue", true),
			_dock("Wd", 3, 5, "white", true),
		],
		"boats": [
			_boat("He", 6, 3),
			_boat("Hn", 5, 0),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 2, 0, 90),
			_mullion("U", "Mullion", 3, 3),
		],
	}


static func chart_122() -> Dictionary:
	# White goes straight south. Blue stops instead of turning. A mirror or a
	# vane swings a beam off the dock that the stop is holding.
	return {
		"id": "122",
		"harbor": MULLION,
		"title": "No Turn",
		"teach": "The dry mullion does not change direction. The north-south beam goes straight. The east-west beam stops instead of turning. A mirror or a vane in that cell turns a beam and misses the dock that depends on the stop. A lintel lets the east-west beam through and misses.",
		"win": "White goes straight, and blue stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 3, 1, "S", "white"),
			_lantern("B", 0, 3, "E", "blue"),
			_lantern("T", 0, 0, "E", "white"),
		],
		"docks": [
			_dock("Wd", 3, 5, "white", true),
			_dock("Kd", 6, 3, "dark", false, true),
		],
		"boats": [
			_boat("Hs", 3, 6),
			_boat("Hn", 5, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 0, 90, 0),
			_mullion("U", "Mullion", 3, 3),
		],
	}


static func chart_123() -> Dictionary:
	# Flood 2 covers y >= 4. The mullion is on that line. The dock is on a
	# dry row. A shutter would carry the low beam onto a dry hull.
	return {
		"id": "123",
		"harbor": MULLION,
		"title": "Beside the Flood",
		"teach": "The flood covers the mullion and leaves the dock's row dry. The beam stops at the mullion. The dock is lit without entering that cell. A shutter would carry the beam onto a hull on the dry row, and that hull must stay dark. A flooded lintel, vane, or mirror still stops at the waterline and still clears. A west-facing weir or sluice retraces into the lamp and still clears.",
		"win": "The high dock is lit, and the flooded mullion stops the low beam.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("B", 0, 3, "E", "white"),
		],
		"docks": [_dock("W", 5, 0, "white")],
		"boats": [
			_boat("He", 4, 3),
			_boat("Hn", 3, 3),
			_boat("Hs", 5, 3),
		],
		"fixtures": [
			_fixture("F", "mirror", 1, 3, 90),
			_fixture("T", "tide_mirror", 1, 4, 90),
			_fixture("G", "shutter", 2, 4, 0),
			_fixture("Te", "tide_mirror", 4, 4, 0),
			_fixture("Ss", "tide_mirror", 3, 5, 90),
			_fixture("Gs", "shutter", 4, 5, 0),
			_fixture("S2", "tide_mirror", 5, 5, 0),
			_fixture("Gn", "shutter", 5, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 5, 1, 90, 0),
			_mullion("U", "Mullion", 3, 4),
		],
	}


static func chart_124() -> Dictionary:
	# Both mullions are dry and share a column. White passes south through
	# both. Blue stops on the first row and red stops on the second.
	return {
		"id": "124",
		"harbor": MULLION,
		"title": "Two Mullions",
		"teach": "Both mullions are dry. The north-south beam passes straight through both onto the dock. An east-west beam stops at the first mullion. A lintel in the first cell lets that east-west beam through and the chart fails. A weir in the first cell also fails, because that row is dry.",
		"win": "White walks through both dry mullions, and the cross beams stop.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 3, 0, "S", "white"),
			_lantern("B", 0, 2, "E", "blue"),
			_lantern("R", 0, 4, "E", "red"),
			_lantern("T", 0, 1, "E", "white"),
		],
		"docks": [_dock("Wd", 3, 5, "white", true)],
		"boats": [
			_boat("Hs", 3, 6),
			_boat("He", 6, 2),
			_boat("Hr", 6, 4),
			_boat("Hn", 5, 0),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 1, 0, 90),
			_mullion("U1", "First mullion", 3, 2),
			_mullion("U2", "Second mullion", 3, 4),
		],
	}


static func chart_125() -> Dictionary:
	# Rows 7. Index 1 floods y >= 5. The mullion is on that line. The lit
	# dock is on the dry row. A shutter carries the south beam onto the dock
	# that has to stay dark.
	return {
		"id": "125",
		"harbor": MULLION,
		"title": "The Held Mullion",
		"teach": "The mullion's row is flooded. The beam stops. The dock that must stay dark is the one a shutter would light. A shutter fails. A flooded lintel, vane, or mirror still stops at the waterline and still clears. A well, a siphon, or a weir or sluice facing north, east, or west retraces into the lamp or stops in empty water, and still clears. Tide index 1, flood 2, with the flood line at y >= 5. The dock one column ahead, on the dry row, is lit without entering the mullion. Index 0 wakes the south hull. Index 2 covers the lit dock.",
		"win": "The middle mark holds the mullion, the lit dock, and the dark dock.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 0, 4, "E", "white"),
			_lantern("Lt", 3, 3, "S", "white"),
			_lantern("Lb", 0, 6, "E", "white"),
			_lantern("Lm", 0, 0, "E", "white"),
		],
		"docks": [
			_dock("W", 4, 4, "white"),
			_dock("Kd", 5, 4, "dark", false, true),
		],
		"boats": [
			_boat("Hb", 2, 6),
			_boat("Hm", 2, 1),
		],
		"fixtures": [
			_fixture("T1", "tide_mirror", 3, 6, 90),
			_fixture("G1", "shutter", 4, 6, 0),
			_fixture("T2", "tide_mirror", 5, 6, 0),
			_fixture("G2", "shutter", 5, 5, 0),
		],
		"pieces": [
			_mirror("M", "North mirror", 2, 0, 90, 0),
			_mullion("U", "Mullion", 3, 5),
		],
	}


static func chart_126() -> Dictionary:
	# The mullion and the shutter trade places. On the line, the dry mullion
	# passes south and stops east. The dark dock is the east landing.
	return {
		"id": "126",
		"harbor": MULLION,
		"title": "The Mullion Mark",
		"teach": "One dry mullion, two docks. Move the mullion from the side socket onto the line, and move the shutter off that line. The solved socket passes the north-south beam onto one dock and stops the east-west beam so the other dock stays dark. The side socket misses both docks. Stacking both pieces on one cell does not clear. A lintel in the solved cell lets the east-west beam through and misses.",
		"win": "The mullion stands on the line. One dock is lit and the other stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 3, 0, "S", "white"),
			_lantern("B", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Wd", 3, 5, "white", true),
			_dock("Kd", 6, 3, "dark", false, true),
		],
		"boats": [_boat("Hs", 3, 6)],
		"fixtures": [],
		"pieces": [
			_movable("U", "Mullion", "mullion", [["side", 5, 1], ["line", 3, 3]], "side", "line"),
			_movable("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 1]], "line", "side"),
		],
	}


static func chart_127() -> Dictionary:
	# Tide index 0, flood 0. White travels west through the dry transom.
	# Blue travels south and stops on the edge. The dock catches only white,
	# so a vane that turns blue west runs on into the hull.
	return {
		"id": "127",
		"harbor": TRANSOM,
		"title": "The Dry Transom",
		"teach": "Tide index 0, flood 0. An east-west beam passes straight through the dry transom onto its dock, and a north-south beam stops. White stays white and blue stays blue. A mullion lets the north-south beam through and misses. A lintel does too. A shutter, weir, sluice, well, siphon, stain, mirror, or vane in that cell also misses.",
		"win": "The dry transom passes white west and stops blue.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 6, 3, "W", "white"),
			_lantern("B", 4, 0, "S", "blue"),
			_lantern("T", 0, 0, "S", "white"),
		],
		"docks": [_dock("Wd", 2, 3, "white", true)],
		"boats": [
			_boat("Hs", 4, 6),
			_boat("Ht", 5, 2),
			_boat("Hb", 0, 3),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 0, 2, 90, 0),
			_transom("O", "Transom", 4, 3),
		],
	}


static func chart_128() -> Dictionary:
	# Rows 7, flood 2, so y >= 5 is under water. The transom is on the bottom
	# row. The low beam arrives from the west, traveling east, and stops.
	# The high lamp lights the dock without entering the transom.
	return {
		"id": "128",
		"harbor": TRANSOM,
		"title": "The Wet Stop",
		"teach": "The transom's row is flooded. The east-west beam stops there and does not enter. The dock that must light is reached without entering that cell. A shutter in that cell passes and the chart fails. A flooded mullion, lintel, vane, or mirror still stops at the waterline and still clears. A well, a siphon, or a weir or sluice facing north, south, or west retraces into the lamp, leaves the board, or stops in empty water, and still clears.",
		"win": "The dock is lit, and the flooded transom holds the eastbound beam.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("H", 0, 1, "E", "white"),
			_lantern("L", 0, 4, "S", "white"),
		],
		"docks": [_dock("W", 4, 0, "white")],
		"boats": [_boat("He", 4, 4)],
		"fixtures": [
			_fixture("G0", "shutter", 0, 5, 0),
			_fixture("T0", "tide_mirror", 0, 6, 90),
			_fixture("G1", "shutter", 1, 6, 0),
			_fixture("G2", "shutter", 2, 6, 0),
			_fixture("Te", "tide_mirror", 4, 6, 0),
			_fixture("Gs", "shutter", 4, 5, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 4, 1, 90, 0),
			_transom("O", "Transom", 3, 6),
		],
	}


static func chart_129() -> Dictionary:
	# White travels west and blue travels east through one dry transom.
	# Each dock keeps its own color and lets the other color through, so the
	# two beams can cross. Red travels south and stops.
	return {
		"id": "129",
		"harbor": TRANSOM,
		"title": "Color Kept",
		"teach": "The dry transom keeps red, blue, and white. The east-west beams pass straight onto their docks. The north-south beam stops. A stain changes the color and misses. A mullion and a lintel let the north-south beam through and miss. Each dock holds its own color and lets the other color through.",
		"win": "White and blue come through unchanged, and red stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 6, 3, "W", "white"),
			_lantern("B", 0, 3, "E", "blue"),
			_lantern("R", 3, 0, "S", "red"),
			_lantern("T", 4, 0, "S", "white"),
		],
		"docks": [
			_dock("Bd", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "white", true),
		],
		"boats": [
			_boat("Hs", 3, 6),
			_boat("Ht", 6, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 4, 5, 90, 0),
			_transom("O", "Transom", 3, 3),
		],
	}


static func chart_130() -> Dictionary:
	# White goes straight west. Blue stops instead of turning. A mirror or a
	# vane swings a beam off the dock that the stop is holding.
	return {
		"id": "130",
		"harbor": TRANSOM,
		"title": "No Turn",
		"teach": "The dry transom does not change direction. The east-west beam goes straight. The north-south beam stops instead of turning. A mirror or a vane in that cell turns a beam and misses the dock that depends on the stop. A mullion and a lintel let the north-south beam through and miss.",
		"win": "White goes straight, and blue stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 5, 3, "W", "white"),
			_lantern("B", 3, 0, "S", "blue"),
			_lantern("T", 6, 0, "S", "white"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Kd", 3, 6, "dark", false, true),
		],
		"boats": [
			_boat("Hb", 0, 3),
			_boat("Ht", 0, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 6, 5, 0, 90),
			_transom("O", "Transom", 3, 3),
		],
	}


static func chart_131() -> Dictionary:
	# Flood 2 covers y >= 4. The transom is on that line. The dock is on a
	# dry row. The low beam arrives from the west. A shutter would carry it
	# onto a dry hull.
	return {
		"id": "131",
		"harbor": TRANSOM,
		"title": "Beside the Flood",
		"teach": "The flood covers the transom and leaves the dock's row dry. The beam stops at the transom. The dock is lit without entering that cell. A shutter would carry the beam onto a hull on the dry row, and that hull must stay dark. A flooded mullion, lintel, vane, or mirror still stops at the waterline and still clears. A west-facing weir or sluice retraces into the lamp and still clears.",
		"win": "The high dock is lit, and the flooded transom stops the low beam.",
		"cols": 7,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("L", 0, 1, "E", "white"),
			_lantern("B", 0, 3, "E", "white"),
		],
		"docks": [_dock("W", 5, 0, "white")],
		"boats": [
			_boat("He", 4, 3),
			_boat("Hn", 3, 3),
			_boat("Hs", 5, 3),
		],
		"fixtures": [
			_fixture("F", "mirror", 1, 3, 90),
			_fixture("T", "tide_mirror", 1, 4, 90),
			_fixture("G", "shutter", 2, 4, 0),
			_fixture("Te", "tide_mirror", 4, 4, 0),
			_fixture("Ss", "tide_mirror", 3, 5, 90),
			_fixture("Gs", "shutter", 4, 5, 0),
			_fixture("S2", "tide_mirror", 5, 5, 0),
			_fixture("Gn", "shutter", 5, 4, 0),
		],
		"pieces": [
			_mirror("M", "Dock mirror", 5, 1, 90, 0),
			_transom("O", "Transom", 3, 4),
		],
	}


static func chart_132() -> Dictionary:
	# Both transoms are dry and share a row. White passes west through both.
	# Blue stops on the first transom and red stops on the second.
	return {
		"id": "132",
		"harbor": TRANSOM,
		"title": "Two Transoms",
		"teach": "Both transoms are dry. The east-west beam passes straight through both onto the dock. A north-south beam stops at the first transom. A mullion or a lintel in the first cell lets that north-south beam through and the chart fails. A weir in the first cell also fails, because that row is dry.",
		"win": "White walks through both dry transoms, and the cross beams stop.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 6, 3, "W", "white"),
			_lantern("B", 4, 0, "S", "blue"),
			_lantern("R", 2, 0, "S", "red"),
			_lantern("T", 5, 0, "S", "white"),
		],
		"docks": [_dock("Wd", 1, 3, "white", true)],
		"boats": [
			_boat("Hs", 4, 6),
			_boat("Hr", 2, 6),
			_boat("Hb", 0, 3),
			_boat("Ht", 6, 5),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Side mirror", 5, 5, 90, 0),
			_transom("O1", "First transom", 4, 3),
			_transom("O2", "Second transom", 2, 3),
		],
	}


static func chart_133() -> Dictionary:
	# Rows 7. Index 1 floods y >= 5. The transom is on that line. The lit
	# dock is on the dry row. A shutter carries the south beam onto the dock
	# that has to stay dark.
	return {
		"id": "133",
		"harbor": TRANSOM,
		"title": "The Held Transom",
		"teach": "The transom's row is flooded. The beam stops. The dock that must stay dark is the one a shutter would light. A shutter fails. A flooded mullion, lintel, vane, or mirror still stops at the waterline and still clears. A well, a siphon, or a weir or sluice facing north, east, or west retraces into the lamp or stops in empty water, and still clears. Tide index 1, flood 2, with the flood line at y >= 5. The dock on the dry row is lit without entering the transom. Index 0 wakes the south hull. Index 2 covers the lit dock.",
		"win": "The middle mark holds the transom, the lit dock, and the dark dock.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 2, 3],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ld", 0, 4, "E", "white"),
			_lantern("Lt", 3, 3, "S", "white"),
			_lantern("Lb", 0, 6, "E", "white"),
			_lantern("Lm", 0, 0, "E", "white"),
		],
		"docks": [
			_dock("W", 4, 4, "white"),
			_dock("Kd", 5, 4, "dark", false, true),
		],
		"boats": [
			_boat("Hb", 2, 6),
			_boat("Hm", 2, 1),
		],
		"fixtures": [
			_fixture("T1", "tide_mirror", 3, 6, 90),
			_fixture("G1", "shutter", 4, 6, 0),
			_fixture("T2", "tide_mirror", 5, 6, 0),
			_fixture("G2", "shutter", 5, 5, 0),
		],
		"pieces": [
			_mirror("M", "North mirror", 2, 0, 90, 0),
			_transom("O", "Transom", 3, 5),
		],
	}


static func chart_134() -> Dictionary:
	# The transom and the shutter trade places. On the line, the dry transom
	# passes west and stops south. The dark dock is the south landing.
	return {
		"id": "134",
		"harbor": TRANSOM,
		"title": "The Transom Mark",
		"teach": "One dry transom, two docks. Move the transom from the side socket onto the line, and move the shutter off that line. The solved socket passes the east-west beam onto one dock and stops the north-south beam so the other dock stays dark. The side socket misses both docks. Stacking both pieces on one cell does not clear. A mullion or a lintel in the solved cell lets the north-south beam through and misses.",
		"win": "The transom stands on the line. One dock is lit and the other stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 6, 3, "W", "white"),
			_lantern("B", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Kd", 3, 6, "dark", false, true),
		],
		"boats": [_boat("Hb", 0, 3)],
		"fixtures": [],
		"pieces": [
			_movable("O", "Transom", "transom", [["side", 5, 5], ["line", 3, 3]], "side", "line"),
			_movable("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side"),
		],
	}


static func chart_135() -> Dictionary:
	# Tide index 0, flood 0. The casement faces east. White travels east
	# through it. Blue travels west and stops on the edge. Red from the north
	# stops, so a vane that turns that flank east lights the red mark.
	return {
		"id": "135",
		"harbor": CASEMENT,
		"title": "The Dry Casement",
		"teach": "Tide index 0, flood 0. The casement faces east. An eastbound beam passes straight through onto its dock. A westbound beam stops. White stays white and blue stays blue. A transom lets the westbound beam through and misses. A mullion stops the eastbound beam. A lintel lets both through, and the extra hit misses. A shutter, weir, sluice, well, siphon, stain, mirror, or vane in that cell also misses.",
		"win": "The dry casement passes white east and stops blue.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 2, 0, "S", "white"),
			_lantern("B", 7, 3, "W", "blue"),
			_lantern("R", 3, 1, "S", "red"),
		],
		"docks": [
			_dock("Wd", 5, 3, "white", true),
			_dock("Kb", 2, 2, "blue", true, true),
			_dock("Kr", 6, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_casement("C", "Casement", 3, 3, 0, 90),
		],
	}


static func chart_136() -> Dictionary:
	# The chart opens under water, where every beam stops outside the cell.
	# The solution lowers the tide. Dry, only the east facing passes. Facing
	# west sends the opposite beam onto the blue mark. A transom does that
	# even when the casement would have stopped it.
	return {
		"id": "136",
		"harbor": CASEMENT,
		"title": "The Wet Stop",
		"teach": "The casement opens under water, so every beam stops outside the cell. Lower the tide. Dry, it faces east and only that beam passes onto the dock. A dry casement facing west passes the westbound beam onto the wrong dock. Flooding the row again stops every beam, and the dock goes dark. A transom, a mullion, and a lintel are also shut under water. On this same board at the dry tide, only the facing beam passes, and a transom also passes the opposite beam and misses. A mullion stops the eastbound beam. A lintel lets both through.",
		"win": "The tide is low. The casement faces east, and only that beam reaches the dock.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 2],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 0, 5, "E", "white"),
			_lantern("B", 7, 5, "W", "blue"),
			_lantern("R", 3, 4, "S", "red"),
		],
		"docks": [
			_dock("Wd", 5, 5, "white", true),
			_dock("Kb", 1, 5, "blue", true, true),
			_dock("Kr", 6, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_casement("C", "Casement", 3, 5, 0, 90),
		],
	}


static func chart_137() -> Dictionary:
	# White travels east and stays white. The book tests recolor the same pass
	# to red and to blue. A stain paints the pass and misses.
	return {
		"id": "137",
		"harbor": CASEMENT,
		"title": "Color Kept",
		"teach": "The facing pass does not recolor. Red stays red, blue stays blue, and white stays white. The eastbound beam passes straight onto its dock. The westbound beam stops. A stain in that cell recolors and misses. A transom lets the westbound beam through and misses. A mullion stops the eastbound beam. A lintel lets both through.",
		"win": "The color that enters the casement is the color that leaves it.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 2, 0, "S", "white"),
			_lantern("B", 7, 3, "W", "blue"),
			_lantern("R", 3, 1, "S", "red"),
		],
		"docks": [
			_dock("Wd", 5, 3, "white", true),
			_dock("Kb", 2, 2, "blue", true, true),
			_dock("Kr", 6, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_casement("C", "Casement", 3, 3, 180, 90),
		],
	}


static func chart_138() -> Dictionary:
	# White goes straight east. It does not turn. A vane, a mirror, or a prism
	# swings it off the dock. The westbound beam stops instead of passing.
	return {
		"id": "138",
		"harbor": CASEMENT,
		"title": "No Turn",
		"teach": "The facing pass does not turn. The eastbound beam goes straight onto its dock. The westbound beam stops. A vane, a mirror, or a prism in that cell turns and misses. A transom passes the opposite direction as well and misses. A mullion stops the eastbound beam. A lintel lets both through.",
		"win": "White goes straight east, and blue stops.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 2, 0, "S", "white"),
			_lantern("B", 7, 3, "W", "blue"),
			_lantern("R", 3, 1, "S", "red"),
		],
		"docks": [
			_dock("Wd", 5, 3, "white", true),
			_dock("Kb", 2, 2, "blue", true, true),
			_dock("Kr", 6, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_casement("C", "Casement", 3, 3, 270, 90),
		],
	}


static func chart_139() -> Dictionary:
	# Flood 2 covers y >= 4. The casement stays on the dry row above it.
	# East passes. West stops. A southbound beam from the dry row stops at
	# the flooded row's waterline.
	return {
		"id": "139",
		"harbor": CASEMENT,
		"title": "Beside the Flood",
		"teach": "The casement's own row is dry and the neighboring row is flooded. The facing beam passes. A beam from the flooded row still stops at the waterline and does not enter that cell. A transom on the dry row lets the opposite beam through and misses. A mullion stops the eastbound beam. A lintel lets both through.",
		"win": "The eastbound beam passes on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 0, 3, "E", "white"),
			_lantern("B", 7, 3, "W", "blue"),
			_lantern("R", 3, 1, "S", "red"),
			_lantern("F", 6, 2, "S", "white"),
		],
		"docks": [
			_dock("Wd", 4, 3, "white", true),
			_dock("Kb", 1, 3, "blue", true, true),
			_dock("Kr", 5, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_casement("C", "Casement", 3, 3, 0, 90),
		],
	}


static func chart_140() -> Dictionary:
	# One casement faces east and one faces north. Each passes only its own
	# facing. The opposite of each is held by a dark mark.
	return {
		"id": "140",
		"harbor": CASEMENT,
		"title": "Two Casements",
		"teach": "One casement faces east and one faces north. Each passes only its own facing. A transom passes the eastbound beam and stops the northbound beam, so one dock misses. A mullion does the opposite. A lintel passes both and also passes the two opposite beams, so the extra hits miss.",
		"win": "East stays east and north stays north. Each opposite beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("We", 0, 5, "E", "white"),
			_lantern("Bw", 6, 5, "W", "blue"),
			_lantern("Re", 3, 3, "S", "red"),
			_lantern("Wn", 2, 6, "N", "white"),
			_lantern("Bs", 2, 0, "S", "blue"),
			_lantern("Rn", 4, 4, "W", "red"),
		],
		"docks": [
			_dock("Wd", 4, 5, "white", true),
			_dock("Nd", 2, 2, "white", true),
			_dock("Kb", 1, 5, "blue", true, true),
			_dock("Kn", 2, 5, "blue", true, true),
			_dock("Kr", 5, 5, "red", true, true),
			_dock("Kf", 2, 1, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_casement("E", "East casement", 3, 5, 0, 90),
			_casement("N", "North casement", 2, 4, 90, 0),
		],
	}


static func chart_141() -> Dictionary:
	# Three tide marks, like The Held Transom. The middle mark leaves the
	# casement's row dry, so the facing pass can land. Low water wakes the
	# south hull. High water covers the casement.
	return {
		"id": "141",
		"harbor": CASEMENT,
		"title": "The Held Casement",
		"teach": "Place the tide on the middle mark and turn the casement to the east facing. The beam passes only that way. Low water wakes the south hull. High water covers the casement and the dock goes dark. A transom in that cell passes the opposite direction and misses. A mullion misses the facing axis. A lintel lets the opposite beam through.",
		"win": "The middle mark holds the east casement. White passes and blue stops.",
		"cols": 9,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 2, 1, "S", "white"),
			_lantern("B", 8, 3, "W", "blue"),
			_lantern("R", 4, 1, "S", "red"),
			_lantern("Lb", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Wd", 6, 3, "white", true),
			_dock("Kb", 2, 2, "blue", true, true),
			_dock("Kr", 7, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 2, 6),
		],
		"fixtures": [],
		"pieces": [
			_mirror("M", "Feed mirror", 2, 3, 0, 90),
			_casement("C", "Casement", 4, 3, 0, 90),
		],
	}


static func chart_142() -> Dictionary:
	# The casement and the shutter trade places, as on The Transom Mark.
	# On the line the casement faces west. Only that beam counts. The
	# eastbound beam must not, and a transom lets it through.
	return {
		"id": "142",
		"harbor": CASEMENT,
		"title": "The Casement Mark",
		"teach": "One dry casement, two sockets. Move the casement from the side socket onto the line, turn it to face west, and move the shutter off that line. The mark is satisfied only by the facing beam. The opposite beam must not count. The side socket misses both docks. Stacking both pieces on one cell does not clear. A transom lets that opposite beam in and misses. A mullion stops the facing beam. A lintel lets the opposite beam through.",
		"win": "The casement stands on the line, facing west. One dock is lit and the others stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("W", 6, 3, "W", "white"),
			_lantern("Be", 0, 3, "E", "blue"),
			_lantern("R", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Wd", 2, 3, "white", true),
			_dock("Kt", 1, 3, "red", true, true),
			_dock("Ke", 5, 3, "blue", true, true),
			_dock("Kd", 3, 6, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("C", "Casement", "casement", [["side", 5, 5], ["line", 3, 3]], "side", "line", 0, 270),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_143() -> Dictionary:
	# Tide index 0, flood 0. A north jamb passes the outbound beam and the
	# return. The chart opens on the east-west axis, which stops both.
	return {
		"id": "143",
		"harbor": JAMB,
		"title": "The Dry Jamb",
		"teach": "Tide index 0, flood 0. A dry north jamb passes both the outbound beam and the return. White stays white and blue stays blue. A casement in that cell refuses the return. A transom stops both north-south beams and lets the east-west beam through. A lintel lets the east-west beam through. A shutter, weir, sluice, well, siphon, stain, mirror, or vane in that cell also misses.",
		"win": "The dry north jamb passes the outbound beam and the return.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ws", 3, 6, "N", "white"),
			_lantern("Bn", 3, 0, "S", "blue"),
			_lantern("Re", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Bd", 3, 5, "blue", true),
			_dock("Ke", 6, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 3, 3, 90, 0),
		],
	}


static func chart_144() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and the north-south axis passes
	# both ways.
	return {
		"id": "144",
		"harbor": JAMB,
		"title": "The Wet Stop",
		"teach": "The jamb opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the north-south axis passes both ways. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the return. A transom lets the east-west beam through.",
		"win": "The tide is low. The jamb passes both ways, and the east-west beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ws", 3, 1, "S", "white"),
			_lantern("Bn", 3, 6, "N", "blue"),
			_lantern("Re", 0, 4, "E", "red"),
		],
		"docks": [
			_dock("Bd", 3, 2, "blue", true),
			_dock("Wd", 3, 5, "white", true),
			_dock("Ke", 6, 4, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 3, 4, 90, 0),
		],
	}


static func chart_145() -> Dictionary:
	# Red goes north and stays red. Blue goes south and stays blue. A stain
	# paints both passes the same color.
	return {
		"id": "145",
		"harbor": JAMB,
		"title": "Color Kept",
		"teach": "The dry jamb keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the return. A transom lets the east-west beam through. A lintel lets that beam through.",
		"win": "The color that enters the jamb is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 6, "N", "red"),
			_lantern("Bn", 3, 0, "S", "blue"),
			_lantern("Re", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Rd", 3, 1, "red", true),
			_dock("Bd", 3, 5, "blue", true),
			_dock("Ke", 6, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 3, 3, 270, 0),
		],
	}


static func chart_146() -> Dictionary:
	# White goes straight north. Blue goes straight south. Neither beam turns.
	return {
		"id": "146",
		"harbor": JAMB,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the return. A transom lets the east-west beam through.",
		"win": "White goes straight north, and blue goes straight south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ws", 3, 6, "N", "white"),
			_lantern("Bn", 3, 0, "S", "blue"),
			_lantern("Re", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Bd", 3, 5, "blue", true),
			_dock("Ke", 6, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 3, 3, 90, 0),
		],
	}


static func chart_147() -> Dictionary:
	# Flood 2 covers y >= 4. The jamb stays on the dry row and opens east-west.
	# A separate beam stops at the flooded row's waterline.
	return {
		"id": "147",
		"harbor": JAMB,
		"title": "Beside the Flood",
		"teach": "The jamb's own row is dry, so both east and west pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion stops the east-west beam. A casement refuses the return. A lintel lets the north-south beam through.",
		"win": "Both east and west pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("We", 0, 2, "E", "white"),
			_lantern("Bw", 7, 2, "W", "blue"),
			_lantern("Rs", 3, 0, "S", "red"),
			_lantern("F", 6, 3, "S", "white"),
		],
		"docks": [
			_dock("Wd", 5, 2, "white", true),
			_dock("Bd", 1, 2, "blue", true),
			_dock("Kd", 3, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 3, 2, 0, 90),
		],
	}


static func chart_148() -> Dictionary:
	# One jamb opens east-west and one opens north-south. Each axis is required
	# in both directions, and each blocked axis hits a dark mark.
	return {
		"id": "148",
		"harbor": JAMB,
		"title": "Two Jambs",
		"teach": "One jamb is open on the north-south axis and one on the east-west axis. Swapping their axes fails. A mullion cannot take the east-west seat. A transom cannot take the north-south seat. A casement refuses the return. A lintel passes the blocked axis.",
		"win": "East-west stays east-west and north-south stays north-south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("We", 0, 5, "E", "white"),
			_lantern("Bw", 6, 5, "W", "blue"),
			_lantern("Wn", 2, 6, "N", "white"),
			_lantern("Bs", 2, 0, "S", "blue"),
			_lantern("Rn", 3, 6, "N", "red"),
			_lantern("Re", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Wd", 5, 5, "white", true),
			_dock("Bd", 1, 5, "blue", true),
			_dock("Nd", 2, 1, "white", true),
			_dock("Sd", 2, 4, "blue", true),
			_dock("Kd", 3, 1, "dark", false, true),
			_dock("Ke", 6, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_jamb("E", "East jamb", 3, 5, 0, 90),
			_jamb("N", "North jamb", 2, 3, 90, 0),
		],
	}


static func chart_149() -> Dictionary:
	# Three tide marks. The middle mark leaves the jamb dry on the north-south
	# axis. The chart starts on the east-west axis. Low water wakes the hull.
	# High water covers the jamb.
	return {
		"id": "149",
		"harbor": JAMB,
		"title": "The Held Jamb",
		"teach": "The held facing is part of the solution. The chart starts on the other axis. Place the tide on the middle mark and open the north-south axis. Low water wakes the south hull. High water covers the jamb and the beam stops at the waterline. A casement refuses the return. A transom lets the east-west beam through. A lintel lets that beam through.",
		"win": "The middle mark holds the north-south jamb. Both directions pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Bn", 4, 0, "S", "blue"),
			_lantern("Wn", 4, 5, "N", "white"),
			_lantern("Re", 0, 3, "E", "red"),
			_lantern("Hl", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Wd", 4, 1, "white", true),
			_dock("Bd", 4, 4, "blue", true),
			_dock("Ke", 7, 3, "dark", false, true),
		],
		"boats": [
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_jamb("J", "Jamb", 4, 3, 90, 0),
		],
	}


static func chart_150() -> Dictionary:
	# The jamb and the shutter trade places. On the line the jamb opens
	# north-south. Both directions count. The east-west beam must not.
	return {
		"id": "150",
		"harbor": JAMB,
		"title": "The Jamb Mark",
		"teach": "Move the jamb from the side socket onto the line and open the north-south axis. The mark is satisfied only by that open axis. Both the outbound beam and the return pass. The east-west beam must not count. A casement refuses the return. A transom stops the north-south beams and lets the east-west beam through. A lintel lets the east-west beam through. A mullion passes this same axis, and it fails on an east-west seat.",
		"win": "The jamb stands on the line, open north and south. Both docks are lit and the cross beam stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Bn", 3, 0, "S", "blue"),
			_lantern("Re", 0, 3, "E", "red"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Bd", 3, 5, "blue", true),
			_dock("Ke", 6, 3, "dark", false, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("J", "Jamb", "jamb", [["side", 5, 5], ["line", 3, 3]], "side", "line", 90, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_151() -> Dictionary:
	# Tide index 0, flood 0. A north astragal passes north and east. The chart
	# opens on the other pair, south and west, which refuses both.
	return {
		"id": "151",
		"harbor": ASTRAGAL,
		"title": "The Dry Astragal",
		"teach": "Tide index 0, flood 0. A dry north astragal passes both the northbound beam and the eastbound beam. White stays white and red stays red. A casement in that cell refuses the eastbound beam. A jamb in that cell refuses the eastbound beam and passes the southbound return. A lintel lets that return through.",
		"win": "The dry north astragal passes north and east, and the southbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 3, 3, 180, 0),
		],
	}


static func chart_152() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and north and east pass.
	return {
		"id": "152",
		"harbor": ASTRAGAL,
		"title": "The Wet Stop",
		"teach": "The astragal opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the northbound beam and the eastbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the eastbound beam. A jamb refuses the eastbound beam and passes the southbound return.",
		"win": "The tide is low. North and east pass, and the southbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 1, "S", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ee", 0, 4, "E", "red"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Kd", 3, 5, "blue", true, true),
			_dock("Ed", 6, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 3, 4, 180, 0),
		],
	}


static func chart_153() -> Dictionary:
	# Red goes north and stays red. Blue goes east and stays blue.
	return {
		"id": "153",
		"harbor": ASTRAGAL,
		"title": "Color Kept",
		"teach": "The dry astragal keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the eastbound beam. A jamb refuses the eastbound beam and passes the southbound return.",
		"win": "The color that enters the astragal is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 6, "N", "red"),
			_lantern("Be", 0, 3, "E", "blue"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 1, "red", true),
			_dock("Bd", 6, 3, "blue"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 3, 3, 180, 0),
		],
	}


static func chart_154() -> Dictionary:
	# White goes straight north. Red goes straight east. Neither beam turns.
	return {
		"id": "154",
		"harbor": ASTRAGAL,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the eastbound beam. A jamb passes the southbound return.",
		"win": "White goes straight north, and red goes straight east.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 3, 3, 90, 0),
		],
	}


static func chart_155() -> Dictionary:
	# Flood 2 covers y >= 4. The astragal stays on the dry row and opens
	# north and east. A separate beam stops at the flooded row's waterline.
	return {
		"id": "155",
		"harbor": ASTRAGAL,
		"title": "Beside the Flood",
		"teach": "The astragal's own row is dry, so the northbound beam and the eastbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes north. A casement refuses the eastbound beam. A lintel lets the westbound beam through.",
		"win": "North and east pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("We", 0, 2, "E", "white"),
			_lantern("Nn", 3, 3, "N", "blue"),
			_lantern("Ww", 7, 2, "W", "red"),
			_lantern("F", 6, 3, "S", "white"),
		],
		"docks": [
			_dock("Wd", 5, 2, "white", true),
			_dock("Nd", 3, 0, "blue"),
			_dock("Kd", 1, 2, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 3, 2, 180, 0),
		],
	}


static func chart_156() -> Dictionary:
	# One astragal opens north and east. The other opens south and west.
	# Swapping those facings fails. A north jamb on the first seat also passes south.
	return {
		"id": "156",
		"harbor": ASTRAGAL,
		"title": "Two Astragals",
		"teach": "One astragal is open on north and east. The other is open on south and west. Swapping their facings fails. A jamb cannot take the north-and-east seat, because a north jamb also passes south. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes north.",
		"win": "North and east stay on the first seat. South and west stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 5, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Bs", 7, 2, "S", "white"),
			_lantern("Bn", 7, 8, "N", "red"),
			_lantern("Bw", 10, 5, "W", "blue"),
			_lantern("Be", 4, 5, "E", "white"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 4, "blue", true, true),
			_dock("Ade", 6, 3, "red"),
			_dock("Bds", 7, 7, "white", true),
			_dock("Bdn", 7, 4, "red", true, true),
			_dock("Bdw", 5, 5, "blue", true),
			_dock("Bde", 9, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_astragal("A", "North astragal", 3, 3, 180, 0),
			_astragal("B", "South astragal", 7, 5, 0, 180),
		],
	}


static func chart_157() -> Dictionary:
	# Three tide marks. The middle mark leaves the astragal dry, facing north.
	# The chart starts on the other pair. Low water wakes the hull. High water
	# covers the astragal.
	return {
		"id": "157",
		"harbor": ASTRAGAL,
		"title": "The Held Astragal",
		"teach": "The held facing is part of the solution. The chart starts on a facing whose open pair is the other two directions. Place the tide on the middle mark and face the astragal north. Low water wakes the south hull. High water covers the astragal and the beam stops at the waterline. A casement refuses the eastbound beam. A jamb passes the southbound return.",
		"win": "The middle mark holds the north astragal. North and east pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 4, 5, "N", "white"),
			_lantern("Ee", 1, 3, "E", "blue"),
			_lantern("Ss", 4, 0, "S", "red"),
			_lantern("Hl", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Wd", 4, 1, "white", true),
			_dock("Ed", 7, 3, "blue"),
			_dock("Kd", 4, 4, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_astragal("A", "Astragal", 4, 3, 180, 0),
		],
	}


static func chart_158() -> Dictionary:
	# The astragal and the shutter trade places. On the line the astragal faces
	# north. North and east count. The southbound beam must not.
	return {
		"id": "158",
		"harbor": ASTRAGAL,
		"title": "The Astragal Mark",
		"teach": "Move the astragal from the side socket onto the line and face it north. The mark is satisfied only by that open pair. The northbound beam and the eastbound beam pass. The southbound beam must not count. A casement, a jamb, a mullion, a transom, or a lintel in that cell fails.",
		"win": "The astragal stands on the line, open north and east. Both docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 3, 1, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("A", "Astragal", "astragal", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_159() -> Dictionary:
	# Tide index 0, flood 0. A north scotia passes north and west. The chart
	# opens on the other pair, south and east, which refuses both.
	return {
		"id": "159",
		"harbor": SCOTIA,
		"title": "The Dry Scotia",
		"teach": "Tide index 0, flood 0. A dry north scotia passes both the northbound beam and the westbound beam. White stays white and red stays red. A casement in that cell refuses the westbound beam. A jamb in that cell refuses the westbound beam and passes the southbound return. A lintel lets that return through. An astragal facing north refuses the westbound beam.",
		"win": "The dry north scotia passes north and west, and the southbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 3, 3, 180, 0),
		],
	}


static func chart_160() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and north and west pass.
	return {
		"id": "160",
		"harbor": SCOTIA,
		"title": "The Wet Stop",
		"teach": "The scotia opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the northbound beam and the westbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the southbound return. A flooded astragal stops the same way.",
		"win": "The tide is low. North and west pass, and the southbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 1, "S", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ww", 6, 4, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Kd", 3, 5, "blue", true, true),
			_dock("Wd", 0, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 3, 4, 180, 0),
		],
	}


static func chart_161() -> Dictionary:
	# Red goes north and stays red. Blue goes west and stays blue.
	return {
		"id": "161",
		"harbor": SCOTIA,
		"title": "Color Kept",
		"teach": "The dry scotia keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the southbound return. An astragal facing north refuses the westbound beam.",
		"win": "The color that enters the scotia is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 6, "N", "red"),
			_lantern("Bw", 6, 3, "W", "blue"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 1, "red", true),
			_dock("Bd", 0, 3, "blue"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 3, 3, 180, 0),
		],
	}


static func chart_162() -> Dictionary:
	# White goes straight north. Red goes straight west. Neither beam turns.
	return {
		"id": "162",
		"harbor": SCOTIA,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the westbound beam. A jamb passes the southbound return. An astragal facing north refuses the westbound beam.",
		"win": "White goes straight north, and red goes straight west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 3, 3, 90, 0),
		],
	}


static func chart_163() -> Dictionary:
	# Flood 2 covers y >= 4. The scotia stays on the dry row and opens
	# north and west. A separate beam stops at the flooded row's waterline.
	return {
		"id": "163",
		"harbor": SCOTIA,
		"title": "Beside the Flood",
		"teach": "The scotia's own row is dry, so the northbound beam and the westbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes north. A casement refuses the westbound beam. A lintel lets the eastbound beam through. An astragal facing north refuses the westbound beam.",
		"win": "North and west pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 7, 2, "W", "white"),
			_lantern("Nn", 4, 3, "N", "blue"),
			_lantern("Ee", 0, 2, "E", "red"),
			_lantern("F", 1, 3, "S", "white"),
		],
		"docks": [
			_dock("Wd", 2, 2, "white", true),
			_dock("Nd", 4, 0, "blue"),
			_dock("Kd", 6, 2, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 4, 2, 180, 0),
		],
	}


static func chart_164() -> Dictionary:
	# One scotia opens north and west. The other opens south and east.
	# Swapping those facings fails. A north jamb on the first seat also passes south.
	return {
		"id": "164",
		"harbor": SCOTIA,
		"title": "Two Scotias",
		"teach": "One scotia is open on north and west. The other is open on south and east. Swapping their facings fails. A jamb cannot take the north-and-west seat, because a north jamb also passes south. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes north. An astragal facing north cannot take the north-and-west seat.",
		"win": "North and west stay on the first seat. South and east stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 5, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Aw", 6, 3, "W", "red"),
			_lantern("Bs", 7, 2, "S", "white"),
			_lantern("Bn", 7, 8, "N", "red"),
			_lantern("Be", 4, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 4, "blue", true, true),
			_dock("Adw", 0, 3, "red"),
			_dock("Bds", 7, 7, "white", true),
			_dock("Bdn", 7, 4, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 5, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_scotia("S", "North scotia", 3, 3, 180, 0),
			_scotia("T", "South scotia", 7, 5, 0, 180),
		],
	}


static func chart_165() -> Dictionary:
	# Three tide marks. The middle mark leaves the scotia dry, facing north.
	# The chart starts on the other pair. Low water wakes the hull. High water
	# covers the scotia.
	return {
		"id": "165",
		"harbor": SCOTIA,
		"title": "The Held Scotia",
		"teach": "The held facing is part of the solution. The chart starts on a facing whose open pair is the other two directions. Place the tide on the middle mark and face the scotia north. Low water wakes the south hull. High water covers the scotia and the beam stops at the waterline. A casement refuses the westbound beam. A jamb passes the southbound return. An astragal facing north refuses the westbound beam.",
		"win": "The middle mark holds the north scotia. North and west pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 5, "N", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Hl", 7, 6, "W", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Wd", 0, 3, "blue"),
			_dock("Kd", 3, 4, "red", true, true),
		],
		"boats": [
			_boat("Hb", 4, 6),
		],
		"fixtures": [],
		"pieces": [
			_scotia("S", "Scotia", 3, 3, 180, 0),
		],
	}


static func chart_166() -> Dictionary:
	# The scotia and the shutter trade places. On the line the scotia faces
	# north. North and west count. The southbound beam must not.
	return {
		"id": "166",
		"harbor": SCOTIA,
		"title": "The Scotia Mark",
		"teach": "Move the scotia from the side socket onto the line and face it north. The mark is satisfied only by that open pair. The northbound beam and the westbound beam pass. The southbound beam must not count. A casement, a jamb, a mullion, a transom, a lintel, or an astragal in that cell fails.",
		"win": "The scotia stands on the line, open north and west. Both docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Wn", 3, 6, "N", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("S", "Scotia", "scotia", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_167() -> Dictionary:
	# Tide index 0, flood 0. A north torus passes south and east. The chart
	# opens on the other pair, north and west, which refuses both.
	return {
		"id": "167",
		"harbor": TORUS,
		"title": "The Dry Torus",
		"teach": "Tide index 0, flood 0. A dry north torus passes both the southbound beam and the eastbound beam. White stays white and red stays red. A casement in that cell refuses the eastbound beam. A jamb in that cell refuses the eastbound beam and passes the northbound return. A lintel lets that return through. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The dry north torus passes south and east, and the northbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 3, 3, 180, 0),
		],
	}


static func chart_168() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and south and east pass.
	return {
		"id": "168",
		"harbor": TORUS,
		"title": "The Wet Stop",
		"teach": "The torus opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the southbound beam and the eastbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the eastbound beam. A jamb refuses the eastbound beam and passes the northbound return. A flooded scotia stops the same way.",
		"win": "The tide is low. South and east pass, and the northbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 4, "E", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Kd", 3, 2, "blue", true, true),
			_dock("Ed", 6, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 3, 4, 180, 0),
		],
	}


static func chart_169() -> Dictionary:
	# Red goes south and stays red. Blue goes east and stays blue.
	return {
		"id": "169",
		"harbor": TORUS,
		"title": "Color Kept",
		"teach": "The dry torus keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the eastbound beam. A jamb refuses the eastbound beam and passes the northbound return. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The color that enters the torus is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 0, "S", "red"),
			_lantern("Be", 0, 3, "E", "blue"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 5, "red", true),
			_dock("Bd", 6, 3, "blue"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 3, 3, 180, 0),
		],
	}


static func chart_170() -> Dictionary:
	# White goes straight south. Red goes straight east. Neither beam turns.
	return {
		"id": "170",
		"harbor": TORUS,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the eastbound beam. A jamb passes the northbound return. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "White goes straight south, and red goes straight east.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 3, 3, 90, 0),
		],
	}


static func chart_171() -> Dictionary:
	# Flood 2 covers y >= 4. The torus stays on the dry row and opens
	# south and east. A separate beam stops at the flooded row's waterline.
	return {
		"id": "171",
		"harbor": TORUS,
		"title": "Beside the Flood",
		"teach": "The torus's own row is dry, so the southbound beam and the eastbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes south. A casement refuses the eastbound beam. A lintel lets the westbound beam through. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "South and east pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 2, "E", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ww", 7, 2, "W", "red"),
			_lantern("F", 1, 3, "S", "white"),
		],
		"docks": [
			_dock("Ed", 6, 2, "white", true),
			_dock("Sd", 4, 3, "blue"),
			_dock("Kd", 2, 2, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 4, 2, 180, 0),
		],
	}


static func chart_172() -> Dictionary:
	# One torus opens north and west. The other opens south and east.
	# Swapping those facings fails. A north jamb on the first seat also passes south.
	return {
		"id": "172",
		"harbor": TORUS,
		"title": "Two Tori",
		"teach": "One torus is open on north and west. The other is open on south and east. Swapping their facings fails. A jamb cannot take the north-and-west seat, because a north jamb also passes south. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes north. A scotia facing south cannot take the north-and-west seat. An astragal facing south cannot take it either.",
		"win": "North and west stay on the first seat. South and east stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 5, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Aw", 6, 3, "W", "red"),
			_lantern("Bs", 7, 2, "S", "white"),
			_lantern("Bn", 7, 8, "N", "red"),
			_lantern("Be", 4, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 4, "blue", true, true),
			_dock("Adw", 0, 3, "red"),
			_dock("Bds", 7, 7, "white", true),
			_dock("Bdn", 7, 4, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 5, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_torus("T", "South torus", 3, 3, 0, 180),
			_torus("U", "North torus", 7, 5, 180, 0),
		],
	}


static func chart_173() -> Dictionary:
	# Three tide marks. The middle mark leaves the torus dry, facing north.
	# The chart starts on the other pair. Low water wakes the hull. High water
	# covers the torus.
	return {
		"id": "173",
		"harbor": TORUS,
		"title": "The Held Torus",
		"teach": "The held facing is part of the solution. The chart starts on a facing whose open pair is the other two directions. Place the tide on the middle mark and face the torus north. Low water wakes the south hull. High water covers the torus and the beam stops at the waterline. A casement refuses the eastbound beam. A jamb passes the northbound return. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The middle mark holds the north torus. South and east pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Hl", 7, 6, "W", "white"),
		],
		"docks": [
			_dock("Sd", 3, 4, "white", true),
			_dock("Ed", 6, 3, "blue"),
			_dock("Kd", 3, 1, "red", true, true),
		],
		"boats": [
			_boat("Hb", 4, 6),
		],
		"fixtures": [],
		"pieces": [
			_torus("T", "Torus", 3, 3, 180, 0),
		],
	}


static func chart_174() -> Dictionary:
	# The torus and the shutter trade places. On the line the torus faces
	# north. South and east count. The northbound beam must not.
	return {
		"id": "174",
		"harbor": TORUS,
		"title": "The Torus Mark",
		"teach": "Move the torus from the side socket onto the line and face it north. The mark is satisfied only by that open pair. The southbound beam and the eastbound beam pass. The northbound beam must not count. A casement, a jamb, a mullion, a transom, a lintel, a scotia, or an astragal in that cell fails.",
		"win": "The torus stands on the line, open south and east. Both docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 6, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("T", "Torus", "torus", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_175() -> Dictionary:
	# Tide index 0, flood 0. A north ogee passes south and west. The chart
	# opens on the other pair, north and east, which refuses both.
	return {
		"id": "175",
		"harbor": OGEE,
		"title": "The Dry Ogee",
		"teach": "Tide index 0, flood 0. A dry north ogee passes both the southbound beam and the westbound beam. White stays white and red stays red. A casement in that cell refuses the westbound beam. A jamb in that cell refuses the westbound beam and passes the northbound return. A lintel lets that return through. A torus facing north refuses the westbound beam. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The dry north ogee passes south and west, and the northbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 3, 3, 180, 0),
		],
	}


static func chart_176() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and south and west pass.
	return {
		"id": "176",
		"harbor": OGEE,
		"title": "The Wet Stop",
		"teach": "The ogee opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the southbound beam and the westbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the northbound return. A flooded torus stops the same way.",
		"win": "The tide is low. South and west pass, and the northbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ww", 6, 4, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Kd", 3, 2, "blue", true, true),
			_dock("Wd", 0, 4, "red"),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 3, 4, 180, 0),
		],
	}


static func chart_177() -> Dictionary:
	# Red goes south and stays red. Blue goes west and stays blue.
	return {
		"id": "177",
		"harbor": OGEE,
		"title": "Color Kept",
		"teach": "The dry ogee keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the northbound return. A torus facing north refuses the westbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The color that enters the ogee is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 0, "S", "red"),
			_lantern("Bw", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 5, "red", true),
			_dock("Bd", 0, 3, "blue"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 3, 3, 180, 0),
		],
	}


static func chart_178() -> Dictionary:
	# White goes straight south. Red goes straight west. Neither beam turns.
	return {
		"id": "178",
		"harbor": OGEE,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the westbound beam. A jamb passes the northbound return. A torus facing north refuses the westbound beam. A scotia facing north refuses the southbound beam.",
		"win": "White goes straight south, and red goes straight west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 3, 3, 270, 0),
		],
	}


static func chart_179() -> Dictionary:
	# Flood 2 covers y >= 4. The ogee stays on the dry row and opens
	# south and west. A separate beam stops at the flooded row's waterline.
	return {
		"id": "179",
		"harbor": OGEE,
		"title": "Beside the Flood",
		"teach": "The ogee's own row is dry, so the southbound beam and the westbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes south. A casement refuses the westbound beam. A lintel lets the eastbound beam through. A torus facing north refuses the westbound beam. A scotia facing north refuses the southbound beam.",
		"win": "South and west pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 6,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 7, 2, "W", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 2, "E", "red"),
			_lantern("F", 6, 3, "S", "white"),
		],
		"docks": [
			_dock("Wd", 1, 2, "white", true),
			_dock("Sd", 3, 3, "blue"),
			_dock("Kd", 5, 2, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 3, 2, 180, 0),
		],
	}


static func chart_180() -> Dictionary:
	# One ogee opens north and east. The other opens south and west.
	# Swapping those facings fails. A north jamb on the first seat also passes south.
	return {
		"id": "180",
		"harbor": OGEE,
		"title": "Two Ogees",
		"teach": "One ogee is open on north and east. The other is open on south and west. Swapping their facings fails. A jamb cannot take the north-and-east seat, because a north jamb also passes south. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes north. A torus facing south cannot take the north-and-east seat. A scotia facing south cannot take it either.",
		"win": "North and east stay on the first seat. South and west stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 7, 5, "N", "white"),
			_lantern("As", 7, 0, "S", "blue"),
			_lantern("Ae", 4, 3, "E", "red"),
			_lantern("Bs", 3, 2, "S", "white"),
			_lantern("Bn", 3, 8, "N", "red"),
			_lantern("Bw", 6, 5, "W", "blue"),
			_lantern("Be", 0, 5, "E", "white"),
		],
		"docks": [
			_dock("Adn", 7, 1, "white", true),
			_dock("Ads", 7, 4, "blue", true, true),
			_dock("Ade", 10, 3, "red"),
			_dock("Bds", 3, 7, "white", true),
			_dock("Bdn", 3, 4, "red", true, true),
			_dock("Bdw", 1, 5, "blue", true),
			_dock("Bde", 5, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ogee("O", "South ogee", 7, 3, 0, 180),
			_ogee("U", "North ogee", 3, 5, 180, 0),
		],
	}


static func chart_181() -> Dictionary:
	# Three tide marks. The middle mark leaves the ogee dry, facing north.
	# The chart starts on the other pair. Low water wakes the hull. High water
	# covers the ogee.
	return {
		"id": "181",
		"harbor": OGEE,
		"title": "The Held Ogee",
		"teach": "The held facing is part of the solution. The chart starts on a facing whose open pair is the other two directions. Place the tide on the middle mark and face the ogee north. Low water wakes the south hull. High water covers the ogee and the beam stops at the waterline. A casement refuses the westbound beam. A jamb passes the northbound return. A torus facing north refuses the westbound beam. A scotia facing north refuses the southbound beam.",
		"win": "The middle mark holds the north ogee. South and west pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 4, 0, "S", "white"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Nn", 4, 5, "N", "red"),
			_lantern("Hl", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Sd", 4, 4, "white", true),
			_dock("Wd", 1, 3, "blue"),
			_dock("Kd", 4, 1, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_ogee("O", "Ogee", 4, 3, 180, 0),
		],
	}


static func chart_182() -> Dictionary:
	# The ogee and the shutter trade places. On the line the ogee faces
	# north. South and west count. The northbound beam must not.
	return {
		"id": "182",
		"harbor": OGEE,
		"title": "The Ogee Mark",
		"teach": "Move the ogee from the side socket onto the line and face it north. The mark is satisfied only by that open pair. The southbound beam and the westbound beam pass. The northbound beam must not count. A casement, a jamb, a mullion, a transom, a lintel, a torus, a scotia, or an astragal in that cell fails.",
		"win": "The ogee stands on the line, open south and west. Both docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Wd", 0, 3, "red"),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Ogee", "ogee", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_183() -> Dictionary:
	# Tide index 0, flood 0. A north ovolo passes east, south, and west.
	# The chart opens facing south, which stops the southbound beam.
	return {
		"id": "183",
		"harbor": OVOLO,
		"title": "The Dry Ovolo",
		"teach": "Tide index 0, flood 0. A dry north ovolo passes the eastbound beam, the southbound beam, and the westbound beam. White stays white and blue stays blue. A casement in that cell refuses the westbound beam. A jamb in that cell refuses the westbound beam and passes the northbound return. A lintel lets that return through. A torus facing north refuses the westbound beam. An ogee facing north refuses the eastbound beam. A scotia facing north refuses the southbound beam. An astragal facing north refuses the southbound beam.",
		"win": "The dry north ovolo passes east, south, and west, and the northbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 3, 3, 180, 0),
		],
	}


static func chart_184() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and east, south, and west pass.
	return {
		"id": "184",
		"harbor": OVOLO,
		"title": "The Wet Stop",
		"teach": "The ovolo opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the eastbound beam, the southbound beam, and the westbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the northbound return. A flooded ogee stops the same way.",
		"win": "The tide is low. East, south, and west pass, and the northbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 4, "E", "blue"),
			_lantern("Ww", 6, 4, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Kd", 3, 2, "blue", true, true),
			_dock("Ed", 5, 4, "blue", true),
			_dock("Wd", 1, 4, "red", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 3, 4, 180, 0),
		],
	}


static func chart_185() -> Dictionary:
	# Red goes south and stays red. Blue goes west and stays blue. White goes east.
	return {
		"id": "185",
		"harbor": OVOLO,
		"title": "Color Kept",
		"teach": "The dry ovolo keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the northbound return. An ogee facing north refuses the eastbound beam. A torus facing north refuses the westbound beam.",
		"win": "The color that enters the ovolo is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 0, "S", "red"),
			_lantern("Bw", 6, 3, "W", "blue"),
			_lantern("Ew", 0, 3, "E", "white"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 5, "red", true),
			_dock("Bd", 1, 3, "blue", true),
			_dock("Ed", 5, 3, "white", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 3, 3, 180, 0),
		],
	}


static func chart_186() -> Dictionary:
	# White goes straight south. Blue goes straight east. Red goes straight west.
	return {
		"id": "186",
		"harbor": OVOLO,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the westbound beam. A jamb passes the northbound return. An ogee facing north refuses the eastbound beam. A torus facing north refuses the westbound beam.",
		"win": "White goes straight south, blue goes straight east, and red goes straight west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 3, 3, 270, 0),
		],
	}


static func chart_187() -> Dictionary:
	# Flood 1 covers y >= 6. The ovolo stays on the dry row and passes east,
	# south, and west. A separate beam stops at the flooded row's waterline.
	return {
		"id": "187",
		"harbor": OVOLO,
		"title": "Beside the Flood",
		"teach": "The ovolo's own row is dry, so the eastbound beam, the southbound beam, and the westbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes south. A casement refuses the westbound beam. A lintel lets the northbound return through. An ogee facing north refuses the eastbound beam. A torus facing north refuses the westbound beam.",
		"win": "East, south, and west pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [1],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Sd", 3, 4, "white", true),
			_dock("Kd", 3, 1, "red", true, true),
			_dock("Ed", 5, 2, "blue", true),
			_dock("Wd", 1, 2, "red", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 3, 2, 180, 0),
		],
	}


static func chart_188() -> Dictionary:
	# One ovolo faces south and passes north, east, and west. The other faces
	# north and passes east, south, and west. Swapping those facings fails.
	return {
		"id": "188",
		"harbor": OVOLO,
		"title": "Two Ovolos",
		"teach": "One ovolo is open on north, east, and west. The other is open on east, south, and west. Swapping their facings fails. A jamb cannot take the south seat, because a south jamb also passes south. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes south. An ogee facing south cannot take the south seat. A torus facing north cannot take the north seat.",
		"win": "North, east, and west stay on the first seat. East, south, and west stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("An", 2, 6, "N", "white"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "white"),
			_lantern("Bs", 8, 2, "S", "white"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 2, 1, "white", true),
			_dock("Ads", 2, 4, "blue", true, true),
			_dock("Ade", 4, 3, "red", true),
			_dock("Adw", 1, 3, "white", true),
			_dock("Bds", 8, 7, "white", true),
			_dock("Bdn", 8, 4, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 7, 5, "white", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "South ovolo", 2, 3, 0, 180),
			_ovolo("U", "North ovolo", 8, 5, 180, 0),
		],
	}


static func chart_189() -> Dictionary:
	# Three tide marks. The middle mark leaves the ovolo dry, facing north.
	# Low water wakes the hull. High water covers the ovolo.
	return {
		"id": "189",
		"harbor": OVOLO,
		"title": "The Held Ovolo",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops south. Place the tide on the middle mark and face the ovolo north. Low water wakes the south hull. High water covers the ovolo and the beam stops at the waterline. A casement refuses the westbound beam. A jamb passes the northbound return. A lintel lets that return through. An ogee facing north refuses the eastbound beam.",
		"win": "The middle mark holds the north ovolo. East, south, and west pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 4, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Nn", 4, 5, "N", "red"),
			_lantern("Hl", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Sd", 4, 4, "white", true),
			_dock("Ed", 6, 3, "blue", true),
			_dock("Wd", 2, 3, "red", true),
			_dock("Kd", 4, 1, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_ovolo("O", "Ovolo", 4, 3, 180, 0),
		],
	}


static func chart_190() -> Dictionary:
	# The ovolo and the shutter trade places. On the line the ovolo faces
	# north. East, south, and west count. The northbound beam must not.
	return {
		"id": "190",
		"harbor": OVOLO,
		"title": "The Ovolo Mark",
		"teach": "Move the ovolo from the side socket onto the line and face it north. The mark is satisfied only by that open set. The eastbound beam, the southbound beam, and the westbound beam pass. The northbound beam must not count. A casement, a jamb, a mullion, a transom, a lintel, an ogee, a torus, a scotia, or an astragal in that cell fails.",
		"win": "The ovolo stands on the line, open east, south, and west. Three docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Ovolo", "ovolo", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_191() -> Dictionary:
	# Tide index 0, flood 0. A north cavetto passes north, east, and west.
	# The chart opens facing south, which stops the northbound beam.
	return {
		"id": "191",
		"harbor": CAVETTO,
		"title": "The Dry Cavetto",
		"teach": "Tide index 0, flood 0. A dry north cavetto passes the northbound beam, the eastbound beam, and the westbound beam. The southbound return stops. White stays white and blue stays blue. A casement in that cell refuses the westbound beam. A jamb in that cell refuses the westbound beam and passes the southbound return. A lintel lets that return through. An ovolo facing north refuses the northbound beam. An ogee facing north refuses the northbound beam. A torus facing north refuses the westbound beam.",
		"win": "The dry north cavetto passes north, east, and west, and the southbound return stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 3, 3, 180, 0),
		],
	}


static func chart_192() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and north, east, and west pass.
	return {
		"id": "192",
		"harbor": CAVETTO,
		"title": "The Wet Stop",
		"teach": "The cavetto opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the northbound beam, the eastbound beam, and the westbound beam pass. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the southbound return. A flooded ovolo stops the same way.",
		"win": "The tide is low. North, east, and west pass, and the southbound beam stops.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 3],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 4, "E", "red"),
			_lantern("Ww", 6, 4, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 4, "red", true),
			_dock("Wd", 1, 4, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 3, 4, 180, 0),
		],
	}


static func chart_193() -> Dictionary:
	# Red goes north and stays red. Blue goes west and stays blue. White goes east.
	return {
		"id": "193",
		"harbor": CAVETTO,
		"title": "Color Kept",
		"teach": "The dry cavetto keeps red, blue, and white. Red stays red and blue stays blue. White stays white. A stain or a weir would change the color. A casement refuses the westbound beam. A jamb refuses the westbound beam and passes the southbound return. An ovolo facing north refuses the northbound beam. An ogee facing north refuses the northbound beam.",
		"win": "The color that enters the cavetto is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rn", 3, 6, "N", "red"),
			_lantern("Bw", 6, 3, "W", "blue"),
			_lantern("Ew", 0, 3, "E", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 1, "red", true),
			_dock("Bd", 1, 3, "blue", true),
			_dock("Ed", 5, 3, "white", true),
			_dock("Kd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 3, 3, 180, 0),
		],
	}


static func chart_194() -> Dictionary:
	# White goes straight north. Red goes straight east. Blue goes straight west.
	return {
		"id": "194",
		"harbor": CAVETTO,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement refuses the westbound beam. A jamb passes the southbound return. An ovolo facing north refuses the northbound beam. A torus facing north refuses the westbound beam.",
		"win": "White goes straight north, red goes straight east, and blue goes straight west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 3, 3, 270, 0),
		],
	}


static func chart_195() -> Dictionary:
	# Flood 2 covers y >= 6. The cavetto stays on the dry row and passes
	# north, east, and west. A separate beam stops at the flooded row's waterline.
	return {
		"id": "195",
		"harbor": CAVETTO,
		"title": "Beside the Flood",
		"teach": "The cavetto's own row is dry, so the northbound beam, the eastbound beam, and the westbound beam pass. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A mullion cannot be turned so that it passes west. A transom cannot be turned so that it passes north. A casement refuses the westbound beam. A lintel lets the southbound return through. An ovolo facing north refuses the northbound beam. An ogee facing north refuses the northbound beam.",
		"win": "North, east, and west pass on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Kd", 3, 4, "red", true, true),
			_dock("Ed", 5, 2, "blue", true),
			_dock("Wd", 1, 2, "red", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 3, 2, 180, 0),
		],
	}


static func chart_196() -> Dictionary:
	# One cavetto faces south and passes south, east, and west. The other
	# faces north and passes north, east, and west. Swapping those facings fails.
	return {
		"id": "196",
		"harbor": CAVETTO,
		"title": "Two Cavettos",
		"teach": "One cavetto is open on south, east, and west. The other is open on north, east, and west. Swapping their facings fails. A jamb cannot take the south seat, because a north jamb also passes north. A mullion cannot be turned so that it passes east. A transom cannot be turned so that it passes north. An ovolo facing south cannot take the south seat. An ogee facing north cannot take the north seat.",
		"win": "South, east, and west stay on the first seat. North, east, and west stay on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("As", 2, 0, "S", "white"),
			_lantern("An", 2, 6, "N", "blue"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "blue"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 2, 1, "blue", true, true),
			_dock("Ads", 2, 5, "white", true),
			_dock("Ade", 4, 3, "red", true),
			_dock("Adw", 1, 3, "blue", true),
			_dock("Bdn", 8, 4, "white", true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 7, 5, "white", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "South cavetto", 2, 3, 0, 180),
			_cavetto("U", "North cavetto", 8, 5, 180, 0),
		],
	}


static func chart_197() -> Dictionary:
	# Three tide marks. The middle mark leaves the cavetto dry, facing north.
	# Low water wakes the hull. High water covers the cavetto.
	return {
		"id": "197",
		"harbor": CAVETTO,
		"title": "The Held Cavetto",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops north. Place the tide on the middle mark and face the cavetto north. Low water wakes the south hull. High water covers the cavetto and the beam stops at the waterline. A casement refuses the westbound beam. A jamb passes the southbound return. A lintel lets that return through. An ovolo facing north refuses the northbound beam.",
		"win": "The middle mark holds the north cavetto. North, east, and west pass, and the hull stays dark.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0, 1, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 4, 0, "S", "red"),
			_lantern("Nn", 4, 5, "N", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Hl", 0, 6, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Kd", 4, 4, "red", true, true),
			_dock("Ed", 6, 3, "blue", true),
			_dock("Wd", 2, 3, "red", true),
		],
		"boats": [
			_boat("Hb", 3, 6),
		],
		"fixtures": [],
		"pieces": [
			_cavetto("O", "Cavetto", 4, 3, 180, 0),
		],
	}


static func chart_198() -> Dictionary:
	# The cavetto and the shutter trade places. On the line the cavetto faces
	# north. North, east, and west count. The southbound beam must not.
	return {
		"id": "198",
		"harbor": CAVETTO,
		"title": "The Cavetto Mark",
		"teach": "Move the cavetto from the side socket onto the line and face it north. The mark is satisfied only by that open set. The northbound beam, the eastbound beam, and the westbound beam pass. The southbound beam must not count. A casement, a jamb, a mullion, a transom, a lintel, an ovolo, an ogee, a torus, a scotia, or an astragal in that cell fails.",
		"win": "The cavetto stands on the line, open north, east, and west. Three docks are lit and the return stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Cavetto", "cavetto", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_199() -> Dictionary:
	# Tide index 0, flood 0. A north fillet passes only south.
	# The chart opens facing south, which stops that southbound beam.
	return {
		"id": "199",
		"harbor": FILLET,
		"title": "The Dry Fillet",
		"teach": "Tide index 0, flood 0. A dry north fillet passes the southbound beam. North, east, and west stop. White stays white. A casement facing north refuses the southbound beam. A jamb passes the northbound return. A lintel lets that return through. A cavetto facing north refuses the southbound beam. An ovolo facing north also passes east and west. An ogee facing north also passes west.",
		"win": "The dry north fillet passes south, and north, east, and west stop.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 3, 3, 180, 0),
		],
	}


static func chart_200() -> Dictionary:
	# The chart opens under water. The beam from the dry row stops at the
	# waterline. The solution lowers the tide, and only south passes.
	return {
		"id": "200",
		"harbor": FILLET,
		"title": "The Wet Stop",
		"teach": "The fillet opens under water, so every beam stops at the waterline and does not enter. Lower the tide. Dry, the southbound beam passes, and north, east, and west stop. A shutter would pass while flooded. A well, a siphon, a sluice, or a weir would carry the beam. A casement facing north refuses the southbound beam. A flooded cavetto stops the same way.",
		"win": "The tide is low. South passes, and the other three beams stop.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ee", 0, 4, "E", "blue"),
			_lantern("Ww", 7, 4, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 6, "white", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Td", 3, 5, "blue", true, true),
			_dock("Ed", 5, 4, "blue", true, true),
			_dock("Wd", 1, 4, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 3, 4, 180, 0),
		],
	}


static func chart_201() -> Dictionary:
	# Red goes south and stays red. The other three directions stop.
	return {
		"id": "201",
		"harbor": FILLET,
		"title": "Color Kept",
		"teach": "The dry fillet keeps the color on the southbound pass. Red stays red. Blue stays blue and white stays white when that is the color that enters. A stain or a weir would change the color. A casement facing north refuses the southbound beam. A cavetto facing north refuses the southbound beam. An ovolo facing north also passes east and west.",
		"win": "The color that enters the fillet is the color that leaves it.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "red", true),
			_dock("Nd", 3, 1, "blue", true, true),
			_dock("Te", 4, 3, "red", true, true),
			_dock("Ed", 5, 3, "white", true, true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 3, 3, 180, 0),
		],
	}


static func chart_202() -> Dictionary:
	# White goes straight south. The other beams stop before the cell.
	return {
		"id": "202",
		"harbor": FILLET,
		"title": "No Turn",
		"teach": "The beam leaves on the same side it entered. It does not turn. A prism, a vane, a sluice, or a mirror would turn it. A casement facing north refuses the southbound beam. A jamb passes the northbound return. A cavetto facing north refuses the southbound beam.",
		"win": "White goes straight south, and the other three beams stop.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 3, 3, 270, 0),
		],
	}


static func chart_203() -> Dictionary:
	# Flood 2 covers y >= 6. The fillet stays on the dry row and passes south.
	# A separate beam stops at the flooded row's waterline.
	return {
		"id": "203",
		"harbor": FILLET,
		"title": "Beside the Flood",
		"teach": "The fillet's own row is dry, so the southbound beam passes. North, east, and west stop. The next flooded cell that is not a flood carrier still stops the beam at the waterline. A casement facing north refuses the southbound beam. A lintel lets the northbound return through. A cavetto facing north refuses the southbound beam.",
		"win": "South passes on the dry row, and the beam into the flood stops.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Sd", 3, 4, "white", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Td", 3, 3, "blue", true, true),
			_dock("Ed", 5, 2, "blue", true, true),
			_dock("Wd", 1, 2, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 3, 2, 180, 0),
		],
	}


static func chart_204() -> Dictionary:
	# One fillet faces north and passes only south. The other faces south and
	# passes only north. Swapping those facings fails.
	return {
		"id": "204",
		"harbor": FILLET,
		"title": "Two Fillets",
		"teach": "One fillet is open only on south. The other is open only on north. Swapping their facings fails. A jamb cannot take the south seat, because a north jamb also passes north. A cavetto facing north cannot take the south seat. An ovolo facing south cannot take the north seat.",
		"win": "South stays on the first seat. North stays on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("As", 2, 0, "S", "white"),
			_lantern("An", 2, 6, "N", "red"),
			_lantern("Ae", 0, 3, "E", "blue"),
			_lantern("Aw", 5, 3, "W", "red"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "red"),
		],
		"docks": [
			_dock("Adn", 2, 1, "red", true, true),
			_dock("At", 2, 4, "blue", true, true),
			_dock("Ads", 2, 5, "white", true),
			_dock("Ade", 4, 3, "blue", true, true),
			_dock("Adw", 1, 3, "red", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bt", 8, 4, "blue", true, true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 9, 5, "blue", true, true),
			_dock("Bdw", 7, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fillet("O", "South fillet", 2, 3, 180, 0),
			_fillet("U", "North fillet", 8, 5, 0, 180),
		],
	}


static func chart_205() -> Dictionary:
	# Three tide marks. The middle mark leaves the fillet dry, facing north.
	# Low water wakes the hull. High water covers the fillet.
	return {
		"id": "205",
		"harbor": FILLET,
		"title": "The Held Fillet",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops south. Place the tide on the middle mark and face the fillet north. Low water wakes the south hull. High water covers the fillet and the beam stops at the waterline. A casement facing north refuses the southbound beam. A jamb passes the northbound return. A cavetto facing north refuses the southbound beam.",
		"win": "The middle mark holds the north fillet. South passes, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 4, 0, "S", "white"),
			_lantern("Nn", 4, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Sd", 4, 5, "white", true),
			_dock("Nd", 4, 1, "red", true, true),
			_dock("Td", 4, 4, "blue", true, true),
			_dock("Ed", 6, 3, "blue", true, true),
			_dock("Wd", 2, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_fillet("O", "Fillet", 4, 3, 180, 0),
		],
	}


static func chart_206() -> Dictionary:
	# The fillet and the shutter trade places. On the line the fillet faces
	# north. Only south counts.
	return {
		"id": "206",
		"harbor": FILLET,
		"title": "The Fillet Mark",
		"teach": "Move the fillet from the side socket onto the line and face it north. The mark is satisfied only by that open set. The southbound beam passes. North, east, and west must not count. A casement facing north, a jamb, a mullion, a transom, a lintel, a cavetto, or an ovolo in that cell fails.",
		"win": "The fillet stands on the line, open only south. One dock is lit and the other beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Fillet", "fillet", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_207() -> Dictionary:
	# A dry north corona passes east and west. North and south stop.
	return {
		"id": "207",
		"harbor": CORONA,
		"title": "The Dry Corona",
		"teach": "Tide index 0, flood 0. A dry north corona passes the eastbound beam and the westbound beam. North and south stop. Clicking it once opens north and south. A transom stays east and west when clicked. A mullion passes north and south and cannot be turned. A jamb facing north passes the northbound return. A fillet facing north passes only south. A casement facing east passes only the eastbound beam.",
		"win": "The corona faces north. East and west pass, and north and south stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 3, 3, 90, 0),
		],
	}


static func chart_208() -> Dictionary:
	# The corona starts under water. Dry, east and west pass.
	return {
		"id": "208",
		"harbor": CORONA,
		"title": "The Wet Stop",
		"teach": "The corona opens under water, so every beam stops at the waterline. Lower the tide and face it north. East and west pass. North and south stop. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens east and west. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 4, "E", "white"),
			_lantern("Ww", 7, 4, "W", "blue"),
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 4, "white", true),
			_dock("Wd", 1, 4, "blue", true),
			_dock("Nd", 3, 2, "red", true, true),
			_dock("Sd", 3, 6, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 3, 4, 90, 0),
		],
	}


static func chart_209() -> Dictionary:
	# East stays red and west stays blue. A stain paints both the same color.
	return {
		"id": "209",
		"harbor": CORONA,
		"title": "Color Kept",
		"teach": "The eastbound beam is red and the westbound beam is blue. Red stays red, blue stays blue, and white stays white. A stain would paint both passes the same color. A weir recolors a flooded beam. This corona stays dry and does not recolor.",
		"win": "East stays red and west stays blue. The corona did not paint either beam.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 3, 3, 90, 0),
		],
	}


static func chart_210() -> Dictionary:
	# Same seats as the dry corona. The passes do not turn.
	return {
		"id": "210",
		"harbor": CORONA,
		"title": "No Turn",
		"teach": "The eastbound beam leaves east and the westbound beam leaves west. The corona does not turn. A prism would split the white beam. A vane or a mirror would send it aside. A flooded sluice would turn it.",
		"win": "East leaves east and west leaves west. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 3, 3, 270, 0),
		],
	}


static func chart_211() -> Dictionary:
	# The corona row is dry. A neighbor beam dies on the flood.
	return {
		"id": "211",
		"harbor": CORONA,
		"title": "Beside the Flood",
		"teach": "The corona row is dry, so east and west pass. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes east and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 2, "E", "white"),
			_lantern("Ww", 6, 2, "W", "blue"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 2, "white", true),
			_dock("Wd", 1, 2, "blue", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 4, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 3, 2, 90, 0),
		],
	}


static func chart_212() -> Dictionary:
	# One corona opens east-west. The other opens north-south.
	return {
		"id": "212",
		"harbor": CORONA,
		"title": "Two Coronas",
		"teach": "One corona passes east and west. The other passes north and south. Swapping the facings closes both seats. A transom stays east and west, so it cannot take the north-south seat. A mullion stays north and south, so it cannot take the east-west seat. A north jamb opens north and south.",
		"win": "Each corona holds its own axis. The other axis stays dark.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ae", 0, 3, "E", "white"),
			_lantern("Aw", 5, 3, "W", "blue"),
			_lantern("An", 2, 6, "N", "red"),
			_lantern("As", 2, 0, "S", "white"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 2, "S", "blue"),
			_lantern("Be", 6, 5, "E", "red"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Ade", 4, 3, "white", true),
			_dock("Adw", 1, 3, "blue", true),
			_dock("Adn", 2, 1, "red", true, true),
			_dock("Ads", 2, 5, "white", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bds", 8, 7, "blue", true),
			_dock("Bde", 9, 5, "red", true, true),
			_dock("Bdw", 7, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_corona("O", "East-west corona", 2, 3, 90, 0),
			_corona("U", "North-south corona", 8, 5, 0, 90),
		],
	}


static func chart_213() -> Dictionary:
	# Three tide marks. The middle mark leaves the corona dry, facing north.
	return {
		"id": "213",
		"harbor": CORONA,
		"title": "The Held Corona",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops east and west. Place the tide on the middle mark and face the corona north. Low water wakes the south hull. High water covers the corona and the beam stops at the waterline.",
		"win": "The middle mark holds the north corona. East and west pass, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Nn", 4, 6, "N", "red"),
			_lantern("Ss", 4, 0, "S", "white"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Ed", 6, 3, "white", true),
			_dock("Wd", 2, 3, "blue", true),
			_dock("Nd", 4, 1, "red", true, true),
			_dock("Sd", 4, 5, "white", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_corona("O", "Corona", 4, 3, 90, 0),
		],
	}


static func chart_214() -> Dictionary:
	# The corona and the shutter trade places. On the line it faces north.
	return {
		"id": "214",
		"harbor": CORONA,
		"title": "The Corona Mark",
		"teach": "Move the corona from the side socket onto the line and face it north. East and west pass. North and south must not count. A transom also passes east and west, and a click does not turn it. A corona turned once from north passes north and south. A mullion, a north jamb, a fillet, a lintel, or a casement in that cell fails.",
		"win": "The corona stands on the line, open east and west. The other axis stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Corona", "corona", [["side", 5, 5], ["line", 3, 3]], "side", "line", 90, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_215() -> Dictionary:
	# A dry north bead passes only east. The other three directions stop.
	return {
		"id": "215",
		"harbor": BEAD,
		"title": "The Dry Bead",
		"teach": "Tide index 0, flood 0. A dry north bead passes only the next clockwise direction, the eastbound beam. North, south, and west stop. One click faces east and passes only south. A north casement passes only north. A north fillet passes only south. A north corona passes east and west. A north astragal passes north and east.",
		"win": "The bead faces north. Only east passes, and the other three beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Te", 4, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 3, 3, 180, 0),
		],
	}


static func chart_216() -> Dictionary:
	# The bead starts under water. Dry, only east passes.
	return {
		"id": "216",
		"harbor": BEAD,
		"title": "The Wet Stop",
		"teach": "The bead opens under water, so every beam stops at the waterline. Lower the tide and face it north. Only the eastbound beam passes. North, south, and west stop. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens only east. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 4, "E", "white"),
			_lantern("Ww", 7, 4, "W", "red"),
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 4, "white", true),
			_dock("Te", 4, 4, "blue", true, true),
			_dock("Wd", 1, 4, "red", true, true),
			_dock("Nd", 3, 2, "red", true, true),
			_dock("Sd", 3, 6, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 3, 4, 180, 0),
		],
	}


static func chart_217() -> Dictionary:
	# East stays red. A stain paints the other exits the same color.
	return {
		"id": "217",
		"harbor": BEAD,
		"title": "Color Kept",
		"teach": "The eastbound beam is the only clockwise pass. Red stays red, blue stays blue, and white stays white. A stain would paint that pass. A weir recolors a flooded beam. This bead stays dry and does not recolor.",
		"win": "East stays red. The bead did not paint the beam.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Tw", 6, 3, "white", true, true),
			_dock("Wd", 1, 3, "blue", true, true),
			_dock("Tn", 3, 2, "red", true, true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 3, 3, 180, 0),
		],
	}


static func chart_218() -> Dictionary:
	# The eastbound beam leaves east. It does not turn.
	return {
		"id": "218",
		"harbor": BEAD,
		"title": "No Turn",
		"teach": "The eastbound beam leaves east. The bead does not turn. A prism would split the white beam. A vane or a mirror would send it aside. A flooded sluice would turn it.",
		"win": "East leaves east. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Te", 4, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 3, 3, 270, 0),
		],
	}


static func chart_219() -> Dictionary:
	# The bead row is dry. A neighbor beam dies on the flood.
	return {
		"id": "219",
		"harbor": BEAD,
		"title": "Beside the Flood",
		"teach": "The bead row is dry, so only the eastbound beam passes. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes only east. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 2, "E", "white"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 2, "white", true),
			_dock("Te", 4, 2, "blue", true, true),
			_dock("Wd", 1, 2, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 4, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 3, 2, 180, 0),
		],
	}


static func chart_220() -> Dictionary:
	# One bead passes only east. The other passes only south.
	return {
		"id": "220",
		"harbor": BEAD,
		"title": "Two Beads",
		"teach": "One bead passes only east. The other passes only south. Those open directions are not the same. Swapping the facings fails. A north corona cannot take the east seat, because a north corona also passes west.",
		"win": "East stays on the first seat. South stays on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ae", 0, 3, "E", "white"),
			_lantern("Aw", 5, 3, "W", "red"),
			_lantern("An", 2, 6, "N", "red"),
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("Bs", 8, 2, "S", "white"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "red"),
		],
		"docks": [
			_dock("Ade", 4, 3, "white", true),
			_dock("At", 3, 3, "blue", true, true),
			_dock("Adw", 1, 3, "red", true, true),
			_dock("Adn", 2, 1, "red", true, true),
			_dock("Ads", 2, 5, "blue", true, true),
			_dock("Bds", 8, 7, "white", true),
			_dock("Bt", 8, 6, "blue", true, true),
			_dock("Bdn", 8, 3, "red", true, true),
			_dock("Bde", 9, 5, "blue", true, true),
			_dock("Bdw", 7, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_bead("O", "East bead", 2, 3, 180, 0),
			_bead("U", "South bead", 8, 5, 0, 90),
		],
	}


static func chart_221() -> Dictionary:
	# Three tide marks. The middle mark leaves the bead dry, facing north.
	return {
		"id": "221",
		"harbor": BEAD,
		"title": "The Held Bead",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops east. Place the tide on the middle mark and face the bead north. Low water wakes the south hull. High water covers the bead and the beam stops at the waterline.",
		"win": "The middle mark holds the north bead. Only east passes, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Nn", 4, 6, "N", "red"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Ed", 6, 3, "white", true),
			_dock("Te", 5, 3, "blue", true, true),
			_dock("Wd", 2, 3, "red", true, true),
			_dock("Nd", 4, 1, "red", true, true),
			_dock("Sd", 4, 5, "blue", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_bead("O", "Bead", 4, 3, 180, 0),
		],
	}


static func chart_222() -> Dictionary:
	# The bead and the shutter trade places. On the line it faces north.
	return {
		"id": "222",
		"harbor": BEAD,
		"title": "The Bead Mark",
		"teach": "Move the bead from the side socket onto the line and face it north. Only the eastbound beam passes. North, south, and west must not count. A north casement, a north fillet, a north corona, a north astragal, or a lintel in that cell fails.",
		"win": "The bead stands on the line, open only east. The other beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Te", 4, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Bead", "bead", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_223() -> Dictionary:
	# A dry north quirk passes only west. The other three directions stop.
	return {
		"id": "223",
		"harbor": QUIRK,
		"title": "The Dry Quirk",
		"teach": "Tide index 0, flood 0. A dry north quirk passes only the next counterclockwise direction, the westbound beam. North, east, and south stop. One click faces east and passes only north. A north bead passes only east. A north casement passes only north. A north fillet passes only south. A north corona passes east and west. A north scotia passes north and west.",
		"win": "The quirk faces north. Only west passes, and the other three beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 6, 3, "W", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Tw", 2, 3, "blue", true, true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 3, 3, 180, 0),
		],
	}


static func chart_224() -> Dictionary:
	# The quirk starts under water. Dry, only west passes.
	return {
		"id": "224",
		"harbor": QUIRK,
		"title": "The Wet Stop",
		"teach": "The quirk opens under water, so every beam stops at the waterline. Lower the tide and face it north. Only the westbound beam passes. North, east, and south stop. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens only west. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 7, 4, "W", "white"),
			_lantern("Ee", 0, 4, "E", "red"),
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 1, 4, "white", true),
			_dock("Tw", 2, 4, "blue", true, true),
			_dock("Ed", 5, 4, "red", true, true),
			_dock("Nd", 3, 2, "red", true, true),
			_dock("Sd", 3, 6, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 3, 4, 180, 0),
		],
	}


static func chart_225() -> Dictionary:
	# West stays red. A stain paints the other exits the same color.
	return {
		"id": "225",
		"harbor": QUIRK,
		"title": "Color Kept",
		"teach": "The westbound beam is the only counterclockwise pass. Red stays red, blue stays blue, and white stays white. A stain would paint that pass. A weir recolors a flooded beam. This quirk stays dry and does not recolor.",
		"win": "West stays red. The quirk did not paint the beam.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 2, 3, "red", true),
			_dock("Tw", 1, 3, "white", true, true),
			_dock("Ed", 6, 3, "blue", true, true),
			_dock("Tn", 4, 2, "red", true, true),
			_dock("Nd", 4, 1, "white", true, true),
			_dock("Sd", 4, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 4, 3, 180, 0),
		],
	}


static func chart_226() -> Dictionary:
	# The westbound beam leaves west. It does not turn.
	return {
		"id": "226",
		"harbor": QUIRK,
		"title": "No Turn",
		"teach": "The westbound beam leaves west. The quirk does not turn. A prism would split the white beam. A vane or a mirror would send it aside. A flooded sluice would turn it.",
		"win": "West leaves west. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 6, 3, "W", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Tw", 2, 3, "blue", true, true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 3, 3, 270, 0),
		],
	}


static func chart_227() -> Dictionary:
	# The quirk row is dry. A neighbor beam dies on the flood.
	return {
		"id": "227",
		"harbor": QUIRK,
		"title": "Beside the Flood",
		"teach": "The quirk row is dry, so only the westbound beam passes. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes only west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 6, 2, "W", "white"),
			_lantern("Ee", 0, 2, "E", "red"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Fl", 5, 5, "S", "white"),
		],
		"docks": [
			_dock("Wd", 1, 2, "white", true),
			_dock("Tw", 2, 2, "blue", true, true),
			_dock("Ed", 5, 2, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 4, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 3, 2, 180, 0),
		],
	}


static func chart_228() -> Dictionary:
	# One quirk passes only west. The other passes only north.
	return {
		"id": "228",
		"harbor": QUIRK,
		"title": "Two Quirks",
		"teach": "One quirk passes only west. The other passes only north. Those open directions are not the same. Swapping the facings fails. A north bead cannot take the west seat, because a north bead passes only east.",
		"win": "West stays on the first seat. North stays on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Aw", 6, 3, "W", "white"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("An", 3, 6, "N", "red"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 1, "S", "red"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "red"),
		],
		"docks": [
			_dock("Adw", 1, 3, "white", true),
			_dock("At", 2, 3, "blue", true, true),
			_dock("Ade", 5, 3, "red", true, true),
			_dock("Adn", 3, 1, "red", true, true),
			_dock("Ads", 3, 5, "blue", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bt", 8, 4, "blue", true, true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 9, 5, "blue", true, true),
			_dock("Bdw", 7, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_quirk("O", "West quirk", 3, 3, 180, 0),
			_quirk("U", "North quirk", 8, 5, 0, 90),
		],
	}


static func chart_229() -> Dictionary:
	# Three tide marks. The middle mark leaves the quirk dry, facing north.
	return {
		"id": "229",
		"harbor": QUIRK,
		"title": "The Held Quirk",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops west. Place the tide on the middle mark and face the quirk north. Low water wakes the south hull. High water covers the quirk and the beam stops at the waterline.",
		"win": "The middle mark holds the north quirk. Only west passes, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 7, 3, "W", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 4, 6, "N", "red"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Wd", 2, 3, "white", true),
			_dock("Tw", 3, 3, "blue", true, true),
			_dock("Ed", 6, 3, "red", true, true),
			_dock("Nd", 4, 1, "red", true, true),
			_dock("Sd", 4, 5, "blue", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_quirk("O", "Quirk", 4, 3, 180, 0),
		],
	}


static func chart_230() -> Dictionary:
	# The quirk and the shutter trade places. On the line it faces north.
	return {
		"id": "230",
		"harbor": QUIRK,
		"title": "The Quirk Mark",
		"teach": "Move the quirk from the side socket onto the line and face it north. Only the westbound beam passes. North, east, and south must not count. A north bead, a north casement, a north fillet, a north corona, a north scotia, or a lintel in that cell fails.",
		"win": "The quirk stands on the line, open only west. The other beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 6, 3, "W", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Tw", 2, 3, "blue", true, true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Quirk", "quirk", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_231() -> Dictionary:
	# A dry north cyma passes only north. The other three directions stop.
	return {
		"id": "231",
		"harbor": CYMA,
		"title": "The Dry Cyma",
		"teach": "Tide index 0, flood 0. A dry north cyma passes only its facing, the northbound beam. East, south, and west stop. One click faces east and passes only east. A north quirk passes only west. A north bead passes only east. A north fillet passes only south. A north astragal passes north and east. A north scotia passes north and west.",
		"win": "The cyma faces north. Only north passes, and the other three beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Tn", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 3, 3, 180, 0),
		],
	}


static func chart_232() -> Dictionary:
	# The cyma starts under water. Dry, only north passes.
	return {
		"id": "232",
		"harbor": CYMA,
		"title": "The Wet Stop",
		"teach": "The cyma opens under water, so every beam stops at the waterline. Lower the tide and face it north. Only the northbound beam passes. East, south, and west stop. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens only north. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 4, "E", "blue"),
			_lantern("Ww", 7, 4, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Tn", 3, 3, "blue", true, true),
			_dock("Sd", 3, 6, "red", true, true),
			_dock("Ed", 5, 4, "blue", true, true),
			_dock("Wd", 1, 4, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 3, 4, 180, 0),
		],
	}


static func chart_233() -> Dictionary:
	# North stays red. A stain paints the other exits the same color.
	return {
		"id": "233",
		"harbor": CYMA,
		"title": "Color Kept",
		"teach": "The northbound beam is the only facing pass. Red stays red, blue stays blue, and white stays white. A stain would paint that pass. A weir recolors a flooded beam. This cyma stays dry and does not recolor.",
		"win": "North stays red. The cyma did not paint the beam.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 4, "E", "white"),
			_lantern("Ww", 7, 4, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 2, "red", true),
			_dock("Tw", 3, 1, "white", true, true),
			_dock("Sd", 3, 6, "blue", true, true),
			_dock("Te", 5, 4, "white", true, true),
			_dock("Tr", 6, 4, "red", true, true),
			_dock("Wd", 1, 4, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 3, 4, 180, 0),
		],
	}


static func chart_234() -> Dictionary:
	# The northbound beam leaves north. It does not turn.
	return {
		"id": "234",
		"harbor": CYMA,
		"title": "No Turn",
		"teach": "The northbound beam leaves north. The cyma does not turn. A prism would split the white beam. A vane or a mirror would send it aside. A flooded sluice would turn it.",
		"win": "North leaves north. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Tn", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 3, 3, 270, 0),
		],
	}


static func chart_235() -> Dictionary:
	# The cyma row is dry. A neighbor beam dies on the flood.
	return {
		"id": "235",
		"harbor": CYMA,
		"title": "Beside the Flood",
		"teach": "The cyma row is dry, so only the northbound beam passes. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes only north. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Tn", 3, 2, "blue", true, true),
			_dock("Sd", 3, 4, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 3, 3, 180, 0),
		],
	}


static func chart_236() -> Dictionary:
	# One cyma passes only north. The other passes only east.
	return {
		"id": "236",
		"harbor": CYMA,
		"title": "Two Cymas",
		"teach": "One cyma passes only north. The other passes only east. Those open directions are not the same. Swapping the facings fails. A north quirk cannot take the north seat, because a north quirk passes only west.",
		"win": "North stays on the first seat. East stays on the second.",
		"cols": 12,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 6, "N", "white"),
			_lantern("As", 3, 0, "S", "red"),
			_lantern("Ae", 0, 3, "E", "blue"),
			_lantern("Aw", 6, 3, "W", "red"),
			_lantern("Be", 5, 5, "E", "white"),
			_lantern("Bw", 11, 5, "W", "red"),
			_lantern("Bn", 8, 8, "N", "blue"),
			_lantern("Bs", 8, 2, "S", "red"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("At", 3, 2, "blue", true, true),
			_dock("Ads", 3, 5, "red", true, true),
			_dock("Ade", 5, 3, "blue", true, true),
			_dock("Adw", 1, 3, "red", true, true),
			_dock("Bde", 10, 5, "white", true),
			_dock("Bt", 9, 5, "blue", true, true),
			_dock("Bdw", 6, 5, "red", true, true),
			_dock("Bdn", 8, 3, "blue", true, true),
			_dock("Bds", 8, 7, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cyma("O", "North cyma", 3, 3, 180, 0),
			_cyma("U", "East cyma", 8, 5, 0, 90),
		],
	}


static func chart_237() -> Dictionary:
	# Three tide marks. The middle mark leaves the cyma dry, facing north.
	return {
		"id": "237",
		"harbor": CYMA,
		"title": "The Held Cyma",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops north. Place the tide on the middle mark and face the cyma north. Low water wakes the south hull. High water covers the cyma and the beam stops at the waterline.",
		"win": "The middle mark holds the north cyma. Only north passes, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Tn", 4, 2, "blue", true, true),
			_dock("Sd", 4, 5, "red", true, true),
			_dock("Ed", 6, 3, "blue", true, true),
			_dock("Wd", 2, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_cyma("O", "Cyma", 4, 3, 180, 0),
		],
	}


static func chart_238() -> Dictionary:
	# The cyma and the shutter trade places. On the line it faces north.
	return {
		"id": "238",
		"harbor": CYMA,
		"title": "The Cyma Mark",
		"teach": "Move the cyma from the side socket onto the line and face it north. Only the northbound beam passes. East, south, and west must not count. A north quirk, a north bead, a north fillet, a north astragal, a north scotia, or a lintel in that cell fails.",
		"win": "The cyma stands on the line, open only north. The other beams stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Tn", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Cyma", "cyma", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_239() -> Dictionary:
	# A dry north fascia passes north, south, and west. East stops.
	return {
		"id": "239",
		"harbor": FASCIA,
		"title": "The Dry Fascia",
		"teach": "Tide index 0, flood 0. A dry north fascia passes north, south, and west. East stops. One click faces east and stops south. A north cyma passes only north. A north ovolo stops only north. A north cavetto stops only south.",
		"win": "The fascia faces north. East stays dark, and the other three beams pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 3, 3, 180, 0),
		],
	}


static func chart_240() -> Dictionary:
	# The fascia starts under water. Dry, east still stops.
	return {
		"id": "240",
		"harbor": FASCIA,
		"title": "The Wet Stop",
		"teach": "The fascia opens under water, so every beam stops at the waterline. Lower the tide and face it north. North, south, and west pass. East stops. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens north, south, and west. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 7, 4, "W", "red"),
			_lantern("Ee", 0, 4, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Wd", 1, 4, "red", true),
			_dock("Ed", 5, 4, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 3, 4, 180, 0),
		],
	}


static func chart_241() -> Dictionary:
	# North stays red. The other open beams keep their own colors.
	return {
		"id": "241",
		"harbor": FASCIA,
		"title": "Color Kept",
		"teach": "North, south, and west keep their colors. Red stays red, blue stays blue, and white stays white. East still stops. A stain would paint those passes. A weir recolors a flooded beam. This fascia stays dry and does not recolor.",
		"win": "North stays red. The fascia did not paint the beams.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 7, 4, "W", "red"),
			_lantern("Ee", 0, 4, "E", "white"),
		],
		"docks": [
			_dock("Nd", 3, 2, "red", true),
			_dock("Tw", 3, 1, "white", true, true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Wd", 1, 4, "red", true),
			_dock("Ed", 5, 4, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 3, 4, 180, 0),
		],
	}


static func chart_242() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "242",
		"harbor": FASCIA,
		"title": "No Turn",
		"teach": "North leaves north, south leaves south, and west leaves west. East stops. The fascia does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 3, 3, 270, 0),
		],
	}


static func chart_243() -> Dictionary:
	# The fascia row is dry. A neighbor beam dies on the flood.
	return {
		"id": "243",
		"harbor": FASCIA,
		"title": "Beside the Flood",
		"teach": "The fascia row is dry, so north, south, and west pass. East stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes north, south, and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 4, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 3, 3, 180, 0),
		],
	}


static func chart_244() -> Dictionary:
	# One fascia stops east. The other stops south.
	return {
		"id": "244",
		"harbor": FASCIA,
		"title": "Two Fascias",
		"teach": "One fascia passes north, south, and west. The other passes north, east, and west. Those open sets are not the same. Swapping the facings fails. A north cyma cannot take the north seat, because a north cyma passes only north.",
		"win": "East stays dark on the first seat. South stays dark on the second.",
		"cols": 12,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 6, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Aw", 6, 3, "W", "red"),
			_lantern("Ae", 0, 3, "E", "blue"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Be", 5, 5, "E", "white"),
			_lantern("Bw", 11, 5, "W", "blue"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 5, "blue", true),
			_dock("Adw", 1, 3, "red", true),
			_dock("Ade", 5, 3, "blue", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 10, 5, "white", true),
			_dock("Bdw", 6, 5, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_fascia("O", "North fascia", 3, 3, 180, 0),
			_fascia("U", "East fascia", 8, 5, 0, 90),
		],
	}


static func chart_245() -> Dictionary:
	# Three tide marks. The middle mark leaves the fascia dry, facing north.
	return {
		"id": "245",
		"harbor": FASCIA,
		"title": "The Held Fascia",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops north. Place the tide on the middle mark and face the fascia north. Low water wakes the south hull. High water covers the fascia and the beam stops at the waterline.",
		"win": "The middle mark holds the north fascia. East stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ww", 7, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Sd", 4, 5, "blue", true),
			_dock("Wd", 2, 3, "red", true),
			_dock("Ed", 6, 3, "blue", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_fascia("O", "Fascia", 4, 3, 180, 0),
		],
	}


static func chart_246() -> Dictionary:
	# The fascia and the shutter trade places. On the line it faces north.
	return {
		"id": "246",
		"harbor": FASCIA,
		"title": "The Fascia Mark",
		"teach": "Move the fascia from the side socket onto the line and face it north. North, south, and west pass. East must not count. A north cyma, a north ovolo, a north cavetto, or a lintel in that cell fails.",
		"win": "The fascia stands on the line, open north, south, and west. East stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Fascia", "fascia", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_247() -> Dictionary:
	# A dry north soffit passes north, east, and south. West stops.
	return {
		"id": "247",
		"harbor": SOFFIT,
		"title": "The Dry Soffit",
		"teach": "Tide index 0, flood 0. A dry north soffit passes north, east, and south. West stops. One click faces east and stops north. A north fascia stops east and passes west. A north quirk passes only west. A north cyma passes only north.",
		"win": "The soffit faces north. West stays dark, and the other three beams pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 3, 3, 180, 0),
		],
	}


static func chart_248() -> Dictionary:
	# The soffit starts under water. Dry, west still stops.
	return {
		"id": "248",
		"harbor": SOFFIT,
		"title": "The Wet Stop",
		"teach": "The soffit opens under water, so every beam stops at the waterline. Lower the tide and face it north. North, east, and south pass. West stops. A shutter, a well, a siphon, a sluice, or a weir would carry the flooded beam into the cell.",
		"win": "Low water opens north, east, and south. The flooded row had stopped every beam at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 4, "E", "red"),
			_lantern("Ww", 7, 4, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 2, "white", true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Ed", 5, 4, "red", true),
			_dock("Wd", 1, 4, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 3, 4, 180, 0),
		],
	}


static func chart_249() -> Dictionary:
	# North stays red. The other open beams keep their own colors.
	return {
		"id": "249",
		"harbor": SOFFIT,
		"title": "Color Kept",
		"teach": "North, east, and south keep their colors. Red stays red, blue stays blue, and white stays white. West still stops. A stain would paint those passes. A weir recolors a flooded beam. This soffit stays dry and does not recolor.",
		"win": "North stays red. The soffit did not paint the beams.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 4, "E", "red"),
			_lantern("Ww", 7, 4, "W", "white"),
		],
		"docks": [
			_dock("Nd", 3, 2, "red", true),
			_dock("Tw", 3, 1, "white", true, true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Ed", 5, 4, "red", true),
			_dock("Wd", 1, 4, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 3, 4, 180, 0),
		],
	}


static func chart_250() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "250",
		"harbor": SOFFIT,
		"title": "No Turn",
		"teach": "North leaves north, east leaves east, and south leaves south. West stops. The soffit does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 3, 3, 270, 0),
		],
	}


static func chart_251() -> Dictionary:
	# The soffit row is dry. A neighbor beam dies on the flood.
	return {
		"id": "251",
		"harbor": SOFFIT,
		"title": "Beside the Flood",
		"teach": "The soffit row is dry, so north, east, and south pass. West stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes north, east, and south. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 4, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 3, 3, 180, 0),
		],
	}


static func chart_252() -> Dictionary:
	# One soffit stops west. The other stops south.
	return {
		"id": "252",
		"harbor": SOFFIT,
		"title": "Two Soffits",
		"teach": "One soffit passes north, east, and south. The other passes north, east, and west. Those open sets are not the same. Swapping the facings fails. A north cyma cannot take the north seat, because a north cyma passes only north.",
		"win": "West stays dark on the first seat. South stays dark on the second.",
		"cols": 12,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 6, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 6, 3, "W", "blue"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Be", 5, 5, "E", "white"),
			_lantern("Bw", 11, 5, "W", "blue"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 5, "blue", true),
			_dock("Ade", 5, 3, "red", true),
			_dock("Adw", 1, 3, "blue", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 10, 5, "white", true),
			_dock("Bdw", 6, 5, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_soffit("O", "North soffit", 3, 3, 180, 0),
			_soffit("U", "West soffit", 8, 5, 0, 270),
		],
	}


static func chart_253() -> Dictionary:
	# Three tide marks. The middle mark leaves the soffit dry, facing north.
	return {
		"id": "253",
		"harbor": SOFFIT,
		"title": "The Held Soffit",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops east. Place the tide on the middle mark and face the soffit north. Low water wakes the south hull. High water covers the soffit and the beam stops at the waterline.",
		"win": "The middle mark holds the north soffit. West stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Sd", 4, 5, "blue", true),
			_dock("Ed", 6, 3, "red", true),
			_dock("Wd", 2, 3, "blue", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [],
		"pieces": [
			_soffit("O", "Soffit", 4, 3, 180, 0),
		],
	}


static func chart_254() -> Dictionary:
	# The soffit and the shutter trade places. On the line it faces north.
	return {
		"id": "254",
		"harbor": SOFFIT,
		"title": "The Soffit Mark",
		"teach": "Move the soffit from the side socket onto the line and face it north. North, east, and south pass. West must not count. A north fascia, a north quirk, a north cyma, or a lintel in that cell fails.",
		"win": "The soffit stands on the line, open north, east, and south. West stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Soffit", "soffit", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_255() -> Dictionary:
	# A dry north drip passes north, east, and south. West stops.
	return {
		"id": "255",
		"harbor": DRIP,
		"title": "The Dry Drip",
		"teach": "Tide index 0, flood 0. A dry north drip passes north, east, and south. West stops. One click faces east and stops north. A north fascia stops east and passes west. A north quirk passes only west. A north cyma passes only north.",
		"win": "The drip faces north. West stays dark, and the other three beams pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_drip("O", "Drip", 3, 3, 180, 0),
		],
	}


static func chart_256() -> Dictionary:
	# Under water the dry stop opens. Only west passes.
	return {
		"id": "256",
		"harbor": DRIP,
		"title": "The Wet Stop",
		"teach": "A flooded north drip passes only west. North, east, and south stop at the waterline. A flooded soffit stops that west beam. A flooded shutter passes every direction. A flooded fascia stops every beam. Lower the tide and west stops while the other three pass.",
		"win": "High water opens only west. The other three beams stop at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gw", 6, 2, "S", "blue"),
			_lantern("Gs", 4, 1, "S", "red"),
		],
		"docks": [
			_dock("Wd", 3, 2, "blue", true),
			_dock("Tr", 3, 3, "red", true, true),
			_dock("Kr", 0, 3, "red", true, true),
			_dock("Kb", 0, 2, "blue", true, true),
		],
		"boats": [],
		"fixtures": [
			{"id": "Ma", "kind": "tide_mirror", "x": 6, "y": 4, "rot": 0},
			{"id": "Sa", "kind": "shutter", "x": 5, "y": 4, "rot": 0},
			{"id": "Mb", "kind": "tide_mirror", "x": 3, "y": 4, "rot": 90},
			{"id": "Mc", "kind": "tide_mirror", "x": 4, "y": 5, "rot": 0},
			{"id": "S3", "kind": "shutter", "x": 3, "y": 5, "rot": 0},
			{"id": "S2", "kind": "shutter", "x": 2, "y": 5, "rot": 0},
			{"id": "S1", "kind": "shutter", "x": 1, "y": 5, "rot": 0},
			{"id": "Md", "kind": "tide_mirror", "x": 0, "y": 5, "rot": 90},
			{"id": "S0", "kind": "shutter", "x": 0, "y": 4, "rot": 0},
		],
		"pieces": [
			_drip("O", "Drip", 4, 4, 180, 0),
		],
	}


static func chart_257() -> Dictionary:
	# North stays red. The other open beams keep their own colors.
	return {
		"id": "257",
		"harbor": DRIP,
		"title": "Color Kept",
		"teach": "North, east, and south keep their colors. Red stays red, blue stays blue, and white stays white. West still stops. A stain would paint those passes. A weir recolors a flooded beam. This drip stays dry and does not recolor.",
		"win": "North stays red. The drip did not paint the beams.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 4, "E", "red"),
			_lantern("Ww", 7, 4, "W", "white"),
		],
		"docks": [
			_dock("Nd", 3, 2, "red", true),
			_dock("Tw", 3, 1, "white", true, true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Ed", 5, 4, "red", true),
			_dock("Wd", 1, 4, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_drip("O", "Drip", 3, 4, 180, 0),
		],
	}


static func chart_258() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "258",
		"harbor": DRIP,
		"title": "No Turn",
		"teach": "North leaves north, east leaves east, and south leaves south. West stops. The drip does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_drip("O", "Drip", 3, 3, 270, 0),
		],
	}


static func chart_259() -> Dictionary:
	# The drip row is dry. A neighbor beam dies on the flood.
	return {
		"id": "259",
		"harbor": DRIP,
		"title": "Beside the Flood",
		"teach": "The drip row is dry, so north, east, and south pass. West stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes north, east, and south. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 4, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_drip("O", "Drip", 3, 3, 180, 0),
		],
	}


static func chart_260() -> Dictionary:
	# One drip stops west. The other stops south.
	return {
		"id": "260",
		"harbor": DRIP,
		"title": "Two Drips",
		"teach": "One drip passes north, east, and south. The other passes north, east, and west. Those open sets are not the same. Swapping the facings fails. A north cyma cannot take the north seat, because a north cyma passes only north.",
		"win": "West stays dark on the first seat. South stays dark on the second.",
		"cols": 12,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 6, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 6, 3, "W", "blue"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Be", 5, 5, "E", "white"),
			_lantern("Bw", 11, 5, "W", "blue"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 5, "blue", true),
			_dock("Ade", 5, 3, "red", true),
			_dock("Adw", 1, 3, "blue", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 10, 5, "white", true),
			_dock("Bdw", 6, 5, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_drip("O", "North drip", 3, 3, 180, 0),
			_drip("U", "West drip", 8, 5, 0, 270),
		],
	}


static func chart_261() -> Dictionary:
	# Three tide marks. High water flips the dry stop open.
	return {
		"id": "261",
		"harbor": DRIP,
		"title": "The Held Drip",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops east. Place the tide on the middle mark and face the drip north. Low water wakes the south hull. High water covers the drip, so only west passes and the other three stop at the waterline.",
		"win": "The middle mark holds the north drip. West stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
			_lantern("Rt", 5, 1, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Sd", 4, 5, "blue", true),
			_dock("Ed", 6, 3, "red", true),
			_dock("Wd", 2, 3, "blue", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [
			{"id": "Me", "kind": "tide_mirror", "x": 5, "y": 3, "rot": 0},
			{"id": "Mw", "kind": "tide_mirror", "x": 3, "y": 3, "rot": 0},
		],
		"pieces": [
			_drip("O", "Drip", 4, 3, 180, 0),
		],
	}


static func chart_262() -> Dictionary:
	# The drip and the shutter trade places. On the line it faces north.
	return {
		"id": "262",
		"harbor": DRIP,
		"title": "The Drip Mark",
		"teach": "Move the drip from the side socket onto the line and face it north. North, east, and south pass. West must not count. A north fascia, a north quirk, a north cyma, or a lintel in that cell fails.",
		"win": "The drip stands on the line, open north, east, and south. West stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Drip", "drip", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_263() -> Dictionary:
	# A dry north beak passes north, south, and west. East stops.
	return {
		"id": "263",
		"harbor": BEAK,
		"title": "The Dry Beak",
		"teach": "Tide index 0, flood 0. A dry north beak passes north, south, and west. East stops. One click faces east and stops south. A dry north drip stops west. A flooded north drip passes only west.",
		"win": "The beak faces north. East stays dark, and the other three beams pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_beak("O", "Beak", 3, 3, 180, 0),
		],
	}


static func chart_264() -> Dictionary:
	# Under water the dry stop opens. Only east passes.
	return {
		"id": "264",
		"harbor": BEAK,
		"title": "The Wet Stop",
		"teach": "A flooded north beak passes only east. North, south, and west stop at the waterline. A flooded drip passes only west, so it misses this beam. A flooded fascia stops every beam. A flooded shutter passes every direction. Lower the tide and east stops while the other three pass.",
		"win": "High water opens only east. The other three beams stop at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ge", 2, 2, "S", "blue"),
			_lantern("Gs", 4, 1, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 2, "blue", true),
			_dock("Tr", 5, 3, "red", true, true),
			_dock("Kr", 0, 3, "red", true, true),
			_dock("Kb", 0, 2, "blue", true, true),
		],
		"boats": [],
		"fixtures": [
			{"id": "Ma", "kind": "tide_mirror", "x": 2, "y": 4, "rot": 90},
			{"id": "Sa", "kind": "shutter", "x": 3, "y": 4, "rot": 0},
			{"id": "Mb", "kind": "tide_mirror", "x": 5, "y": 4, "rot": 0},
			{"id": "Mc", "kind": "tide_mirror", "x": 4, "y": 5, "rot": 0},
			{"id": "S3", "kind": "shutter", "x": 3, "y": 5, "rot": 0},
			{"id": "S2", "kind": "shutter", "x": 2, "y": 5, "rot": 0},
			{"id": "S1", "kind": "shutter", "x": 1, "y": 5, "rot": 0},
			{"id": "Md", "kind": "tide_mirror", "x": 0, "y": 5, "rot": 90},
			{"id": "S0", "kind": "shutter", "x": 0, "y": 4, "rot": 0},
		],
		"pieces": [
			_beak("O", "Beak", 4, 4, 180, 0),
		],
	}


static func chart_265() -> Dictionary:
	# North stays red. The other open beams keep their own colors.
	return {
		"id": "265",
		"harbor": BEAK,
		"title": "Color Kept",
		"teach": "North, south, and west keep their colors. Red stays red, blue stays blue, and white stays white. East still stops. A stain would paint those passes. A weir recolors a flooded beam. This beak stays dry and does not recolor.",
		"win": "North stays red. The beak did not paint the beams.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 7, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 7, 4, "W", "red"),
			_lantern("Ee", 0, 4, "E", "white"),
		],
		"docks": [
			_dock("Nd", 3, 2, "red", true),
			_dock("Tw", 3, 1, "white", true, true),
			_dock("Sd", 3, 6, "blue", true),
			_dock("Wd", 1, 4, "red", true),
			_dock("Ed", 5, 4, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_beak("O", "Beak", 3, 4, 180, 0),
		],
	}


static func chart_266() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "266",
		"harbor": BEAK,
		"title": "No Turn",
		"teach": "North leaves north, south leaves south, and west leaves west. East stops. The beak does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_beak("O", "Beak", 3, 3, 270, 0),
		],
	}


static func chart_267() -> Dictionary:
	# The beak row is dry. A neighbor beam dies on the flood.
	return {
		"id": "267",
		"harbor": BEAK,
		"title": "Beside the Flood",
		"teach": "The beak row is dry, so north, south, and west pass. East stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes north, south, and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [2],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Fl", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 4, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_beak("O", "Beak", 3, 3, 180, 0),
		],
	}


static func chart_268() -> Dictionary:
	# One beak stops east. The other stops south.
	return {
		"id": "268",
		"harbor": BEAK,
		"title": "Two Beaks",
		"teach": "One beak passes north, south, and west. The other passes north, east, and west. Those open sets are not the same. Swapping the facings fails. A north drip cannot take the north seat, because a north drip stops west.",
		"win": "East stays dark on the first seat. South stays dark on the second.",
		"cols": 12,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 3, 6, "N", "white"),
			_lantern("As", 3, 0, "S", "blue"),
			_lantern("Aw", 6, 3, "W", "red"),
			_lantern("Ae", 0, 3, "E", "blue"),
			_lantern("Bn", 8, 8, "N", "white"),
			_lantern("Bs", 8, 2, "S", "red"),
			_lantern("Be", 5, 5, "E", "white"),
			_lantern("Bw", 11, 5, "W", "blue"),
		],
		"docks": [
			_dock("Adn", 3, 1, "white", true),
			_dock("Ads", 3, 5, "blue", true),
			_dock("Adw", 1, 3, "red", true),
			_dock("Ade", 5, 3, "blue", true, true),
			_dock("Bdn", 8, 3, "white", true),
			_dock("Bds", 8, 7, "red", true, true),
			_dock("Bde", 10, 5, "white", true),
			_dock("Bdw", 6, 5, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_beak("O", "North beak", 3, 3, 180, 0),
			_beak("U", "East beak", 8, 5, 0, 90),
		],
	}


static func chart_269() -> Dictionary:
	# Three tide marks. High water flips the dry stop open.
	return {
		"id": "269",
		"harbor": BEAK,
		"title": "The Held Beak",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops west. Place the tide on the middle mark and face the beak north. Low water wakes the south hull. High water covers the beak, so only east passes and the other three stop at the waterline.",
		"win": "The middle mark holds the north beak. East stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
			_lantern("Rt", 3, 1, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Sd", 4, 5, "blue", true),
			_dock("Wd", 2, 3, "blue", true),
			_dock("Ed", 6, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [
			{"id": "Mw", "kind": "tide_mirror", "x": 3, "y": 3, "rot": 90},
			{"id": "Me", "kind": "tide_mirror", "x": 5, "y": 3, "rot": 0},
		],
		"pieces": [
			_beak("O", "Beak", 4, 3, 180, 0),
		],
	}


static func chart_270() -> Dictionary:
	# The beak and the shutter trade places. On the line it faces north.
	return {
		"id": "270",
		"harbor": BEAK,
		"title": "The Beak Mark",
		"teach": "Move the beak from the side socket onto the line and face it north. North, south, and west pass. East must not count. A north drip, or a lintel, in that cell fails. A flooded fascia would stop every beam.",
		"win": "The beak stands on the line, open north, south, and west. East stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Beak", "beak", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_271() -> Dictionary:
	# A dry north hood passes east, south, and west. North stops.
	return {
		"id": "271",
		"harbor": HOOD,
		"title": "The Dry Hood",
		"teach": "Tide index 0, flood 0. A dry north hood passes east, south, and west. North stops. One click faces east and stops east. A dry north beak stops east and passes north. A dry north drip stops west. A dry north cyma passes only north.",
		"win": "The hood faces north. North stays dark, and east, south, and west pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_hood("O", "Hood", 3, 3, 180, 0),
		],
	}


static func chart_272() -> Dictionary:
	# Under water only the facing passes. A flooded north hood passes only north.
	return {
		"id": "272",
		"harbor": HOOD,
		"title": "The Wet Stop",
		"teach": "A flooded north hood passes only north. East, south, and west stop at the waterline. A flooded beak passes only east, so it misses this beam. A flooded drip passes only west. A dry cyma passes only the facing, and a flooded cyma stops every beam. Lower the tide and north stops while the other three pass.",
		"win": "High water opens only north. The other three beams stop at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gn", 1, 2, "S", "white"),
			_lantern("Le", 0, 2, "S", "red"),
		],
		"docks": [
			_dock("Nd", 4, 2, "white", true),
			_dock("Kr", 4, 1, "red", true, true),
			_dock("Kb", 4, 0, "blue", true, true),
			_dock("Kre", 6, 3, "red", true, true),
			_dock("Kbe", 6, 2, "blue", true, true),
		],
		"boats": [],
		"fixtures": [
			{"id": "S1", "kind": "shutter", "x": 1, "y": 4, "rot": 0},
			{"id": "Ma", "kind": "tide_mirror", "x": 1, "y": 5, "rot": 90},
			{"id": "S2", "kind": "shutter", "x": 2, "y": 5, "rot": 0},
			{"id": "S3", "kind": "shutter", "x": 3, "y": 5, "rot": 0},
			{"id": "Mb", "kind": "tide_mirror", "x": 4, "y": 5, "rot": 0},
			{"id": "Me", "kind": "tide_mirror", "x": 0, "y": 4, "rot": 90},
			{"id": "Se", "kind": "shutter", "x": 2, "y": 4, "rot": 0},
			{"id": "Sf", "kind": "shutter", "x": 3, "y": 4, "rot": 0},
			{"id": "Sx", "kind": "shutter", "x": 5, "y": 4, "rot": 0},
			{"id": "Mx", "kind": "tide_mirror", "x": 6, "y": 4, "rot": 0},
		],
		"pieces": [
			_hood("O", "Hood", 4, 4, 180, 0),
		],
	}


static func chart_273() -> Dictionary:
	# South stays red. East and west keep their own colors. North still stops.
	return {
		"id": "273",
		"harbor": HOOD,
		"title": "Color Kept",
		"teach": "East, south, and west keep their colors. Red stays red, blue stays blue, and white stays white. North still stops. A stain would paint those passes. A weir recolors a flooded beam. This hood stays dry and does not recolor.",
		"win": "South stays red. The hood did not paint the beams.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Rs", 3, 0, "S", "red"),
			_lantern("Bw", 6, 3, "W", "blue"),
			_lantern("Ew", 0, 3, "E", "white"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Rd", 3, 5, "red", true),
			_dock("Bd", 1, 3, "blue", true),
			_dock("Ed", 5, 3, "white", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_hood("O", "Hood", 3, 3, 180, 0),
		],
	}


static func chart_274() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "274",
		"harbor": HOOD,
		"title": "No Turn",
		"teach": "East leaves east, south leaves south, and west leaves west. North stops. The hood does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_hood("O", "Hood", 3, 3, 270, 0),
		],
	}


static func chart_275() -> Dictionary:
	# The hood row is dry. A neighbor beam dies on the flood.
	return {
		"id": "275",
		"harbor": HOOD,
		"title": "Beside the Flood",
		"teach": "The hood row is dry, so east, south, and west pass. North stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes east, south, and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [1],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 5, "N", "red"),
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Sd", 3, 4, "white", true),
			_dock("Kd", 3, 1, "red", true, true),
			_dock("Ed", 5, 2, "blue", true),
			_dock("Wd", 1, 2, "red", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_hood("O", "Hood", 3, 2, 180, 0),
		],
	}


static func chart_276() -> Dictionary:
	# One hood stops south. The other stops north.
	return {
		"id": "276",
		"harbor": HOOD,
		"title": "Two Hoods",
		"teach": "One hood passes north, east, and west. The other passes east, south, and west. Those open sets are not the same. Swapping the facings fails. A north beak cannot take the north seat, because a north beak passes north and stops east. A north drip stops west.",
		"win": "South stays dark on the first seat. North stays dark on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("An", 2, 6, "N", "white"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "white"),
			_lantern("Bs", 8, 2, "S", "white"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 2, 1, "white", true),
			_dock("Ads", 2, 4, "blue", true, true),
			_dock("Ade", 4, 3, "red", true),
			_dock("Adw", 1, 3, "white", true),
			_dock("Bds", 8, 7, "white", true),
			_dock("Bdn", 8, 4, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 7, 5, "white", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_hood("O", "South hood", 2, 3, 0, 180),
			_hood("U", "North hood", 8, 5, 180, 0),
		],
	}


static func chart_277() -> Dictionary:
	# Three tide marks. High water opens only the facing.
	return {
		"id": "277",
		"harbor": HOOD,
		"title": "The Held Hood",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops south. Place the tide on the middle mark and face the hood north. Low water wakes the south hull. High water covers the hood, so only north passes and the other three stop at the waterline.",
		"win": "The middle mark holds the north hood. North stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 1, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Hl", 0, 7, "E", "white"),
			_lantern("Rt", 0, 1, "S", "white"),
		],
		"docks": [
			_dock("Sd", 4, 5, "blue", true),
			_dock("Ed", 6, 3, "red", true),
			_dock("Wd", 3, 3, "blue", true),
			_dock("Kd", 4, 1, "white", true, true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [
			{"id": "Rs", "kind": "shutter", "x": 0, "y": 3, "rot": 0},
			{"id": "Ra", "kind": "tide_mirror", "x": 0, "y": 4, "rot": 90},
			{"id": "Rb", "kind": "shutter", "x": 1, "y": 4, "rot": 0},
			{"id": "Rc", "kind": "shutter", "x": 2, "y": 4, "rot": 0},
			{"id": "Rd", "kind": "shutter", "x": 3, "y": 4, "rot": 0},
			{"id": "Re", "kind": "tide_mirror", "x": 4, "y": 4, "rot": 0},
		],
		"pieces": [
			_hood("O", "Hood", 4, 3, 180, 0),
		],
	}


static func chart_278() -> Dictionary:
	# The hood and the shutter trade places. On the line it faces north.
	return {
		"id": "278",
		"harbor": HOOD,
		"title": "The Hood Mark",
		"teach": "Move the hood from the side socket onto the line and face it north. East, south, and west pass. North must not count. A north beak, a north drip, a north cyma, or a lintel in that cell fails. A flooded fascia would stop every beam.",
		"win": "The hood stands on the line, open east, south, and west. North stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Kd", 3, 1, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Hood", "hood", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_279() -> Dictionary:
	# A dry north throat passes north, east, and west. South stops.
	return {
		"id": "279",
		"harbor": THROAT,
		"title": "The Dry Throat",
		"teach": "Tide index 0, flood 0. A dry north throat passes north, east, and west. South stops. One click faces east and stops west. A north hood stops north and passes south. A dry north drip stops west. A dry north beak stops east.",
		"win": "The throat faces north. South stays dark, and north, east, and west pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_throat("O", "Throat", 3, 3, 180, 0),
		],
	}


static func chart_280() -> Dictionary:
	# Under water only the opposite passes. A flooded north throat passes only south.
	return {
		"id": "280",
		"harbor": THROAT,
		"title": "The Wet Stop",
		"teach": "A flooded north throat passes only south. North, east, and west stop at the waterline. A flooded north hood passes only north, so it misses this beam. A flooded beak passes only east. A flooded drip passes only west. Lower the tide and south stops while the other three pass.",
		"win": "High water opens only south. The other three beams stop at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 4, 2, "S", "white"),
			_lantern("Le", 0, 2, "S", "red"),
		],
		"docks": [
			_dock("Sd", 6, 2, "white", true),
			_dock("Kr", 6, 1, "red", true, true),
			_dock("Kb", 6, 0, "blue", true, true),
			_dock("Kre", 5, 3, "red", true, true),
			_dock("Kbe", 5, 2, "blue", true, true),
		],
		"boats": [],
		"fixtures": [
			{"id": "Mb", "kind": "tide_mirror", "x": 4, "y": 5, "rot": 90},
			{"id": "S5", "kind": "shutter", "x": 5, "y": 5, "rot": 0},
			{"id": "M6", "kind": "tide_mirror", "x": 6, "y": 5, "rot": 0},
			{"id": "S6", "kind": "shutter", "x": 6, "y": 4, "rot": 0},
			{"id": "Me", "kind": "tide_mirror", "x": 0, "y": 4, "rot": 90},
			{"id": "S1", "kind": "shutter", "x": 1, "y": 4, "rot": 0},
			{"id": "S2", "kind": "shutter", "x": 2, "y": 4, "rot": 0},
			{"id": "S3", "kind": "shutter", "x": 3, "y": 4, "rot": 0},
			{"id": "Mx", "kind": "tide_mirror", "x": 5, "y": 4, "rot": 0},
		],
		"pieces": [
			_throat("O", "Throat", 4, 4, 180, 0),
		],
	}


static func chart_281() -> Dictionary:
	# North stays red. East and west keep their own colors. South still stops.
	return {
		"id": "281",
		"harbor": THROAT,
		"title": "Color Kept",
		"teach": "North, east, and west keep their colors. Red stays red, blue stays blue, and white stays white. South still stops. A stain would paint those passes. A weir recolors a flooded beam. This throat stays dry and does not recolor.",
		"win": "North stays red. The throat did not paint the beams.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "red", true),
			_dock("Ed", 5, 3, "white", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_throat("O", "Throat", 3, 3, 180, 0),
		],
	}


static func chart_282() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "282",
		"harbor": THROAT,
		"title": "No Turn",
		"teach": "North leaves north, east leaves east, and west leaves west. South stops. The throat does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside. A flooded sluice would turn it.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_throat("O", "Throat", 3, 3, 270, 0),
		],
	}


static func chart_283() -> Dictionary:
	# The throat row is dry. A neighbor beam dies on the flood.
	return {
		"id": "283",
		"harbor": THROAT,
		"title": "Beside the Flood",
		"teach": "The throat row is dry, so north, east, and west pass. South stops. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes north, east, and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [1],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 4, "red", true, true),
			_dock("Ed", 5, 2, "blue", true),
			_dock("Wd", 1, 2, "red", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_throat("O", "Throat", 3, 2, 180, 0),
		],
	}


static func chart_284() -> Dictionary:
	# One throat stops south. The other stops north.
	return {
		"id": "284",
		"harbor": THROAT,
		"title": "Two Throats",
		"teach": "One throat passes north, east, and west. The other passes east, south, and west. Those open sets are not the same. Swapping the facings fails. A hood in either seat fails, because a hood stops its facing and this piece stops the opposite.",
		"win": "South stays dark on the first seat. North stays dark on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("An", 2, 6, "N", "white"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "white"),
			_lantern("Bs", 8, 2, "S", "white"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Adn", 2, 1, "white", true),
			_dock("Ads", 2, 4, "blue", true, true),
			_dock("Ade", 4, 3, "red", true),
			_dock("Adw", 1, 3, "white", true),
			_dock("Bds", 8, 7, "white", true),
			_dock("Bdn", 8, 4, "red", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 7, 5, "white", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_throat("O", "North throat", 2, 3, 180, 0),
			_throat("U", "South throat", 8, 5, 0, 180),
		],
	}


static func chart_285() -> Dictionary:
	# Three tide marks. High water opens only the opposite.
	return {
		"id": "285",
		"harbor": THROAT,
		"title": "The Held Throat",
		"teach": "The held facing is part of the solution. The chart starts on a facing that stops north. Place the tide on the middle mark and face the throat north. Low water wakes the south hull. High water covers the throat, so only south passes and the other three stop at the waterline. A flooded hood passes only its facing, so a north hood misses this south beam.",
		"win": "The middle mark holds the north throat. South stays dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 1, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true),
			_dock("Sd", 4, 5, "blue", true, true),
			_dock("Ed", 6, 3, "red", true),
			_dock("Wd", 3, 3, "blue", true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [
			{"id": "Re", "kind": "tide_mirror", "x": 4, "y": 4, "rot": 0},
		],
		"pieces": [
			_throat("O", "Throat", 4, 3, 180, 0),
		],
	}


static func chart_286() -> Dictionary:
	# The throat and the shutter trade places. On the line it faces north.
	return {
		"id": "286",
		"harbor": THROAT,
		"title": "The Throat Mark",
		"teach": "Move the throat from the side socket onto the line and face it north. North, east, and west pass. South must not count. A north hood, a north drip, a north beak, or a lintel in that cell fails.",
		"win": "The throat stands on the line, open north, east, and west. South stays dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Throat", "throat", [["side", 5, 5], ["line", 3, 3]], "side", "line", 180, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_287() -> Dictionary:
	# A dry north larmier passes east and west. North and south stop.
	return {
		"id": "287",
		"harbor": LARMIER,
		"title": "The Dry Larmier",
		"teach": "Tide index 0, flood 0. A dry north larmier passes east and west. North and south stop. One click faces east and passes north and south instead. A south larmier passes the same east and west. A north throat also passes north, so it lights the north keep. A flooded north throat passes only south.",
		"win": "The larmier faces north. North and south stay dark, and east and west pass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_larmier("O", "Larmier", 3, 3, 90, 0),
		],
	}


static func chart_288() -> Dictionary:
	# Under water only the facing and the opposite pass.
	return {
		"id": "288",
		"harbor": LARMIER,
		"title": "The Wet Stop",
		"teach": "A flooded north larmier passes only north and south. East and west stop at the waterline. The white beam goes south, takes red from the stain, and comes back north. A flooded north throat passes only south, so the return stops. A flooded north hood stops the first south beam. Lower the tide and south stops while east and west pass.",
		"win": "High water opens only north and south. East and west stop at the waterline.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 4, 2, "S", "white"),
			_lantern("Le", 0, 2, "S", "white"),
		],
		"docks": [
			_dock("Nd", 4, 3, "red", true),
			_dock("Ke", 5, 1, "white", false, true),
		],
		"boats": [],
		"fixtures": [
			{"id": "St", "kind": "stain", "x": 4, "y": 5, "rot": 0},
			{"id": "Su", "kind": "sluice", "x": 4, "y": 6, "rot": 0},
			{"id": "Me", "kind": "tide_mirror", "x": 0, "y": 4, "rot": 90},
			{"id": "S1", "kind": "shutter", "x": 1, "y": 4, "rot": 0},
			{"id": "S2", "kind": "shutter", "x": 2, "y": 4, "rot": 0},
			{"id": "S3", "kind": "shutter", "x": 3, "y": 4, "rot": 0},
			{"id": "Mx", "kind": "tide_mirror", "x": 5, "y": 4, "rot": 0},
		],
		"pieces": [
			_larmier("O", "Larmier", 4, 4, 90, 0),
		],
	}


static func chart_289() -> Dictionary:
	# East and west keep their colors. North and south still stop.
	return {
		"id": "289",
		"harbor": LARMIER,
		"title": "Color Kept",
		"teach": "East and west keep their colors. Red stays red and blue stays blue. North and south still stop. A stain would paint those passes. This larmier stays dry and does not recolor.",
		"win": "East stays red. The larmier did not paint the beams.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "blue"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_larmier("O", "Larmier", 3, 3, 90, 0),
		],
	}


static func chart_290() -> Dictionary:
	# The open beams leave the way they entered.
	return {
		"id": "290",
		"harbor": LARMIER,
		"title": "No Turn",
		"teach": "East leaves east and west leaves west. North and south stop. The larmier does not turn. A prism would split a white beam. A vane or a mirror would send a beam aside.",
		"win": "The open beams leave the way they entered. Nothing was turned.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "blue", true),
			_dock("Wd", 1, 3, "red", true),
			_dock("Nd", 3, 1, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_larmier("O", "Larmier", 3, 3, 270, 0),
		],
	}


static func chart_291() -> Dictionary:
	# The larmier row is dry. A neighbor beam dies on the flood.
	return {
		"id": "291",
		"harbor": LARMIER,
		"title": "Beside the Flood",
		"teach": "The larmier row is dry, so east and west pass. North and south stop. The flood beam stops at the waterline and never enters the flooded cell.",
		"win": "The dry row passes east and west. The flood beam stops at the waterline.",
		"cols": 8,
		"rows": 7,
		"tide_phases": [1],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 2, "E", "blue"),
			_lantern("Ww", 6, 2, "W", "red"),
			_lantern("Nn", 3, 5, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Ed", 5, 2, "blue", true),
			_dock("Wd", 1, 2, "red", true),
			_dock("Nd", 3, 1, "blue", true, true),
			_dock("Sd", 3, 4, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_larmier("O", "Larmier", 3, 2, 90, 0),
		],
	}


static func chart_292() -> Dictionary:
	# One larmier opens east and west. The other opens north and south.
	return {
		"id": "292",
		"harbor": LARMIER,
		"title": "Two Larmiers",
		"teach": "One larmier passes east and west. The other passes north and south. Those open sets are not the same. Swapping the axes fails. A throat in either seat fails, because a throat opens three dry directions and this piece opens two.",
		"win": "North and south stay dark on the first seat. East and west stay dark on the second.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "white"),
			_lantern("An", 2, 6, "N", "white"),
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Bs", 8, 2, "S", "white"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
		],
		"docks": [
			_dock("Ade", 4, 3, "red", true),
			_dock("Adw", 1, 3, "white", true),
			_dock("Adn", 2, 1, "white", true, true),
			_dock("Ads", 2, 4, "blue", true, true),
			_dock("Bdn", 8, 3, "red", true),
			_dock("Bds", 8, 7, "white", true),
			_dock("Bde", 9, 5, "blue", true, true),
			_dock("Bdw", 7, 5, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_larmier("O", "North larmier", 2, 3, 90, 0),
			_larmier("U", "East larmier", 8, 5, 0, 90),
		],
	}


static func chart_293() -> Dictionary:
	# Three tide marks. High water opens the facing and the opposite.
	return {
		"id": "293",
		"harbor": LARMIER,
		"title": "The Held Larmier",
		"teach": "The held facing is part of the solution. The chart starts on a facing that passes north and south. Place the tide on the middle mark and face the larmier north. East and west pass. North and south stay dark. High water covers the larmier, so only north and south pass. A flooded hood passes only its facing, so a north hood misses this south beam.",
		"win": "The middle mark holds the north larmier. North and south stay dark, and the hull stays dark.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 1, 5],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 4, 6, "N", "white"),
			_lantern("Ss", 4, 0, "S", "blue"),
			_lantern("Ee", 1, 3, "E", "red"),
			_lantern("Ww", 7, 3, "W", "blue"),
			_lantern("Hl", 0, 7, "E", "white"),
		],
		"docks": [
			_dock("Nd", 4, 1, "white", true, true),
			_dock("Sd", 4, 5, "blue", true, true),
			_dock("Ed", 6, 3, "red", true),
			_dock("Wd", 3, 3, "blue", true),
		],
		"boats": [
			_boat("Hb", 3, 7),
		],
		"fixtures": [
			{"id": "Re", "kind": "tide_mirror", "x": 4, "y": 4, "rot": 0},
		],
		"pieces": [
			_larmier("O", "Larmier", 4, 3, 90, 0),
		],
	}


static func chart_294() -> Dictionary:
	# The larmier and the shutter trade places. On the line it faces north.
	return {
		"id": "294",
		"harbor": LARMIER,
		"title": "The Larmier Mark",
		"teach": "Move the larmier from the side socket onto the line and face it north. East and west pass. North and south must not count. A north throat, a north hood, or a lintel in that cell fails.",
		"win": "The larmier stands on the line, open east and west. North and south stay dark.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Larmier", "larmier", [["side", 5, 5], ["line", 3, 3]], "side", "line", 90, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_295() -> Dictionary:
	# Dry north cill. North and south pass. East and west stop.
	return {
		"id": "295",
		"title": "The Dry Cill",
		"harbor": CILL,
		"win": "The cill faces north. North and south pass, and east and west stay dark.",
		"teach": "A dry north cill passes north and south and stops east and west. A south cill passes the same north and south. One click faces east and passes east and west. A north larmier passes east and west and misses.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cill("O", "Cill", 3, 3, 90, 0),
		],
	}


static func chart_296() -> Dictionary:
	# Flooded north cill. Only east and west pass. The loop goes east, turns red, and returns west.
	return {
		"id": "296",
		"title": "The Wet Stop",
		"harbor": CILL,
		"win": "The cill is flooded and faces north. East and west pass, and the south keep stays dark.",
		"teach": "A flooded north cill passes only east and west. A flooded south cill passes the same east and west. A flooded north larmier passes only north and south and misses. A flooded corona stays shut.",
		"cols": 8,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 1, 2, "S", "white"),
			_lantern("Ts", 4, 2, "S", "white"),
		],
		"docks": [
			_dock("Rd", 1, 3, "red", true),
			_dock("Ks", 2, 1, "white", false, true),
		],
		"boats": [],
		"fixtures": [
			_fixture("M1", "tide_mirror", 1, 4, 90),
			_fixture("S2", "shutter", 2, 4, 0),
			_fixture("S3", "shutter", 3, 4, 0),
			_fixture("St", "stain", 5, 4, 0),
			_fixture("Su", "sluice", 6, 4, 270),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("M46", "tide_mirror", 4, 6, 0),
			_fixture("S36", "shutter", 3, 6, 0),
			_fixture("M26", "tide_mirror", 2, 6, 90),
			_fixture("S25", "shutter", 2, 5, 0),
		],
		"pieces": [
			_cill("O", "Cill", 4, 4, 90, 0),
		],
	}


static func chart_297() -> Dictionary:
	# Open beams keep their colors. No white beam enters the cill.
	return {
		"id": "297",
		"title": "Color Kept",
		"harbor": CILL,
		"win": "North stays red and south stays blue.",
		"teach": "North stays red and south stays blue. East and west stop. The colors are not a trick of the glass.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "red", true),
			_dock("Sd", 3, 5, "blue", true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cill("O", "Cill", 3, 3, 270, 0),
		],
	}


static func chart_298() -> Dictionary:
	# The open beams leave the way they entered. The other axis stays dark.
	return {
		"id": "298",
		"title": "No Turn",
		"harbor": CILL,
		"win": "North and south leave as they entered. East and west stay dark.",
		"teach": "North and south leave the way they entered. East and west stop. The cill does not turn a beam.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "blue", true),
			_dock("Sd", 3, 5, "red", true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cill("O", "Cill", 3, 3, 270, 0),
		],
	}


static func chart_299() -> Dictionary:
	# The cill stays dry. A lamp beside it dies in the flood.
	return {
		"id": "299",
		"title": "Beside the Flood",
		"harbor": CILL,
		"win": "The dry cill passes north and south. The flood lamp stops at the waterline.",
		"teach": "The cill stands on dry stone and passes north and south. The flood beside it swallows a lamp.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0, 1],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 5, "N", "blue"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 2, "E", "red"),
			_lantern("Ww", 6, 2, "W", "blue"),
			_lantern("F", 1, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 3, 1, "blue", true),
			_dock("Sd", 3, 4, "red", true),
			_dock("Ed", 5, 2, "red", true, true),
			_dock("Wd", 1, 2, "blue", true, true),
		],
		"boats": [
			_boat("B", 1, 6),
		],
		"fixtures": [],
		"pieces": [
			_cill("O", "Cill", 3, 2, 90, 0),
		],
	}


static func chart_300() -> Dictionary:
	# Two cills on different axes. Swapping the axes misses.
	return {
		"id": "300",
		"title": "Two Cills",
		"harbor": CILL,
		"win": "The west cill passes north and south. The east cill passes east and west.",
		"teach": "Two cills. The west one passes north and south. The east one passes east and west. Swapping the axes misses.",
		"cols": 11,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("An", 2, 6, "N", "white"),
			_lantern("As", 2, 0, "S", "blue"),
			_lantern("Ae", 0, 3, "E", "red"),
			_lantern("Aw", 5, 3, "W", "white"),
			_lantern("Be", 6, 5, "E", "blue"),
			_lantern("Bw", 10, 5, "W", "white"),
			_lantern("Bn", 8, 8, "N", "red"),
			_lantern("Bs", 8, 2, "S", "white"),
		],
		"docks": [
			_dock("Adn", 2, 1, "white", true),
			_dock("Ads", 2, 4, "blue", true),
			_dock("Ade", 4, 3, "red", true, true),
			_dock("Adw", 1, 3, "white", true, true),
			_dock("Bde", 9, 5, "blue", true),
			_dock("Bdw", 7, 5, "white", true),
			_dock("Bdn", 8, 3, "red", true, true),
			_dock("Bds", 8, 7, "white", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_cill("O", "West cill", 2, 3, 90, 0),
			_cill("U", "East cill", 8, 5, 0, 90),
		],
	}


static func chart_301() -> Dictionary:
	# Dry solution passes north and south. High water passes only east and west.
	return {
		"id": "301",
		"title": "The Held Cill",
		"harbor": CILL,
		"win": "The held cill passes north and south. High water opens only east and west.",
		"teach": "Hold the dry cill. It passes north and south and stops east and west. High water passes only east and west.",
		"cols": 10,
		"rows": 8,
		"tide_phases": [0, 2, 6],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 5, 5, "N", "white"),
			_lantern("Ss", 5, 0, "S", "blue"),
			_lantern("Ee", 2, 0, "S", "red"),
			_lantern("Ww", 8, 0, "S", "blue"),
			_lantern("Hw", 0, 1, "E", "white"),
			_lantern("Fb", 0, 5, "S", "white"),
		],
		"docks": [
			_dock("Nd", 5, 1, "white", true),
			_dock("Sd", 5, 4, "blue", true),
			_dock("Wd", 3, 3, "blue", true, true),
			_dock("Ed", 7, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 0, 6),
		],
		"fixtures": [
			_fixture("Me", "mirror", 2, 3, 90),
			_fixture("Mw", "mirror", 8, 3, 0),
			_fixture("Hm", "mirror", 4, 1, 90),
			_fixture("Hs", "shutter", 4, 2, 0),
			_fixture("Ht", "tide_mirror", 4, 3, 90),
			_fixture("Hx", "tide_mirror", 6, 3, 0),
		],
		"pieces": [
			_cill("O", "Cill", 5, 3, 90, 0),
		],
	}


static func chart_302() -> Dictionary:
	# The mark. The line seat passes north and south.
	return {
		"id": "302",
		"title": "The Cill Mark",
		"harbor": CILL,
		"win": "The cill stands on the line and passes north and south.",
		"teach": "Move the cill onto the line. It passes north and south. A north larmier misses.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Sd", 3, 5, "red", true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Wd", 1, 3, "blue", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_placed("O", "Cill", "cill", [["side", 5, 5], ["line", 3, 3]], "side", "line", 90, 0),
			_placed("G", "Line shutter", "shutter", [["line", 3, 3], ["side", 5, 5]], "line", "side", 0, 0),
		],
	}


static func chart_303() -> Dictionary:
	# Dry north threshold. Only south passes.
	return {
		"id": "303",
		"title": "The Dry Threshold",
		"harbor": THRESHOLD,
		"win": "The threshold faces north. Only south passes.",
		"teach": "A dry north threshold passes only south and stops north, east, and west. One click faces east and only west passes. A south threshold passes only north.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "Threshold", 3, 3, 90, 0),
		],
	}


static func chart_304() -> Dictionary:
	# Flooded north threshold. North, east, and west pass. South stops.
	return {
		"id": "304",
		"title": "The Flooded Facing",
		"harbor": THRESHOLD,
		"win": "The threshold is flooded and faces north. North, east, and west pass.",
		"teach": "A flooded north threshold passes north, east, and west, and stops south. A flooded north throat passes only south and misses.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 1, 2, "S", "white"),
			_lantern("Ns", 2, 1, "S", "blue"),
			_lantern("Ts", 4, 2, "S", "white"),
		],
		"docks": [
			_dock("Rd", 1, 3, "red", true),
			_dock("Nd", 4, 3, "blue", true),
			_dock("Ks", 2, 3, "white", true, true),
		],
		"boats": [],
		"fixtures": [
			_fixture("M1", "tide_mirror", 1, 4, 90),
			_fixture("S2", "shutter", 2, 4, 0),
			_fixture("S3", "shutter", 3, 4, 0),
			_fixture("St", "stain", 5, 4, 0),
			_fixture("Su", "sluice", 6, 4, 270),
			_fixture("S25", "shutter", 2, 5, 0),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("M2", "tide_mirror", 2, 7, 90),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("S45", "shutter", 4, 5, 0),
		],
		"pieces": [
			_threshold("O", "Threshold", 4, 4, 90, 0),
		],
	}


static func chart_305() -> Dictionary:
	# Turned once from north. Dry east threshold. Only west passes.
	return {
		"id": "305",
		"title": "The Turned Facing",
		"harbor": THRESHOLD,
		"win": "The threshold faces east. Only west passes.",
		"teach": "One click from north faces east. A dry east threshold passes only west and stops east, north, and south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ww", 6, 3, "W", "white"),
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Nn", 3, 6, "N", "red"),
		],
		"docks": [
			_dock("Wd", 1, 3, "white", true),
			_dock("Td", 2, 3, "blue", true, true),
			_dock("Ed", 5, 3, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "Threshold", 3, 3, 0, 90),
		],
	}


static func chart_306() -> Dictionary:
	# A north throat passes the other three beams and misses the south pass.
	return {
		"id": "306",
		"title": "The Throat Miss",
		"harbor": THRESHOLD,
		"win": "Only south passes. The throat misses that beam.",
		"teach": "A dry north throat passes north, east, and west, and stops south. It misses this chart. A flooded north throat passes only south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "Threshold", 3, 3, 270, 0),
		],
	}


static func chart_307() -> Dictionary:
	# A north cill passes north as well as south, so the north keep lights.
	return {
		"id": "307",
		"title": "The Cill Miss",
		"harbor": THRESHOLD,
		"win": "Only south passes. The cill lights the north keep.",
		"teach": "A dry north cill passes north and south. The north beam reaches the keep, so the cill misses. A flooded north cill passes only east and west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "Threshold", 3, 3, 90, 0),
		],
	}


static func chart_308() -> Dictionary:
	# A north larmier passes east and west and misses the south beam.
	return {
		"id": "308",
		"title": "The Larmier Miss",
		"harbor": THRESHOLD,
		"win": "Only south passes. The larmier lights the side keeps.",
		"teach": "A dry north larmier passes east and west and stops north and south. It misses this chart. A flooded north larmier passes only north and south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "Threshold", 3, 3, 270, 0),
		],
	}


static func chart_309() -> Dictionary:
	# Two thresholds. West seat passes only south. East seat passes only west.
	return {
		"id": "309",
		"title": "Two Thresholds",
		"harbor": THRESHOLD,
		"win": "The west threshold passes only south. The east threshold passes only west.",
		"teach": "Two thresholds. The west one passes only south. The east one passes only west. Swapping the facings misses.",
		"cols": 14,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "white"),
			_lantern("Nn", 3, 6, "N", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Uw", 13, 5, "W", "white"),
			_lantern("Ue", 7, 5, "E", "red"),
			_lantern("Us", 10, 2, "S", "blue"),
			_lantern("Un", 10, 8, "N", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "white", true),
			_dock("Td", 3, 4, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Bdw", 8, 5, "white", true),
			_dock("Btd", 9, 5, "blue", true, true),
			_dock("Bde", 12, 5, "red", true, true),
			_dock("Bds", 10, 7, "blue", true, true),
			_dock("Bdn", 10, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_threshold("O", "West threshold", 3, 3, 90, 0),
			_threshold("U", "East threshold", 10, 5, 0, 90),
		],
	}


static func chart_310() -> Dictionary:
	# The flood line is the threshold's row. Low water keeps the dry stop.
	return {
		"id": "310",
		"title": "The Flood Line",
		"harbor": THRESHOLD,
		"win": "Raise the tide to the threshold's row. North, east, and west pass.",
		"teach": "The flood line stands on the threshold. Under water it passes north, east, and west, and stops south. Low water passes only south.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 1, 2, "S", "white"),
			_lantern("Ns", 2, 1, "S", "blue"),
			_lantern("Ts", 4, 2, "S", "white"),
		],
		"docks": [
			_dock("Rd", 1, 3, "red", true),
			_dock("Nd", 4, 3, "blue", true),
			_dock("Ks", 2, 3, "white", true, true),
		],
		"boats": [
			_boat("Hb", 1, 7),
		],
		"fixtures": [
			_fixture("M1", "tide_mirror", 1, 4, 90),
			_fixture("S2", "shutter", 2, 4, 0),
			_fixture("S3", "shutter", 3, 4, 0),
			_fixture("St", "stain", 5, 4, 0),
			_fixture("Su", "sluice", 6, 4, 270),
			_fixture("S25", "shutter", 2, 5, 0),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("M2", "tide_mirror", 2, 7, 90),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("S45", "shutter", 4, 5, 0),
		],
		"pieces": [
			_threshold("O", "Threshold", 4, 4, 90, 0),
		],
	}


static func chart_311() -> Dictionary:
	# Dry north impost. Only north passes.
	return {
		"id": "311",
		"title": "The Dry Impost",
		"harbor": IMPOST,
		"win": "The impost faces north. Only north passes.",
		"teach": "A dry north impost passes only north and stops east, west, and south. One click faces east and only east passes. A south impost passes only south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Td", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "Impost", 3, 3, 90, 0),
		],
	}


static func chart_312() -> Dictionary:
	# Flooded north impost. South, east, and west pass. North stops.
	return {
		"id": "312",
		"title": "The Flooded Impost",
		"harbor": IMPOST,
		"win": "The impost is flooded and faces north. South, east, and west pass.",
		"teach": "A flooded north impost passes south, east, and west, and stops north. A flooded north threshold passes north, east, and west, and stops south.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 1, 2, "S", "white"),
			_lantern("Sb", 4, 1, "S", "blue"),
			_lantern("Tn", 2, 1, "S", "white"),
		],
		"docks": [
			_dock("Rd", 1, 3, "red", true),
			_dock("Sd", 2, 3, "blue", true),
			_dock("Kn", 4, 3, "white", true, true),
		],
		"boats": [],
		"fixtures": [
			_fixture("M1", "tide_mirror", 1, 4, 90),
			_fixture("S2", "shutter", 2, 4, 0),
			_fixture("S3", "shutter", 3, 4, 0),
			_fixture("St", "stain", 5, 4, 0),
			_fixture("Su", "sluice", 6, 4, 270),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M27", "tide_mirror", 2, 7, 90),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("S25", "shutter", 2, 5, 0),
		],
		"pieces": [
			_impost("O", "Impost", 4, 4, 90, 0),
		],
	}


static func chart_313() -> Dictionary:
	# Turned once from north. Dry east impost. Only east passes.
	return {
		"id": "313",
		"title": "The Turned Impost",
		"harbor": IMPOST,
		"win": "The impost faces east. Only east passes.",
		"teach": "One click from north faces east. A dry east impost passes only east and stops west, north, and south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ss", 3, 0, "S", "blue"),
			_lantern("Nn", 3, 6, "N", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "white", true),
			_dock("Td", 4, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Sd", 3, 5, "blue", true, true),
			_dock("Nd", 3, 1, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "Impost", 3, 3, 0, 90),
		],
	}


static func chart_314() -> Dictionary:
	# A dry north threshold passes only south and misses the north pass.
	return {
		"id": "314",
		"title": "The Threshold Miss",
		"harbor": IMPOST,
		"win": "Only north passes. The threshold misses that beam.",
		"teach": "A dry north threshold passes only south and stops north, east, and west. It misses this chart. A flooded north threshold passes north, east, and west, and stops south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Td", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "Impost", 3, 3, 270, 0),
		],
	}


static func chart_315() -> Dictionary:
	# A dry fillet passes only south and stays shut under water.
	return {
		"id": "315",
		"title": "The Fillet Miss",
		"harbor": IMPOST,
		"win": "Only north passes. The fillet misses that beam.",
		"teach": "A dry fillet passes only south and stays shut under water. It misses this chart. A dry north impost passes only north.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Td", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "Impost", 3, 3, 90, 0),
		],
	}


static func chart_316() -> Dictionary:
	# A dry north cill passes north and south, so the south keep lights.
	return {
		"id": "316",
		"title": "The Cill Keep",
		"harbor": IMPOST,
		"win": "Only north passes. The cill lights the south keep.",
		"teach": "A dry north cill passes north and south. The south beam reaches the keep, so the cill misses. A flooded north cill passes only east and west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Td", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "Impost", 3, 3, 270, 0),
		],
	}


static func chart_317() -> Dictionary:
	# Two imposts. West seat passes only north. East seat passes only east.
	return {
		"id": "317",
		"title": "Two Imposts",
		"harbor": IMPOST,
		"win": "The west impost passes only north. The east impost passes only east.",
		"teach": "Two imposts. The west one passes only north. The east one passes only east. Swapping the facings misses.",
		"cols": 14,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Ee", 0, 3, "E", "blue"),
			_lantern("Ww", 6, 3, "W", "red"),
			_lantern("Ue", 7, 5, "E", "white"),
			_lantern("Uw", 13, 5, "W", "red"),
			_lantern("Us", 10, 2, "S", "blue"),
			_lantern("Un", 10, 8, "N", "red"),
		],
		"docks": [
			_dock("Nd", 3, 1, "white", true),
			_dock("Td", 3, 2, "blue", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Ed", 5, 3, "blue", true, true),
			_dock("Wd", 1, 3, "red", true, true),
			_dock("Bde", 12, 5, "white", true),
			_dock("Btd", 11, 5, "blue", true, true),
			_dock("Bdw", 8, 5, "red", true, true),
			_dock("Bds", 10, 7, "blue", true, true),
			_dock("Bdn", 10, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_impost("O", "West impost", 3, 3, 90, 0),
			_impost("U", "East impost", 10, 5, 0, 90),
		],
	}


static func chart_318() -> Dictionary:
	# The flood line is the impost's row. Low water keeps the dry stop.
	return {
		"id": "318",
		"title": "The Impost Line",
		"harbor": IMPOST,
		"win": "Raise the tide to the impost's row. South, east, and west pass.",
		"teach": "The flood line stands on the impost. Under water it passes south, east, and west, and stops north. Low water passes only north.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Gs", 1, 2, "S", "white"),
			_lantern("Sb", 4, 1, "S", "blue"),
			_lantern("Tn", 2, 1, "S", "white"),
		],
		"docks": [
			_dock("Rd", 1, 3, "red", true),
			_dock("Sd", 2, 3, "blue", true),
			_dock("Kn", 4, 3, "white", true, true),
		],
		"boats": [
			_boat("Hb", 1, 7),
		],
		"fixtures": [
			_fixture("M1", "tide_mirror", 1, 4, 90),
			_fixture("S2", "shutter", 2, 4, 0),
			_fixture("S3", "shutter", 3, 4, 0),
			_fixture("St", "stain", 5, 4, 0),
			_fixture("Su", "sluice", 6, 4, 270),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M27", "tide_mirror", 2, 7, 90),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("S25", "shutter", 2, 5, 0),
		],
		"pieces": [
			_impost("O", "Impost", 4, 4, 90, 0),
		],
	}


static func chart_319() -> Dictionary:
	# Dry north architrave. East and west pass. North and south stop.
	return {
		"id": "319",
		"title": "The Dry Architrave",
		"harbor": ARCHITRAVE,
		"win": "The architrave faces north. East and west pass.",
		"teach": "A dry north architrave passes east and west and stops north and south. One click faces east and only north and south pass. A south architrave passes the same east and west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_architrave("O", "Architrave", 3, 3, 90, 0),
		],
	}


static func chart_320() -> Dictionary:
	# Flooded north architrave. Only north passes.
	return {
		"id": "320",
		"title": "The Flooded Architrave",
		"harbor": ARCHITRAVE,
		"win": "The architrave is flooded and faces north. Only north passes.",
		"teach": "A flooded north architrave passes only north. East, west, and south stop. A flooded north impost passes every heading except north.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Tn", 2, 1, "S", "white"),
			_lantern("Ts", 4, 1, "S", "red"),
			_lantern("Te", 1, 2, "S", "blue"),
			_lantern("Tw", 8, 2, "S", "red"),
		],
		"docks": [
			_dock("Nd", 4, 3, "white", true),
			_dock("Kb", 4, 2, "blue", true, true),
			_dock("Ks", 2, 3, "red", true, true),
			_dock("Ke", 8, 3, "blue", true, true),
			_dock("Kw", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [
			_fixture("S24", "shutter", 2, 4, 0),
			_fixture("S25", "shutter", 2, 5, 0),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("M27", "tide_mirror", 2, 7, 90),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("M14", "tide_mirror", 1, 4, 90),
			_fixture("S34", "shutter", 3, 4, 0),
			_fixture("S54", "shutter", 5, 4, 0),
			_fixture("S64", "shutter", 6, 4, 0),
			_fixture("S74", "shutter", 7, 4, 0),
			_fixture("M84", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_architrave("O", "Architrave", 4, 4, 90, 0),
		],
	}


static func chart_321() -> Dictionary:
	# Turned once from north. Dry east architrave. Only north and south pass.
	return {
		"id": "321",
		"title": "The Turned Architrave",
		"harbor": ARCHITRAVE,
		"win": "The architrave faces east. North and south pass.",
		"teach": "One click from north faces east. A dry east architrave passes only north and south and stops east and west.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Nn", 3, 6, "N", "blue"),
			_lantern("Ee", 0, 3, "E", "white"),
			_lantern("Ww", 6, 3, "W", "red"),
		],
		"docks": [
			_dock("Sd", 3, 5, "red", true),
			_dock("Nd", 3, 1, "blue", true),
			_dock("Ed", 5, 3, "white", true, true),
			_dock("Wd", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_architrave("O", "Architrave", 3, 3, 0, 90),
		],
	}


static func chart_322() -> Dictionary:
	# A dry impost passes only the facing and misses east and west.
	return {
		"id": "322",
		"title": "The Impost Miss",
		"harbor": ARCHITRAVE,
		"win": "East and west pass. The impost misses those beams.",
		"teach": "A dry north impost passes only north. It misses east and west. A flooded impost passes every heading except the facing.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_architrave("O", "Architrave", 3, 3, 270, 0),
		],
	}


static func chart_323() -> Dictionary:
	# A dry threshold passes only the opposite and misses east and west.
	return {
		"id": "323",
		"title": "The Threshold Stop",
		"harbor": ARCHITRAVE,
		"win": "East and west pass. The threshold misses those beams.",
		"teach": "A dry north threshold passes only south. It misses east and west. A flooded north threshold passes north, east, and west, and stops south.",
		"cols": 7,
		"rows": 7,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_architrave("O", "Architrave", 3, 3, 90, 0),
		],
	}


static func chart_324() -> Dictionary:
	# Under water a cyma stays shut, so it misses the north pass.
	return {
		"id": "324",
		"title": "The Cyma Miss",
		"harbor": ARCHITRAVE,
		"win": "Only north passes. The cyma stays shut.",
		"teach": "A cyma stays shut under water, so it misses the north pass. A flooded north architrave passes only north.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Tn", 2, 1, "S", "white"),
			_lantern("Ts", 4, 1, "S", "red"),
			_lantern("Te", 1, 2, "S", "blue"),
			_lantern("Tw", 8, 2, "S", "red"),
		],
		"docks": [
			_dock("Nd", 4, 3, "white", true),
			_dock("Kb", 4, 2, "blue", true, true),
			_dock("Ks", 2, 3, "red", true, true),
			_dock("Ke", 8, 3, "blue", true, true),
			_dock("Kw", 1, 3, "red", true, true),
		],
		"boats": [],
		"fixtures": [
			_fixture("S24", "shutter", 2, 4, 0),
			_fixture("S25", "shutter", 2, 5, 0),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("M27", "tide_mirror", 2, 7, 90),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("M14", "tide_mirror", 1, 4, 90),
			_fixture("S34", "shutter", 3, 4, 0),
			_fixture("S54", "shutter", 5, 4, 0),
			_fixture("S64", "shutter", 6, 4, 0),
			_fixture("S74", "shutter", 7, 4, 0),
			_fixture("M84", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_architrave("O", "Architrave", 4, 4, 270, 0),
		],
	}


static func chart_325() -> Dictionary:
	# Two architraves. West seat passes east and west. East seat passes north and south.
	return {
		"id": "325",
		"title": "Two Architraves",
		"harbor": ARCHITRAVE,
		"win": "The west architrave passes east and west. The east architrave passes north and south.",
		"teach": "Two architraves. The west one passes east and west. The east one passes north and south. Swapping the facings misses.",
		"cols": 14,
		"rows": 9,
		"tide_phases": [0],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": [
			_lantern("Ee", 0, 3, "E", "red"),
			_lantern("Ww", 6, 3, "W", "blue"),
			_lantern("Nn", 3, 6, "N", "white"),
			_lantern("Ss", 3, 0, "S", "red"),
			_lantern("Us", 10, 2, "S", "red"),
			_lantern("Un", 10, 8, "N", "blue"),
			_lantern("Ue", 7, 5, "E", "white"),
			_lantern("Uw", 13, 5, "W", "red"),
		],
		"docks": [
			_dock("Ed", 5, 3, "red", true),
			_dock("Wd", 1, 3, "blue", true),
			_dock("Nd", 3, 1, "white", true, true),
			_dock("Sd", 3, 5, "red", true, true),
			_dock("Bds", 10, 7, "red", true),
			_dock("Bdn", 10, 3, "blue", true),
			_dock("Bde", 12, 5, "white", true, true),
			_dock("Bdw", 8, 5, "red", true, true),
		],
		"boats": [],
		"fixtures": [],
		"pieces": [
			_architrave("O", "West architrave", 3, 3, 90, 0),
			_architrave("U", "East architrave", 10, 5, 0, 90),
		],
	}


static func chart_326() -> Dictionary:
	# The flood line is the architrave's row. Low water keeps the dry pair.
	return {
		"id": "326",
		"title": "The Architrave Line",
		"harbor": ARCHITRAVE,
		"win": "Raise the tide to the architrave's row. Only north passes.",
		"teach": "Raise the tide to the architrave's row. Under water only north passes. Low water lights the hull and leaves the north dock dark.",
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": [
			_lantern("Tn", 2, 1, "S", "white"),
			_lantern("Ts", 4, 1, "S", "red"),
			_lantern("Te", 1, 2, "S", "blue"),
			_lantern("Tw", 8, 2, "S", "red"),
		],
		"docks": [
			_dock("Nd", 4, 3, "white", true),
			_dock("Kb", 4, 2, "blue", true, true),
			_dock("Ks", 2, 3, "red", true, true),
			_dock("Ke", 8, 3, "blue", true, true),
			_dock("Kw", 1, 3, "red", true, true),
		],
		"boats": [
			_boat("Hb", 1, 7),
		],
		"fixtures": [
			_fixture("S24", "shutter", 2, 4, 0),
			_fixture("S25", "shutter", 2, 5, 0),
			_fixture("S26", "shutter", 2, 6, 0),
			_fixture("M27", "tide_mirror", 2, 7, 90),
			_fixture("S37", "shutter", 3, 7, 0),
			_fixture("M47", "tide_mirror", 4, 7, 0),
			_fixture("S46", "shutter", 4, 6, 0),
			_fixture("S45", "shutter", 4, 5, 0),
			_fixture("M14", "tide_mirror", 1, 4, 90),
			_fixture("S34", "shutter", 3, 4, 0),
			_fixture("S54", "shutter", 5, 4, 0),
			_fixture("S64", "shutter", 6, 4, 0),
			_fixture("S74", "shutter", 7, 4, 0),
			_fixture("M84", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_architrave("O", "Architrave", 4, 4, 90, 0),
		],
	}


static func _archivolt_lane(prefix: String, ox: int, open_ns: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Le", ox + 0, 2, "S", "white"),
			_lantern(prefix + "Lw", ox + 8, 2, "S", "blue"),
			_lantern(prefix + "Ln", ox + 2, 1, "S", "red"),
			_lantern(prefix + "Ls", ox + 4, 1, "S", "white"),
		],
		"docks": [
			_dock(prefix + "Ed", ox + 8, 3, "white", true, open_ns),
			_dock(prefix + "Wd", ox + 0, 3, "blue", true, open_ns),
			_dock(prefix + "Kn", ox + 4, 3, "red", true, not open_ns),
			_dock(prefix + "Ks", ox + 2, 3, "white", true, not open_ns),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
		],
		"fixtures": [
			_fixture(prefix + "M04", "tide_mirror", ox + 0, 4, 90),
			_fixture(prefix + "S14", "shutter", ox + 1, 4, 0),
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
		],
	}


static func _archivolt_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_ns: bool, boat: bool) -> Dictionary:
	var lane := _archivolt_lane("", 0, open_ns)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 0, 7))
	return {
		"id": id,
		"title": title,
		"harbor": ARCHIVOLT,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_archivolt("O", "Archivolt", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_327() -> Dictionary:
	return _archivolt_chart(
		"327",
		"The Flooded Archivolt",
		"A flooded north archivolt passes east and west and stops north and south. While the row is dry, every heading stops. One click faces east and only north and south pass. A flooded south archivolt passes the same east and west.",
		"High water opens east and west. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_328() -> Dictionary:
	return _archivolt_chart(
		"328",
		"The Turned Archivolt",
		"One click from north faces east. A flooded east archivolt passes only north and south and stops east and west.",
		"The archivolt faces east. North and south pass.",
		0,
		90,
		true,
		false
	)


static func chart_329() -> Dictionary:
	return _archivolt_chart(
		"329",
		"The Architrave Miss",
		"A flooded architrave passes only the facing, so it misses east and west. A dry architrave passes the perpendicular headings and stays shut on the stopped axis.",
		"East and west pass. The architrave misses those beams.",
		180,
		0,
		false,
		false
	)


static func chart_330() -> Dictionary:
	return _archivolt_chart(
		"330",
		"The Threshold Beam",
		"A flooded north threshold passes north, east, and west, and stops south. The north keep catches that extra beam. A dry threshold passes only the opposite.",
		"East and west pass. The threshold lights the north keep.",
		270,
		0,
		false,
		false
	)


static func chart_331() -> Dictionary:
	return _archivolt_chart(
		"331",
		"The Hood Miss",
		"A flooded hood passes only the facing, so it misses east and west. A dry hood passes every heading except the facing.",
		"East and west pass. The hood misses those beams.",
		90,
		0,
		false,
		false
	)


static func chart_332() -> Dictionary:
	var west := _archivolt_lane("", 0, false)
	var east := _archivolt_lane("U", 10, true)
	var lanterns: Array = []
	lanterns.append_array(west["lanterns"])
	lanterns.append_array(east["lanterns"])
	var docks: Array = []
	docks.append_array(west["docks"])
	docks.append_array(east["docks"])
	var fixtures: Array = []
	fixtures.append_array(west["fixtures"])
	fixtures.append_array(east["fixtures"])
	return {
		"id": "332",
		"title": "Two Archivolts",
		"harbor": ARCHIVOLT,
		"win": "The west archivolt passes east and west. The east archivolt passes north and south.",
		"teach": "Two archivolts. The west one passes east and west. The east one passes north and south. Swapping the facings misses.",
		"cols": 19,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": docks,
		"boats": [],
		"fixtures": fixtures,
		"pieces": [
			_archivolt("O", "West archivolt", 4, 4, 90, 0),
			_archivolt("U", "East archivolt", 14, 4, 0, 90),
		],
	}


static func chart_333() -> Dictionary:
	return _archivolt_chart(
		"333",
		"The Dry Shut",
		"While the row is dry, every heading stops. Raise the tide and east and west pass.",
		"Low water stops the archivolt. High water opens east and west.",
		270,
		0,
		false,
		false
	)


static func chart_334() -> Dictionary:
	return _archivolt_chart(
		"334",
		"The Archivolt Line",
		"Raise the tide to the archivolt's row. Under water, east and west pass. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the archivolt. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _abacus_lane(prefix: String, ox: int, open_east: bool) -> Dictionary:
	var lanterns: Array = [
		_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
		_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
		_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
		_lantern(prefix + "Tw", ox + 8, 1 if open_east else 2, "S", "red"),
	]
	var docks: Array = [
		_dock(prefix + "Nd", ox + 4, 3, "white", true, open_east),
		_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
		_dock(prefix + "Ks", ox + 2, 3, "red", true, true),
		_dock(prefix + "Ke", ox + 8, 3, "blue", true, not open_east),
		_dock(prefix + "Kw", ox + 1, 3, "red", true, true),
	]
	if open_east:
		docks.append(_dock(prefix + "Kx", ox + 8, 2, "white", true, true))
	return {
		"lanterns": lanterns,
		"docks": docks,
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _abacus_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_east: bool, boat: bool) -> Dictionary:
	var lane := _abacus_lane("", 0, open_east)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": ABACUS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_abacus("O", "Abacus", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_335() -> Dictionary:
	return _abacus_chart(
		"335",
		"The Flooded Abacus",
		"A flooded north abacus passes only north. East, west, and south stop. While the row is dry, every heading stops. One click faces east and only east passes.",
		"High water opens only north. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_336() -> Dictionary:
	return _abacus_chart(
		"336",
		"The Turned Abacus",
		"One click from north faces east. A flooded east abacus passes only east and stops west, north, and south.",
		"The abacus faces east. Only east passes.",
		0,
		90,
		true,
		false
	)


static func chart_337() -> Dictionary:
	return _abacus_chart(
		"337",
		"The Archivolt Miss",
		"A flooded archivolt passes only the perpendicular headings, so it misses north. A dry archivolt stops every heading.",
		"Only north passes. The archivolt misses that beam.",
		180,
		0,
		false,
		false
	)


static func chart_338() -> Dictionary:
	return _abacus_chart(
		"338",
		"The Throat Stop",
		"A dry throat passes every heading except the opposite. A flooded north throat passes only south, so it misses north.",
		"Only north passes. The throat misses that beam.",
		270,
		0,
		false,
		false
	)


static func chart_339() -> Dictionary:
	return _abacus_chart(
		"339",
		"The Cyma Shut",
		"A dry cyma passes only the facing and stays shut under water, so it misses the flooded north pass.",
		"Only north passes. The cyma stays shut.",
		90,
		0,
		false,
		false
	)


static func chart_340() -> Dictionary:
	var west := _abacus_lane("", 0, false)
	var east := _abacus_lane("U", 10, true)
	var lanterns: Array = []
	lanterns.append_array(west["lanterns"])
	lanterns.append_array(east["lanterns"])
	var docks: Array = []
	docks.append_array(west["docks"])
	docks.append_array(east["docks"])
	var fixtures: Array = []
	fixtures.append_array(west["fixtures"])
	fixtures.append_array(east["fixtures"])
	return {
		"id": "340",
		"title": "Two Abacuses",
		"harbor": ABACUS,
		"win": "The west abacus passes only north. The east abacus passes only east.",
		"teach": "Two abacuses. The west one passes only north. The east one passes only east. Swapping the facings misses.",
		"cols": 19,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": docks,
		"boats": [],
		"fixtures": fixtures,
		"pieces": [
			_abacus("O", "West abacus", 4, 4, 90, 0),
			_abacus("U", "East abacus", 14, 4, 0, 90),
		],
	}


static func chart_341() -> Dictionary:
	return _abacus_chart(
		"341",
		"The Shut Abacus",
		"While the abacus is dry, every heading stops. Raise the tide and only north passes.",
		"Low water stops the abacus. High water opens only north.",
		270,
		0,
		false,
		false
	)


static func chart_342() -> Dictionary:
	return _abacus_chart(
		"342",
		"The Abacus Line",
		"Raise the tide to the abacus's row. Under water, only north passes. Low water lights the hull and leaves the north dock dark.",
		"The flood line stands on the abacus. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _rebate_lane(prefix: String, ox: int, open_west: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, true),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, open_west),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, true),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, not open_west),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _rebate_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_west: bool, boat: bool) -> Dictionary:
	var lane := _rebate_lane("", 0, open_west)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": REBATE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_rebate("O", "Rebate", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_343() -> Dictionary:
	return _rebate_chart(
		"343",
		"The Flooded Rebate",
		"A flooded north rebate passes only south. East, west, and north stop. While the row is dry, every heading stops. One click faces east and only west passes.",
		"High water opens only south. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_344() -> Dictionary:
	return _rebate_chart(
		"344",
		"The Turned Rebate",
		"One click from north faces east. A flooded east rebate passes only west and stops east, north, and south.",
		"The rebate faces east. Only west passes.",
		0,
		90,
		true,
		false
	)


static func chart_345() -> Dictionary:
	return _rebate_chart(
		"345",
		"The Abacus Miss",
		"A flooded abacus passes only the facing, so a north abacus misses south. A dry abacus stops every heading.",
		"Only south passes. The abacus misses that beam.",
		180,
		0,
		false,
		false
	)


static func chart_346() -> Dictionary:
	return _rebate_chart(
		"346",
		"The Archivolt Stop",
		"A flooded archivolt passes the perpendicular headings, so it misses south. A dry archivolt stops every heading.",
		"Only south passes. The archivolt misses that beam.",
		270,
		0,
		false,
		false
	)


static func chart_347() -> Dictionary:
	return _rebate_chart(
		"347",
		"The Throat Aside",
		"A dry throat passes every heading except the opposite. A flooded north throat passes only south, the same beam. A throat facing east passes only west and misses south.",
		"Only south passes. A throat turned aside misses that beam.",
		90,
		0,
		false,
		false
	)


static func chart_348() -> Dictionary:
	var south := _rebate_lane("", 0, false)
	var west := _rebate_lane("U", 10, true)
	var lanterns: Array = []
	lanterns.append_array(south["lanterns"])
	lanterns.append_array(west["lanterns"])
	var docks: Array = []
	docks.append_array(south["docks"])
	docks.append_array(west["docks"])
	var fixtures: Array = []
	fixtures.append_array(south["fixtures"])
	fixtures.append_array(west["fixtures"])
	return {
		"id": "348",
		"title": "Two Rebates",
		"harbor": REBATE,
		"win": "The west rebate passes only south. The east rebate passes only west.",
		"teach": "Two rebates. The west one passes only south. The east one passes only west. Swapping the facings misses.",
		"cols": 19,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": docks,
		"boats": [],
		"fixtures": fixtures,
		"pieces": [
			_rebate("O", "West rebate", 4, 4, 90, 0),
			_rebate("U", "East rebate", 14, 4, 0, 90),
		],
	}


static func chart_349() -> Dictionary:
	return _rebate_chart(
		"349",
		"The Shut Rebate",
		"While the rebate is dry, every heading stops. Raise the tide and only south passes.",
		"Low water stops the rebate. High water opens only south.",
		270,
		0,
		false,
		false
	)


static func chart_350() -> Dictionary:
	return _rebate_chart(
		"350",
		"The Rebate Line",
		"Raise the tide to the rebate's row. Under water, only south passes. Low water lights the hull and leaves the south dock dark.",
		"The flood line stands on the rebate. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _echinus_lane(prefix: String, ox: int, open_south: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, true),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, not open_south),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, open_south),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, true),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _echinus_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_south: bool, boat: bool) -> Dictionary:
	var lane := _echinus_lane("", 0, open_south)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": ECHINUS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_echinus("O", "Echinus", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_351() -> Dictionary:
	return _echinus_chart(
		"351",
		"The Flooded Echinus",
		"A flooded north echinus passes only east, the next clockwise heading. North, west, and south stop. While it is dry, every heading except south passes.",
		"High water opens only east. Low water lights the extra headings.",
		90,
		0,
		false,
		false
	)


static func chart_352() -> Dictionary:
	return _echinus_chart(
		"352",
		"The Turned Echinus",
		"One click from north faces east. A flooded east echinus passes only south and stops east, north, and west.",
		"The echinus faces east. Only south passes.",
		0,
		90,
		true,
		false
	)


static func chart_353() -> Dictionary:
	return _echinus_chart(
		"353",
		"The Rebate Miss",
		"A flooded north rebate passes only south, so it misses the clockwise east beam. A dry rebate stops every heading.",
		"Only east passes. The rebate misses that beam.",
		180,
		0,
		false,
		false
	)


static func chart_354() -> Dictionary:
	return _echinus_chart(
		"354",
		"The Abacus North",
		"A flooded north abacus passes only north, so it misses the clockwise east beam. A dry abacus stops every heading.",
		"Only east passes. The abacus misses that beam.",
		270,
		0,
		false,
		false
	)


static func chart_355() -> Dictionary:
	return _echinus_chart(
		"355",
		"The Opposite Stop",
		"A flooded north throat passes only south, so it misses the clockwise east beam. A dry throat passes every heading except the opposite.",
		"Only east passes. The throat misses that beam.",
		90,
		0,
		false,
		false
	)


static func chart_356() -> Dictionary:
	var east := _echinus_lane("", 0, false)
	var south := _echinus_lane("U", 10, true)
	var lanterns: Array = []
	lanterns.append_array(east["lanterns"])
	lanterns.append_array(south["lanterns"])
	var docks: Array = []
	docks.append_array(east["docks"])
	docks.append_array(south["docks"])
	var fixtures: Array = []
	fixtures.append_array(east["fixtures"])
	fixtures.append_array(south["fixtures"])
	return {
		"id": "356",
		"title": "Two Echini",
		"harbor": ECHINUS,
		"win": "The west echinus passes only east. The east echinus passes only south.",
		"teach": "Two echini. The west one passes only east. The east one passes only south. Swapping the facings misses.",
		"cols": 19,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": docks,
		"boats": [],
		"fixtures": fixtures,
		"pieces": [
			_echinus("O", "West echinus", 4, 4, 90, 0),
			_echinus("U", "East echinus", 14, 4, 0, 90),
		],
	}


static func chart_357() -> Dictionary:
	return _echinus_chart(
		"357",
		"The Dry Spread",
		"While the echinus is dry, every heading except the opposite passes, so the extra docks light. Raise the tide and only east passes.",
		"Low water spreads the beam. High water opens only east.",
		270,
		0,
		false,
		false
	)


static func chart_358() -> Dictionary:
	return _echinus_chart(
		"358",
		"The Echinus Line",
		"Raise the tide to the echinus's row. Under water, only east passes. Low water lights the hull and leaves the east dock dark.",
		"The flood line stands on the echinus. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _annulet_lane(prefix: String, ox: int, open_north: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, not open_north),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, true),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, true),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, open_north),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _annulet_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_north: bool, boat: bool) -> Dictionary:
	var lane := _annulet_lane("", 0, open_north)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": ANNULET,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_annulet("O", "Annulet", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_359() -> Dictionary:
	return _annulet_chart(
		"359",
		"The Flooded Annulet",
		"A flooded north annulet passes only west, the next counterclockwise heading. North, east, and south stop. While it is dry, every heading except south passes.",
		"High water opens only west. Low water lights the extra headings.",
		90,
		0,
		false,
		false
	)


static func chart_360() -> Dictionary:
	return _annulet_chart(
		"360",
		"The Turned Annulet",
		"One click from north faces east. A flooded east annulet passes only north and stops east, south, and west.",
		"The annulet faces east. Only north passes.",
		0,
		90,
		true,
		false
	)


static func chart_361() -> Dictionary:
	return _annulet_chart(
		"361",
		"The Echinus Miss",
		"A flooded north echinus passes only east, so it misses the counterclockwise west beam.",
		"Only west passes. The echinus misses that beam.",
		180,
		0,
		false,
		false
	)


static func chart_362() -> Dictionary:
	return _annulet_chart(
		"362",
		"The Rebate South",
		"A flooded north rebate passes only south, so it misses the counterclockwise west beam. A dry rebate stops every heading.",
		"Only west passes. The rebate misses that beam.",
		270,
		0,
		false,
		false
	)


static func chart_363() -> Dictionary:
	return _annulet_chart(
		"363",
		"The Abacus Facing",
		"A flooded north abacus passes only north, so it misses the counterclockwise west beam. A dry abacus stops every heading.",
		"Only west passes. The abacus misses that beam.",
		90,
		0,
		false,
		false
	)


static func chart_364() -> Dictionary:
	return _annulet_chart(
		"364",
		"The Throat South",
		"A flooded north throat passes only south, so it misses the counterclockwise west beam. A dry throat passes every heading except the opposite.",
		"Only west passes. The throat misses that beam.",
		180,
		0,
		false,
		false
	)


static func chart_365() -> Dictionary:
	var west := _annulet_lane("", 0, false)
	var north := _annulet_lane("U", 10, true)
	var lanterns: Array = []
	lanterns.append_array(west["lanterns"])
	lanterns.append_array(north["lanterns"])
	var docks: Array = []
	docks.append_array(west["docks"])
	docks.append_array(north["docks"])
	var fixtures: Array = []
	fixtures.append_array(west["fixtures"])
	fixtures.append_array(north["fixtures"])
	return {
		"id": "365",
		"title": "Two Annulets",
		"harbor": ANNULET,
		"win": "The west annulet passes only west. The east annulet passes only north.",
		"teach": "Two annulets. The west one passes only west. The east one passes only north. Swapping the facings misses.",
		"cols": 19,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": docks,
		"boats": [],
		"fixtures": fixtures,
		"pieces": [
			_annulet("O", "West annulet", 4, 4, 90, 0),
			_annulet("U", "East annulet", 14, 4, 0, 90),
		],
	}


static func chart_366() -> Dictionary:
	return _annulet_chart(
		"366",
		"The Annulet Line",
		"Raise the tide to the annulet's row. Under water, only west passes. Low water lights the hull and leaves the west dock dark.",
		"The flood line stands on the annulet. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _listel_lane(prefix: String, ox: int, open_turn: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, open_turn),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, not open_turn),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, false),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, true),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _listel_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_turn: bool, boat: bool) -> Dictionary:
	var lane := _listel_lane("", 0, open_turn)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": LISTEL,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_listel("O", "Listel", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_367() -> Dictionary:
	return _listel_chart(
		"367",
		"The Flooded Listel",
		"A flooded north listel passes north and east. West and south stop. While it is dry, every heading stops.",
		"High water opens north and east. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_368() -> Dictionary:
	return _listel_chart(
		"368",
		"The Turned Listel",
		"One click from north faces east. A flooded east listel passes east and south and stops north and west.",
		"The listel faces east. East and south pass.",
		0,
		90,
		true,
		false
	)


static func chart_369() -> Dictionary:
	return _listel_chart(
		"369",
		"The Annulet Miss",
		"A flooded north annulet passes only west, so it misses north and east.",
		"North and east pass. The annulet misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_370() -> Dictionary:
	return _listel_chart(
		"370",
		"The Echinus East",
		"A flooded north echinus passes only east, so it misses the north beam of the pair.",
		"North and east pass. The echinus misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_371() -> Dictionary:
	return _listel_chart(
		"371",
		"The Rebate Beam",
		"A flooded north rebate passes only south, so it misses north and east. A dry rebate stops every heading.",
		"North and east pass. The rebate misses that pair.",
		90,
		0,
		false,
		false
	)


static func chart_372() -> Dictionary:
	return _listel_chart(
		"372",
		"The Abacus Beam",
		"A flooded north abacus passes only north, so it misses the east beam of the pair. A dry abacus stops every heading.",
		"North and east pass. The abacus misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_373() -> Dictionary:
	return _listel_chart(
		"373",
		"The Throat Beam",
		"A flooded north throat passes only south, so it misses north and east. A dry throat passes every heading except the opposite.",
		"North and east pass. The throat misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_374() -> Dictionary:
	return _listel_chart(
		"374",
		"The Listel Line",
		"Raise the tide to the listel's row. Under water, north and east pass. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the listel. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _necking_lane(prefix: String, ox: int, open_south: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, open_south),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, not open_south),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not open_south),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, open_south),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _necking_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_south: bool, boat: bool) -> Dictionary:
	var lane := _necking_lane("", 0, open_south)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": NECKING,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_necking("O", "Necking", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_375() -> Dictionary:
	return _necking_chart(
		"375",
		"The Flooded Necking",
		"A flooded north necking passes north and west. East and south stop. While it is dry, every heading stops.",
		"High water opens north and west. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_376() -> Dictionary:
	return _necking_chart(
		"376",
		"The Turned Necking",
		"One click from east faces south. A flooded south necking passes south and east and stops north and west. A flooded north listel passes north and east, so the north keep lights.",
		"The necking faces south. South and east pass.",
		90,
		180,
		true,
		false
	)


static func chart_377() -> Dictionary:
	return _necking_chart(
		"377",
		"The Listel Miss",
		"A flooded north listel passes north and east, so the east keep lights and the west dock stays dark.",
		"North and west pass. The listel misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_378() -> Dictionary:
	return _necking_chart(
		"378",
		"The Annulet West",
		"A flooded north annulet passes only west, so it misses the north beam of the pair.",
		"North and west pass. The annulet misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_379() -> Dictionary:
	return _necking_chart(
		"379",
		"The Echinus Beam",
		"A flooded north echinus passes only east, which is a keep on this chart.",
		"North and west pass. The echinus misses that pair.",
		90,
		0,
		false,
		false
	)


static func chart_380() -> Dictionary:
	return _necking_chart(
		"380",
		"The Rebate Keep",
		"A flooded north rebate passes only south, which is a keep. A dry rebate stops every heading.",
		"North and west pass. The rebate misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_381() -> Dictionary:
	return _necking_chart(
		"381",
		"The Abacus West",
		"A flooded north abacus passes only north, so it misses the west beam of the pair. A dry abacus stops every heading.",
		"North and west pass. The abacus misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_382() -> Dictionary:
	return _necking_chart(
		"382",
		"The Necking Line",
		"Raise the tide to the necking's row. Under water, north and west pass. A flooded north throat passes only south, which is a keep. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the necking. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _taenia_lane(prefix: String, ox: int, open_ew: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, open_ew),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, open_ew),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not open_ew),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, not open_ew),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _taenia_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_ew: bool, boat: bool) -> Dictionary:
	var lane := _taenia_lane("", 0, open_ew)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": TAENIA,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_taenia("O", "Taenia", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_383() -> Dictionary:
	return _taenia_chart(
		"383",
		"The Flooded Taenia",
		"A flooded north taenia passes north and south. East and west stop. While it is dry, every heading stops. A flooded south taenia passes the same pair.",
		"High water opens north and south. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_384() -> Dictionary:
	return _taenia_chart(
		"384",
		"The Turned Taenia",
		"One click from north faces east. A flooded east taenia passes east and west and stops north and south. A flooded west taenia passes the same pair.",
		"The taenia faces east. East and west pass.",
		0,
		90,
		true,
		false
	)


static func chart_385() -> Dictionary:
	return _taenia_chart(
		"385",
		"The Listel Axis",
		"A flooded north listel passes north and east, so the east keep lights and the south dock stays dark.",
		"North and south pass. The listel misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_386() -> Dictionary:
	return _taenia_chart(
		"386",
		"The Necking Miss",
		"A flooded north necking passes north and west, so the west keep lights and the south dock stays dark.",
		"North and south pass. The necking misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_387() -> Dictionary:
	return _taenia_chart(
		"387",
		"The Annulet Pair",
		"A flooded north annulet passes only west, which is a keep, and misses the south beam.",
		"North and south pass. The annulet misses that pair.",
		90,
		0,
		false,
		false
	)


static func chart_388() -> Dictionary:
	return _taenia_chart(
		"388",
		"The Echinus Pair",
		"A flooded north echinus passes only east, which is a keep, and misses both open docks.",
		"North and south pass. The echinus misses that pair.",
		180,
		0,
		false,
		false
	)


static func chart_389() -> Dictionary:
	return _taenia_chart(
		"389",
		"The Rebate Axis",
		"A flooded north rebate passes only south, so it misses the north beam. A dry rebate stops every heading.",
		"North and south pass. The rebate misses that pair.",
		270,
		0,
		false,
		false
	)


static func chart_390() -> Dictionary:
	return _taenia_chart(
		"390",
		"The Taenia Line",
		"Raise the tide to the taenia's row. Under water, north and south pass. A flooded north abacus passes only north and misses the south beam. A flooded north throat passes only south and misses the north beam. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the taenia. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _baguette_lane(prefix: String, ox: int, open_east: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, false),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, not open_east),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, false),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, open_east),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _baguette_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_east: bool, boat: bool) -> Dictionary:
	var lane := _baguette_lane("", 0, open_east)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": BAGUETTE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_baguette("O", "Baguette", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_391() -> Dictionary:
	return _baguette_chart(
		"391",
		"The Flooded Baguette",
		"A flooded north baguette passes north, east, and west, and stops south. While it is dry, every heading stops.",
		"High water opens north, east, and west. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_392() -> Dictionary:
	return _baguette_chart(
		"392",
		"The Turned Baguette",
		"One click from north faces east. A flooded east baguette passes east, north, and south, and stops west.",
		"The baguette faces east. East, north, and south pass.",
		0,
		90,
		true,
		false
	)


static func chart_393() -> Dictionary:
	return _baguette_chart(
		"393",
		"The Listel Spread",
		"A flooded north listel passes north and east, so the west dock stays dark.",
		"North, east, and west pass. The listel misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_394() -> Dictionary:
	return _baguette_chart(
		"394",
		"The Necking Spread",
		"A flooded north necking passes north and west, so the east dock stays dark.",
		"North, east, and west pass. The necking misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_395() -> Dictionary:
	return _baguette_chart(
		"395",
		"The Taenia Miss",
		"A flooded north taenia passes north and south, so the south keep lights and the east and west docks stay dark.",
		"North, east, and west pass. The taenia misses that set.",
		90,
		0,
		false,
		false
	)


static func chart_396() -> Dictionary:
	return _baguette_chart(
		"396",
		"The Annulet Keep",
		"A flooded north annulet passes only west, so the north and east docks stay dark.",
		"North, east, and west pass. The annulet misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_397() -> Dictionary:
	return _baguette_chart(
		"397",
		"The Echinus Keep",
		"A flooded north echinus passes only east, so the north and west docks stay dark.",
		"North, east, and west pass. The echinus misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_398() -> Dictionary:
	return _baguette_chart(
		"398",
		"The Baguette Line",
		"Raise the tide to the baguette's row. Under water, north, east, and west pass. A flooded north rebate passes only south, which is a keep. A flooded north abacus passes only north and misses east and west. A flooded north throat passes only south, which is a keep. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the baguette. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _reglet_lane(prefix: String, ox: int, open_east: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, open_east),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, false),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, false),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, not open_east),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _reglet_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, open_east: bool, boat: bool) -> Dictionary:
	var lane := _reglet_lane("", 0, open_east)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": REGLET,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_reglet("O", "Reglet", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_399() -> Dictionary:
	return _reglet_chart(
		"399",
		"The Flooded Reglet",
		"A flooded north reglet passes north, south, and east, and stops west. While it is dry, every heading stops.",
		"High water opens north, south, and east. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_400() -> Dictionary:
	return _reglet_chart(
		"400",
		"The Turned Reglet",
		"One click from north faces east. A flooded east reglet passes east, west, and south, and stops north.",
		"The reglet faces east. East, west, and south pass.",
		0,
		90,
		true,
		false
	)


static func chart_401() -> Dictionary:
	return _reglet_chart(
		"401",
		"The Listel West",
		"A flooded north listel passes north and east, so the south dock stays dark.",
		"North, south, and east pass. The listel misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_402() -> Dictionary:
	return _reglet_chart(
		"402",
		"The Necking East",
		"A flooded north necking passes north and west, so the west keep lights and the south and east docks stay dark.",
		"North, south, and east pass. The necking misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_403() -> Dictionary:
	return _reglet_chart(
		"403",
		"The Taenia East",
		"A flooded north taenia passes north and south, so the east dock stays dark.",
		"North, south, and east pass. The taenia misses that set.",
		90,
		0,
		false,
		false
	)


static func chart_404() -> Dictionary:
	return _reglet_chart(
		"404",
		"The Baguette South",
		"A flooded north baguette passes north, east, and west, and stops south, so the south dock stays dark.",
		"North, south, and east pass. The baguette misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_405() -> Dictionary:
	return _reglet_chart(
		"405",
		"The Annulet Dark",
		"A flooded north annulet passes only west, which is a keep, so the north, south, and east docks stay dark.",
		"North, south, and east pass. The annulet misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_406() -> Dictionary:
	return _reglet_chart(
		"406",
		"The Reglet Line",
		"Raise the tide to the reglet's row. Under water, north, south, and east pass. A flooded north echinus passes only east and misses north and south. A flooded north rebate passes only south and misses north and east. A flooded north abacus passes only north and misses south and east. A flooded north throat passes only south and misses north and east. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the reglet. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _billet_lane(prefix: String, ox: int, east_facing: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, false),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, east_facing),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not east_facing),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, false),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _billet_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, east_facing: bool, boat: bool) -> Dictionary:
	var lane := _billet_lane("", 0, east_facing)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": BILLET,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_billet("O", "Billet", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_407() -> Dictionary:
	return _billet_chart(
		"407",
		"The Flooded Billet",
		"A flooded north billet passes north, south, and west, and stops east. While it is dry, every heading stops.",
		"High water opens north, south, and west. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_408() -> Dictionary:
	return _billet_chart(
		"408",
		"The Turned Billet",
		"One click from north faces east. A flooded east billet passes east, west, and north, and stops south.",
		"The billet faces east. East, west, and north pass.",
		0,
		90,
		true,
		false
	)


static func chart_409() -> Dictionary:
	return _billet_chart(
		"409",
		"The Listel South",
		"A flooded north listel passes north and east, so the east keep lights and the south and west docks stay dark.",
		"North, south, and west pass. The listel misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_410() -> Dictionary:
	return _billet_chart(
		"410",
		"The Necking South",
		"A flooded north necking passes north and west, so the south dock stays dark.",
		"North, south, and west pass. The necking misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_411() -> Dictionary:
	return _billet_chart(
		"411",
		"The Taenia West",
		"A flooded north taenia passes north and south, so the west dock stays dark.",
		"North, south, and west pass. The taenia misses that set.",
		90,
		0,
		false,
		false
	)


static func chart_412() -> Dictionary:
	return _billet_chart(
		"412",
		"The Baguette Dark",
		"A flooded north baguette passes north, east, and west, and stops south, so the east keep lights and the south dock stays dark.",
		"North, south, and west pass. The baguette misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_413() -> Dictionary:
	return _billet_chart(
		"413",
		"The Reglet West",
		"A flooded north reglet passes north, south, and east, and stops west, so the east keep lights and the west dock stays dark.",
		"North, south, and west pass. The reglet misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_414() -> Dictionary:
	return _billet_chart(
		"414",
		"The Billet Line",
		"Raise the tide to the billet's row. Under water, north, south, and west pass. A flooded north annulet passes only west and misses north and south. A flooded north echinus passes only east, which is a keep, and misses north, south, and west. A flooded north rebate passes only south and misses north and west. A flooded north abacus passes only north and misses south and west. A flooded north throat passes only south and misses north and west. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the billet. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _reed_lane(prefix: String, ox: int) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, false),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, false),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, false),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, false),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _reed_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, boat: bool) -> Dictionary:
	var lane := _reed_lane("", 0)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": REED,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_reed("O", "Reed", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_415() -> Dictionary:
	return _reed_chart(
		"415",
		"The Flooded Reed",
		"A flooded reed passes north, east, south, and west. While it is dry, every heading stops. One click still passes every heading under water.",
		"High water opens every heading. Low water stops every heading.",
		90,
		0,
		false
	)


static func chart_416() -> Dictionary:
	return _reed_chart(
		"416",
		"The Turned Reed",
		"One click from north faces east. A flooded east reed still passes east, west, north, and south.",
		"The reed faces east. Every heading still passes.",
		0,
		90,
		false
	)


static func chart_417() -> Dictionary:
	return _reed_chart(
		"417",
		"The Listel Pair",
		"A flooded north listel passes north and east, so the south and west docks stay dark.",
		"Every heading passes. The listel misses that set.",
		180,
		0,
		false
	)


static func chart_418() -> Dictionary:
	return _reed_chart(
		"418",
		"The Necking Pair",
		"A flooded north necking passes north and west, so the south and east docks stay dark.",
		"Every heading passes. The necking misses that set.",
		270,
		0,
		false
	)


static func chart_419() -> Dictionary:
	return _reed_chart(
		"419",
		"The Taenia Pair",
		"A flooded north taenia passes north and south, so the east and west docks stay dark.",
		"Every heading passes. The taenia misses that set.",
		90,
		0,
		false
	)


static func chart_420() -> Dictionary:
	return _reed_chart(
		"420",
		"The Baguette Dock",
		"A flooded north baguette passes north, east, and west, and stops south, so the south dock stays dark.",
		"Every heading passes. The baguette misses that set.",
		180,
		0,
		false
	)


static func chart_421() -> Dictionary:
	return _reed_chart(
		"421",
		"The Reglet Dock",
		"A flooded north reglet passes north, south, and east, and stops west, so the west dock stays dark.",
		"Every heading passes. The reglet misses that set.",
		270,
		0,
		false
	)


static func chart_422() -> Dictionary:
	return _reed_chart(
		"422",
		"The Reed Line",
		"Raise the tide to the reed's row. Under water, every heading passes. A flooded north billet passes north, south, and west, and stops east, so the east dock stays dark. A flooded north annulet passes only west. A flooded north echinus passes only east. A flooded north rebate passes only south. A flooded north abacus passes only north. A flooded north throat passes only south. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the reed. The hull stays dark.",
		90,
		0,
		true
	)


static func _staff_lane(prefix: String, ox: int, south_east: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, true),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, false),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not south_east),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, south_east),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _staff_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool, boat: bool) -> Dictionary:
	var lane := _staff_lane("", 0, south_east)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": STAFF,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_staff("O", "Staff", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_423() -> Dictionary:
	return _staff_chart(
		"423",
		"The Flooded Staff",
		"A flooded north staff passes south and east, and stops north and west. While it is dry, every heading stops. One click faces east and south and west pass.",
		"High water opens south and east. Low water stops every heading.",
		90,
		0,
		true,
		false
	)


static func chart_424() -> Dictionary:
	return _staff_chart(
		"424",
		"The Turned Staff",
		"One click faces the staff east. South and west pass, and north and east stop. The north and east docks stay dark.",
		"The east facing opens south and west.",
		0,
		90,
		false,
		false
	)


static func chart_425() -> Dictionary:
	return _staff_chart(
		"425",
		"The Listel Keep",
		"A flooded north listel passes north and east, so the north keep lights and the south dock stays dark.",
		"South and east pass. The listel misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_426() -> Dictionary:
	return _staff_chart(
		"426",
		"The Necking Keep",
		"A flooded north necking passes north and west, so both keeps light and the south and east docks stay dark.",
		"South and east pass. The necking misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_427() -> Dictionary:
	return _staff_chart(
		"427",
		"The Taenia Dock",
		"A flooded north taenia passes north and south, so the north keep lights and the east dock stays dark.",
		"South and east pass. The taenia misses that set.",
		90,
		0,
		true,
		false
	)


static func chart_428() -> Dictionary:
	return _staff_chart(
		"428",
		"The Baguette Keep",
		"A flooded north baguette passes north, east, and west, and stops south, so the south dock stays dark.",
		"South and east pass. The baguette misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_429() -> Dictionary:
	return _staff_chart(
		"429",
		"The Reglet Keep",
		"A flooded north reglet passes north, south, and east, and stops west, so the north keep lights.",
		"South and east pass. The reglet misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_430() -> Dictionary:
	return _staff_chart(
		"430",
		"The Staff Line",
		"Raise the tide to the staff's row. Under water, south and east pass, and north and west stop. A flooded reed passes every heading, so the north and west keeps light. A flooded north billet passes north, south, and west, and stops east, so the east dock stays dark. A flooded north annulet passes only west. A flooded north echinus passes only east, so the south dock stays dark. A flooded north rebate passes only south, so the east dock stays dark. A flooded north abacus passes only north. A flooded north throat passes only south, so the east dock stays dark. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the staff. The hull stays dark.",
		90,
		0,
		true,
		true
	)


static func _thumb_lane(prefix: String, ox: int, south_east: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, true),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, false),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not south_east),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, south_east),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _thumb_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool, boat: bool) -> Dictionary:
	var lane := _thumb_lane("", 0, south_east)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": THUMB,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_thumb("O", "Thumb", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_431() -> Dictionary:
	return _thumb_chart(
		"431",
		"The Flooded Thumb",
		"A flooded north thumb passes south and west, and stops north and east. While it is dry, every heading stops. One click from south faces west, and east and south pass.",
		"High water opens south and west. Low water stops every heading.",
		90,
		0,
		false,
		false
	)


static func chart_432() -> Dictionary:
	return _thumb_chart(
		"432",
		"The Turned Thumb",
		"One click from south faces the thumb west. East and south pass, and north and west stop. The north and west docks stay dark.",
		"The west facing opens east and south.",
		180,
		270,
		true,
		false
	)


static func chart_433() -> Dictionary:
	return _thumb_chart(
		"433",
		"The Staff Keep",
		"A flooded north staff passes south and east, and stops north and west, so the east keep lights and the west dock stays dark.",
		"South and west pass. The staff misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_434() -> Dictionary:
	return _thumb_chart(
		"434",
		"The Reed Dark",
		"A flooded reed passes every heading, so the north and east keeps light.",
		"South and west pass. The reed misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_435() -> Dictionary:
	return _thumb_chart(
		"435",
		"The Billet Dark",
		"A flooded north billet passes north, south, and west, and stops east, so the north keep lights.",
		"South and west pass. The billet misses that set.",
		90,
		0,
		false,
		false
	)


static func chart_436() -> Dictionary:
	return _thumb_chart(
		"436",
		"The Reglet Shut",
		"A flooded north reglet passes north, south, and east, and stops west, so the west dock stays dark.",
		"South and west pass. The reglet misses that set.",
		180,
		0,
		false,
		false
	)


static func chart_437() -> Dictionary:
	return _thumb_chart(
		"437",
		"The Baguette Shut",
		"A flooded north baguette passes north, east, and west, and stops south, so the south dock stays dark.",
		"South and west pass. The baguette misses that set.",
		270,
		0,
		false,
		false
	)


static func chart_438() -> Dictionary:
	return _thumb_chart(
		"438",
		"The Thumb Line",
		"Raise the tide to the thumb's row. Under water, south and west pass, and north and east stop. A flooded north taenia passes north and south, so the north keep lights and the west dock stays dark. A flooded north necking passes north and west, so the north keep lights and the south dock stays dark. A flooded north listel passes north and east, so both keeps light and both docks stay dark. A flooded north annulet passes only west, so the south dock stays dark. A flooded north echinus passes only east, so both docks stay dark. A flooded north rebate passes only south, so the west dock stays dark. A flooded north abacus passes only north, so both docks stay dark. A flooded north throat passes only south, so the west dock stays dark. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the thumb. The hull stays dark.",
		90,
		0,
		false,
		true
	)


static func _roll_lane(prefix: String, ox: int, keep_north: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, keep_north),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, false),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not keep_north),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, false),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _roll_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, keep_north: bool, boat: bool) -> Dictionary:
	var lane := _roll_lane("", 0, keep_north)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": ROLL,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_roll("O", "Roll", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_439() -> Dictionary:
	return _roll_chart(
		"439",
		"The Flooded Roll",
		"A flooded north roll passes south, east, and west, and stops north. While it is dry, every heading stops. One click faces east and north, south, and west pass.",
		"High water opens south, east, and west. Low water stops every heading.",
		90,
		0,
		true,
		false
	)


static func chart_440() -> Dictionary:
	return _roll_chart(
		"440",
		"The Turned Roll",
		"One click faces the roll east. North, south, and west pass, and east stops. The east dock stays dark.",
		"The east facing opens north, south, and west.",
		0,
		90,
		false,
		false
	)


static func chart_441() -> Dictionary:
	return _roll_chart(
		"441",
		"The Thumb Keep",
		"A flooded north thumb passes south and west and stops north and east, so the east dock stays dark.",
		"South, east, and west pass. The thumb misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_442() -> Dictionary:
	return _roll_chart(
		"442",
		"The Staff Dock",
		"A flooded north staff passes south and east and stops north and west, so the west dock stays dark.",
		"South, east, and west pass. The staff misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_443() -> Dictionary:
	return _roll_chart(
		"443",
		"The Reed Shut",
		"A flooded reed passes every heading, so the north keep lights.",
		"South, east, and west pass. The reed misses that set.",
		90,
		0,
		true,
		false
	)


static func chart_444() -> Dictionary:
	return _roll_chart(
		"444",
		"The Taenia Keep",
		"A flooded north taenia passes north and south, so the north keep lights and the east and west docks stay dark.",
		"South, east, and west pass. The taenia misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_445() -> Dictionary:
	return _roll_chart(
		"445",
		"The Necking Shut",
		"A flooded north necking passes north and west, so the north keep lights and the south and east docks stay dark.",
		"South, east, and west pass. The necking misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_446() -> Dictionary:
	return _roll_chart(
		"446",
		"The Roll Line",
		"Raise the tide to the roll's row. Under water, south, east, and west pass, and north stops. A flooded north billet passes north, south, and west, and stops east, so the north keep lights and the east dock stays dark. A flooded north reglet passes north, south, and east, and stops west, so the north keep lights and the west dock stays dark. A flooded north baguette passes north, east, and west, and stops south, so the north keep lights and the south dock stays dark. A flooded north listel passes north and east, so the north keep lights and the south and west docks stay dark. A flooded north annulet passes only west. A flooded north echinus passes only east. A flooded north rebate passes only south. A flooded north abacus passes only north. A flooded north throat passes only south. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the roll. The hull stays dark.",
		90,
		0,
		true,
		true
	)


static func _gutta_lane(prefix: String, ox: int, east_west: bool) -> Dictionary:
	return {
		"lanterns": [
			_lantern(prefix + "Tn", ox + 2, 1, "S", "white"),
			_lantern(prefix + "Ts", ox + 4, 1, "S", "red"),
			_lantern(prefix + "Te", ox + 1, 2, "S", "blue"),
			_lantern(prefix + "Tw", ox + 8, 2, "S", "red"),
		],
		"docks": [
			_dock(prefix + "Nd", ox + 4, 3, "white", true, east_west),
			_dock(prefix + "Kb", ox + 4, 2, "blue", true, true),
			_dock(prefix + "Ks", ox + 2, 3, "red", true, east_west),
			_dock(prefix + "Ke", ox + 8, 3, "blue", true, not east_west),
			_dock(prefix + "Kw", ox + 1, 3, "red", true, not east_west),
		],
		"fixtures": [
			_fixture(prefix + "S24", "shutter", ox + 2, 4, 0),
			_fixture(prefix + "S25", "shutter", ox + 2, 5, 0),
			_fixture(prefix + "S26", "shutter", ox + 2, 6, 0),
			_fixture(prefix + "M27", "tide_mirror", ox + 2, 7, 90),
			_fixture(prefix + "S37", "shutter", ox + 3, 7, 0),
			_fixture(prefix + "M47", "tide_mirror", ox + 4, 7, 0),
			_fixture(prefix + "S46", "shutter", ox + 4, 6, 0),
			_fixture(prefix + "S45", "shutter", ox + 4, 5, 0),
			_fixture(prefix + "M14", "tide_mirror", ox + 1, 4, 90),
			_fixture(prefix + "S34", "shutter", ox + 3, 4, 0),
			_fixture(prefix + "S54", "shutter", ox + 5, 4, 0),
			_fixture(prefix + "S64", "shutter", ox + 6, 4, 0),
			_fixture(prefix + "S74", "shutter", ox + 7, 4, 0),
			_fixture(prefix + "M84", "tide_mirror", ox + 8, 4, 0),
		],
	}


static func _gutta_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, east_west: bool, boat: bool) -> Dictionary:
	var lane := _gutta_lane("", 0, east_west)
	var boats: Array = []
	if boat:
		boats.append(_boat("Hb", 1, 7))
	return {
		"id": id,
		"title": title,
		"harbor": GUTTA,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 1,
		"obstacles": [],
		"lanterns": lane["lanterns"],
		"docks": lane["docks"],
		"boats": boats,
		"fixtures": lane["fixtures"],
		"pieces": [
			_gutta("O", "Gutta", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_447() -> Dictionary:
	return _gutta_chart(
		"447",
		"The Flooded Gutta",
		"A flooded north gutta passes east and west, and stops north and south. While it is dry, only the facing passes. One click faces east and only north and south pass.",
		"High water opens east and west. Low water opens only the facing.",
		90,
		0,
		true,
		false
	)


static func chart_448() -> Dictionary:
	return _gutta_chart(
		"448",
		"The Turned Gutta",
		"One click faces the gutta east. North and south pass, and east and west stop. The east and west docks stay dark.",
		"The east facing opens north and south.",
		0,
		90,
		false,
		false
	)


static func chart_449() -> Dictionary:
	return _gutta_chart(
		"449",
		"The Roll Keep",
		"A flooded north roll passes south, east, and west, and stops north, so the south keep lights.",
		"East and west pass. The roll misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_450() -> Dictionary:
	return _gutta_chart(
		"450",
		"The Thumb Dock",
		"A flooded north thumb passes south and west and stops north and east, so the south keep lights and the east dock stays dark.",
		"East and west pass. The thumb misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_451() -> Dictionary:
	return _gutta_chart(
		"451",
		"The Staff Shut",
		"A flooded north staff passes south and east and stops north and west, so the south keep lights and the west dock stays dark.",
		"East and west pass. The staff misses that set.",
		90,
		0,
		true,
		false
	)


static func chart_452() -> Dictionary:
	return _gutta_chart(
		"452",
		"The Reed Keep",
		"A flooded reed passes every heading, so the north and south keeps light.",
		"East and west pass. The reed misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_453() -> Dictionary:
	return _gutta_chart(
		"453",
		"The Taenia Axis",
		"A flooded north taenia passes north and south, so both keeps light and both docks stay dark. An east taenia passes this same east and west.",
		"East and west pass. The north taenia misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_454() -> Dictionary:
	return _gutta_chart(
		"454",
		"The Gutta Line",
		"Raise the tide to the gutta's row. Under water, east and west pass, and north and south stop. A flooded north billet passes north, south, and west, and stops east, so both keeps light and the east dock stays dark. A flooded north reglet passes north, south, and east, and stops west, so both keeps light and the west dock stays dark. A flooded north baguette passes north, east, and west, and stops south, so the north keep lights. A flooded north necking passes north and west, so the north keep lights and the east dock stays dark. A flooded north listel passes north and east, so the north keep lights and the west dock stays dark. A flooded north annulet passes only west, so the east dock stays dark. A flooded north echinus passes only east, so the west dock stays dark. A flooded north rebate passes only south, so both docks stay dark. A flooded north abacus passes only north, so both docks stay dark. A flooded north throat passes only south, so both docks stay dark. Low water lights the hull and leaves those docks dark.",
		"The flood line stands on the gutta. The hull stays dark.",
		90,
		0,
		true,
		true
	)


static func _dentil_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_west: bool, boat: bool) -> Dictionary:
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
	]
	var fixtures: Array = []
	var boats: Array = []
	if boat:
		lanterns.append(_lantern("Lh", 7, 1, "S", "white"))
		fixtures.append(_fixture("Ma", "tide_mirror", 7, 4, 90))
		fixtures.append(_fixture("Mb", "tide_mirror", 8, 4, 0))
		boats.append(_boat("Hb", 8, 3))
	return {
		"id": id,
		"title": title,
		"harbor": DENTIL,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, south_west),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, not south_west),
			_dock("Ke", 5, 4, "blue", true, true),
			_dock("Kw", 2, 4, "red", true, false),
		],
		"boats": boats,
		"fixtures": fixtures,
		"pieces": [
			_dentil("O", "Dentil", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_455() -> Dictionary:
	return _dentil_chart(
		"455",
		"The Dry Dentil",
		"A dry north dentil passes south and west, and stops north and east. While it is flooded, north and south pass. One click faces east and only west and north pass.",
		"Low water opens south and west. The north and east docks stay dark.",
		90,
		0,
		true,
		false
	)


static func chart_456() -> Dictionary:
	return _dentil_chart(
		"456",
		"The Turned Dentil",
		"One click faces the dentil east. West and north pass, and south and east stop. The south and east docks stay dark.",
		"The east facing opens west and north.",
		0,
		90,
		false,
		false
	)


static func chart_457() -> Dictionary:
	return _dentil_chart(
		"457",
		"The Gutta Dock",
		"A dry north gutta passes only north, so the north keep lights and the south and west docks stay dark. A dry south gutta passes only south.",
		"South and west pass. The gutta misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_458() -> Dictionary:
	return _dentil_chart(
		"458",
		"The Roll Shut",
		"A dry roll stops every heading, so the south and west docks stay dark.",
		"South and west pass. The roll misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_459() -> Dictionary:
	return _dentil_chart(
		"459",
		"The Thumb Dark",
		"A dry thumb stops every heading, so the south and west docks stay dark. A flooded north thumb passes this same south and west.",
		"South and west pass. The dry thumb misses that set.",
		90,
		0,
		true,
		false
	)


static func chart_460() -> Dictionary:
	return _dentil_chart(
		"460",
		"The Taenia Dark",
		"A dry taenia stops every heading, so the south and west docks stay dark. A flooded north taenia passes north and south.",
		"South and west pass. The dry taenia misses that set.",
		180,
		0,
		true,
		false
	)


static func chart_461() -> Dictionary:
	return _dentil_chart(
		"461",
		"The Reed Stop",
		"A dry reed stops every heading, so the south and west docks stay dark. A flooded reed passes every heading.",
		"South and west pass. The dry reed misses that set.",
		270,
		0,
		true,
		false
	)


static func chart_462() -> Dictionary:
	return _dentil_chart(
		"462",
		"The Dentil Line",
		"Leave the tide below the dentil. While it is dry, south and west pass, and north and east stop. A dry staff stops every heading, so both docks stay dark. A dry billet stops every heading, so both docks stay dark. A dry reglet stops every heading, so both docks stay dark. A dry baguette stops every heading, so both docks stay dark. A dry necking stops every heading, so both docks stay dark. A dry listel stops every heading, so both docks stay dark. A dry annulet passes north, east, and west, so the north and east keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and east keeps light and the south dock stays dark. A dry rebate stops every heading, so both docks stay dark. A dry abacus stops every heading, so both docks stay dark. A dry throat passes north, east, and west, so the north and east keeps light and the south dock stays dark. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the dentil. The hull stays dark.",
		90,
		0,
		true,
		true
	)


static func _cymatium(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "cymatium",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _cymatium_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool) -> Dictionary:
	# The hull path is on every chart. A flooded turn opens the same docks a
	# dry facing opened, and high water lights the hull so that turn does not clear.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": CYMATIUM,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, true),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, not south_east),
			_dock("Kw", 2, 4, "red", true, south_east),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_cymatium("O", "Cymatium", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_463() -> Dictionary:
	return _cymatium_chart(
		"463",
		"The Dry Cymatium",
		"While the cymatium is dry, the opposite and the next clockwise heading pass. A dry north cymatium passes south and east, and stops north and west. One click faces east and only south and west pass. Opposite dry facings do not share that set. A dry torus passes this same south and east and stays shut under water. High water lights the hull.",
		"South and east pass. North and west stay dark. The hull stays dark.",
		90,
		0,
		true
	)


static func chart_464() -> Dictionary:
	return _cymatium_chart(
		"464",
		"The Turned Cymatium",
		"One click from north faces the cymatium east, and only south and west pass. A dry north cymatium passes south and east, so that facing lights the east dock and leaves the west dock dark.",
		"South and west pass. The east dock stays dark.",
		0,
		90,
		false
	)


static func chart_465() -> Dictionary:
	return _cymatium_chart(
		"465",
		"The Dentil Miss",
		"A dry north dentil passes south and west, so the west dock lights and the east dock stays dark. A dry north cymatium passes south and east.",
		"South and east pass. The dry dentil misses that set.",
		180,
		0,
		true
	)


static func chart_466() -> Dictionary:
	return _cymatium_chart(
		"466",
		"The Gutta Miss",
		"A dry north gutta passes only north, so the north dock lights and the south dock stays dark. A flooded north gutta passes east and west.",
		"South and east pass. The dry gutta misses that set.",
		270,
		0,
		true
	)


static func chart_467() -> Dictionary:
	return _cymatium_chart(
		"467",
		"The Roll Miss",
		"A dry roll stops every heading, so the south and east docks stay dark. A flooded north roll passes south, east, and west.",
		"South and east pass. The dry roll misses that set.",
		90,
		0,
		true
	)


static func chart_468() -> Dictionary:
	return _cymatium_chart(
		"468",
		"The Thumb Miss",
		"A dry thumb stops every heading, so the south and east docks stay dark. A flooded north thumb passes south and west.",
		"South and east pass. The dry thumb misses that set.",
		180,
		0,
		true
	)


static func chart_469() -> Dictionary:
	return _cymatium_chart(
		"469",
		"The Reed Miss",
		"A dry reed stops every heading, so the south and east docks stay dark. A flooded reed passes every heading.",
		"South and east pass. The dry reed misses that set.",
		270,
		0,
		true
	)


static func chart_470() -> Dictionary:
	return _cymatium_chart(
		"470",
		"The Cymatium Line",
		"Leave the tide below the cymatium. While it is dry, south and east pass, and north and west stop. A dry torus passes this same south and east and stays shut under water. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry staff stops every heading, so the south and east docks stay dark. A dry billet stops every heading, so the south and east docks stay dark. A dry reglet stops every heading, so the south and east docks stay dark. A dry baguette stops every heading, so the south and east docks stay dark. A dry necking stops every heading, so the south and east docks stay dark. A dry listel stops every heading, so the south and east docks stay dark. A dry annulet passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry rebate stops every heading, so the south and east docks stay dark. A dry abacus stops every heading, so the south and east docks stay dark. A dry throat passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry gutta passes only north. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the cymatium. The hull stays dark.",
		90,
		0,
		true
	)


static func _regula(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "regula",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _regula_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool) -> Dictionary:
	# The hull path is on every chart. A flooded turn can open the docks a
	# dry facing opened, and high water lights the hull so that turn does not clear.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": REGULA,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, true),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, not south_east),
			_dock("Kw", 2, 4, "red", true, south_east),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_regula("O", "Regula", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_471() -> Dictionary:
	return _regula_chart(
		"471",
		"The Dry Regula",
		"While the regula is dry, the opposite and the next clockwise heading pass. A dry north regula passes south and east, and stops north and west. One click faces east and only south and west pass. Opposite dry facings do not share that set. No straight dry set is still unused. A dry torus and a dry cymatium pass this same south and east. The torus stays shut under water. A flooded cymatium passes north and east. A flooded north regula passes north and west. High water lights the hull.",
		"South and east pass. North and west stay dark. The hull stays dark.",
		90,
		0,
		true
	)


static func chart_472() -> Dictionary:
	return _regula_chart(
		"472",
		"The Turned Regula",
		"One click from north faces the regula east, and only south and west pass. A dry north regula passes south and east, so that facing lights the east dock and leaves the west dock dark.",
		"South and west pass. The east dock stays dark.",
		0,
		90,
		false
	)


static func chart_473() -> Dictionary:
	return _regula_chart(
		"473",
		"The Dentil Pair",
		"A dry north dentil passes south and west, so the west dock lights and the east dock stays dark. A dry north regula passes south and east.",
		"South and east pass. The dry dentil misses that set.",
		180,
		0,
		true
	)


static func chart_474() -> Dictionary:
	return _regula_chart(
		"474",
		"The Gutta Face",
		"A dry north gutta passes only north, so the north dock lights and the south dock stays dark. A flooded north gutta passes east and west.",
		"South and east pass. The dry gutta misses that set.",
		270,
		0,
		true
	)


static func chart_475() -> Dictionary:
	return _regula_chart(
		"475",
		"The Roll Stop",
		"A dry roll stops every heading, so the south and east docks stay dark. A flooded north roll passes south, east, and west.",
		"South and east pass. The dry roll misses that set.",
		90,
		0,
		true
	)


static func chart_476() -> Dictionary:
	return _regula_chart(
		"476",
		"The Thumb Stop",
		"A dry thumb stops every heading, so the south and east docks stay dark. A flooded north thumb passes south and west.",
		"South and east pass. The dry thumb misses that set.",
		180,
		0,
		true
	)


static func chart_477() -> Dictionary:
	return _regula_chart(
		"477",
		"The Reed Halt",
		"A dry reed stops every heading, so the south and east docks stay dark. A flooded reed passes every heading.",
		"South and east pass. The dry reed misses that set.",
		270,
		0,
		true
	)


static func chart_478() -> Dictionary:
	return _regula_chart(
		"478",
		"The Regula Line",
		"Leave the tide below the regula. While it is dry, south and east pass, and north and west stop. No straight dry set is still unused. A dry torus passes this same south and east and stays shut under water. A dry cymatium passes this same south and east, and under water it passes north and east. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry staff stops every heading, so the south and east docks stay dark. A dry billet stops every heading, so the south and east docks stay dark. A dry reglet stops every heading, so the south and east docks stay dark. A dry baguette stops every heading, so the south and east docks stay dark. A dry necking stops every heading, so the south and east docks stay dark. A dry listel stops every heading, so the south and east docks stay dark. A dry annulet passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry rebate stops every heading, so the south and east docks stay dark. A dry abacus stops every heading, so the south and east docks stay dark. A dry throat passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry gutta passes only north. A flooded north necking passes north and west and stays shut while dry. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the regula. The hull stays dark.",
		90,
		0,
		true
	)


static func _apophyge(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "apophyge",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _apophyge_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool) -> Dictionary:
	# The hull path is on every chart. High water lights the hull, so a flooded
	# turn does not clear even when its open docks match a dry facing.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": APOPHYGE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, true),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, not south_east),
			_dock("Kw", 2, 4, "red", true, south_east),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_apophyge("O", "Apophyge", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_479() -> Dictionary:
	return _apophyge_chart(
		"479",
		"The Dry Apophyge",
		"While the apophyge is dry, the opposite and the next clockwise heading pass. A dry north apophyge passes south and east, and stops north and west. One click faces east and only south and west pass. Opposite dry facings do not share that set. No straight dry set is still unused. A dry torus, a dry cymatium, and a dry regula pass this same south and east. The torus stays shut under water. A flooded regula passes north and west. A flooded north apophyge passes south and west. High water lights the hull.",
		"South and east pass. North and west stay dark. The hull stays dark.",
		90,
		0,
		true
	)


static func chart_480() -> Dictionary:
	return _apophyge_chart(
		"480",
		"The Turned Apophyge",
		"One click from north faces the apophyge east, and only south and west pass. A dry north apophyge passes south and east, so that facing lights the east dock and leaves the west dock dark.",
		"South and west pass. The east dock stays dark.",
		0,
		90,
		false
	)


static func chart_481() -> Dictionary:
	return _apophyge_chart(
		"481",
		"The West Dentil",
		"A dry north dentil passes south and west, so the west dock lights and the east dock stays dark. A dry north apophyge passes south and east.",
		"South and east pass. The dry dentil misses that set.",
		180,
		0,
		true
	)


static func chart_482() -> Dictionary:
	return _apophyge_chart(
		"482",
		"The North Gutta",
		"A dry north gutta passes only north, so the north dock lights and the south dock stays dark. A flooded north gutta passes east and west.",
		"South and east pass. The dry gutta misses that set.",
		270,
		0,
		true
	)


static func chart_483() -> Dictionary:
	return _apophyge_chart(
		"483",
		"The Stopped Roll",
		"A dry roll stops every heading, so the south and east docks stay dark. A flooded north roll passes south, east, and west.",
		"South and east pass. The dry roll misses that set.",
		90,
		0,
		true
	)


static func chart_484() -> Dictionary:
	return _apophyge_chart(
		"484",
		"The Dark Thumb",
		"A dry thumb stops every heading, so the south and east docks stay dark. A flooded north thumb passes south and west.",
		"South and east pass. The dry thumb misses that set.",
		180,
		0,
		true
	)


static func chart_485() -> Dictionary:
	return _apophyge_chart(
		"485",
		"The Halted Reed",
		"A dry reed stops every heading, so the south and east docks stay dark. A flooded reed passes every heading.",
		"South and east pass. The dry reed misses that set.",
		270,
		0,
		true
	)


static func chart_486() -> Dictionary:
	return _apophyge_chart(
		"486",
		"The Apophyge Line",
		"Leave the tide below the apophyge. While it is dry, south and east pass, and north and west stop. No straight dry set is still unused. A dry torus passes this same south and east and stays shut under water. A dry cymatium passes this same south and east, and under water it passes north and east. A dry regula passes this same south and east, and under water it passes north and west. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry staff stops every heading, so the south and east docks stay dark. A dry billet stops every heading, so the south and east docks stay dark. A dry reglet stops every heading, so the south and east docks stay dark. A dry baguette stops every heading, so the south and east docks stay dark. A dry necking stops every heading, so the south and east docks stay dark. A dry listel stops every heading, so the south and east docks stay dark. A dry annulet passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry rebate stops every heading, so the south and east docks stay dark. A dry abacus stops every heading, so the south and east docks stay dark. A dry throat passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry gutta passes only north. A flooded north thumb passes south and west and stays shut while dry. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the apophyge. The hull stays dark.",
		90,
		0,
		true
	)


static func _plinth(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "plinth",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _plinth_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool) -> Dictionary:
	# The hull path is on every chart. High water lights the hull, so a flooded
	# turn does not clear even when its open docks match a dry facing.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": PLINTH,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, true),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, not south_east),
			_dock("Kw", 2, 4, "red", true, south_east),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_plinth("O", "Plinth", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_487() -> Dictionary:
	return _plinth_chart(
		"487",
		"The Dry Plinth",
		"While the plinth is dry, the opposite and the next clockwise heading pass. A dry north plinth passes south and east, and stops north and west. One click faces east and only south and west pass. Opposite dry facings do not share that set. No straight dry set is still unused. A dry torus, a dry cymatium, a dry regula, and a dry apophyge pass this same south and east. The torus stays shut under water. A flooded north staff passes south and east, so this plinth does not take that water. A flooded north plinth passes north and south. High water lights the hull.",
		"South and east pass. North and west stay dark. The hull stays dark.",
		90,
		0,
		true
	)


static func chart_488() -> Dictionary:
	return _plinth_chart(
		"488",
		"The Turned Plinth",
		"One click from north faces the plinth east, and only south and west pass. A dry north plinth passes south and east, so that facing lights the east dock and leaves the west dock dark.",
		"South and west pass. The east dock stays dark.",
		0,
		90,
		false
	)


static func chart_489() -> Dictionary:
	return _plinth_chart(
		"489",
		"The South Dentil",
		"A dry north dentil passes south and west, so the west dock lights and the east dock stays dark. A dry north plinth passes south and east.",
		"South and east pass. The dry dentil misses that set.",
		180,
		0,
		true
	)


static func chart_490() -> Dictionary:
	return _plinth_chart(
		"490",
		"The Open Gutta",
		"A dry north gutta passes only north, so the north dock lights and the south dock stays dark. A flooded north gutta passes east and west.",
		"South and east pass. The dry gutta misses that set.",
		270,
		0,
		true
	)


static func chart_491() -> Dictionary:
	return _plinth_chart(
		"491",
		"The Idle Roll",
		"A dry roll stops every heading, so the south and east docks stay dark. A flooded north roll passes south, east, and west.",
		"South and east pass. The dry roll misses that set.",
		90,
		0,
		true
	)


static func chart_492() -> Dictionary:
	return _plinth_chart(
		"492",
		"The Closed Thumb",
		"A dry thumb stops every heading, so the south and east docks stay dark. A flooded north thumb passes south and west.",
		"South and east pass. The dry thumb misses that set.",
		180,
		0,
		true
	)


static func chart_493() -> Dictionary:
	return _plinth_chart(
		"493",
		"The Silent Reed",
		"A dry reed stops every heading, so the south and east docks stay dark. A flooded reed passes every heading.",
		"South and east pass. The dry reed misses that set.",
		270,
		0,
		true
	)


static func chart_494() -> Dictionary:
	return _plinth_chart(
		"494",
		"The Plinth Line",
		"Leave the tide below the plinth. While it is dry, south and east pass, and north and west stop. No straight dry set is still unused. A dry torus passes this same south and east and stays shut under water. A dry cymatium passes this same south and east, and under water it passes north and east. A dry regula passes this same south and east, and under water it passes north and west. A dry apophyge passes this same south and east, and under water it passes south and west. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry staff stops every heading, so the south and east docks stay dark. A flooded north staff passes south and east. A dry billet stops every heading, so the south and east docks stay dark. A dry reglet stops every heading, so the south and east docks stay dark. A dry baguette stops every heading, so the south and east docks stay dark. A dry necking stops every heading, so the south and east docks stay dark. A dry listel stops every heading, so the south and east docks stay dark. A dry annulet passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry rebate stops every heading, so the south and east docks stay dark. A dry abacus stops every heading, so the south and east docks stay dark. A dry throat passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry gutta passes only north. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the plinth. The hull stays dark.",
		90,
		0,
		true
	)


static func _mutule(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "mutule",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _mutule_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int, south_east: bool) -> Dictionary:
	# The hull path is on every chart. High water lights the hull, so a flooded
	# turn does not clear even when its open docks match a dry facing.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": MUTULE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, true),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, not south_east),
			_dock("Kw", 2, 4, "red", true, south_east),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_mutule("O", "Mutule", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_495() -> Dictionary:
	return _mutule_chart(
		"495",
		"The Dry Mutule",
		"While the mutule is dry, the opposite and the next clockwise heading pass. A dry north mutule passes south and east, and stops north and west. One click faces east and only south and west pass. Opposite dry facings do not share that set. No straight dry set is still unused. A dry torus, a dry cymatium, a dry regula, a dry apophyge, and a dry plinth pass this same south and east. The torus stays shut under water. A flooded north gutta passes east and west, so this mutule does not take the two perpendiculars. No straight flooded set is still unused. A flooded north mutule passes east, south, and west. A flooded north roll passes that same water. High water lights the hull.",
		"South and east pass. North and west stay dark. The hull stays dark.",
		90,
		0,
		true
	)


static func chart_496() -> Dictionary:
	return _mutule_chart(
		"496",
		"The Turned Mutule",
		"One click from north faces the mutule east, and only south and west pass. A dry north mutule passes south and east, so that facing lights the east dock and leaves the west dock dark.",
		"South and west pass. The east dock stays dark.",
		0,
		90,
		false
	)


static func chart_497() -> Dictionary:
	return _mutule_chart(
		"497",
		"The Late Dentil",
		"A dry north dentil passes south and west, so the west dock lights and the east dock stays dark. A dry north mutule passes south and east.",
		"South and east pass. The dry dentil misses that set.",
		180,
		0,
		true
	)


static func chart_498() -> Dictionary:
	return _mutule_chart(
		"498",
		"The Lone Gutta",
		"A dry north gutta passes only north, so the north dock lights and the south dock stays dark. A flooded north gutta passes east and west.",
		"South and east pass. The dry gutta misses that set.",
		270,
		0,
		true
	)


static func chart_499() -> Dictionary:
	return _mutule_chart(
		"499",
		"The Resting Roll",
		"A dry roll stops every heading, so the south and east docks stay dark. A flooded north roll passes south, east, and west.",
		"South and east pass. The dry roll misses that set.",
		90,
		0,
		true
	)


static func chart_500() -> Dictionary:
	return _mutule_chart(
		"500",
		"The Blank Thumb",
		"A dry thumb stops every heading, so the south and east docks stay dark. A flooded north thumb passes south and west.",
		"South and east pass. The dry thumb misses that set.",
		180,
		0,
		true
	)


static func chart_501() -> Dictionary:
	return _mutule_chart(
		"501",
		"The Faint Reed",
		"A dry reed stops every heading, so the south and east docks stay dark. A flooded reed passes every heading.",
		"South and east pass. The dry reed misses that set.",
		270,
		0,
		true
	)


static func chart_502() -> Dictionary:
	return _mutule_chart(
		"502",
		"The Mutule Line",
		"Leave the tide below the mutule. While it is dry, south and east pass, and north and west stop. No straight dry set is still unused. A dry torus passes this same south and east and stays shut under water. A dry cymatium passes this same south and east, and under water it passes north and east. A dry regula passes this same south and east, and under water it passes north and west. A dry apophyge passes this same south and east, and under water it passes south and west. A dry plinth passes this same south and east, and under water it passes north and south. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry staff stops every heading, so the south and east docks stay dark. A flooded north staff passes south and east. A dry billet stops every heading, so the south and east docks stay dark. A dry reglet stops every heading, so the south and east docks stay dark. A dry baguette stops every heading, so the south and east docks stay dark. A dry necking stops every heading, so the south and east docks stay dark. A dry listel stops every heading, so the south and east docks stay dark. A dry annulet passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry echinus passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry rebate stops every heading, so the south and east docks stay dark. A dry abacus stops every heading, so the south and east docks stay dark. A dry throat passes north, east, and west, so the north and west keeps light and the south dock stays dark. A dry gutta passes only north. A flooded north gutta passes east and west. A flooded north roll passes south, east, and west and stays shut while dry. High water lights the hull and leaves those docks dark.",
		"The dry line stands on the mutule. The hull stays dark.",
		90,
		0,
		true
	)


static func _modillion(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "modillion",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _modillion_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# The hull path is on every chart. High water lights the hull, so a flooded
	# turn does not clear even when its open docks match a dry facing.
	var stop := int(sol_rot) % 360
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": MODILLION,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, stop == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, stop == 180),
			_dock("Ke", 5, 4, "blue", true, stop == 90),
			_dock("Kw", 2, 4, "red", true, stop == 270),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_modillion("O", "Modillion", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_503() -> Dictionary:
	return _modillion_chart(
		"503",
		"The Dry Modillion",
		"Leave the tide below the modillion. While it is dry, east, south, and west pass, and north stops. Every three-heading dry set is already used, and every single heading is already used, and all four are already used. A dry ovolo passes this same east, south, and west. A dry hood passes this same east, south, and west. A dry mutule passes only south and east, so the west dock stays dark. High water lights the hull and lights the north dock.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_504() -> Dictionary:
	return _modillion_chart(
		"504",
		"The Turned Modillion",
		"Turn the modillion once. North, south, and west pass. The east dock stays dark. A dry fascia passes this same set while facing west. A dry beak passes this same set while facing west. A dry soffit passes east, south, and west while facing east.",
		"The turned modillion leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_505() -> Dictionary:
	return _modillion_chart(
		"505",
		"The Far Dentil",
		"Leave the tide below the modillion. A dry dentil passes south and west, so the west dock lights and the east dock stays dark. A dry torus passes only south and east. A dry cymatium passes only south and east. A dry plinth passes only south and east.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_506() -> Dictionary:
	return _modillion_chart(
		"506",
		"The Short Gutta",
		"Leave the tide below the modillion. A dry gutta passes only north. A flooded north gutta passes east and west. A dry cill stops every heading. A flooded north cill passes east and west. A dry archivolt stops every heading. A flooded north archivolt passes east and west.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_507() -> Dictionary:
	return _modillion_chart(
		"507",
		"The Still Roll",
		"Leave the tide below the modillion. A dry roll stops every heading, so the east, south, and west docks stay dark. A flooded north roll passes east, south, and west. A dry impost passes only north. A flooded north impost passes east, south, and west.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_508() -> Dictionary:
	return _modillion_chart(
		"508",
		"The Cold Thumb",
		"Leave the tide below the modillion. A dry thumb stops every heading, so the east, south, and west docks stay dark. A flooded north thumb passes north and east. A dry staff stops every heading. A flooded north staff passes south and east. A dry apophyge passes only south and east. A flooded north apophyge passes south and west. A dry regula passes only south and east. A flooded north regula passes north and west.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_509() -> Dictionary:
	return _modillion_chart(
		"509",
		"The Thin Reed",
		"Leave the tide below the modillion. A dry reed stops every heading, so the east, south, and west docks stay dark. A flooded reed passes every heading. A dry cavetto passes north, east, and west while facing south. A dry drip passes east, south, and west while facing east.",
		"The dry modillion leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_510() -> Dictionary:
	return _modillion_chart(
		"510",
		"The Modillion Line",
		"Leave the tide below the modillion. While it is dry, east, south, and west pass, and north stops. No unused three-heading dry set remains, and no unused single heading remains, and no unused set of all four remains. A dry ovolo and a dry hood pass this same east, south, and west. A dry cavetto, a dry throat, a dry echinus, and a dry annulet pass it while facing south. A dry fascia and a dry beak pass it while facing west. A dry soffit and a dry drip pass it while facing east. A dry mutule passes only south and east. A dry plinth passes only south and east. A dry apophyge passes only south and east. A dry regula passes only south and east. A dry cymatium passes only south and east. A dry torus passes only south and east. A dry astragal passes south and west on one facing. A dry scotia passes north and west on one facing. A dry ogee passes north and east on one facing. A dry dentil passes south and west. A dry staff stops every heading. A dry gutta passes only north. A flooded north gutta passes east and west. A flooded north cill passes east and west. A flooded north archivolt passes east and west. A dry roll stops every heading. A flooded north roll passes east, south, and west. A dry impost passes only north. A flooded north impost passes east, south, and west. No unused flooded set that is not a straight pair remains. A flooded north threshold and a flooded north baguette pass north, east, and west. A flooded north modillion passes north, east, and west. A flooded north mutule passes east, south, and west. High water lights the hull and lights the north dock.",
		"The dry line stands on the modillion. The hull stays dark.",
		90,
		0
	)


static func _triglyph(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "triglyph",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _triglyph_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# The hull path is on every chart. High water lights the hull, so a flooded
	# turn does not clear even when its open docks match a dry facing.
	var north_south := posmod(int(sol_rot), 180) == 0
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": TRIGLYPH,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, not north_south),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, not north_south),
			_dock("Ke", 5, 4, "blue", true, north_south),
			_dock("Kw", 2, 4, "red", true, north_south),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_triglyph("O", "Triglyph", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_511() -> Dictionary:
	return _triglyph_chart(
		"511",
		"The Dry Triglyph",
		"Leave the tide below the triglyph. While it is dry, north and south pass, and east and west stop. Every heading except the clockwise one is already used. No unused dry set remains. A dry fascia passes north, south, and west. A dry modillion passes east, south, and west, so the east dock lights and the north dock stays dark. A dry ovolo passes east, south, and west. A dry hood passes east, south, and west. A dry cill passes north and south. A dry mullion passes north and south. High water passes every heading and lights the hull.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_512() -> Dictionary:
	return _triglyph_chart(
		"512",
		"The Turned Triglyph",
		"Turn the triglyph once. East and west pass. The north and south docks stay dark. A dry corona passes east and west. A dry transom passes east and west. A dry larmier passes east and west while it faces north.",
		"The turned triglyph leaves the north and south docks dark. East and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_513() -> Dictionary:
	return _triglyph_chart(
		"513",
		"The Spare Dentil",
		"Leave the tide below the triglyph. A dry dentil passes south and west, so the west dock lights and the north dock stays dark. A dry mutule passes only south and east. A dry plinth passes only south and east.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_514() -> Dictionary:
	return _triglyph_chart(
		"514",
		"The Quiet Gutta",
		"Leave the tide below the triglyph. A dry gutta passes only north. A flooded north gutta passes east and west. A dry threshold passes only south. A flooded north threshold passes north, east, and west.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_515() -> Dictionary:
	return _triglyph_chart(
		"515",
		"The Low Roll",
		"Leave the tide below the triglyph. A dry roll stops every heading, so the north and south docks stay dark. A flooded north roll passes east, south, and west. A dry impost passes only north. A flooded north impost passes east, south, and west.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_516() -> Dictionary:
	return _triglyph_chart(
		"516",
		"The Pale Thumb",
		"Leave the tide below the triglyph. A dry thumb stops every heading, so the north and south docks stay dark. A flooded north thumb passes south and west. A dry apophyge passes only south and east. A flooded north apophyge passes south and west. A dry regula passes only south and east. A flooded north regula passes north and west.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_517() -> Dictionary:
	return _triglyph_chart(
		"517",
		"The Dim Reed",
		"Leave the tide below the triglyph. A dry reed stops every heading, so the north and south docks stay dark. A flooded reed passes every heading. A dry baguette stops every heading. A flooded north baguette passes north, east, and west. A dry cymatium passes only south and east. A flooded north cymatium passes north and east.",
		"The dry triglyph leaves the east and west docks dark. North and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_518() -> Dictionary:
	return _triglyph_chart(
		"518",
		"The Triglyph Line",
		"Leave the tide below the triglyph. While it is dry, north and south pass, and east and west stop. No unused dry set remains, and no unused flooded set remains. Every heading except the clockwise one is already used. A dry fascia and a dry beak pass north, south, and west. A dry modillion, a dry ovolo, and a dry hood pass east, south, and west. A dry mutule passes only south and east. A dry plinth passes only south and east. A dry apophyge passes only south and east. A dry regula passes only south and east. A dry cymatium passes only south and east. A dry threshold passes only south. A dry baguette stops every heading. A dry cill passes north and south. A dry mullion passes north and south. A dry jamb passes north and south while it faces north. A dry corona passes north and south while it faces east. A dry larmier passes north and south while it faces east. A dry architrave passes north and south while it faces east. A flooded reed passes every heading and stays shut while dry. A flooded north modillion passes north, east, and west. A flooded north mutule passes east, south, and west. A flooded north threshold passes north, east, and west. A flooded north baguette passes north, east, and west. A flooded north plinth passes north and south. A flooded north hood passes only north. High water passes every heading and lights the hull.",
		"The dry line stands on the triglyph. The hull stays dark.",
		90,
		0
	)


static func _acroterion(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "acroterion",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _acroterion_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Every dry facing passes every heading, so the chart opens under water.
	# High water lights the hull and leaves the south and west docks dark.
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": ACROTERION,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 1,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, false),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, false),
			_dock("Ke", 5, 4, "blue", true, false),
			_dock("Kw", 2, 4, "red", true, false),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_acroterion("O", "Acroterion", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_519() -> Dictionary:
	return _acroterion_chart(
		"519",
		"The Dry Acroterion",
		"Lower the tide. While it is dry, every heading passes. While it is flooded, north and east pass, and south and west stop. No molding already owns that pair. A dry lintel passes every heading and stays shut under water. A flooded listel passes north and east and stays shut while dry. A dry cill passes only north and south. A dry mullion passes only north and south. A dry reed stops every heading. A flooded reed passes every heading. High water passes only north and east and lights the hull.",
		"The dry acroterion lights every dock. The hull stays dark.",
		90,
		0
	)


static func chart_520() -> Dictionary:
	return _acroterion_chart(
		"520",
		"The Turned Acroterion",
		"Lower the tide. A quarter turn still passes every heading while the acroterion is dry. Under water, east and south pass, and north and west stop.",
		"The turned acroterion still lights every dock once the tide falls. The hull stays dark.",
		0,
		90
	)


static func chart_521() -> Dictionary:
	return _acroterion_chart(
		"521",
		"The Spare Lintel",
		"Lower the tide. A dry lintel already passes every heading. A flooded lintel stops every heading, so the north and east docks stay dark.",
		"The dry acroterion lights every dock. The hull stays dark.",
		270,
		0
	)


static func chart_522() -> Dictionary:
	return _acroterion_chart(
		"522",
		"The Pale Listel",
		"Lower the tide. A flooded listel passes north and east. A dry listel stops every heading, so the south and west docks stay dark.",
		"The dry acroterion lights every dock. The hull stays dark.",
		90,
		0
	)


static func chart_523() -> Dictionary:
	return _acroterion_chart(
		"523",
		"The Quiet Cymatium",
		"Lower the tide. A flooded north cymatium passes north and east. A dry cymatium passes only south and east, so the north and west docks stay dark.",
		"The dry acroterion lights every dock. The hull stays dark.",
		270,
		0
	)


static func chart_524() -> Dictionary:
	return _acroterion_chart(
		"524",
		"The Far Astragal",
		"Lower the tide. A dry astragal passes only north and east, so the south and west docks stay dark. A flooded astragal stops every heading.",
		"The dry acroterion lights every dock. The hull stays dark.",
		90,
		0
	)


static func chart_525() -> Dictionary:
	return _acroterion_chart(
		"525",
		"The Dim Cill",
		"Lower the tide. A dry cill passes only north and south, so the east and west docks stay dark. A flooded north cill passes only east and west. A dry fascia passes north, south, and west. A dry beak passes north, south, and west. A dry ovolo passes east, south, and west. A dry hood passes east, south, and west.",
		"The dry acroterion lights every dock. The hull stays dark.",
		270,
		0
	)


static func chart_526() -> Dictionary:
	return _acroterion_chart(
		"526",
		"The Acroterion Line",
		"Lower the tide. While it is dry, every heading passes. While it is flooded, north and east pass, and south and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is not the triglyph pair, and it is not the modillion pair. A dry lintel passes every heading and stays shut under water. A flooded listel passes north and east. A flooded north cymatium passes north and east. A dry cill passes only north and south. A dry mullion passes only north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry beak passes north, south, and west. A dry ovolo passes east, south, and west. A dry hood passes east, south, and west. A dry threshold passes only south. A dry baguette stops every heading. A flooded north threshold passes north, east, and west. A flooded north baguette passes north, east, and west. High water lights the hull.",
		"The dry line stands on the acroterion. The hull stays dark.",
		90,
		0
	)


static func _antefix(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "antefix",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _antefix_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Opposite facings share the dry pair. High water lights the hull, so a
	# flooded turn does not clear.
	var east_west := posmod(int(sol_rot), 180) == 0
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": ANTEFIX,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, east_west),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, east_west),
			_dock("Ke", 5, 4, "blue", true, not east_west),
			_dock("Kw", 2, 4, "red", true, not east_west),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_antefix("O", "Antefix", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_527() -> Dictionary:
	return _antefix_chart(
		"527",
		"The Dry Antefix",
		"Leave the tide below the antefix. While it is dry, east and west pass, and north and south stop. While it is flooded, only west passes. No molding already owns that pair. It is the next pair after the acroterion. A dry lintel passes every heading. A flooded listel passes north and east. A flooded north cymatium passes north and east. A dry cill passes only north and south. A dry mullion passes only north and south. A dry reed stops every heading. High water passes only west and lights the hull.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_528() -> Dictionary:
	return _antefix_chart(
		"528",
		"The Turned Antefix",
		"Turn the antefix once. North and south pass. The east and west docks stay dark. Under water, only north passes.",
		"The turned antefix leaves the east and west docks dark. North and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_529() -> Dictionary:
	return _antefix_chart(
		"529",
		"The Spare Transom",
		"Leave the tide below the antefix. A dry transom already passes east and west. A flooded transom stops every heading, so the east and west docks stay dark.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_530() -> Dictionary:
	return _antefix_chart(
		"530",
		"The Pale Drip",
		"Leave the tide below the antefix. A flooded drip passes only west. A dry drip passes north, east, and south, so the west dock stays dark.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_531() -> Dictionary:
	return _antefix_chart(
		"531",
		"The Quiet Corona",
		"Leave the tide below the antefix. A dry corona passes east and west while it faces north. A dry larmier passes east and west while it faces north. A dry architrave passes east and west while it faces north.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_532() -> Dictionary:
	return _antefix_chart(
		"532",
		"The Far Larmier",
		"Leave the tide below the antefix. A dry fascia passes north, south, and west. A dry beak passes north, south, and west. A dry ovolo passes east, south, and west. A dry hood passes east, south, and west. A dry threshold passes only south. A dry baguette stops every heading.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_533() -> Dictionary:
	return _antefix_chart(
		"533",
		"The Dim Architrave",
		"Leave the tide below the antefix. A flooded north beak passes only east. A flooded north hood passes only north. A flooded north threshold passes north, east, and west. A flooded north baguette passes north, east, and west. A flooded reed passes every heading.",
		"The dry antefix leaves the north and south docks dark. East and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_534() -> Dictionary:
	return _antefix_chart(
		"534",
		"The Antefix Line",
		"Leave the tide below the antefix. While it is dry, east and west pass, and north and south stop. While it is flooded, only west passes. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the acroterion, and it is not the triglyph pair, and it is not the modillion pair. A dry lintel passes every heading and stays shut under water. A flooded listel passes north and east. A flooded north cymatium passes north and east. A dry cill passes only north and south. A dry mullion passes only north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry beak passes north, south, and west. A dry ovolo passes east, south, and west. A dry hood passes east, south, and west. A dry threshold passes only south. A dry baguette stops every heading. A flooded north threshold passes north, east, and west. A flooded north baguette passes north, east, and west. A dry transom already passes east and west. A flooded drip already passes only west. High water lights the hull.",
		"The dry line stands on the antefix. The hull stays dark.",
		90,
		0
	)


static func _metope(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "metope",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _metope_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": METOPE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_metope("O", "Metope", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_535() -> Dictionary:
	return _metope_chart(
		"535",
		"The Dry Metope",
		"Leave the tide below the metope. While it is dry, only north passes. While it is flooded, only south passes. No molding already owns that pair. It is the next pair after the antefix. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A dry gutta passes only north. A flooded throat passes only south. A flooded rebate passes only south. A dry transom passes east and west. A dry lintel passes every heading. High water passes only south and lights the hull.",
		"The dry metope leaves the east, south, and west docks dark. North passes. The hull stays dark.",
		90,
		0
	)


static func chart_536() -> Dictionary:
	return _metope_chart(
		"536",
		"The Turned Metope",
		"Turn the metope once. Only east passes. The north, south, and west docks stay dark. Under water, only west passes.",
		"The turned metope leaves the north, south, and west docks dark. East passes. The hull stays dark.",
		0,
		90
	)


static func chart_537() -> Dictionary:
	return _metope_chart(
		"537",
		"The Spare Casement",
		"Leave the tide below the metope. A dry casement already passes only north. A flooded casement stops every heading, so the north dock stays dark.",
		"The dry metope leaves the east, south, and west docks dark. North passes. The hull stays dark.",
		180,
		0
	)


static func chart_538() -> Dictionary:
	return _metope_chart(
		"538",
		"The Pale Throat",
		"Leave the tide below the metope. A flooded throat passes only south. A dry throat passes north, east, and west, so the south dock stays dark.",
		"The dry metope leaves the north, east, and west docks dark. South passes. The hull stays dark.",
		90,
		180
	)


static func chart_539() -> Dictionary:
	return _metope_chart(
		"539",
		"The Quiet Rebate",
		"Leave the tide below the metope. A flooded rebate passes only south. A dry rebate stops every heading, so the south dock stays dark.",
		"The dry metope leaves the north, east, and south docks dark. West passes. The hull stays dark.",
		0,
		270
	)


static func chart_540() -> Dictionary:
	return _metope_chart(
		"540",
		"The Far Cyma",
		"Leave the tide below the metope. A dry cyma passes only north. A dry impost passes only north. A dry gutta passes only north. A flooded north gutta passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A dry architrave passes east and west.",
		"The dry metope leaves the east, south, and west docks dark. North passes. The hull stays dark.",
		270,
		0
	)


static func chart_541() -> Dictionary:
	return _metope_chart(
		"541",
		"The Dim Gutta",
		"Leave the tide below the metope. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded north beak passes only east. A dry hood passes east, south, and west. A flooded north hood passes only north. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west.",
		"The dry metope leaves the north, south, and west docks dark. East passes. The hull stays dark.",
		270,
		90
	)


static func chart_542() -> Dictionary:
	return _metope_chart(
		"542",
		"The Metope Line",
		"Leave the tide below the metope. While it is dry, only north passes. While it is flooded, only south passes. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the antefix, and it is not the acroterion pair, the triglyph pair, or the modillion pair. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A dry architrave passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded north beak passes only east. A dry hood passes east, south, and west. A flooded north hood passes only north. A dry lintel passes every heading and stays shut under water. A flooded listel passes north and east. A flooded north cymatium passes north and east. A dry cill passes only north and south. A dry mullion passes only north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A dry baguette stops every heading. A flooded north threshold passes north, east, and west. A flooded north baguette passes north, east, and west. A dry casement already passes only north. A flooded throat already passes only south. High water lights the hull.",
		"The dry line stands on the metope. The hull stays dark.",
		90,
		0
	)


static func _antepagment(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "antepagment",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _antepagment_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": ANTEPAGMENT,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_antepagment("O", "Antepagment", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_543() -> Dictionary:
	return _antepagment_chart(
		"543",
		"The Dry Antepagment",
		"Leave the tide below the antepagment. While it is dry, north and east pass. While it is flooded, north and west pass. No molding already owns that pair. It is the next pair after the metope. A dry astragal passes north and east. A flooded necking passes north and west. A flooded regula passes north and west. A dry casement passes only north. A dry lintel passes every heading. High water passes north and west and lights the hull.",
		"The dry antepagment leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_544() -> Dictionary:
	return _antepagment_chart(
		"544",
		"The Turned Antepagment",
		"Turn the antepagment once. East and south pass. The north and west docks stay dark. Under water, east and north pass.",
		"The turned antepagment leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_545() -> Dictionary:
	return _antepagment_chart(
		"545",
		"The Spare Astragal",
		"Leave the tide below the antepagment. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry antepagment leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_546() -> Dictionary:
	return _antepagment_chart(
		"546",
		"The Pale Necking",
		"Leave the tide below the antepagment. A flooded necking passes north and west. A dry necking stops every heading, so the north and west docks stay dark.",
		"The dry antepagment leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_547() -> Dictionary:
	return _antepagment_chart(
		"547",
		"The Quiet Scotia",
		"Leave the tide below the antepagment. A dry scotia passes north and west while facing north. A dry scotia facing west passes south and west. The east dock stays dark on the north facing.",
		"The dry antepagment leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_548() -> Dictionary:
	return _antepagment_chart(
		"548",
		"The Far Torus",
		"Leave the tide below the antepagment. A dry torus facing west passes north and east. A dry north torus passes south and east. A dry ogee facing south passes north and east. A dry dentil facing south passes north and east.",
		"The dry antepagment leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_549() -> Dictionary:
	return _antepagment_chart(
		"549",
		"The Dim Ogee",
		"Leave the tide below the antepagment. A dry ogee facing west passes east and south. A dry north ogee passes south and west. A dry cymatium facing west passes north and east. A dry regula facing west passes north and east. A dry plinth facing west passes north and east. A dry mutule facing west passes north and east.",
		"The dry antepagment leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_550() -> Dictionary:
	return _antepagment_chart(
		"550",
		"The Antepagment Line",
		"Leave the tide below the antepagment. While it is dry, north and east pass. While it is flooded, north and west pass. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the metope, and it is not the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A dry gutta passes only north. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry astragal already passes north and east. A flooded necking already passes north and west. A flooded regula already passes north and west. High water lights the hull.",
		"The dry line stands on the antepagment. The hull stays dark.",
		90,
		0
	)


static func _diazoma(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "diazoma",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _diazoma_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens one extra keep-dark dock
	# and lights the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": DIAZOMA,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_diazoma("O", "Diazoma", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_551() -> Dictionary:
	return _diazoma_chart(
		"551",
		"The Dry Diazoma",
		"Leave the tide below the diazoma. While it is dry, north and east pass. While it is flooded, north, east, and south pass and west stops. No molding already owns that pair. It is the next pair after the antepagment. A dry astragal passes north and east. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south and stays shut under water. High water also passes south and lights the hull.",
		"The dry diazoma leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_552() -> Dictionary:
	return _diazoma_chart(
		"552",
		"The Turned Diazoma",
		"Turn the diazoma once. East and south pass. The north and west docks stay dark. Under water, east, south, and west pass and north stops.",
		"The turned diazoma leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_553() -> Dictionary:
	return _diazoma_chart(
		"553",
		"The Astragal Gate",
		"Leave the tide below the diazoma. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry diazoma leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_554() -> Dictionary:
	return _diazoma_chart(
		"554",
		"The Pale Reglet",
		"Leave the tide below the diazoma. A flooded reglet passes north, east, and south. A dry reglet stops every heading, so the north, east, and south docks stay dark.",
		"The dry diazoma leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_555() -> Dictionary:
	return _diazoma_chart(
		"555",
		"The Quiet Soffit",
		"Leave the tide below the diazoma. A dry soffit passes north, east, and south. West stops. A flooded soffit stops every heading, so the north, east, and south docks stay dark.",
		"The dry diazoma leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_556() -> Dictionary:
	return _diazoma_chart(
		"556",
		"The Far Plinth",
		"Leave the tide below the diazoma. A dry plinth facing west passes north and east. A dry north plinth passes south and east. A dry mutule facing west passes north and east. A dry antepagment passes north and east.",
		"The dry diazoma leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_557() -> Dictionary:
	return _diazoma_chart(
		"557",
		"The Dim Mutule",
		"Leave the tide below the diazoma. A dry mutule passes east and south while facing north. A dry mutule facing west passes north and east. A dry plinth passes east and south while facing north.",
		"The dry diazoma leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_558() -> Dictionary:
	return _diazoma_chart(
		"558",
		"The Diazoma Line",
		"Leave the tide below the diazoma. While it is dry, north and east pass. While it is flooded, north, east, and south pass and west stops. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the antepagment, and it is not the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry astragal passes north and east and stays shut under water, so it misses north, east, and south under water. A dry scotia passes north and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry staff stops every heading. A flooded staff passes south and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A flooded reglet already passes north, east, and south. A dry soffit already passes north, east, and south. High water lights the hull.",
		"The dry line stands on the diazoma. The hull stays dark.",
		90,
		0
	)


static func _sima(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "sima",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _sima_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SIMA,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_sima("O", "Sima", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_559() -> Dictionary:
	return _sima_chart(
		"559",
		"The Dry Sima",
		"Leave the tide below the sima. While it is dry, north and east pass. While it is flooded, north, south, and west pass and east stops. No molding already owns that pair. It is the next pair after the diazoma. A dry astragal passes north and east. A dry antepagment passes north and east. A dry diazoma passes north and east. A flooded billet passes north, south, and west. High water stops east and lights the hull.",
		"The dry sima leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_560() -> Dictionary:
	return _sima_chart(
		"560",
		"The Turned Sima",
		"Turn the sima once. East and south pass. The north and west docks stay dark. Under water, north, east, and west pass and south stops.",
		"The turned sima leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_561() -> Dictionary:
	return _sima_chart(
		"561",
		"The Astragal Shelf",
		"Leave the tide below the sima. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry sima leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_562() -> Dictionary:
	return _sima_chart(
		"562",
		"The Pale Billet",
		"Leave the tide below the sima. A flooded billet passes north, south, and west. A dry billet stops every heading, so the north, south, and west docks stay dark.",
		"The dry sima leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_563() -> Dictionary:
	return _sima_chart(
		"563",
		"The Quiet Roll",
		"Leave the tide below the sima. A flooded roll passes east, south, and west. A dry roll stops every heading, so the east, south, and west docks stay dark.",
		"The dry sima leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_564() -> Dictionary:
	return _sima_chart(
		"564",
		"The Far Mutule",
		"Leave the tide below the sima. A dry mutule facing west passes north and east. A dry north mutule passes south and east. A flooded mutule facing east passes north, south, and west. A dry diazoma passes north and east.",
		"The dry sima leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_565() -> Dictionary:
	return _sima_chart(
		"565",
		"The Dim Modillion",
		"Leave the tide below the sima. A dry modillion passes east, south, and west. North stops, so the north dock stays dark. A flooded modillion facing west passes north, south, and west.",
		"The dry sima leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_566() -> Dictionary:
	return _sima_chart(
		"566",
		"The Sima Line",
		"Leave the tide below the sima. While it is dry, north and east pass. While it is flooded, north, south, and west pass and east stops. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the diazoma, and it is not the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry scotia passes north and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry staff stops every heading. A flooded staff passes south and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. High water lights the hull.",
		"The dry line stands on the sima. The hull stays dark.",
		90,
		0
	)


static func _chamfer(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "chamfer",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _chamfer_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": CHAMFER,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_chamfer("O", "Chamfer", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_567() -> Dictionary:
	return _chamfer_chart(
		"567",
		"The Dry Chamfer",
		"Leave the tide below the chamfer. While it is dry, north and east pass. While it is flooded, north, east, south, and west pass. No molding already owns that pair. It is the next pair after the sima. A dry astragal passes north and east. A dry antepagment passes north and east. A dry diazoma passes north and east. A dry sima passes north and east. A flooded reed passes every heading and stays shut while dry. High water lights the hull.",
		"The dry chamfer leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_568() -> Dictionary:
	return _chamfer_chart(
		"568",
		"The Turned Chamfer",
		"Turn the chamfer once. East and south pass. The north and west docks stay dark. Under water, every heading passes.",
		"The turned chamfer leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_569() -> Dictionary:
	return _chamfer_chart(
		"569",
		"The Astragal Bevel",
		"Leave the tide below the chamfer. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry chamfer leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_570() -> Dictionary:
	return _chamfer_chart(
		"570",
		"The Pale Reed",
		"Leave the tide below the chamfer. A flooded reed passes north, east, south, and west. A dry reed stops every heading, so every dock stays dark.",
		"The dry chamfer leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_571() -> Dictionary:
	return _chamfer_chart(
		"571",
		"The Quiet Sima",
		"Leave the tide below the chamfer. A dry sima facing west passes north and west. A flooded sima facing north passes north, south, and west and stops east.",
		"The dry chamfer leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_572() -> Dictionary:
	return _chamfer_chart(
		"572",
		"The Far Sima",
		"Leave the tide below the chamfer. A dry sima passes north and east. A flooded sima passes north, south, and west and stops east. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south.",
		"The dry chamfer leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_573() -> Dictionary:
	return _chamfer_chart(
		"573",
		"The Open Reed",
		"Leave the tide below the chamfer. A dry reed stops every heading. A flooded reed passes every heading. A dry modillion passes east, south, and west.",
		"The dry chamfer leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_574() -> Dictionary:
	return _chamfer_chart(
		"574",
		"The Chamfer Line",
		"Leave the tide below the chamfer. While it is dry, north and east pass. While it is flooded, north, east, south, and west pass. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the sima, and it is not the diazoma pair, the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry scotia passes north and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry staff stops every heading. A flooded staff passes south and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry reed stops every heading. A flooded reed passes every heading. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. High water lights the hull.",
		"The dry line stands on the chamfer. The hull stays dark.",
		90,
		0
	)


static func _girdle(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "girdle",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _girdle_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": GIRDLE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_girdle("O", "Girdle", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_575() -> Dictionary:
	return _girdle_chart(
		"575",
		"The Dry Girdle",
		"Leave the tide below the girdle. While it is dry, north and east pass. While it is flooded, east and south pass and north and west stop. No molding already owns that pair. It is the next pair after the chamfer. A dry astragal passes north and east. A dry antepagment passes north and east. A dry diazoma passes north and east. A dry sima passes north and east. A dry chamfer passes north and east. A flooded staff passes east and south and stays shut while dry. High water lights the hull.",
		"The dry girdle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_576() -> Dictionary:
	return _girdle_chart(
		"576",
		"The Turned Girdle",
		"Turn the girdle once. East and south pass. The north and west docks stay dark. Under water, south and west pass and north and east stop.",
		"The turned girdle leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_577() -> Dictionary:
	return _girdle_chart(
		"577",
		"The Astragal Band",
		"Leave the tide below the girdle. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry girdle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_578() -> Dictionary:
	return _girdle_chart(
		"578",
		"The Pale Staff",
		"Leave the tide below the girdle. A flooded staff passes east and south. A dry staff stops every heading, so the east and south docks stay dark.",
		"The dry girdle leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_579() -> Dictionary:
	return _girdle_chart(
		"579",
		"The Quiet Chamfer",
		"Leave the tide below the girdle. A dry chamfer facing west passes north and west. A flooded chamfer passes every heading.",
		"The dry girdle leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_580() -> Dictionary:
	return _girdle_chart(
		"580",
		"The Far Chamfer",
		"Leave the tide below the girdle. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry sima passes north and east. A flooded sima passes north, south, and west and stops east.",
		"The dry girdle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_581() -> Dictionary:
	return _girdle_chart(
		"581",
		"The Open Staff",
		"Leave the tide below the girdle. A dry staff stops every heading. A flooded staff facing east passes south and west. A dry modillion passes east, south, and west.",
		"The dry girdle leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_582() -> Dictionary:
	return _girdle_chart(
		"582",
		"The Girdle Line",
		"Leave the tide below the girdle. While it is dry, north and east pass. While it is flooded, east and south pass and north and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the chamfer, and it is not the sima pair, the diazoma pair, the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry scotia passes north and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry staff stops every heading. A flooded staff passes east and south. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. High water lights the hull.",
		"The dry line stands on the girdle. The hull stays dark.",
		90,
		0
	)


static func _trochilus(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "trochilus",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _trochilus_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var clockwise := posmod(turn + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": TROCHILUS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_trochilus("O", "Trochilus", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_583() -> Dictionary:
	return _trochilus_chart(
		"583",
		"The Dry Trochilus",
		"Leave the tide below the trochilus. While it is dry, north and east pass. While it is flooded, south and west pass and north and east stop. No molding already owns that pair. It is the next pair after the girdle. A dry astragal passes north and east. A dry antepagment passes north and east. A dry diazoma passes north and east. A dry sima passes north and east. A dry chamfer passes north and east. A dry girdle passes north and east. A flooded thumb passes south and west. A flooded apophyge passes south and west. High water lights the hull.",
		"The dry trochilus leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_584() -> Dictionary:
	return _trochilus_chart(
		"584",
		"The Turned Trochilus",
		"Turn the trochilus once. East and south pass. The north and west docks stay dark. Under water, north and west pass and east and south stop.",
		"The turned trochilus leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_585() -> Dictionary:
	return _trochilus_chart(
		"585",
		"The Astragal Hollow",
		"Leave the tide below the trochilus. A dry astragal already passes north and east. A flooded astragal stops every heading, so the north and east docks stay dark.",
		"The dry trochilus leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_586() -> Dictionary:
	return _trochilus_chart(
		"586",
		"The Low Thumb",
		"Leave the tide below the trochilus. A flooded thumb passes south and west. A dry thumb stops every heading, so the south and west docks stay dark.",
		"The dry trochilus leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_587() -> Dictionary:
	return _trochilus_chart(
		"587",
		"The Quiet Girdle",
		"Leave the tide below the trochilus. A dry girdle facing west passes north and west. A flooded girdle passes east and south and stops north and west.",
		"The dry trochilus leaves the east and south docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_588() -> Dictionary:
	return _trochilus_chart(
		"588",
		"The Far Girdle",
		"Leave the tide below the trochilus. A dry girdle passes north and east. A flooded girdle passes east and south. A dry chamfer passes north and east. A flooded chamfer passes every heading.",
		"The dry trochilus leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_589() -> Dictionary:
	return _trochilus_chart(
		"589",
		"The Open Thumb",
		"Leave the tide below the trochilus. A dry thumb stops every heading. A flooded thumb facing east passes north and west. A dry apophyge passes south and east.",
		"The dry trochilus leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_590() -> Dictionary:
	return _trochilus_chart(
		"590",
		"The Trochilus Line",
		"Leave the tide below the trochilus. While it is dry, north and east pass. While it is flooded, south and west pass and north and east stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the girdle, and it is not the girdle pair, the chamfer pair, the sima pair, the diazoma pair, the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry scotia passes north and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. High water lights the hull.",
		"The dry line stands on the trochilus. The hull stays dark.",
		90,
		0
	)


static func _talon(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "talon",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _talon_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": TALON,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_talon("O", "Talon", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_591() -> Dictionary:
	return _talon_chart(
		"591",
		"The Dry Talon",
		"Leave the tide below the talon. While it is dry, north and west pass and south and east stop. While it is flooded, only west passes and north, east, and south stop. No molding already owns that pair. It is the next pair after the trochilus. A dry scotia passes north and west. A flooded drip passes only west. A flooded annulet passes only west. A flooded antefix passes only west. High water lights the hull.",
		"The dry talon leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_592() -> Dictionary:
	return _talon_chart(
		"592",
		"The Turned Talon",
		"Turn the talon once. North and east pass. The south and west docks stay dark. Under water, only north passes.",
		"The turned talon leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_593() -> Dictionary:
	return _talon_chart(
		"593",
		"The Scotia Curve",
		"Leave the tide below the talon. A dry scotia already passes north and west. A flooded scotia stops every heading, so the north and west docks stay dark.",
		"The dry talon leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_594() -> Dictionary:
	return _talon_chart(
		"594",
		"The West Drip",
		"Leave the tide below the talon. A flooded drip passes only west. A dry drip passes north, east, and south, so the north dock does not stay dark.",
		"The dry talon leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_595() -> Dictionary:
	return _talon_chart(
		"595",
		"The Quiet Trochilus",
		"Leave the tide below the talon. A dry trochilus facing south passes south and west. A flooded trochilus facing south passes north and east.",
		"The dry talon leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_596() -> Dictionary:
	return _talon_chart(
		"596",
		"The Far Trochilus",
		"Leave the tide below the talon. A dry trochilus facing west passes north and west. A flooded trochilus facing west passes south and east. A dry scotia passes north and west.",
		"The dry talon leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_597() -> Dictionary:
	return _talon_chart(
		"597",
		"The Open Drip",
		"Leave the tide below the talon. A flooded drip facing east passes only north. A dry drip facing east stops north and passes east, south, and west.",
		"The dry talon leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_598() -> Dictionary:
	return _talon_chart(
		"598",
		"The Talon Line",
		"Leave the tide below the talon. While it is dry, north and west pass and south and east stop. While it is flooded, only west passes and north, east, and south stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the trochilus, and it is not the trochilus pair, the girdle pair, the chamfer pair, the sima pair, the diazoma pair, the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry scotia passes north and west and stays shut under water. A flooded drip passes only west. A dry drip passes north, east, and south. A flooded annulet passes only west. A dry annulet passes north, east, and west. A flooded antefix passes only west. A dry antefix passes east and west. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. High water lights the hull.",
		"The dry line stands on the talon. The hull stays dark.",
		90,
		0
	)


static func _bellcast(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "bellcast",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _bellcast_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water opens a keep-dark dock and lights
	# the hull, so a flooded turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": BELLCAST,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_bellcast("O", "Bellcast", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_599() -> Dictionary:
	return _bellcast_chart(
		"599",
		"The Dry Bellcast",
		"Leave the tide below the bellcast. While it is dry, north and west pass and south and east stop. While it is flooded, only east passes and north, south, and west stop. No molding already owns that pair. It is the next pair after the talon. A dry scotia passes north and west. A flooded beak passes only east. A flooded echinus passes only east. High water lights the hull.",
		"The dry bellcast leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_600() -> Dictionary:
	return _bellcast_chart(
		"600",
		"The Turned Bellcast",
		"Turn the bellcast once. North and east pass. The south and west docks stay dark. Under water, only south passes.",
		"The turned bellcast leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_601() -> Dictionary:
	return _bellcast_chart(
		"601",
		"The Scotia Return",
		"Leave the tide below the bellcast. A dry scotia already passes north and west. A flooded scotia stops every heading, so the north and west docks stay dark.",
		"The dry bellcast leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_602() -> Dictionary:
	return _bellcast_chart(
		"602",
		"The East Beak",
		"Leave the tide below the bellcast. A flooded beak passes only east. A dry beak passes north, south, and west, so the east dock stays dark while the beak is dry.",
		"The dry bellcast leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_603() -> Dictionary:
	return _bellcast_chart(
		"603",
		"The Quiet Talon",
		"Leave the tide below the bellcast. A dry talon facing west passes south and west. A flooded talon facing west passes only south.",
		"The dry bellcast leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_604() -> Dictionary:
	return _bellcast_chart(
		"604",
		"The Far Talon",
		"Leave the tide below the bellcast. A dry talon passes north and west. A flooded talon passes only west. A dry scotia passes north and west.",
		"The dry bellcast leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_605() -> Dictionary:
	return _bellcast_chart(
		"605",
		"The Open Beak",
		"Leave the tide below the bellcast. A flooded beak facing east passes only south. A dry beak facing east stops south and passes north, east, and west.",
		"The dry bellcast leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_606() -> Dictionary:
	return _bellcast_chart(
		"606",
		"The Bellcast Line",
		"Leave the tide below the bellcast. While it is dry, north and west pass and south and east stop. While it is flooded, only east passes and north, south, and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the talon, and it is not the talon pair, the trochilus pair, the girdle pair, the chamfer pair, the sima pair, the diazoma pair, the antepagment pair, the metope pair, the antefix pair, the acroterion pair, the triglyph pair, or the modillion pair. A dry scotia passes north and west and stays shut under water. A flooded beak passes only east. A dry beak passes north, south, and west. A flooded echinus passes only east. A dry echinus passes north, east, and west. A dry talon passes north and west. A flooded talon passes only west. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry thumb stops every heading. A flooded thumb passes south and west. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry architrave passes east and west. A flooded architrave passes only north. A dry drip passes north, east, and south. A flooded drip passes only west. A dry hood passes east, south, and west. A flooded hood passes only north. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the bellcast. The hull stays dark.",
		90,
		0
	)


static func _bolection(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "bolection",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _bolection_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": BOLECTION,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_bolection("O", "Bolection", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_607() -> Dictionary:
	return _bolection_chart(
		"607",
		"The Dry Bolection",
		"Leave the tide below the bolection. While it is dry, north and west pass and south and east stop. While it is flooded, only north passes and east, south, and west stop. No molding already owns that pair. It is the next pair after the bellcast. A dry scotia, a dry talon, and a dry bellcast pass north and west. A flooded hood, a flooded architrave, and a flooded abacus pass only north. High water lights the hull.",
		"The dry bolection leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_608() -> Dictionary:
	return _bolection_chart(
		"608",
		"The Turned Bolection",
		"Turn the bolection once. North and east pass. The south and west docks stay dark. Under water, only east passes.",
		"The turned bolection leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_609() -> Dictionary:
	return _bolection_chart(
		"609",
		"The Hood Glass",
		"Leave the tide below the bolection. A flooded hood passes only north. A dry hood passes east, south, and west, so the north dock stays dark while the hood is dry.",
		"The dry bolection leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_610() -> Dictionary:
	return _bolection_chart(
		"610",
		"The Facing Architrave",
		"Leave the tide below the bolection. A flooded architrave facing south passes only south. A dry architrave facing south passes east and west.",
		"The dry bolection leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_611() -> Dictionary:
	return _bolection_chart(
		"611",
		"The Still Scotia",
		"Leave the tide below the bolection. A dry scotia facing west passes south and west and stays shut under water.",
		"The dry bolection leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_612() -> Dictionary:
	return _bolection_chart(
		"612",
		"The North Hood",
		"Leave the tide below the bolection. A flooded hood passes only north. A dry scotia passes north and west. A flooded bellcast passes only east.",
		"The dry bolection leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_613() -> Dictionary:
	return _bolection_chart(
		"613",
		"The Low Architrave",
		"Leave the tide below the bolection. A flooded architrave facing east passes only east. A dry architrave facing east passes north and south.",
		"The dry bolection leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_614() -> Dictionary:
	return _bolection_chart(
		"614",
		"The Bolection Line",
		"Leave the tide below the bolection. While it is dry, north and west pass and south and east stop. While it is flooded, only north passes and east, south, and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the bellcast, and it is not the bellcast pair or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A flooded hood passes only north. A dry hood passes east, south, and west. A flooded architrave passes only north. A dry architrave passes east and west. A flooded abacus passes only north. A dry abacus stops every heading. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. High water lights the hull.",
		"The dry line stands on the bolection. The hull stays dark.",
		90,
		0
	)


static func _nosing(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "nosing",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _nosing_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": NOSING,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_nosing("O", "Nosing", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_615() -> Dictionary:
	return _nosing_chart(
		"615",
		"The Dry Nosing",
		"Leave the tide below the nosing. While it is dry, north and west pass and south and east stop. While it is flooded, only south passes and north, east, and west stop. No molding already owns that pair. It is the next pair after the bolection. A dry scotia, a dry talon, a dry bellcast, and a dry bolection pass north and west. A flooded throat, a flooded rebate, and a flooded metope pass only south. High water lights the hull.",
		"The dry nosing leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_616() -> Dictionary:
	return _nosing_chart(
		"616",
		"The Turned Nosing",
		"Turn the nosing once. North and east pass. The south and west docks stay dark. Under water, only west passes.",
		"The turned nosing leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_617() -> Dictionary:
	return _nosing_chart(
		"617",
		"The South Throat",
		"Leave the tide below the nosing. A flooded throat passes only south. A dry throat passes north, east, and west, so the south dock stays dark while the throat is dry.",
		"The dry nosing leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_618() -> Dictionary:
	return _nosing_chart(
		"618",
		"The Open Rebate",
		"Leave the tide below the nosing. A flooded rebate facing south passes only north. A dry rebate stops every heading.",
		"The dry nosing leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_619() -> Dictionary:
	return _nosing_chart(
		"619",
		"The Far Throat",
		"Leave the tide below the nosing. A flooded throat facing west passes only east. A dry bolection facing west passes south and west. A flooded bolection facing west passes only west.",
		"The dry nosing leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_620() -> Dictionary:
	return _nosing_chart(
		"620",
		"The Held Rebate",
		"Leave the tide below the nosing. A flooded rebate passes only south. A dry scotia passes north and west and stays shut under water.",
		"The dry nosing leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_621() -> Dictionary:
	return _nosing_chart(
		"621",
		"The West Throat",
		"Leave the tide below the nosing. A flooded throat facing east passes only west. A dry throat facing east stops west and passes north, east, and south.",
		"The dry nosing leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_622() -> Dictionary:
	return _nosing_chart(
		"622",
		"The Nosing Line",
		"Leave the tide below the nosing. While it is dry, north and west pass and south and east stop. While it is flooded, only south passes and north, east, and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the bolection, and it is not the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A flooded throat passes only south. A dry throat passes north, east, and west. A flooded rebate passes only south. A dry rebate stops every heading. A flooded metope passes only south. A dry metope passes only north. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry dentil passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry transom passes east and west. A dry corona passes east and west. A dry larmier passes east and west. A flooded larmier passes north and south. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the nosing. The hull stays dark.",
		90,
		0
	)


static func _embrasure(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "embrasure",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _embrasure_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": EMBRASURE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_embrasure("O", "Embrasure", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_623() -> Dictionary:
	return _embrasure_chart(
		"623",
		"The Dry Embrasure",
		"Leave the tide below the embrasure. While it is dry, north and west pass and south and east stop. While it is flooded, north and south pass and east and west stop. No molding already owns that pair. It is the next pair after the nosing. A dry scotia, a dry talon, a dry bellcast, a dry bolection, and a dry nosing pass north and west. A flooded larmier, a flooded taenia, a flooded dentil, and a flooded plinth pass north and south. High water lights the hull.",
		"The dry embrasure leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_624() -> Dictionary:
	return _embrasure_chart(
		"624",
		"The Turned Embrasure",
		"Turn the embrasure once. North and east pass. The south and west docks stay dark. Under water, east and west pass.",
		"The turned embrasure leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_625() -> Dictionary:
	return _embrasure_chart(
		"625",
		"The Axis Larmier",
		"Leave the tide below the embrasure. A flooded larmier passes north and south. A dry larmier passes east and west, so the north dock stays dark while the larmier is dry.",
		"The dry embrasure leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_626() -> Dictionary:
	return _embrasure_chart(
		"626",
		"The Shut Taenia",
		"Leave the tide below the embrasure. A flooded taenia facing south passes north and south. A dry taenia stops every heading.",
		"The dry embrasure leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_627() -> Dictionary:
	return _embrasure_chart(
		"627",
		"The Pale Dentil",
		"Leave the tide below the embrasure. A flooded dentil facing west passes east and west. A dry dentil facing west passes south and east.",
		"The dry embrasure leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_628() -> Dictionary:
	return _embrasure_chart(
		"628",
		"The Shared Plinth",
		"Leave the tide below the embrasure. A flooded plinth passes north and south. A dry plinth passes south and east. A dry scotia passes north and west and stays shut under water.",
		"The dry embrasure leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_629() -> Dictionary:
	return _embrasure_chart(
		"629",
		"The East Axis",
		"Leave the tide below the embrasure. A flooded larmier facing east passes east and west. A dry larmier facing east passes north and south.",
		"The dry embrasure leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_630() -> Dictionary:
	return _embrasure_chart(
		"630",
		"The Embrasure Line",
		"Leave the tide below the embrasure. While it is dry, north and west pass and south and east stop. While it is flooded, north and south pass and east and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the nosing, and it is not the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry gutta passes only north. A flooded gutta passes east and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry cill passes north and south. A flooded cill passes east and west. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the embrasure. The hull stays dark.",
		90,
		0
	)


static func _splay(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "splay",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _splay_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SPLAY,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_splay("O", "Splay", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_631() -> Dictionary:
	return _splay_chart(
		"631",
		"The Dry Splay",
		"Leave the tide below the splay. While it is dry, north and west pass and south and east stop. While it is flooded, east and west pass and north and south stop. No molding already owns that pair. It is the next pair after the embrasure. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, and a dry embrasure pass north and west. A flooded cill, a flooded archivolt, and a flooded gutta pass east and west. High water lights the hull.",
		"The dry splay leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_632() -> Dictionary:
	return _splay_chart(
		"632",
		"The Turned Splay",
		"Turn the splay once. North and east pass. The south and west docks stay dark. Under water, north and south pass.",
		"The turned splay leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_633() -> Dictionary:
	return _splay_chart(
		"633",
		"The East Cill",
		"Leave the tide below the splay. A flooded cill passes east and west. A dry cill passes north and south, so the west dock stays dark while the cill is dry.",
		"The dry splay leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_634() -> Dictionary:
	return _splay_chart(
		"634",
		"The Open Archivolt",
		"Leave the tide below the splay. A flooded archivolt facing south passes east and west. A dry archivolt stops every heading.",
		"The dry splay leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_635() -> Dictionary:
	return _splay_chart(
		"635",
		"The Pale Gutta",
		"Leave the tide below the splay. A flooded gutta facing west passes north and south. A dry gutta facing west passes only west.",
		"The dry splay leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_636() -> Dictionary:
	return _splay_chart(
		"636",
		"The West Cill",
		"Leave the tide below the splay. A flooded cill facing west passes north and south. A dry cill facing west passes east and west. A dry scotia passes north and west and stays shut under water.",
		"The dry splay leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_637() -> Dictionary:
	return _splay_chart(
		"637",
		"The Quiet Archivolt",
		"Leave the tide below the splay. A flooded archivolt facing east passes north and south. A dry archivolt stops every heading.",
		"The dry splay leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_638() -> Dictionary:
	return _splay_chart(
		"638",
		"The Splay Line",
		"Leave the tide below the splay. While it is dry, north and west pass and south and east stop. While it is flooded, east and west pass and north and south stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the embrasure, and it is not the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry threshold passes only south. A flooded threshold passes north, east, and west. A dry baguette stops every heading. A flooded baguette passes north, east, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry modillion passes east, south, and west. A flooded modillion passes north, east, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the splay. The hull stays dark.",
		90,
		0
	)


static func _reveal(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "reveal",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _reveal_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": REVEAL,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_reveal("O", "Reveal", 4, 4, start_rot, sol_rot),
		],
	}


static func _arris(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "arris",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _arris_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": ARRIS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_arris("O", "Arris", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_639() -> Dictionary:
	return _reveal_chart(
		"639",
		"The Dry Reveal",
		"Leave the tide below the reveal. While it is dry, north and west pass and south and east stop. While it is flooded, north, east, and west pass and south stops. No molding already owns that pair. It is the next pair after the splay. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, and a dry splay pass north and west. A flooded threshold, a flooded baguette, and a flooded modillion pass north, east, and west. High water lights the hull.",
		"The dry reveal leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_640() -> Dictionary:
	return _reveal_chart(
		"640",
		"The Turned Reveal",
		"Turn the reveal once. North and east pass. The south and west docks stay dark. Under water, north, east, and south pass and west stops.",
		"The turned reveal leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_641() -> Dictionary:
	return _reveal_chart(
		"641",
		"The Open Threshold",
		"Leave the tide below the reveal. A flooded threshold passes north, east, and west. A dry threshold passes only south, so the north dock stays dark while the threshold is dry.",
		"The dry reveal leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_642() -> Dictionary:
	return _reveal_chart(
		"642",
		"The Pale Baguette",
		"Leave the tide below the reveal. A flooded baguette facing south passes east, south, and west and stops north. A dry baguette stops every heading.",
		"The dry reveal leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_643() -> Dictionary:
	return _reveal_chart(
		"643",
		"The West Modillion",
		"Leave the tide below the reveal. A flooded modillion facing west passes north, south, and west and stops east. A dry modillion facing west passes north, east, and south and stops west.",
		"The dry reveal leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_644() -> Dictionary:
	return _reveal_chart(
		"644",
		"The West Threshold",
		"Leave the tide below the reveal. A flooded threshold facing west passes north, south, and west and stops east. A dry threshold facing west passes only east. A dry scotia passes north and west and stays shut under water.",
		"The dry reveal leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_645() -> Dictionary:
	return _reveal_chart(
		"645",
		"The Quiet Baguette",
		"Leave the tide below the reveal. A flooded baguette facing east passes north, east, and south and stops west. A dry baguette stops every heading.",
		"The dry reveal leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_646() -> Dictionary:
	return _reveal_chart(
		"646",
		"The Reveal Line",
		"Leave the tide below the reveal. While it is dry, north and west pass and south and east stop. While it is flooded, north, east, and west pass and south stops. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the splay, and it is not the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the reveal. The hull stays dark.",
		90,
		0
	)



static func chart_647() -> Dictionary:
	return _arris_chart(
		"647",
		"The Dry Arris",
		"Leave the tide below the arris. While it is dry, north and west pass and south and east stop. While it is flooded, east, south, and west pass and north stops. No molding already owns that pair. It is the next pair after the reveal. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay, and a dry reveal pass north and west. A flooded impost, a flooded roll, and a flooded mutule pass east, south, and west. High water lights the hull.",
		"The dry arris leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_648() -> Dictionary:
	return _arris_chart(
		"648",
		"The Turned Arris",
		"Turn the arris once. North and east pass. The south and west docks stay dark. Under water, north, south, and west pass and east stops.",
		"The turned arris leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_649() -> Dictionary:
	return _arris_chart(
		"649",
		"The Open Impost",
		"Leave the tide below the arris. A flooded impost passes east, south, and west and stops north. A dry impost passes only north, so the west dock stays dark while the impost is dry.",
		"The dry arris leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_650() -> Dictionary:
	return _arris_chart(
		"650",
		"The South Roll",
		"Leave the tide below the arris. A flooded roll facing south passes north, east, and west and stops south. A dry roll stops every heading.",
		"The dry arris leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_651() -> Dictionary:
	return _arris_chart(
		"651",
		"The West Mutule",
		"Leave the tide below the arris. A flooded mutule facing west passes north, east, and south and stops west. A dry mutule facing west passes north and east and stops south and west.",
		"The dry arris leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_652() -> Dictionary:
	return _arris_chart(
		"652",
		"The West Impost",
		"Leave the tide below the arris. A flooded impost facing west passes north, east, and south and stops west. A dry impost facing west passes only west. A dry scotia passes north and west and stays shut under water.",
		"The dry arris leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_653() -> Dictionary:
	return _arris_chart(
		"653",
		"The East Roll",
		"Leave the tide below the arris. A flooded roll facing east passes north, south, and west and stops east. A dry roll stops every heading.",
		"The dry arris leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_654() -> Dictionary:
	return _arris_chart(
		"654",
		"The Arris Line",
		"Leave the tide below the arris. While it is dry, north and west pass and south and east stop. While it is flooded, east, south, and west pass and north stops. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the reveal, and it is not the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the arris. The hull stays dark.",
		90,
		0
	)



static func _ingo(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "ingo",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _ingo_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": INGO,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_ingo("O", "Ingo", 4, 4, start_rot, sol_rot),
		],
	}



static func chart_655() -> Dictionary:
	return _ingo_chart(
		"655",
		"The Dry Ingo",
		"Leave the tide below the ingo. While it is dry, north and west pass and south and east stop. While it is flooded, north and east pass and south and west stop. No molding already owns that pair. It is the next pair after the arris. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay, a dry reveal, and a dry arris pass north and west. A flooded listel, a flooded cymatium, and a flooded acroterion pass north and east. High water lights the hull.",
		"The dry ingo leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_656() -> Dictionary:
	return _ingo_chart(
		"656",
		"The Turned Ingo",
		"Turn the ingo once. North and east pass. The south and west docks stay dark. Under water, east and south pass and north and west stop.",
		"The turned ingo leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_657() -> Dictionary:
	return _ingo_chart(
		"657",
		"The Open Listel",
		"Leave the tide below the ingo. A flooded listel passes north and east and stops south and west. A dry listel stops every heading.",
		"The dry ingo leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_658() -> Dictionary:
	return _ingo_chart(
		"658",
		"The Pale Cymatium",
		"Leave the tide below the ingo. A flooded cymatium facing south passes south and west and stops north and east. A dry cymatium facing south passes north and west.",
		"The dry ingo leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_659() -> Dictionary:
	return _ingo_chart(
		"659",
		"The West Acroterion",
		"Leave the tide below the ingo. A flooded acroterion facing west passes north and west and stops east and south. A dry acroterion passes every heading.",
		"The dry ingo leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_660() -> Dictionary:
	return _ingo_chart(
		"660",
		"The West Listel",
		"Leave the tide below the ingo. A flooded listel facing west passes north and west and stops east and south. A dry listel stops every heading. A dry scotia passes north and west and stays shut under water.",
		"The dry ingo leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_661() -> Dictionary:
	return _ingo_chart(
		"661",
		"The East Cymatium",
		"Leave the tide below the ingo. A flooded cymatium facing east passes east and south and stops north and west. A dry cymatium facing east passes south and west.",
		"The dry ingo leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_662() -> Dictionary:
	return _ingo_chart(
		"662",
		"The Ingo Line",
		"Leave the tide below the ingo. While it is dry, north and west pass and south and east stop. While it is flooded, north and east pass and south and west stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the arris, and it is not the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the ingo. The hull stays dark.",
		90,
		0
	)



static func _scontion(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "scontion",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _scontion_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SCONTION,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_scontion("O", "Scontion", 4, 4, start_rot, sol_rot),
		],
	}




static func chart_663() -> Dictionary:
	return _scontion_chart(
		"663",
		"The Dry Scontion",
		"Leave the tide below the scontion. While it is dry, north and west pass and south and east stop. While it is flooded, north and west pass and south and east stop. No molding already owns that pair. It is the next pair after the ingo. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay, a dry reveal, a dry arris, and a dry ingo pass north and west. A flooded necking, a flooded regula, and a flooded antepagment pass north and west. High water lights the hull.",
		"The dry scontion leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_664() -> Dictionary:
	return _scontion_chart(
		"664",
		"The Turned Scontion",
		"Turn the scontion once. North and east pass. The south and west docks stay dark. Under water, north and east still pass and south and west stop.",
		"The turned scontion leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_665() -> Dictionary:
	return _scontion_chart(
		"665",
		"The Open Necking",
		"Leave the tide below the scontion. A flooded necking passes north and west and stops south and east. A dry necking stops every heading.",
		"The dry scontion leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_666() -> Dictionary:
	return _scontion_chart(
		"666",
		"The Pale Regula",
		"Leave the tide below the scontion. A flooded regula facing south passes south and east and stops north and west. A dry regula facing south passes north and west.",
		"The dry scontion leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_667() -> Dictionary:
	return _scontion_chart(
		"667",
		"The West Antepagment",
		"Leave the tide below the scontion. A flooded antepagment facing west passes south and west and stops north and east. A dry antepagment facing west passes north and west and stops south and east.",
		"The dry scontion leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_668() -> Dictionary:
	return _scontion_chart(
		"668",
		"The West Necking",
		"Leave the tide below the scontion. A flooded necking facing west passes south and west and stops north and east. A dry necking stops every heading. A dry scotia passes north and west and stays shut under water.",
		"The dry scontion leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_669() -> Dictionary:
	return _scontion_chart(
		"669",
		"The East Regula",
		"Leave the tide below the scontion. A flooded regula facing east passes north and east and stops south and west. A dry regula facing east passes south and west.",
		"The dry scontion leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_670() -> Dictionary:
	return _scontion_chart(
		"670",
		"The Scontion Line",
		"Leave the tide below the scontion. While it is dry, north and west pass and south and east stop. While it is flooded, north and west pass and south and east stop. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the ingo, and it is not the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the scontion. The hull stays dark.",
		90,
		0
	)



static func _scoinson(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "scoinson",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _scoinson_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var counter := posmod(turn - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SCOINSON,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, turn != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, turn != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, turn != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, turn != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_scoinson("O", "Scoinson", 4, 4, start_rot, sol_rot),
		],
	}





static func chart_671() -> Dictionary:
	return _scoinson_chart(
		"671",
		"The Dry Scoinson",
		"Leave the tide below the scoinson. While it is dry, north and west pass and south and east stop. While it is flooded, north, east, and south pass and west stops. No molding already owns that pair. It is the next pair after the scontion. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay, a dry reveal, a dry arris, a dry ingo, and a dry scontion pass north and west. A flooded reglet and a flooded diazoma pass north, east, and south. High water lights the hull.",
		"The dry scoinson leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_672() -> Dictionary:
	return _scoinson_chart(
		"672",
		"The Turned Scoinson",
		"Turn the scoinson once. North and east pass. The south and west docks stay dark. Under water, east, south, and west pass and north stops.",
		"The turned scoinson leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_673() -> Dictionary:
	return _scoinson_chart(
		"673",
		"The Open Reglet",
		"Leave the tide below the scoinson. A flooded reglet passes north, east, and south and stops west. A dry reglet stops every heading.",
		"The dry scoinson leaves the south and east docks dark. North and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_674() -> Dictionary:
	return _scoinson_chart(
		"674",
		"The Pale Diazoma",
		"Leave the tide below the scoinson. A flooded diazoma facing south passes north, south, and west and stops east. A dry diazoma facing south passes south and west.",
		"The dry scoinson leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_675() -> Dictionary:
	return _scoinson_chart(
		"675",
		"The West Diazoma",
		"Leave the tide below the scoinson. A flooded diazoma facing west passes north, east, and west and stops south. A dry diazoma facing west passes north and west.",
		"The dry scoinson leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_676() -> Dictionary:
	return _scoinson_chart(
		"676",
		"The West Reglet",
		"Leave the tide below the scoinson. A flooded reglet facing west passes north, east, and west and stops south. A dry reglet stops every heading. A dry scotia passes north and west and stays shut under water.",
		"The dry scoinson leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_677() -> Dictionary:
	return _scoinson_chart(
		"677",
		"The East Diazoma",
		"Leave the tide below the scoinson. A flooded diazoma facing east passes east, south, and west and stops north. A dry diazoma facing east passes south and east.",
		"The dry scoinson leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_678() -> Dictionary:
	return _scoinson_chart(
		"678",
		"The Scoinson Line",
		"Leave the tide below the scoinson. While it is dry, north and west pass and south and east stop. While it is flooded, north, east, and south pass and west stops. No unused dry set remains, and no unused flooded set remains. No molding already owns that pair. It is the next pair after the scontion, and it is not the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the scoinson. The hull stays dark.",
		90,
		0
	)



static func _lining(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "lining",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _lining_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 3, 4)
	var counter := posmod(facing_i - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": LINING,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_lining("O", "Lining", 4, 4, start_rot, sol_rot),
		],
	}






static func chart_679() -> Dictionary:
	return _lining_chart(
		"679",
		"The Dry Lining",
		"Leave the tide below the lining. It faces west. While it is dry, west and south pass and north and east stop. While it is flooded, west, north, and east pass and south stops. That is the scoinson rule with the facing turned from north to west. A dry ogee and a dry dentil pass west and south. A flooded threshold, a flooded baguette, a flooded modillion, and a flooded reveal pass west, north, and east. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. High water lights the hull.",
		"The dry lining leaves the north and east docks dark. West and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_680() -> Dictionary:
	return _lining_chart(
		"680",
		"The Turned Lining",
		"Turn the lining once. It faces north. North and west pass. The south and east docks stay dark. Under water, north, east, and south pass and west stops.",
		"The turned lining leaves the south and east docks dark. North and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_681() -> Dictionary:
	return _lining_chart(
		"681",
		"The Open Ogee",
		"Leave the tide below the lining. It faces west. A dry ogee passes west and south and stays shut under water. West and south pass. North and east stay dark.",
		"The dry lining leaves the north and east docks dark. West and south pass. The hull stays dark.",
		180,
		0
	)


static func chart_682() -> Dictionary:
	return _lining_chart(
		"682",
		"The Quiet Dentil",
		"Leave the tide below the lining. A dry dentil passes south and west and stops north and east. A flooded dentil passes north and south. The lining faces east, so north and east pass while it is dry.",
		"The dry lining leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		180
	)


static func chart_683() -> Dictionary:
	return _lining_chart(
		"683",
		"The West Reveal",
		"Leave the tide below the lining. A flooded reveal facing west passes north, south, and west and stops east. A dry reveal facing west passes west and south. The lining faces south, so south and east pass while it is dry.",
		"The dry lining leaves the north and west docks dark. South and east pass. The hull stays dark.",
		0,
		270
	)


static func chart_684() -> Dictionary:
	return _lining_chart(
		"684",
		"The Facing Reglet",
		"Leave the tide below the lining. It faces west. A flooded reglet facing west passes west, north, and east and stops south. A dry reglet stops every heading.",
		"The dry lining leaves the north and east docks dark. West and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_685() -> Dictionary:
	return _lining_chart(
		"685",
		"The North Diazoma",
		"Leave the tide below the lining. It faces north. A flooded diazoma facing north passes north, east, and south and stops west. A dry diazoma facing north passes north and east. North and west pass while the lining is dry.",
		"The dry lining leaves the south and east docks dark. North and west pass. The hull stays dark.",
		270,
		90
	)


static func chart_686() -> Dictionary:
	return _lining_chart(
		"686",
		"The Lining Line",
		"Leave the tide below the lining. It faces west. While it is dry, west and south pass and north and east stop. While it is flooded, west, north, and east pass and south stops. That is the scoinson rule with the facing turned from north to west. It is not the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the lining. The hull stays dark.",
		90,
		0
	)



static func _backband(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "backband",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _backband_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 2, 4)
	var counter := posmod(facing_i - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": BACKBAND,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_backband("O", "Backband", 4, 4, start_rot, sol_rot),
		],
	}







static func chart_687() -> Dictionary:
	return _backband_chart(
		"687",
		"The Dry Backband",
		"Leave the tide below the backband. It faces south. While it is dry, south and east pass and north and west stop. While it is flooded, north, south, and west pass and east stops. That is the lining rule with the facing turned from west to south. A dry torus, a dry cymatium, a dry regula, a dry apophyge, a dry plinth, and a dry mutule pass south and east. A flooded billet and a flooded sima pass north, south, and west. A dry lining passes west and south. A flooded lining passes west, north, and east. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. High water lights the hull.",
		"The dry backband leaves the north and west docks dark. South and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_688() -> Dictionary:
	return _backband_chart(
		"688",
		"The Turned Backband",
		"Turn the backband once. It faces west. West and south pass. The north and east docks stay dark. Under water, west, north, and east pass and south stops.",
		"The turned backband leaves the north and east docks dark. West and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_689() -> Dictionary:
	return _backband_chart(
		"689",
		"The Open Torus",
		"Leave the tide below the backband. It faces south. A dry torus passes south and east and stays shut under water. South and east pass. North and west stay dark.",
		"The dry backband leaves the north and west docks dark. South and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_690() -> Dictionary:
	return _backband_chart(
		"690",
		"The South Cymatium",
		"Leave the tide below the backband. A dry cymatium passes south and east and stops north and west. A flooded cymatium passes north and east. The backband faces north, so north and west pass while it is dry.",
		"The dry backband leaves the south and east docks dark. North and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_691() -> Dictionary:
	return _backband_chart(
		"691",
		"The Quiet Regula",
		"Leave the tide below the backband. A dry regula passes south and east and stops north and west. A flooded regula passes north and west. The backband faces west, so west and south pass while it is dry.",
		"The dry backband leaves the north and east docks dark. West and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_692() -> Dictionary:
	return _backband_chart(
		"692",
		"The Open Billet",
		"Leave the tide below the backband. A flooded billet passes north, south, and west and stops east. A dry billet stops every heading. The backband faces east, so north and east pass while it is dry.",
		"The dry backband leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		270
	)


static func chart_693() -> Dictionary:
	return _backband_chart(
		"693",
		"The North Sima",
		"Leave the tide below the backband. It faces south. A flooded sima passes north, south, and west and stops east. A dry sima passes north and east.",
		"The dry backband leaves the north and west docks dark. South and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_694() -> Dictionary:
	return _backband_chart(
		"694",
		"The Backband Line",
		"Leave the tide below the backband. It faces south. While it is dry, south and east pass and north and west stop. While it is flooded, north, south, and west pass and east stops. That is the lining rule with the facing turned from west to south. It is not the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry lining passes west and south. A flooded lining passes west, north, and east. A south-facing lining passes south and east while dry and north, south, and west under water. A south-facing scoinson matches both of those masks. A west-facing scoinson misses both. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the backband. The hull stays dark.",
		90,
		0
	)



static func _nogging(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "nogging",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _nogging_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 1, 4)
	var counter := posmod(facing_i - 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": NOGGING,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and counter != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and counter != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and counter != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and counter != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_nogging("O", "Nogging", 4, 4, start_rot, sol_rot),
		],
	}








static func chart_695() -> Dictionary:
	return _nogging_chart(
		"695",
		"The Dry Nogging",
		"Leave the tide below the nogging. It faces east. While it is dry, east and north pass and south and west stop. While it is flooded, east, south, and west pass and north stops. That is the backband rule with the facing turned from south to east. A dry astragal, a dry antepagment, a dry diazoma, a dry sima, a dry chamfer, a dry girdle, and a dry trochilus pass east and north. A flooded impost, a flooded roll, a flooded arris, and a flooded mutule pass east, south, and west. A dry backband passes south and east. A flooded backband passes north, south, and west. High water lights the hull.",
		"The dry nogging leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_696() -> Dictionary:
	return _nogging_chart(
		"696",
		"The Turned Nogging",
		"Turn the nogging once. It faces south. South and east pass. The north and west docks stay dark. Under water, north, south, and west pass and east stops.",
		"The turned nogging leaves the north and west docks dark. South and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_697() -> Dictionary:
	return _nogging_chart(
		"697",
		"The Open Astragal",
		"Leave the tide below the nogging. It faces east. A dry astragal passes east and north and stays shut under water. East and north pass. South and west stay dark.",
		"The dry nogging leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_698() -> Dictionary:
	return _nogging_chart(
		"698",
		"The Quiet Diazoma",
		"Leave the tide below the nogging. A dry diazoma passes east and north and stops south and west. A flooded diazoma passes north, east, and south. The nogging faces west, so west and south pass while it is dry.",
		"The dry nogging leaves the north and east docks dark. West and south pass. The hull stays dark.",
		90,
		180
	)


static func chart_699() -> Dictionary:
	return _nogging_chart(
		"699",
		"The Idle Impost",
		"Leave the tide below the nogging. A flooded impost passes east, south, and west and stops north. A dry impost passes only north. The nogging faces south, so south and east pass while it is dry.",
		"The dry nogging leaves the north and west docks dark. South and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_700() -> Dictionary:
	return _nogging_chart(
		"700",
		"The Closed Roll",
		"Leave the tide below the nogging. A flooded roll passes east, south, and west and stops north. A dry roll stops every heading. The nogging faces north, so north and west pass while it is dry.",
		"The dry nogging leaves the south and east docks dark. North and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_701() -> Dictionary:
	return _nogging_chart(
		"701",
		"The Facing Arris",
		"Leave the tide below the nogging. It faces east. A flooded arris passes east, south, and west and stops north. A dry arris passes north and west.",
		"The dry nogging leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_702() -> Dictionary:
	return _nogging_chart(
		"702",
		"The Nogging Line",
		"Leave the tide below the nogging. It faces east. While it is dry, east and north pass and south and west stop. While it is flooded, east, south, and west pass and north stops. That is the backband rule with the facing turned from south to east. It is not the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. An east-facing backband passes east and north while dry and east, south, and west under water. A south-facing lining misses both of those masks. An east-facing lining matches both. A south-facing scoinson misses both. An east-facing scoinson matches both. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the nogging. The hull stays dark.",
		90,
		0
	)


static func _chambranle(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "chambranle",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _chambranle_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn, 4)
	var clockwise := posmod(facing_i + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": CHAMBRANLE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_chambranle("O", "Chambranle", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_703() -> Dictionary:
	return _chambranle_chart(
		"703",
		"The Dry Chambranle",
		"Leave the tide below the chambranle. It faces north. While it is dry, north and east pass and south and west stop. While it is flooded, north, south, and west pass and east stops. That is the facing and the next clockwise heading while dry, and every heading except the next clockwise heading under water. A dry astragal, a dry antepagment, a dry diazoma, a dry chamfer, a dry girdle, a dry trochilus, and a dry nogging pass north and east. A north-facing sima matches both masks. A flooded billet and a flooded backband pass north, south, and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. High water lights the hull.",
		"The dry chambranle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		90,
		0
	)


static func chart_704() -> Dictionary:
	return _chambranle_chart(
		"704",
		"The Turned Chambranle",
		"Turn the chambranle once. It faces east. East and south pass. The north and west docks stay dark. Under water, north, east, and west pass and south stops.",
		"The turned chambranle leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_705() -> Dictionary:
	return _chambranle_chart(
		"705",
		"The Shut Astragal",
		"Leave the tide below the chambranle. It faces north. A dry astragal passes north and east and stays shut under water. North and east pass. South and west stay dark.",
		"The dry chambranle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		180,
		0
	)


static func chart_706() -> Dictionary:
	return _chambranle_chart(
		"706",
		"The Twin Sima",
		"Leave the tide below the chambranle. It faces north. A dry sima passes north and east. A flooded sima passes north, south, and west and stops east. North and east pass while the chambranle is dry.",
		"The dry chambranle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_707() -> Dictionary:
	return _chambranle_chart(
		"707",
		"The Idle Billet",
		"Leave the tide below the chambranle. A flooded billet passes north, south, and west and stops east. A dry billet stops every heading. The chambranle faces east, so east and south pass while it is dry.",
		"The dry chambranle leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_708() -> Dictionary:
	return _chambranle_chart(
		"708",
		"The Open Backband",
		"Leave the tide below the chambranle. A flooded backband passes north, south, and west and stops east. A dry backband passes south and east. The chambranle faces west, so west and north pass while it is dry.",
		"The dry chambranle leaves the east and south docks dark. West and north pass. The hull stays dark.",
		90,
		270
	)


static func chart_709() -> Dictionary:
	return _chambranle_chart(
		"709",
		"The East Arris",
		"Leave the tide below the chambranle. It faces north. An east-facing arris passes north and east while dry and north, south, and west under water. A dry arris passes north and west.",
		"The dry chambranle leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		0
	)


static func chart_710() -> Dictionary:
	return _chambranle_chart(
		"710",
		"The Chambranle Line",
		"Leave the tide below the chambranle. It faces north. While it is dry, north and east pass and south and west stop. While it is flooded, north, south, and west pass and east stops. That is the facing and the next clockwise heading while dry, and every heading except the next clockwise heading under water. A north-facing sima matches both of those masks. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. An east-facing backband shares only the dry mask. A south-facing lining shares only the flooded mask. An east-facing scoinson shares only the dry mask. A north-facing scoinson misses both. An east-facing arris matches both. A south-facing scoinson shares only the flooded mask. A south-facing nogging shares only the flooded mask. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the chambranle. The hull stays dark.",
		90,
		0
	)


static func _dwang(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "dwang",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _dwang_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 3, 4)
	var clockwise := posmod(facing_i + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": DWANG,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_dwang("O", "Dwang", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_711() -> Dictionary:
	return _dwang_chart(
		"711",
		"The Dry Dwang",
		"Leave the tide below the dwang. It faces west. While it is dry, west and north pass and south and east stop. While it is flooded, west, east, and south pass and north stops. That is the chambranle rule with the facing turned from north to west. A dry scotia, a dry talon, a dry bellcast, a dry bolection, a dry nosing, a dry embrasure, a dry splay, a dry reveal, a dry ingo, a dry scontion, and a dry scoinson pass west and north. A north-facing arris matches both masks. A flooded impost, a flooded roll, a flooded mutule, and a flooded nogging pass west, east, and south. A dry chambranle passes north and east. A flooded chambranle passes north, south, and west. A north-facing sima misses both. High water lights the hull.",
		"The dry dwang leaves the south and east docks dark. West and north pass. The hull stays dark.",
		90,
		0
	)


static func chart_712() -> Dictionary:
	return _dwang_chart(
		"712",
		"The Turned Dwang",
		"Turn the dwang once. It faces north. North and east pass. The south and west docks stay dark. Under water, north, south, and west pass and east stops.",
		"The turned dwang leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		90
	)


static func chart_713() -> Dictionary:
	return _dwang_chart(
		"713",
		"The Shut Scotia",
		"Leave the tide below the dwang. It faces west. A dry scotia passes west and north and stays shut under water. West and north pass. South and east stay dark.",
		"The dry dwang leaves the south and east docks dark. West and north pass. The hull stays dark.",
		180,
		0
	)


static func chart_714() -> Dictionary:
	return _dwang_chart(
		"714",
		"The Open Arris",
		"Leave the tide below the dwang. It faces west. A north-facing arris passes west and north while dry and west, east, and south under water. A dry arris passes north and west.",
		"The dry dwang leaves the south and east docks dark. West and north pass. The hull stays dark.",
		270,
		0
	)


static func chart_715() -> Dictionary:
	return _dwang_chart(
		"715",
		"The Idle Nogging",
		"Leave the tide below the dwang. A flooded nogging passes east, south, and west and stops north. A dry nogging passes east and north. The dwang faces north, so north and east pass while it is dry.",
		"The dry dwang leaves the south and west docks dark. North and east pass. The hull stays dark.",
		270,
		90
	)


static func chart_716() -> Dictionary:
	return _dwang_chart(
		"716",
		"The South Torus",
		"Leave the tide below the dwang. A south-facing torus passes west and north while dry and stays shut under water. The dwang faces south, so south and west pass while it is dry.",
		"The dry dwang leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		270
	)


static func chart_717() -> Dictionary:
	return _dwang_chart(
		"717",
		"The Still Impost",
		"Leave the tide below the dwang. A flooded impost passes west, east, and south and stops north. A dry impost passes only north. The dwang faces east, so east and south pass while it is dry.",
		"The dry dwang leaves the north and west docks dark. East and south pass. The hull stays dark.",
		0,
		180
	)


static func chart_718() -> Dictionary:
	return _dwang_chart(
		"718",
		"The Dwang Line",
		"Leave the tide below the dwang. It faces west. While it is dry, west and north pass and south and east stop. While it is flooded, west, east, and south pass and north stops. That is the chambranle rule with the facing turned from north to west. A west-facing chambranle matches both of those masks. A north-facing chambranle misses both. A north-facing sima misses both. A west-facing sima matches both. A north-facing arris matches both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing nogging shares only the dry mask. A north-facing scoinson shares only the dry mask. An east-facing arris misses both. A south-facing torus shares only the dry mask. A south-facing threshold shares only the flooded mask. An east-facing lining shares only the flooded mask. An east-facing backband shares only the flooded mask. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the dwang. The hull stays dark.",
		90,
		0
	)



static func _cripple(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "cripple",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _cripple_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear. Rot zero faces south.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 2, 4)
	var clockwise := posmod(facing_i + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": CRIPPLE,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_cripple("O", "Cripple", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_719() -> Dictionary:
	return _cripple_chart(
		"719",
		"The Dry Cripple",
		"Leave the tide below the cripple. It faces south. While it is dry, south and west pass and north and east stop. While it is flooded, south, east, and north pass and west stops. That is the dwang rule with the facing turned from west to south. A dry dentil and a dry ogee pass south and west. A west-facing lining passes south and west. A north-facing diazoma, a north-facing reglet, and a north-facing scoinson share only the flooded mask. A west-facing dwang misses both. A south-facing dwang matches both. A north-facing arris misses both. A west-facing arris matches both. A north-facing chambranle misses both. A south-facing sima matches both. A west-facing sima misses both. High water lights the hull.",
		"The dry cripple leaves the north and east docks dark. South and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_720() -> Dictionary:
	return _cripple_chart(
		"720",
		"The Turned Cripple",
		"Turn the cripple once. It faces west. West and north pass. The south and east docks stay dark. Under water, west, east, and south pass and north stops.",
		"The turned cripple leaves the south and east docks dark. West and north pass. The hull stays dark.",
		0,
		90
	)


static func chart_721() -> Dictionary:
	return _cripple_chart(
		"721",
		"The Open Dentil",
		"Leave the tide below the cripple. It faces south. A dry dentil passes south and west. A flooded dentil passes north and south. South and west pass while the cripple is dry. North and east stay dark.",
		"The dry cripple leaves the north and east docks dark. South and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_722() -> Dictionary:
	return _cripple_chart(
		"722",
		"The South Dwang",
		"Leave the tide below the cripple. It faces south. A south-facing dwang passes south and west while dry and south, east, and north under water. A west-facing dwang passes west and north while dry and stops north under water.",
		"The dry cripple leaves the north and east docks dark. South and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_723() -> Dictionary:
	return _cripple_chart(
		"723",
		"The Idle Diazoma",
		"Leave the tide below the cripple. A north-facing diazoma passes south, east, and north under water and stops west. A dry diazoma passes north and east. The cripple faces west, so west and north pass while it is dry.",
		"The turned cripple leaves the south and east docks dark. West and north pass. The hull stays dark.",
		270,
		90
	)


static func chart_724() -> Dictionary:
	return _cripple_chart(
		"724",
		"The East Torus",
		"Leave the tide below the cripple. An east-facing torus passes south and west while dry and stays shut under water. The cripple faces east, so east and south pass while it is dry.",
		"The dry cripple leaves the north and west docks dark. East and south pass. The hull stays dark.",
		90,
		270
	)


static func chart_725() -> Dictionary:
	return _cripple_chart(
		"725",
		"The West Roll",
		"Leave the tide below the cripple. A west-facing roll passes south, east, and north under water and stops west. A dry roll stops every heading. The cripple faces north, so north and east pass while it is dry.",
		"The dry cripple leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		180
	)


static func chart_726() -> Dictionary:
	return _cripple_chart(
		"726",
		"The Cripple Line",
		"Leave the tide below the cripple. It faces south. While it is dry, south and west pass and north and east stop. While it is flooded, south, east, and north pass and west stops. That is the dwang rule with the facing turned from west to south. A south-facing dwang matches both of those masks. A west-facing dwang misses both. A north-facing arris misses both. A west-facing arris matches both. A south-facing chambranle matches both. A west-facing chambranle misses both. A south-facing sima matches both. A west-facing sima misses both. A north-facing chambranle misses both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing dentil shares only the dry mask. A north-facing ogee shares only the dry mask. A west-facing lining shares only the dry mask. A north-facing diazoma shares only the flooded mask. A north-facing reglet shares only the flooded mask. A north-facing scoinson shares only the flooded mask. A west-facing scotia shares only the dry mask. An east-facing torus shares only the dry mask. A west-facing nogging shares only the dry mask. A north-facing nogging shares only the flooded mask. A west-facing impost shares only the flooded mask. An east-facing threshold shares only the flooded mask. A north-facing backband shares only the flooded mask. A west-facing backband shares only the dry mask. A north-facing lining shares only the flooded mask. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the cripple. The hull stays dark.",
		90,
		0
	)



static func _ashlar(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "ashlar",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _ashlar_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Only one dry facing clears. High water lights the hull, so a flooded
	# turn does not clear. Rot zero faces east.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 1, 4)
	var clockwise := posmod(facing_i + 1, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": ASHLAR,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and clockwise != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and clockwise != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and clockwise != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and clockwise != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_ashlar("O", "Ashlar", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_727() -> Dictionary:
	return _ashlar_chart(
		"727",
		"The Dry Ashlar",
		"Leave the tide below the ashlar. It faces east. While it is dry, east and south pass and north and west stop. While it is flooded, east, north, and west pass and south stops. That is the cripple rule with the facing turned from south to east. A dry torus, a dry apophyge, a dry cymatium, a dry mutule, a dry plinth, and a dry regula pass east and south. A south-facing backband passes east and south. A north-facing baguette, a north-facing modillion, a north-facing reveal, and a north-facing threshold share only the flooded mask. A west-facing lining shares only the flooded mask. A south-facing cripple misses both. An east-facing cripple matches both. A south-facing dwang misses both. An east-facing dwang matches both. A west-facing arris misses both. A south-facing arris matches both. A south-facing sima misses both. An east-facing sima matches both. High water lights the hull.",
		"The dry ashlar leaves the north and west docks dark. East and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_728() -> Dictionary:
	return _ashlar_chart(
		"728",
		"The Turned Ashlar",
		"Turn the ashlar once. It faces south. South and west pass. The north and east docks stay dark. Under water, south, east, and north pass and west stops.",
		"The turned ashlar leaves the north and east docks dark. South and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_729() -> Dictionary:
	return _ashlar_chart(
		"729",
		"The Shut Torus",
		"Leave the tide below the ashlar. It faces east. A dry torus passes east and south and stays shut under water. East and south pass. North and west stay dark.",
		"The dry ashlar leaves the north and west docks dark. East and south pass. The hull stays dark.",
		180,
		0
	)


static func chart_730() -> Dictionary:
	return _ashlar_chart(
		"730",
		"The East Cripple",
		"Leave the tide below the ashlar. It faces east. An east-facing cripple passes east and south while dry and east, north, and west under water. A south-facing cripple passes south and west while dry and stops west under water.",
		"The dry ashlar leaves the north and west docks dark. East and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_731() -> Dictionary:
	return _ashlar_chart(
		"731",
		"The Idle Baguette",
		"Leave the tide below the ashlar. A north-facing baguette passes east, north, and west under water and stops south. A dry baguette stops every heading. The ashlar faces south, so south and west pass while it is dry.",
		"The turned ashlar leaves the north and east docks dark. South and west pass. The hull stays dark.",
		270,
		90
	)


static func chart_732() -> Dictionary:
	return _ashlar_chart(
		"732",
		"The West Lining",
		"Leave the tide below the ashlar. A west-facing lining passes east, north, and west under water and stops south. A dry lining passes south and west. The ashlar faces west, so west and north pass while it is dry.",
		"The dry ashlar leaves the east and south docks dark. West and north pass. The hull stays dark.",
		90,
		180
	)


static func chart_733() -> Dictionary:
	return _ashlar_chart(
		"733",
		"The South Scotia",
		"Leave the tide below the ashlar. A south-facing scotia passes east and south while dry and stays shut under water. The ashlar faces north, so north and east pass while it is dry.",
		"The dry ashlar leaves the south and west docks dark. North and east pass. The hull stays dark.",
		0,
		270
	)


static func chart_734() -> Dictionary:
	return _ashlar_chart(
		"734",
		"The Ashlar Line",
		"Leave the tide below the ashlar. It faces east. While it is dry, east and south pass and north and west stop. While it is flooded, east, north, and west pass and south stops. That is the cripple rule with the facing turned from south to east. An east-facing cripple matches both of those masks. A south-facing cripple misses both. A south-facing dwang misses both. An east-facing dwang matches both. A west-facing arris misses both. A south-facing arris matches both. A south-facing chambranle misses both. An east-facing chambranle matches both. A south-facing sima misses both. An east-facing sima matches both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing torus shares only the dry mask. A north-facing apophyge shares only the dry mask. A north-facing cymatium shares only the dry mask. A north-facing mutule shares only the dry mask. A north-facing plinth shares only the dry mask. A north-facing regula shares only the dry mask. A south-facing backband shares only the dry mask. A north-facing baguette shares only the flooded mask. A north-facing modillion shares only the flooded mask. A north-facing reveal shares only the flooded mask. A north-facing threshold shares only the flooded mask. A west-facing lining shares only the flooded mask. A south-facing scotia shares only the dry mask. A west-facing dentil shares only the dry mask. A west-facing ogee shares only the dry mask. An east-facing billet shares only the flooded mask. A south-facing impost shares only the flooded mask. A west-facing nogging shares only the flooded mask. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the ashlar. The hull stays dark.",
		90,
		0
	)



static func _quoin(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "quoin",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _quoin_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Opposite facings share the dry set. High water lights the hull, so a
	# flooded turn does not clear. Rot zero faces north.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := turn
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": QUOIN,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and opposite != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and opposite != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and opposite != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and opposite != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_quoin("O", "Quoin", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_735() -> Dictionary:
	return _quoin_chart(
		"735",
		"The Dry Quoin",
		"Leave the tide below the quoin. It faces north. While it is dry, north and south pass and east and west stop. While it is flooded, north, east, and west pass and south stops. A north-facing cill shares only the dry mask. A north-facing jamb shares only the dry mask and stays shut under water. A north-facing triglyph shares only the dry mask. A mullion shares only the dry mask and stays shut under water. An east-facing ashlar shares only the flooded mask. A north-facing chambranle misses both. A north-facing scoinson misses both. An east-facing cripple shares only the flooded mask. High water lights the hull.",
		"The dry quoin leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_736() -> Dictionary:
	return _quoin_chart(
		"736",
		"The Turned Quoin",
		"Turn the quoin once. It faces east. East and west pass. The north and south docks stay dark. Under water, north, east, and south pass and west stops.",
		"The turned quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_737() -> Dictionary:
	return _quoin_chart(
		"737",
		"The Shut Jamb",
		"Leave the tide below the quoin. It faces north. A dry north jamb passes north and south and stays shut under water. North and south pass. East and west stay dark.",
		"The dry quoin leaves the east and west docks dark. North and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_738() -> Dictionary:
	return _quoin_chart(
		"738",
		"The South Cill",
		"Leave the tide below the quoin. It faces south. North and south pass, the same dry set as the north facing. A south-facing cill shares only the dry mask. A south-facing triglyph shares only the dry mask. Under water, east, south, and west pass and north stops.",
		"The dry quoin leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		180
	)


static func chart_739() -> Dictionary:
	return _quoin_chart(
		"739",
		"The Idle Threshold",
		"Leave the tide below the quoin. A north-facing threshold passes north, east, and west under water and stops south. A dry threshold passes only south. The quoin faces east, so east and west pass while it is dry.",
		"The turned quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		180,
		90
	)


static func chart_740() -> Dictionary:
	return _quoin_chart(
		"740",
		"The West Larmier",
		"Leave the tide below the quoin. It faces west. East and west pass while it is dry. An east-facing larmier passes north and south while dry. Under water, north, west, and south pass and east stops.",
		"The dry quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_741() -> Dictionary:
	return _quoin_chart(
		"741",
		"The East Ashlar",
		"Leave the tide below the quoin. It faces west. East and west pass while it is dry. Under water, north, west, and south pass and east stops. An east-facing ashlar stops south under water and passes east, so it misses this flooded mask.",
		"The dry quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		180,
		270
	)


static func chart_742() -> Dictionary:
	return _quoin_chart(
		"742",
		"The Quoin Line",
		"Leave the tide below the quoin. It faces north. While it is dry, north and south pass and east and west stop. While it is flooded, north, east, and west pass and south stops. That is the opposite-heading rule. Nobody matches both masks. An east-facing ashlar shares only the flooded mask. A north-facing chambranle misses both. A north-facing scoinson misses both. An east-facing cripple shares only the flooded mask. An east-facing dwang shares only the flooded mask. A south-facing arris shares only the flooded mask. An east-facing chambranle shares only the flooded mask. An east-facing sima shares only the flooded mask. A south-facing cripple misses both. A south-facing dwang misses both. A west-facing arris misses both. A south-facing chambranle misses both. A south-facing sima misses both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing cill shares only the dry mask. A north-facing jamb shares only the dry mask. A north-facing triglyph shares only the dry mask. A mullion shares only the dry mask. A transom misses both north masks and shares the east-west dry set. A south-facing cill shares only the dry mask. A south-facing jamb shares only the dry mask. A south-facing triglyph shares only the dry mask. An east-facing larmier shares only the dry mask. An east-facing corona shares only the dry mask. An east-facing architrave shares only the dry mask. An east-facing antefix shares only the dry mask. An east-facing ashlar shares only the flooded mask. A north-facing baguette shares only the flooded mask. A north-facing modillion shares only the flooded mask. A north-facing reveal shares only the flooded mask. A north-facing threshold shares only the flooded mask. A west-facing lining shares only the flooded mask. An east-facing cripple shares only the flooded mask. An east-facing dwang shares only the flooded mask. A south-facing arris shares only the flooded mask. An east-facing chambranle shares only the flooded mask. An east-facing sima shares only the flooded mask. An east-facing billet shares only the flooded mask. A south-facing impost shares only the flooded mask. A west-facing nogging shares only the flooded mask. A north-facing torus misses both. A north-facing apophyge misses both. A south-facing backband misses both. A north-facing chambranle misses both. A north-facing scoinson misses both. A south-facing cripple misses both. A south-facing dwang misses both. A west-facing arris misses both. A south-facing chambranle misses both. A south-facing sima misses both. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the quoin. The hull stays dark.",
		90,
		0
	)


static func _perpend(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "perpend",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _perpend_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Opposite facings share the dry set. High water lights the hull, so a
	# flooded turn does not clear. Rot zero faces west.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 3, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": PERPEND,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and opposite != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and opposite != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and opposite != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and opposite != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_perpend("O", "Perpend", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_743() -> Dictionary:
	return _perpend_chart(
		"743",
		"The Dry Perpend",
		"Leave the tide below the perpend. It faces west. While it is dry, west and east pass and north and south stop. While it is flooded, west, north, and south pass and east stops. A north-facing larmier shares only the dry mask. A north-facing corona shares only the dry mask. A north-facing architrave shares only the dry mask. A north-facing antefix shares only the dry mask. A transom shares only the dry mask and stays shut under water. A north-facing chambranle shares only the flooded mask. A north-facing scoinson misses both. A north-facing quoin misses both. A west-facing quoin matches both. High water lights the hull.",
		"The dry perpend leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_744() -> Dictionary:
	return _perpend_chart(
		"744",
		"The Turned Perpend",
		"Turn the perpend once. It faces north. North and south pass. The east and west docks stay dark. Under water, north, east, and west pass and south stops.",
		"The turned perpend leaves the east and west docks dark. North and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_745() -> Dictionary:
	return _perpend_chart(
		"745",
		"The Shut Transom",
		"Leave the tide below the perpend. It faces west. A transom passes east and west and stays shut under water. East and west pass. North and south stay dark.",
		"The shut transom leaves the north and south docks dark. East and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_746() -> Dictionary:
	return _perpend_chart(
		"746",
		"The West Quoin",
		"Leave the tide below the perpend. It faces east. East and west pass, the same dry set as the west facing. A west-facing quoin matches both masks of the north chart. An east-facing quoin shares only the dry mask. Under water, north, east, and south pass and west stops.",
		"The west quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_747() -> Dictionary:
	return _perpend_chart(
		"747",
		"The North Chambranle",
		"Leave the tide below the perpend. It faces north. North and south pass. A north-facing chambranle shares the west chart's flooded mask and misses this dry set. East and west stay dark.",
		"The north chambranle leaves the east and west docks dark. North and south pass. The hull stays dark.",
		180,
		90
	)


static func chart_748() -> Dictionary:
	return _perpend_chart(
		"748",
		"The South Corona",
		"Leave the tide below the perpend. It faces south. North and south pass. A south-facing corona shares the west chart's dry mask and does not open this chart. East and west stay dark.",
		"The south corona leaves the east and west docks dark. North and south pass. The hull stays dark.",
		0,
		270
	)


static func chart_749() -> Dictionary:
	return _perpend_chart(
		"749",
		"The West Jamb",
		"Leave the tide below the perpend. It faces south. North and south pass. A west-facing jamb shares the west chart's dry mask. The east and west docks stay dark.",
		"The west jamb leaves the east and west docks dark. North and south pass. The hull stays dark.",
		180,
		270
	)


static func chart_750() -> Dictionary:
	return _perpend_chart(
		"750",
		"The Perpend Line",
		"Leave the tide below the perpend. It faces west. While it is dry, west and east pass and north and south stop. While it is flooded, west, north, and south pass and east stops. That is the opposite-heading rule with the facing turned from north to west. Opposite facings share the dry set. Nobody matches both masks on a north chart. A west-facing quoin matches both. An east-facing quoin shares only the dry mask. A north-facing quoin misses both. A transom shares only the dry mask and stays shut under water. A north-facing chambranle shares only the flooded mask. A north-facing scoinson misses both. A mullion misses both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing larmier shares only the dry mask. A north-facing corona shares only the dry mask. A north-facing architrave shares only the dry mask. A north-facing antefix shares only the dry mask. A south-facing larmier shares only the dry mask. A south-facing corona shares only the dry mask. A south-facing architrave shares only the dry mask. A south-facing antefix shares only the dry mask. An east-facing cill shares only the dry mask. A west-facing cill shares only the dry mask. An east-facing jamb shares only the dry mask. A west-facing jamb shares only the dry mask. An east-facing triglyph shares only the dry mask. A west-facing triglyph shares only the dry mask. A transom shares only the dry mask. A south-facing backband shares only the flooded mask. A north-facing billet shares only the flooded mask. A north-facing chambranle shares only the flooded mask. A north-facing sima shares only the flooded mask. An east-facing arris shares only the flooded mask. A north-facing ashlar shares only the flooded mask. A west-facing baguette shares only the flooded mask. A north-facing cripple shares only the flooded mask. A south-facing diazoma shares only the flooded mask. A north-facing dwang shares only the flooded mask. An east-facing impost shares only the flooded mask. A south-facing lining shares only the flooded mask. A west-facing modillion shares only the flooded mask. An east-facing mutule shares only the flooded mask. A south-facing nogging shares only the flooded mask. A south-facing reglet shares only the flooded mask. A west-facing reveal shares only the flooded mask. An east-facing roll shares only the flooded mask. A south-facing scoinson shares only the flooded mask. A west-facing threshold shares only the flooded mask. A north-facing cill misses both. A north-facing jamb misses both. A north-facing triglyph misses both. A mullion misses both. An east-facing ashlar misses both. A north-facing quoin misses both. A west-facing quoin matches both. An east-facing quoin shares only the dry mask. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the perpend. The hull stays dark.",
		90,
		0
	)


static func _closer(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "closer",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _closer_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Opposite facings share the dry set. High water lights the hull, so a
	# flooded turn does not clear. Rot zero faces south.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 2, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": CLOSER,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and opposite != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and opposite != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and opposite != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and opposite != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_closer("O", "Closer", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_751() -> Dictionary:
	return _closer_chart(
		"751",
		"The Dry Closer",
		"Leave the tide below the closer. It faces south. While it is dry, south and north pass and east and west stop. While it is flooded, south, east, and west pass and north stops. A north-facing cill shares only the dry mask. A north-facing jamb shares only the dry mask. A north-facing triglyph shares only the dry mask. A north-facing quoin shares only the dry mask. A mullion shares only the dry mask and stays shut under water. A north-facing arris shares only the flooded mask. A west-facing dwang shares only the flooded mask. A west-facing perpend misses both. A south-facing quoin matches both. High water lights the hull.",
		"The dry closer leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_752() -> Dictionary:
	return _closer_chart(
		"752",
		"The Turned Closer",
		"Turn the closer once. It faces west. East and west pass. The north and south docks stay dark. Under water, west, north, and south pass and east stops.",
		"The turned closer leaves the north and south docks dark. East and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_753() -> Dictionary:
	return _closer_chart(
		"753",
		"The Shut Mullion",
		"Leave the tide below the closer. It faces south. A mullion passes north and south and stays shut under water. North and south pass. East and west stay dark.",
		"The shut mullion leaves the east and west docks dark. North and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_754() -> Dictionary:
	return _closer_chart(
		"754",
		"The South Quoin",
		"Leave the tide below the closer. It faces north. North and south pass, the same dry set as the south facing. A south-facing quoin matches both masks of the south chart. A north-facing quoin shares only the dry mask. Under water, north, east, and west pass and south stops.",
		"The south quoin leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		180
	)


static func chart_755() -> Dictionary:
	return _closer_chart(
		"755",
		"The North Perpend",
		"Leave the tide below the closer. It faces west. East and west pass. A north-facing perpend shares the south chart's dry mask and misses this dry set. North and south stay dark.",
		"The north perpend leaves the north and south docks dark. East and west pass. The hull stays dark.",
		180,
		90
	)


static func chart_756() -> Dictionary:
	return _closer_chart(
		"756",
		"The North Roll",
		"Leave the tide below the closer. It faces east. East and west pass. A north-facing roll shares the south chart's flooded mask. North and south stay dark.",
		"The north roll leaves the north and south docks dark. East and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_757() -> Dictionary:
	return _closer_chart(
		"757",
		"The South Perpend",
		"Leave the tide below the closer. It faces north. North and south pass. A south-facing perpend matches both masks of the south chart. A north-facing perpend shares only the dry mask.",
		"The south perpend leaves the east and west docks dark. North and south pass. The hull stays dark.",
		90,
		180
	)


static func chart_758() -> Dictionary:
	return _closer_chart(
		"758",
		"The Closer Line",
		"Leave the tide below the closer. It faces south. While it is dry, south and north pass and east and west stop. While it is flooded, south, east, and west pass and north stops. That is the opposite-heading rule with the facing turned from west to south. Opposite facings share the dry set. Nobody matches both masks on a north chart. A south-facing quoin matches both. A south-facing perpend matches both. A north-facing quoin shares only the dry mask. A north-facing perpend shares only the dry mask. A west-facing quoin misses both. A west-facing perpend misses both. A mullion shares only the dry mask and stays shut under water. A transom misses both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing cill shares only the dry mask. A south-facing cill shares only the dry mask. A north-facing jamb shares only the dry mask. A south-facing jamb shares only the dry mask. A north-facing triglyph shares only the dry mask. A south-facing triglyph shares only the dry mask. A north-facing quoin shares only the dry mask. A north-facing perpend shares only the dry mask. An east-facing larmier shares only the dry mask. A west-facing larmier shares only the dry mask. An east-facing corona shares only the dry mask. A west-facing corona shares only the dry mask. An east-facing architrave shares only the dry mask. A west-facing architrave shares only the dry mask. An east-facing antefix shares only the dry mask. A west-facing antefix shares only the dry mask. A mullion shares only the dry mask. A north-facing arris shares only the flooded mask. A west-facing dwang shares only the flooded mask. A north-facing impost shares only the flooded mask. A north-facing mutule shares only the flooded mask. An east-facing nogging shares only the flooded mask. A north-facing roll shares only the flooded mask. A west-facing ashlar shares only the flooded mask. An east-facing backband shares only the flooded mask. A south-facing baguette shares only the flooded mask. A west-facing billet shares only the flooded mask. A west-facing chambranle shares only the flooded mask. A west-facing cripple shares only the flooded mask. An east-facing diazoma shares only the flooded mask. An east-facing lining shares only the flooded mask. A south-facing modillion shares only the flooded mask. An east-facing reglet shares only the flooded mask. A south-facing reveal shares only the flooded mask. An east-facing scoinson shares only the flooded mask. A west-facing sima shares only the flooded mask. A south-facing threshold shares only the flooded mask. A west-facing perpend misses both. A west-facing quoin misses both. A south-facing quoin matches both. A south-facing perpend matches both. A transom misses both. An east-facing ashlar misses both. A north-facing chambranle misses both. A north-facing scoinson misses both. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the closer. The hull stays dark.",
		90,
		0
	)


static func _voussoir(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "voussoir",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _voussoir_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Opposite facings share the dry set. High water lights the hull, so a
	# flooded turn does not clear. Rot zero faces east.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 1, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": VOUSSOIR,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, facing_i != 0 and opposite != 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, facing_i != 2 and opposite != 2),
			_dock("Ke", 5, 4, "blue", true, facing_i != 1 and opposite != 1),
			_dock("Kw", 2, 4, "red", true, facing_i != 3 and opposite != 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_voussoir("O", "Voussoir", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_759() -> Dictionary:
	return _voussoir_chart(
		"759",
		"The Dry Voussoir",
		"Leave the tide below the voussoir. It faces east. While it is dry, east and west pass and north and south stop. While it is flooded, east, north, and south pass and west stops. A north-facing larmier shares only the dry mask. A west-facing perpend shares only the dry mask. A transom shares only the dry mask and stays shut under water. A south-facing cripple shares only the flooded mask. A north-facing quoin misses both. A south-facing closer misses both. An east-facing quoin matches both. A west-facing quoin shares only the dry mask. High water lights the hull.",
		"The dry voussoir leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_760() -> Dictionary:
	return _voussoir_chart(
		"760",
		"The Turned Voussoir",
		"Turn the voussoir once. It faces south. North and south pass. The east and west docks stay dark. Under water, south, east, and west pass and north stops.",
		"The turned voussoir leaves the east and west docks dark. North and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_761() -> Dictionary:
	return _voussoir_chart(
		"761",
		"The Idle Transom",
		"Leave the tide below the voussoir. It faces east. A transom passes east and west and stays shut under water. East and west pass. North and south stay dark.",
		"The idle transom leaves the north and south docks dark. East and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_762() -> Dictionary:
	return _voussoir_chart(
		"762",
		"The East Quoin",
		"Leave the tide below the voussoir. It faces west. East and west pass, the same dry set as the east facing. An east-facing quoin matches both masks of the east chart. A west-facing quoin shares only the dry mask. Under water, west, north, and south pass and east stops.",
		"The east quoin leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_763() -> Dictionary:
	return _voussoir_chart(
		"763",
		"The South Cripple",
		"Leave the tide below the voussoir. It faces south. North and south pass. A south-facing cripple shares the east chart's flooded mask and misses this dry set. East and west stay dark.",
		"The south cripple leaves the east and west docks dark. North and south pass. The hull stays dark.",
		180,
		90
	)


static func chart_764() -> Dictionary:
	return _voussoir_chart(
		"764",
		"The West Perpend",
		"Leave the tide below the voussoir. It faces north. North and south pass. A west-facing perpend shares the east chart's dry mask and misses this dry set. East and west stay dark.",
		"The west perpend leaves the east and west docks dark. North and south pass. The hull stays dark.",
		0,
		270
	)


static func chart_765() -> Dictionary:
	return _voussoir_chart(
		"765",
		"The East Closer",
		"Leave the tide below the voussoir. It faces west. East and west pass. An east-facing closer matches both masks of the east chart. A west-facing closer shares only the dry mask.",
		"The east closer leaves the north and south docks dark. East and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_766() -> Dictionary:
	return _voussoir_chart(
		"766",
		"The Voussoir Line",
		"Leave the tide below the voussoir. It faces east. While it is dry, east and west pass and north and south stop. While it is flooded, east, north, and south pass and west stops. That is the opposite-heading rule with the facing turned from south to east. Opposite facings share the dry set. Nobody matches both masks on a north chart. An east-facing quoin matches both. An east-facing perpend matches both. An east-facing closer matches both. A west-facing quoin shares only the dry mask. A west-facing perpend shares only the dry mask. A west-facing closer shares only the dry mask. A north-facing quoin misses both. A south-facing quoin misses both. A south-facing perpend misses both. A south-facing closer misses both. A transom shares only the dry mask and stays shut under water. A mullion misses both. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A north-facing larmier shares only the dry mask. A south-facing larmier shares only the dry mask. A north-facing corona shares only the dry mask. A south-facing corona shares only the dry mask. A north-facing architrave shares only the dry mask. A south-facing architrave shares only the dry mask. A north-facing antefix shares only the dry mask. A south-facing antefix shares only the dry mask. A west-facing perpend shares only the dry mask. A west-facing closer shares only the dry mask. A west-facing quoin shares only the dry mask. An east-facing cill shares only the dry mask. A west-facing cill shares only the dry mask. An east-facing jamb shares only the dry mask. A west-facing jamb shares only the dry mask. An east-facing triglyph shares only the dry mask. A west-facing triglyph shares only the dry mask. A transom shares only the dry mask. A south-facing cripple shares only the flooded mask. A north-facing diazoma shares only the flooded mask. A north-facing reglet shares only the flooded mask. A north-facing scoinson shares only the flooded mask. A west-facing arris shares only the flooded mask. A south-facing ashlar shares only the flooded mask. A north-facing backband shares only the flooded mask. An east-facing baguette shares only the flooded mask. A south-facing billet shares only the flooded mask. A south-facing chambranle shares only the flooded mask. A south-facing dwang shares only the flooded mask. A west-facing impost shares only the flooded mask. A north-facing lining shares only the flooded mask. An east-facing modillion shares only the flooded mask. A west-facing mutule shares only the flooded mask. A north-facing nogging shares only the flooded mask. An east-facing reveal shares only the flooded mask. A west-facing roll shares only the flooded mask. A south-facing sima shares only the flooded mask. An east-facing threshold shares only the flooded mask. An east-facing quoin matches both. An east-facing perpend matches both. An east-facing closer matches both. A north-facing quoin misses both. A south-facing quoin misses both. A south-facing perpend misses both. A south-facing closer misses both. A mullion misses both. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the voussoir. The hull stays dark.",
		90,
		0
	)



static func _kneeler(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "kneeler",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _kneeler_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Wide-dry rule. Rot zero faces north. Dry passes the facing and both
	# neighbors. Flooded passes the facing and the opposite heading. A half
	# turn stops a different heading, so each chart has one dry clearing.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := turn
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": KNEELER,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, opposite == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, opposite == 2),
			_dock("Ke", 5, 4, "blue", true, opposite == 1),
			_dock("Kw", 2, 4, "red", true, opposite == 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_kneeler("O", "Kneeler", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_767() -> Dictionary:
	return _kneeler_chart(
		"767",
		"The Dry Kneeler",
		"Leave the tide below the kneeler. It faces north. While it is dry, north, east, and west pass and south stops. While it is flooded, north and south pass and east and west stop. A north-facing annulet shares only the dry mask. A north-facing cavetto shares only the dry mask. A north-facing larmier shares only the flooded mask. A north-facing quoin misses both. An east-facing voussoir misses both. A transom misses both. A mullion misses both. High water lights the hull.",
		"The dry kneeler leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_768() -> Dictionary:
	return _kneeler_chart(
		"768",
		"The Turned Kneeler",
		"Turn the kneeler once. It faces east. North, east, and south pass. The west dock stays dark. Under water, east and west pass and north and south stop.",
		"The turned kneeler leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_769() -> Dictionary:
	return _kneeler_chart(
		"769",
		"The North Annulet",
		"Leave the tide below the kneeler. It faces north. North, east, and west pass. A north-facing annulet shares only the dry mask. South stays dark.",
		"The north annulet leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_770() -> Dictionary:
	return _kneeler_chart(
		"770",
		"The North Larmier",
		"Leave the tide below the kneeler. It faces north. North, east, and west pass. A north-facing larmier shares only the flooded mask and misses this dry set. South stays dark.",
		"The north larmier leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_771() -> Dictionary:
	return _kneeler_chart(
		"771",
		"The East Cavetto",
		"Leave the tide below the kneeler. It faces east. North, east, and south pass. An east-facing cavetto shares only the dry mask. The west dock stays dark.",
		"The east cavetto leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		270,
		90
	)


static func chart_772() -> Dictionary:
	return _kneeler_chart(
		"772",
		"The South Echinus",
		"Leave the tide below the kneeler. It faces south. East, south, and west pass. A south-facing echinus shares only the dry mask. The north dock stays dark.",
		"The south echinus leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_773() -> Dictionary:
	return _kneeler_chart(
		"773",
		"The West Echinus",
		"Leave the tide below the kneeler. It faces west. North, south, and west pass. A west-facing echinus shares only the dry mask. The east dock stays dark.",
		"The west echinus leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_774() -> Dictionary:
	return _kneeler_chart(
		"774",
		"The Kneeler Line",
		"Leave the tide below the kneeler. It faces north. While it is dry, north, east, and west pass and south stops. While it is flooded, north and south pass and east and west stop. That is the wide-dry rule. The dry mask passes the facing and both neighbors. The flooded mask passes the facing and the opposite heading. Charts still solve while dry. Nobody matches both masks on a north chart. A north-facing quoin misses both. An east-facing quoin misses both. A south-facing quoin misses both. A west-facing quoin misses both. A west-facing perpend misses both. An east-facing perpend misses both. A south-facing perpend misses both. A north-facing perpend misses both. A south-facing closer misses both. An east-facing closer misses both. A west-facing closer misses both. A north-facing closer misses both. An east-facing voussoir misses both. A south-facing voussoir misses both. A west-facing voussoir misses both. A north-facing voussoir misses both. A transom misses both. A mullion misses both. A lintel misses both. A north-facing annulet shares only the dry mask. A north-facing cavetto shares only the dry mask. A north-facing echinus shares only the dry mask. A north-facing throat shares only the dry mask. An east-facing beak shares only the dry mask. A west-facing drip shares only the dry mask. An east-facing fascia shares only the dry mask. A south-facing hood shares only the dry mask. A south-facing modillion shares only the dry mask. A south-facing ovolo shares only the dry mask. A west-facing soffit shares only the dry mask. A north-facing dentil shares only the flooded mask. A south-facing dentil shares only the flooded mask. A north-facing embrasure shares only the flooded mask. A south-facing embrasure shares only the flooded mask. A north-facing larmier shares only the flooded mask. A south-facing larmier shares only the flooded mask. A north-facing plinth shares only the flooded mask. A south-facing plinth shares only the flooded mask. A north-facing taenia shares only the flooded mask. A south-facing taenia shares only the flooded mask. An east-facing archivolt shares only the flooded mask. A west-facing archivolt shares only the flooded mask. An east-facing cill shares only the flooded mask. A west-facing cill shares only the flooded mask. An east-facing gutta shares only the flooded mask. A west-facing gutta shares only the flooded mask. An east-facing splay shares only the flooded mask. A west-facing splay shares only the flooded mask. It is not the nogging pair, the backband pair, the lining pair, the scoinson pair, the scontion pair, the ingo pair, the arris pair, the reveal pair, the splay pair, the embrasure pair, the nosing pair, the bolection pair, the bellcast pair, or the talon pair. It is not the quoin pair, the perpend pair, the closer pair, or the voussoir pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the kneeler. The hull stays dark.",
		90,
		0
	)


static func _skewback(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "skewback",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _skewback_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Wide-dry rule, one facing clockwise from the kneeler. Rot zero faces
	# west. Dry passes the facing and both neighbors. Flooded passes the
	# facing and the opposite heading. A half turn stops a different heading,
	# so each chart has one dry clearing.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 3, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SKEWBACK,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, opposite == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, opposite == 2),
			_dock("Ke", 5, 4, "blue", true, opposite == 1),
			_dock("Kw", 2, 4, "red", true, opposite == 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_skewback("O", "Skewback", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_775() -> Dictionary:
	return _skewback_chart(
		"775",
		"The Dry Skewback",
		"Leave the tide below the skewback. It faces west. While it is dry, west, north, and south pass and east stops. While it is flooded, west and east pass and north and south stop. A north-facing fascia shares only the dry mask. A north-facing beak shares only the dry mask. A north-facing cill shares only the flooded mask. A west-facing kneeler matches both. A north-facing kneeler misses both. A west-facing perpend misses both. A west-facing quoin misses both. High water lights the hull.",
		"The dry skewback leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_776() -> Dictionary:
	return _skewback_chart(
		"776",
		"The Turned Skewback",
		"Turn the skewback once. It faces north. North, east, and west pass. The south dock stays dark. Under water, north and south pass and east and west stop. This turned facing is the kneeler pair. The first stop faces west and is not that pair.",
		"The turned skewback leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_777() -> Dictionary:
	return _skewback_chart(
		"777",
		"The North Fascia",
		"Leave the tide below the skewback. It faces west. North, south, and west pass. A north-facing fascia shares only the dry mask. East stays dark.",
		"The north fascia leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_778() -> Dictionary:
	return _skewback_chart(
		"778",
		"The North Cill",
		"Leave the tide below the skewback. It faces west. North, south, and west pass. A north-facing cill shares only the flooded mask and misses this dry set. East stays dark.",
		"The north cill leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_779() -> Dictionary:
	return _skewback_chart(
		"779",
		"The West Kneeler",
		"Leave the tide below the skewback. It faces west. North, south, and west pass. A west-facing kneeler matches both. An east-facing kneeler shares only the flooded mask. East stays dark.",
		"The west kneeler leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_780() -> Dictionary:
	return _skewback_chart(
		"780",
		"The East Skewback",
		"Leave the tide below the skewback. It faces east. North, east, and south pass. The west dock stays dark. Under water, east and west pass and north and south stop.",
		"The east skewback leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		0,
		180
	)


static func chart_781() -> Dictionary:
	return _skewback_chart(
		"781",
		"The South Skewback",
		"Leave the tide below the skewback. It faces south. East, south, and west pass. The north dock stays dark. Under water, north and south pass and east and west stop.",
		"The south skewback leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		270
	)


static func chart_782() -> Dictionary:
	return _skewback_chart(
		"782",
		"The Skewback Line",
		"Leave the tide below the skewback. It faces west. While it is dry, west, north, and south pass and east stops. While it is flooded, west and east pass and north and south stop. That is the wide-dry rule continued one facing clockwise. The dry mask passes the facing and both neighbors. The flooded mask passes the facing and the opposite heading. Charts still solve while dry. Opposite facings do not share that dry set. On a north chart nobody matches both masks at the first stop. A west-facing kneeler matches both. A north-facing kneeler misses both. An east-facing kneeler shares only the flooded mask. A south-facing kneeler misses both. A west-facing perpend is the slot swap and misses both. A north-facing quoin misses both. An east-facing quoin misses both. A south-facing quoin misses both. A west-facing quoin misses both. An east-facing perpend misses both. A south-facing perpend misses both. A north-facing perpend misses both. A south-facing closer misses both. An east-facing closer misses both. A west-facing closer misses both. A north-facing closer misses both. An east-facing voussoir misses both. A south-facing voussoir misses both. A west-facing voussoir misses both. A north-facing voussoir misses both. A transom misses both. A mullion misses both. A lintel misses both. A north-facing beak shares only the dry mask. A north-facing fascia shares only the dry mask. A west-facing annulet shares only the dry mask. A west-facing cavetto shares only the dry mask. A south-facing drip shares only the dry mask. A west-facing echinus shares only the dry mask. An east-facing hood shares only the dry mask. An east-facing modillion shares only the dry mask. An east-facing ovolo shares only the dry mask. A south-facing soffit shares only the dry mask. A west-facing throat shares only the dry mask. A north-facing archivolt shares only the flooded mask. A south-facing archivolt shares only the flooded mask. A north-facing cill shares only the flooded mask. A south-facing cill shares only the flooded mask. An east-facing dentil shares only the flooded mask. A west-facing dentil shares only the flooded mask. An east-facing embrasure shares only the flooded mask. A west-facing embrasure shares only the flooded mask. A north-facing gutta shares only the flooded mask. A south-facing gutta shares only the flooded mask. An east-facing larmier shares only the flooded mask. A west-facing larmier shares only the flooded mask. An east-facing plinth shares only the flooded mask. A west-facing plinth shares only the flooded mask. A north-facing splay shares only the flooded mask. A south-facing splay shares only the flooded mask. An east-facing taenia shares only the flooded mask. A west-facing taenia shares only the flooded mask. The first stop is not the kneeler pair, the quoin pair, the perpend pair, the closer pair, or the voussoir pair. It is not the nogging pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the skewback. The hull stays dark.",
		90,
		0
	)


static func _springer(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "springer",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _springer_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Wide-dry rule, one more step from the skewback. Rot zero faces south.
	# Dry passes the facing and both neighbors. Flooded passes the facing and
	# the opposite heading. A half turn stops a different heading, so each
	# chart has one dry clearing.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 2, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": SPRINGER,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, opposite == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, opposite == 2),
			_dock("Ke", 5, 4, "blue", true, opposite == 1),
			_dock("Kw", 2, 4, "red", true, opposite == 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_springer("O", "Springer", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_783() -> Dictionary:
	return _springer_chart(
		"783",
		"The Dry Springer",
		"Leave the tide below the springer. It faces south. While it is dry, south, east, and west pass and north stops. While it is flooded, south and north pass and east and west stop. A north-facing ovolo shares only the dry mask. A north-facing dentil shares only the flooded mask. A south-facing skewback matches both. A south-facing kneeler matches both. A west-facing skewback misses both. A south-facing closer misses both. High water lights the hull.",
		"The dry springer leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_784() -> Dictionary:
	return _springer_chart(
		"784",
		"The Turned Springer",
		"Turn the springer once. It faces west. North, south, and west pass. The east dock stays dark. Under water, west and east pass and north and south stop. This turned facing is the skewback pair. The first stop faces south and is not that pair.",
		"The turned springer leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_785() -> Dictionary:
	return _springer_chart(
		"785",
		"The North Springer",
		"Leave the tide below the springer. It faces north. North, east, and west pass. The south dock stays dark. Under water, north and south pass and east and west stop.",
		"The north springer leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_786() -> Dictionary:
	return _springer_chart(
		"786",
		"The East Springer",
		"Leave the tide below the springer. It faces east. North, east, and south pass. The west dock stays dark. Under water, east and west pass and north and south stop.",
		"The east springer leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		0,
		270
	)


static func chart_787() -> Dictionary:
	return _springer_chart(
		"787",
		"The North Ovolo",
		"Leave the tide below the springer. It faces south. East, south, and west pass. A north-facing ovolo shares only the dry mask. North stays dark.",
		"The north ovolo leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_788() -> Dictionary:
	return _springer_chart(
		"788",
		"The North Dentil",
		"Leave the tide below the springer. It faces south. East, south, and west pass. A north-facing dentil shares only the flooded mask and misses this dry set. North stays dark.",
		"The north dentil leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_789() -> Dictionary:
	return _springer_chart(
		"789",
		"The South Kneeler",
		"Leave the tide below the springer. It faces south. East, south, and west pass. A south-facing kneeler matches both. A north-facing kneeler shares only the flooded mask. North stays dark.",
		"The south kneeler leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_790() -> Dictionary:
	return _springer_chart(
		"790",
		"The Springer Line",
		"Leave the tide below the springer. It faces south. While it is dry, south, east, and west pass and north stops. While it is flooded, south and north pass and east and west stop. That is the wide-dry rule turned one more step from the skewback. The dry mask passes the facing and both neighbors. The flooded mask passes the facing and the opposite heading. Charts still solve while dry. Opposite facings do not share that dry set. On a north chart nobody matches both masks at the first stop. A south-facing skewback matches both. A south-facing kneeler matches both. A north-facing kneeler shares only the flooded mask. A north-facing skewback shares only the flooded mask. A west-facing skewback misses both. A west-facing kneeler misses both. A south-facing closer is the slot swap and misses both. A south-facing quoin misses both. A south-facing voussoir misses both. A north-facing quoin misses both. An east-facing quoin misses both. A west-facing quoin misses both. A west-facing perpend misses both. An east-facing perpend misses both. A north-facing perpend misses both. An east-facing closer misses both. A west-facing closer misses both. A north-facing closer misses both. An east-facing voussoir misses both. A west-facing voussoir misses both. A north-facing voussoir misses both. A transom misses both. A mullion misses both. A lintel misses both. A north-facing hood shares only the dry mask. A north-facing modillion shares only the dry mask. A north-facing ovolo shares only the dry mask. A south-facing annulet shares only the dry mask. A west-facing beak shares only the dry mask. A south-facing cavetto shares only the dry mask. An east-facing drip shares only the dry mask. A south-facing echinus shares only the dry mask. A west-facing fascia shares only the dry mask. An east-facing soffit shares only the dry mask. A south-facing throat shares only the dry mask. A north-facing dentil shares only the flooded mask. A south-facing dentil shares only the flooded mask. A north-facing embrasure shares only the flooded mask. A south-facing embrasure shares only the flooded mask. A north-facing larmier shares only the flooded mask. A south-facing larmier shares only the flooded mask. A north-facing plinth shares only the flooded mask. A south-facing plinth shares only the flooded mask. A north-facing taenia shares only the flooded mask. A south-facing taenia shares only the flooded mask. An east-facing archivolt shares only the flooded mask. A west-facing archivolt shares only the flooded mask. An east-facing cill shares only the flooded mask. A west-facing cill shares only the flooded mask. An east-facing gutta shares only the flooded mask. A west-facing gutta shares only the flooded mask. An east-facing splay shares only the flooded mask. A west-facing splay shares only the flooded mask. The first stop is not the skewback pair, the kneeler pair, the quoin pair, the perpend pair, the closer pair, or the voussoir pair. It is not the nogging pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the springer. The hull stays dark.",
		90,
		0
	)


static func _intrados(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "intrados",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _intrados_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Wide-dry rule, one more step from the springer. Rot zero faces east.
	# Dry passes the facing and both neighbors. Flooded passes the facing and
	# the opposite heading. A half turn stops a different heading, so each
	# chart has one dry clearing.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := posmod(turn + 1, 4)
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": INTRADOS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, opposite == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, opposite == 2),
			_dock("Ke", 5, 4, "blue", true, opposite == 1),
			_dock("Kw", 2, 4, "red", true, opposite == 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_intrados("O", "Intrados", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_791() -> Dictionary:
	return _intrados_chart(
		"791",
		"The Dry Intrados",
		"Leave the tide below the intrados. It faces east. While it is dry, east, north, and south pass and west stops. While it is flooded, east and west pass and north and south stop. Nobody matches both masks at the first stop. A north-facing drip shares only the dry mask. A north-facing archivolt shares only the flooded mask. An east-facing springer matches both. An east-facing skewback matches both. An east-facing kneeler matches both. An east-facing voussoir misses both. High water lights the hull.",
		"The dry intrados leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_792() -> Dictionary:
	return _intrados_chart(
		"792",
		"The Turned Intrados",
		"Turn the intrados once. It faces south. East, south, and west pass. The north dock stays dark. Under water, south and north pass and east and west stop. This turned facing is the springer pair. The first stop faces east and is not that pair.",
		"The turned intrados leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		0,
		90
	)


static func chart_793() -> Dictionary:
	return _intrados_chart(
		"793",
		"The West Intrados",
		"Turn the intrados until it faces west. North, south, and west pass. The east dock stays dark. Under water, west and east pass and north and south stop. This facing is the skewback pair. The first stop faces east.",
		"The west intrados leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_794() -> Dictionary:
	return _intrados_chart(
		"794",
		"The North Intrados",
		"Turn the intrados until it faces north. North, east, and west pass. The south dock stays dark. Under water, north and south pass and east and west stop. This facing is the kneeler pair. The first stop faces east.",
		"The north intrados leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_795() -> Dictionary:
	return _intrados_chart(
		"795",
		"The North Drip",
		"Leave the tide below the intrados. It faces east. North, east, and south pass. A north-facing drip shares only the dry mask. A north-facing soffit shares only the dry mask. West stays dark.",
		"The north drip leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		270,
		0
	)


static func chart_796() -> Dictionary:
	return _intrados_chart(
		"796",
		"The North Archivolt",
		"Leave the tide below the intrados. It faces east. North, east, and south pass. A north-facing archivolt shares only the flooded mask and misses this dry set. A north-facing cill shares only the flooded mask. West stays dark.",
		"The north archivolt leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		180,
		0
	)


static func chart_797() -> Dictionary:
	return _intrados_chart(
		"797",
		"The East Kneeler",
		"Leave the tide below the intrados. It faces east. North, east, and south pass. An east-facing kneeler matches both. An east-facing springer matches both. An east-facing skewback matches both. West stays dark.",
		"The east kneeler leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		90,
		0
	)


static func chart_798() -> Dictionary:
	return _intrados_chart(
		"798",
		"The Intrados Line",
		"Leave the tide below the intrados. It faces east. While it is dry, east, north, and south pass and west stops. While it is flooded, east and west pass and north and south stop. That is the wide-dry rule turned one more step from the springer. The dry mask passes the facing and both neighbors. The flooded mask passes the facing and the opposite heading. Charts still solve while dry. Opposite facings do not share that dry set. On a north chart nobody matches both masks at the first stop. An east-facing springer matches both. An east-facing skewback matches both. An east-facing kneeler matches both. A north-facing drip shares only the dry mask. A north-facing soffit shares only the dry mask. A west-facing hood shares only the dry mask. A west-facing modillion shares only the dry mask. A west-facing ovolo shares only the dry mask. An east-facing annulet shares only the dry mask. A south-facing beak shares only the dry mask. An east-facing cavetto shares only the dry mask. An east-facing echinus shares only the dry mask. A south-facing fascia shares only the dry mask. An east-facing throat shares only the dry mask. A north-facing archivolt shares only the flooded mask. A south-facing archivolt shares only the flooded mask. A north-facing cill shares only the flooded mask. A south-facing cill shares only the flooded mask. A north-facing gutta shares only the flooded mask. A south-facing gutta shares only the flooded mask. A north-facing splay shares only the flooded mask. A south-facing splay shares only the flooded mask. A west-facing skewback shares only the flooded mask. A west-facing springer shares only the flooded mask. A west-facing kneeler shares only the flooded mask. An east-facing dentil shares only the flooded mask. A west-facing dentil shares only the flooded mask. An east-facing embrasure shares only the flooded mask. A west-facing embrasure shares only the flooded mask. An east-facing larmier shares only the flooded mask. A west-facing larmier shares only the flooded mask. An east-facing plinth shares only the flooded mask. A west-facing plinth shares only the flooded mask. An east-facing taenia shares only the flooded mask. A west-facing taenia shares only the flooded mask. An east-facing voussoir is the slot swap and misses both. An east-facing quoin misses both. An east-facing perpend misses both. An east-facing closer misses both. A south-facing springer misses both. A south-facing skewback misses both. A north-facing kneeler misses both. A mullion misses both. A transom misses both. A lintel misses both. The first stop is not the springer pair. It is not the skewback pair. It is not the kneeler pair. It is not the quoin, perpend, closer, and voussoir pairs. It is not the nogging pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the intrados. The hull stays dark.",
		90,
		0
	)


static func _extrados(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "extrados",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _extrados_chart(id: String, title: String, teach: String, win: String, start_rot: int, sol_rot: int) -> Dictionary:
	# Wide-dry rule, one more step from the intrados. Rot zero faces north.
	# Dry passes the facing and both neighbors. Flooded passes the facing and
	# the opposite heading. A half turn stops a different heading, so each
	# chart has one dry clearing.
	var turn := posmod(int(sol_rot / 90.0), 4)
	var facing_i := turn
	var opposite := posmod(facing_i + 2, 4)
	var lanterns: Array = [
		_lantern("Ls", 4, 1, "S", "red"),
		_lantern("Ln", 4, 7, "N", "white"),
		_lantern("Le", 0, 4, "E", "blue"),
		_lantern("Lw", 6, 4, "W", "red"),
		_lantern("Lh", 7, 1, "S", "white"),
	]
	return {
		"id": id,
		"title": title,
		"harbor": EXTRADOS,
		"win": win,
		"teach": teach,
		"cols": 9,
		"rows": 8,
		"tide_phases": [0, 4],
		"start_tide_index": 0,
		"solution_tide_index": 0,
		"obstacles": [],
		"lanterns": lanterns,
		"docks": [
			_dock("Nd", 4, 3, "white", true, opposite == 0),
			_dock("Kb", 3, 1, "blue", false, true),
			_dock("Ks", 4, 5, "red", true, opposite == 2),
			_dock("Ke", 5, 4, "blue", true, opposite == 1),
			_dock("Kw", 2, 4, "red", true, opposite == 3),
		],
		"boats": [
			_boat("Hb", 8, 3),
		],
		"fixtures": [
			_fixture("Ma", "tide_mirror", 7, 4, 90),
			_fixture("Mb", "tide_mirror", 8, 4, 0),
		],
		"pieces": [
			_extrados("O", "Extrados", 4, 4, start_rot, sol_rot),
		],
	}


static func chart_799() -> Dictionary:
	return _extrados_chart(
		"799",
		"The Dry Extrados",
		"Leave the tide below the extrados. It faces north. While it is dry, north, east, and west pass and south stops. While it is flooded, north and south pass and east and west stop. A north-facing kneeler matches both. A north-facing intrados matches both. A north-facing annulet shares only the dry mask. A north-facing dentil shares only the flooded mask. A north-facing quoin misses both. High water lights the hull.",
		"The dry extrados leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_800() -> Dictionary:
	return _extrados_chart(
		"800",
		"The Turned Extrados",
		"Turn the extrados once. It faces east. North, east, and south pass. The west dock stays dark. Under water, east and west pass and north and south stop. This turned facing is the intrados pair. The first stop faces north and is the kneeler pair.",
		"The turned extrados leaves the west dock dark. North, east, and south pass. The hull stays dark.",
		0,
		90
	)


static func chart_801() -> Dictionary:
	return _extrados_chart(
		"801",
		"The South Extrados",
		"Turn the extrados until it faces south. East, south, and west pass. The north dock stays dark. Under water, south and north pass and east and west stop. This facing is the springer pair. The first stop faces north.",
		"The south extrados leaves the north dock dark. East, south, and west pass. The hull stays dark.",
		90,
		180
	)


static func chart_802() -> Dictionary:
	return _extrados_chart(
		"802",
		"The West Extrados",
		"Turn the extrados until it faces west. North, south, and west pass. The east dock stays dark. Under water, west and east pass and north and south stop. This facing is the skewback pair. The first stop faces north.",
		"The west extrados leaves the east dock dark. North, south, and west pass. The hull stays dark.",
		0,
		270
	)


static func chart_803() -> Dictionary:
	return _extrados_chart(
		"803",
		"The North Throat",
		"Leave the tide below the extrados. It faces north. North, east, and west pass. A north-facing throat shares only the dry mask. A north-facing annulet shares only the dry mask. South stays dark.",
		"The north throat leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		270,
		0
	)


static func chart_804() -> Dictionary:
	return _extrados_chart(
		"804",
		"The North Plinth",
		"Leave the tide below the extrados. It faces north. North, east, and west pass. A north-facing plinth shares only the flooded mask and misses this dry set. A north-facing dentil shares only the flooded mask. South stays dark.",
		"The north plinth leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		180,
		0
	)


static func chart_805() -> Dictionary:
	return _extrados_chart(
		"805",
		"The North Kneeler",
		"Leave the tide below the extrados. It faces north. North, east, and west pass. A north-facing kneeler matches both. A north-facing intrados matches both. A north-facing springer matches both. A north-facing skewback matches both. South stays dark.",
		"The north kneeler leaves the south dock dark. North, east, and west pass. The hull stays dark.",
		90,
		0
	)


static func chart_806() -> Dictionary:
	return _extrados_chart(
		"806",
		"The Extrados Line",
		"Leave the tide below the extrados. It faces north. While it is dry, north, east, and west pass and south stops. While it is flooded, north and south pass and east and west stop. That is the wide-dry rule turned one more step from the intrados. The dry mask passes the facing and both neighbors. The flooded mask passes the facing and the opposite heading. Charts still solve while dry. Opposite facings do not share that dry set. A north-facing kneeler matches both at the first stop. A north-facing intrados matches both. A north-facing springer matches both. A north-facing skewback matches both. A north-facing annulet shares only the dry mask. A north-facing cavetto shares only the dry mask. A north-facing echinus shares only the dry mask. A north-facing throat shares only the dry mask. A west-facing drip shares only the dry mask. A west-facing soffit shares only the dry mask. A south-facing hood shares only the dry mask. A south-facing modillion shares only the dry mask. A south-facing ovolo shares only the dry mask. An east-facing beak shares only the dry mask. An east-facing fascia shares only the dry mask. A north-facing dentil shares only the flooded mask. A south-facing dentil shares only the flooded mask. A north-facing embrasure shares only the flooded mask. A south-facing embrasure shares only the flooded mask. A north-facing larmier shares only the flooded mask. A south-facing larmier shares only the flooded mask. A north-facing plinth shares only the flooded mask. A south-facing plinth shares only the flooded mask. A north-facing taenia shares only the flooded mask. A south-facing taenia shares only the flooded mask. An east-facing archivolt shares only the flooded mask. A west-facing archivolt shares only the flooded mask. An east-facing cill shares only the flooded mask. A west-facing cill shares only the flooded mask. An east-facing gutta shares only the flooded mask. A west-facing gutta shares only the flooded mask. An east-facing splay shares only the flooded mask. A west-facing splay shares only the flooded mask. A south-facing springer shares only the flooded mask. A south-facing intrados shares only the flooded mask. A south-facing kneeler shares only the flooded mask. A south-facing skewback shares only the flooded mask. A north-facing quoin is the slot swap and misses both. A north-facing perpend misses both. A north-facing closer misses both. A north-facing voussoir misses both. An east-facing intrados misses both. A west-facing intrados misses both. An east-facing springer misses both. A west-facing springer misses both. A mullion misses both. A transom misses both. A lintel misses both. The first stop is the kneeler pair. It is not the intrados pair. It is not the springer pair. It is not the skewback pair. It is not the nogging pair. A dry scotia passes north and west and stays shut under water. A dry talon passes north and west. A flooded talon passes only west. A dry bellcast passes north and west. A flooded bellcast passes only east. A dry bolection passes north and west. A flooded bolection passes only north. A dry nosing passes north and west. A flooded nosing passes only south. A dry embrasure passes north and west. A flooded embrasure passes north and south. A dry splay passes north and west. A flooded splay passes east and west. A dry reveal passes north and west. A flooded reveal passes north, east, and west. A dry arris passes north and west. A flooded arris passes east, south, and west. A dry ingo passes north and west. A flooded ingo passes north and east. A dry scontion passes north and west. A flooded scontion passes north and west. A dry scoinson passes north and west. A flooded scoinson passes north, east, and south. A dry backband passes south and east. A flooded backband passes north, south, and west. A dry nogging passes east and north. A flooded nogging passes east, south, and west. A flooded reglet facing west passes west, north, and east. A flooded diazoma facing west passes west, north, and east. A flooded threshold passes north, east, and west. A dry threshold passes only south. A flooded baguette passes north, east, and west. A dry baguette stops every heading. A flooded modillion passes north, east, and west. A dry modillion passes east, south, and west. A flooded cill passes east and west. A dry cill passes north and south. A flooded archivolt passes east and west. A dry archivolt stops every heading. A flooded gutta passes east and west. A dry gutta passes only north. A flooded larmier passes north and south. A dry larmier passes east and west. A flooded taenia passes north and south. A dry taenia stops every heading. A flooded dentil passes north and south. A dry dentil passes south and west. A flooded plinth passes north and south. A dry plinth passes south and east. A dry hood passes east, south, and west. A flooded hood passes only north. A dry architrave passes east and west. A flooded architrave passes only north. A dry abacus stops every heading. A flooded abacus passes only north. A dry beak passes north, south, and west. A flooded beak passes only east. A dry echinus passes north, east, and west. A flooded echinus passes only east. A dry astragal passes north and east and stays shut under water. A dry antepagment passes north and east. A flooded antepagment passes north and west. A dry diazoma passes north and east. A flooded diazoma passes north, east, and south. A dry sima passes north and east. A flooded sima passes north, south, and west. A dry chamfer passes north and east. A flooded chamfer passes every heading. A dry girdle passes north and east. A flooded girdle passes east and south. A dry trochilus passes north and east. A flooded trochilus passes south and west. A dry thumb stops every heading. A flooded thumb passes south and west. A dry apophyge passes south and east. A flooded apophyge passes south and west. A dry staff stops every heading. A flooded staff passes east and south. A dry reed stops every heading. A flooded reed passes every heading. A dry triglyph passes north and south. A flooded triglyph passes every heading. A dry billet stops every heading. A flooded billet passes north, south, and west. A dry torus passes south and east. A dry ogee passes south and west. A dry necking stops every heading. A flooded necking passes north and west. A dry regula passes south and east. A flooded regula passes north and west. A dry listel stops every heading. A flooded listel passes north and east. A dry cymatium passes south and east. A flooded cymatium passes north and east. A dry acroterion passes every heading. A flooded acroterion passes north and east. A dry casement passes only north. A dry cyma passes only north. A dry impost passes only north. A flooded impost passes east, south, and west. A dry fillet passes only south. A dry bead passes only east. A dry quirk passes only west. A dry throat passes north, east, and west. A flooded throat passes only south. A dry rebate stops every heading. A flooded rebate passes only south. A dry metope passes only north. A flooded metope passes only south. A dry transom passes east and west. A dry corona passes east and west. A dry drip passes north, east, and south. A flooded drip passes only west. A dry lintel passes every heading and stays shut under water. A dry mullion passes north and south. A dry fascia passes north, south, and west. A dry ovolo passes east, south, and west. A dry reglet stops every heading. A flooded reglet passes north, east, and south. A dry soffit passes north, east, and south. A dry roll stops every heading. A flooded roll passes east, south, and west. A dry mutule passes south and east. A flooded mutule passes east, south, and west. A dry annulet passes north, east, and west. A flooded annulet passes only west. A dry antefix passes east and west. A flooded antefix passes only west. High water lights the hull.",
		"The dry line stands on the extrados. The hull stays dark.",
		90,
		0
	)


static func make_state(chart: Dictionary, solved: bool) -> Dictionary:
	var pieces := {}
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		pieces[str(piece["id"])] = {
			"socket": str(piece["solution_socket"] if solved else piece["start_socket"]),
			"rot": int(piece["solution_rot"] if solved else piece["start_rot"]),
		}
	return {
		"tide_index": int(chart["solution_tide_index"] if solved else chart["start_tide_index"]),
		"pieces": pieces,
	}

static func duplicate_state(state: Dictionary) -> Dictionary:
	var pieces := {}
	var src: Dictionary = state["pieces"]
	for id in src.keys():
		var piece: Dictionary = src[id]
		pieces[str(id)] = {"socket": str(piece["socket"]), "rot": int(piece["rot"])}
	return {"tide_index": int(state["tide_index"]), "pieces": pieces}

static func piece_def(chart: Dictionary, id: String) -> Dictionary:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["id"]) == id:
			return piece
	return {}

static func piece_cell(chart: Dictionary, state: Dictionary, id: String) -> Vector2i:
	var piece := piece_def(chart, id)
	if piece.is_empty():
		return Vector2i(-1, -1)
	var pst: Dictionary = state["pieces"][id]
	return _socket_cell(piece, str(pst["socket"]))

static func placement_errors(chart: Dictionary, state: Dictionary) -> Array:
	var errors: Array = []
	var seen := {}
	var cols := int(chart["cols"])
	var rows := int(chart["rows"])
	for raw in chart["obstacles"]:
		_note_cell(raw, "obstacle", cols, rows, seen, errors)
	for raw in chart["lanterns"]:
		var lantern: Dictionary = raw
		_note_cell(Vector2i(int(lantern["x"]), int(lantern["y"])), "lantern %s" % str(lantern["id"]), cols, rows, seen, errors)
	for raw in chart["docks"]:
		var dock: Dictionary = raw
		_note_cell(Vector2i(int(dock["x"]), int(dock["y"])), "dock %s" % str(dock["id"]), cols, rows, seen, errors)
	for raw in chart["boats"]:
		var boat: Dictionary = raw
		_note_cell(Vector2i(int(boat["x"]), int(boat["y"])), "boat %s" % str(boat["id"]), cols, rows, seen, errors)
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		_note_cell(Vector2i(int(fix["x"]), int(fix["y"])), "fixture %s" % str(fix["id"]), cols, rows, seen, errors)
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		var id := str(piece["id"])
		_note_cell(piece_cell(chart, state, id), "piece %s" % id, cols, rows, seen, errors)
		var known := {}
		for sock_raw in piece["sockets"]:
			var sock: Dictionary = sock_raw
			known[str(sock["id"])] = true
		if not known.has(str(piece["start_socket"])):
			errors.append("%s missing start socket" % id)
		if not known.has(str(piece["solution_socket"])):
			errors.append("%s missing solution socket" % id)
	var phases: Array = chart["tide_phases"]
	if int(chart["start_tide_index"]) < 0 or int(chart["start_tide_index"]) >= phases.size():
		errors.append("start tide out of range")
	if int(chart["solution_tide_index"]) < 0 or int(chart["solution_tide_index"]) >= phases.size():
		errors.append("solution tide out of range")
	if int(state["tide_index"]) < 0 or int(state["tide_index"]) >= phases.size():
		errors.append("state tide out of range")
	return errors

static func _note_cell(cell: Vector2i, label: String, cols: int, rows: int, seen: Dictionary, errors: Array) -> void:
	if cell.x < 0 or cell.y < 0 or cell.x >= cols or cell.y >= rows:
		errors.append("%s out of bounds at %s" % [label, str(cell)])
		return
	var key := "%d,%d" % [cell.x, cell.y]
	if seen.has(key):
		errors.append("%s overlaps %s at %s" % [label, str(seen[key]), key])
	seen[key] = label

static func _socket_cell(piece: Dictionary, socket_id: String) -> Vector2i:
	for raw in piece["sockets"]:
		var sock: Dictionary = raw
		if str(sock["id"]) == socket_id:
			return Vector2i(int(sock["x"]), int(sock["y"]))
	return Vector2i(-1, -1)

static func _lantern(id: String, x: int, y: int, dir: String, color: String) -> Dictionary:
	return {"id": id, "x": x, "y": y, "dir": dir, "color": color}

static func _dock(id: String, x: int, y: int, color: String, pass_other := false, keep_dark := false) -> Dictionary:
	var dock := {"id": id, "x": x, "y": y, "color": color}
	if pass_other:
		dock["pass_other"] = true
	if keep_dark:
		dock["keep_dark"] = true
	return dock

static func _boat(id: String, x: int, y: int) -> Dictionary:
	return {"id": id, "x": x, "y": y}

static func _fixture(id: String, kind: String, x: int, y: int, rot: int) -> Dictionary:
	return {"id": id, "kind": kind, "x": x, "y": y, "rot": rot}

static func _mirror(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "mirror",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}

static func _pane(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "pane",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _stain(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "stain",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _lintel(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "lintel",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}


static func _mullion(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "mullion",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}


static func _transom(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "transom",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}


static func _casement(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "casement",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _jamb(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "jamb",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _astragal(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "astragal",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _scotia(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "scotia",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _torus(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "torus",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _ogee(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "ogee",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _ovolo(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "ovolo",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _cavetto(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "cavetto",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _fillet(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "fillet",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _corona(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "corona",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _bead(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "bead",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _quirk(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "quirk",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _cyma(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "cyma",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _fascia(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "fascia",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _soffit(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "soffit",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _drip(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "drip",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _beak(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "beak",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _hood(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "hood",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _throat(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "throat",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _dentil(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "dentil",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _gutta(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "gutta",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _roll(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "roll",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _thumb(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "thumb",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _staff(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "staff",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _reed(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "reed",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _billet(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "billet",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _reglet(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "reglet",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _baguette(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "baguette",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _taenia(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "taenia",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _necking(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "necking",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _listel(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "listel",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _annulet(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "annulet",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _echinus(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "echinus",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _rebate(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "rebate",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _abacus(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "abacus",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _archivolt(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "archivolt",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _architrave(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "architrave",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _impost(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "impost",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _threshold(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "threshold",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _cill(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "cill",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _larmier(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "larmier",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _placed(id: String, name: String, kind: String, sockets: Array, start_socket: String, sol_socket: String, start_rot: int, sol_rot: int) -> Dictionary:
	var packed: Array = []
	for raw in sockets:
		var spec: Array = raw
		packed.append({"id": str(spec[0]), "x": int(spec[1]), "y": int(spec[2])})
	return {
		"id": id,
		"name": name,
		"kind": kind,
		"movable": packed.size() > 1,
		"sockets": packed,
		"start_socket": start_socket,
		"start_rot": start_rot,
		"solution_socket": sol_socket,
		"solution_rot": sol_rot,
	}


static func _movable(id: String, name: String, kind: String, sockets: Array, start_socket: String, sol_socket: String) -> Dictionary:
	var packed: Array = []
	for raw in sockets:
		var spec: Array = raw
		packed.append({"id": str(spec[0]), "x": int(spec[1]), "y": int(spec[2])})
	return {
		"id": id,
		"name": name,
		"kind": kind,
		"movable": packed.size() > 1,
		"sockets": packed,
		"start_socket": start_socket,
		"start_rot": 0,
		"solution_socket": sol_socket,
		"solution_rot": 0,
	}


static func _weir(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "weir",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _sluice(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "sluice",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _siphon(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "siphon",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}


static func _well(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "well",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}


static func _vane(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "vane",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}


static func _shutter(id: String, name: String, x: int, y: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "shutter",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": 0,
		"solution_socket": "a",
		"solution_rot": 0,
	}

static func _tide_mirror(id: String, name: String, x: int, y: int, start_rot: int, sol_rot: int) -> Dictionary:
	return {
		"id": id,
		"name": name,
		"kind": "tide_mirror",
		"movable": false,
		"sockets": [{"id": "a", "x": x, "y": y}],
		"start_socket": "a",
		"start_rot": start_rot,
		"solution_socket": "a",
		"solution_rot": sol_rot,
	}

static func _prism(id: String, name: String, sockets: Array, start_socket: String, start_rot: int, sol_socket: String, sol_rot: int) -> Dictionary:
	var packed: Array = []
	for raw in sockets:
		var spec: Array = raw
		packed.append({"id": str(spec[0]), "x": int(spec[1]), "y": int(spec[2])})
	return {
		"id": id,
		"name": name,
		"kind": "prism",
		"movable": packed.size() > 1,
		"sockets": packed,
		"start_socket": start_socket,
		"start_rot": start_rot,
		"solution_socket": sol_socket,
		"solution_rot": sol_rot,
	}
