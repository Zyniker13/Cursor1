extends RefCounted

# Lowball — sport model
#
# Lowball is an invented three-inning bat-and-ball sport. It is not baseball,
# cricket, or any real league. This slice has fifty-seven fictional clubs in the
# town of Lumen Quay: Lumen Reedmice, Southspur Glass, Pellwick Cinders,
# Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf
# Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns,
# Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots, Millfen
# Ruffs, Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Tidewharf
# Whimbrels, Brinewharf Avocets, Saltwharf Curlews, Mudwharf Knots, Reefwharf
# Dunlins, Barwharf Sanderlings, Spitwharf Stints, Shoalwharf Turnstones,
# Skerrywharf Plovers, Creekwharf Willets, Holmfen Dowitchers, Peatfen
# Phalaropes, Siltfen Sandpipers, Marshfen Redshanks, Mossfen Greenshanks,
# Bogfen Yellowlegs, Heathfen Tattlers, Slackfen Oystercatchers, Mirefen Lapwings,
# Sedgefen Dotterels, Dykefen Pratincoles, Wetfen Surfbirds, Carrfen Seedsnipes,
# Shallowfen Jacanas, Barkfen Skimmers, Rushfen Noddies, Fleetfen Skuas, Sloughfen Jaegers, Swalefen Auks, Gorsefen Murres, Rifefen Guillemots, Firthfen Puffins, Voefen Razorbills, Sykefen Shearwaters, Sikefen Petrels, Sitchfen Fulmars, and Stellfen Prions.
# Players are generated.
# Nothing here is a real club, crest, or athlete.
#
# A match
#   * 3 innings. Each inning has a top half and a bottom half.
#   * The away side bats in the top, the home side in the bottom.
#   * Both sides always bat. A half-inning is exactly 4 plate appearances,
#     one per lineup slot, in order. 24 plate appearances per match.
#   * There is one mark (a single runner). It clears at the end of the half.
#   * No stat bonus for batting second. "Home" only means batting in the bottom.
#
# Lineup slots do two jobs
#   * Slot 0 bats first and fields the Near zone.
#   * Slot 1 bats second and fields the Mid zone.
#   * Slot 2 bats third and fields the Far zone.
#   * Slot 3 bats fourth and is the Rover (the throw on a close play).
#
# Six permanent stats, each an integer from STAT_FLOOR (1) to STAT_CAP (20)
#   * Lash  — driving the ball
#   * Eye   — placing the ball
#   * Legs  — beating a throw
#   * Glove — taking a placed ball
#   * Arm   — taking a driven ball, and the rover's throw
#   * Read  — the small edge in the margin
# Generated players roll each stat from GEN_MIN (9) to GEN_MAX (15).
#
# Training
#   * Before a week the club picks one stat as the focus.
#   * After the week, every player on the roster gains TRAINING_GAIN (+1) in
#     that stat. The result is clamped to STAT_CAP. Stats never fall below
#     STAT_FLOOR. A bye week in an odd season still drills. The office season
#     is one hundred fourteen weeks and has one bye, so one hundred fourteen drills. The same focus each week
#     takes a generated stat to the cap of 20, and a stat already at 20 stays
#     at 20.
#   * Each final game, when Lumen Reedmice reach the final, is one more drill.
#     Every club drills after that game, including the clubs left out of the
#     final. A missed final adds no further drill. Training still stops at 20.
#
# Series
#   * The office season is fifty-seven clubs: Stellfen Prions joined the
#     circle. Fifty-seven is odd, so one club sits out each week.
#     SERIES_WEEKS is 2 × 57 = 114. MATCHES_PER_WEEK is 28, BYES_EACH is 2,
#     and GAMES_EACH is 112. 114 × 28 = 3192, and 3192 × 2 / 57 = 112. Every
#     pair is played once at home and once away. Week 1 is the Lumen Reedmice
#     bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits host
#     Stellfen Prions. Tidewharf Whimbrels host Sitchfen Fulmars. Seed 42421
#     finishes 1st and beats Marshfen Redshanks 4-8, 5-5, 4-1, and 9-5. The
#     series is 2-1. The 5-5 tie is not a win. Lumen Reedmice are home for
#     games 1 and 3. Marshfen Redshanks are home for games 2 and 4. A fixed
#     Lash drill finishes 57th. The twenty-fifth match ends at 1151, the
#     twenty-sixth at 1174, the twenty-seventh at 1197, the twenty-eighth at
#     1220, and the bye line at 1243. The office window is 1280 by 1243.
#     use_season(56) restores the fifty-six-club game: one hundred ten weeks,
#     twenty-eight matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Sitchfen Fulmars, Quaywharf
#     Godwits at home to Sikefen Petrels, and seed 41678 still finishes 1st
#     and beats Brinewharf Avocets 3-1, 6-6, and 7-4. The series is 2-0.
#     Lumen Reedmice are home for games 1 and 3. Brinewharf Avocets are home
#     for game 2. A fixed Lash drill finishes 56th. Stellfen Prions is not in
#     that circle. There is no bye line. The twenty-fifth match still ends at
#     1107, the twenty-sixth at 1130, the twenty-seventh at 1153, and the
#     twenty-eighth at 1176. That season's window stays 1280 by 1197.
#     use_season(55) restores the fifty-five-club game: one hundred ten weeks,
#     twenty-seven matches and one bye, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Sikefen Petrels, Tidewharf Whimbrels at home to Sykefen Shearwaters,
#     and seed 39628 still finishes 1st and beats Heathfen Tattlers 3-2
#     and 7-5. The series is 2-0. Lumen Reedmice are home for game 1.
#     Heathfen Tattlers are home for game 2. A fixed Lash drill finishes 55th.
#     Sitchfen Fulmars is not in that circle. The bye line still ends at 1197
#     and that season's window stays 1280 by 1197. The twenty-seventh match
#     still ends at 1174. The twenty-sixth match still ends at 1151. The
#     twenty-fifth match still ends at 1128.
#     use_season(54) restores the fifty-four-club game: one hundred six weeks,
#     twenty-seven matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Sykefen Shearwaters,
#     Quaywharf Godwits at home to Voefen Razorbills, and seed 38001 still
#     finishes 1st and beats Bogfen Yellowlegs 8-1 and 6-3. The series is 2-0.
#     Lumen Reedmice are home for game 1. Bogfen Yellowlegs are home for
#     game 2. A fixed Lash drill finishes 54th. Sikefen Petrels is not in
#     that circle. There is no bye line. The twenty-seventh match still ends
#     at 1153. The twenty-sixth match still ends at 1130. The twenty-fifth
#     match still ends at 1107. That season's window stays 1280 by 1153.
#     use_season(53) restores the fifty-three-club game: one hundred six weeks,
#     twenty-six matches and one bye, the Lumen Reedmice week-1 bye, Southspur
#     Glass at home to Pellfen Terns, Quaywharf Godwits at home to Voefen
#     Razorbills, Tidewharf Whimbrels at home to Firthfen Puffins, and seed
#     36691 still finishes 1st and beats Lockfen Snipes 3-7, 1-1, 4-4, 7-4,
#     and 3-2. The series is 2-1. Lumen Reedmice are home for games 1, 3, and
#     5. Lockfen Snipes are home for games 2 and 4. A fixed Lash drill
#     finishes 53rd. Sykefen Shearwaters is not in that circle. The twenty-fifth
#     match still ends at 1107. The twenty-sixth match still ends at 1130.
#     The bye line still ends at 1153 and that season's window stays 1280 by
#     1153.
#     use_season(52) restores the fifty-two-club game: one hundred two weeks,
#     twenty-six matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Firthfen Puffins, Quaywharf
#     Godwits at home to Rifefen Guillemots, and seed 36327 still finishes
#     1st and beats Sedgefen Dotterels 8-3 and 8-5. The series is 2-0. Lumen
#     Reedmice are home for game 1. Sedgefen Dotterels are home for game 2.
#     A fixed Lash drill finishes 52nd. Voefen Razorbills is not in that
#     circle. There is no bye line. The twenty-sixth match still ends at
#     1130 and the twenty-fifth match still ends at 1107. The window for
#     that season's own rows stays those bottoms.
#     use_season(51) restores the fifty-one-club game: one hundred two weeks,
#     twenty-five matches and one bye, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Rifefen Guillemots, Tidewharf Whimbrels at home to Gorsefen Murres, and
#     seed 34561 still finishes 1st and beats Wickfen Dunlins 3-6, 10-6, and
#     7-5. The series is 2-1. Lumen Reedmice are home for games 1 and 3.
#     Wickfen Dunlins are home for game 2. A fixed Lash drill finishes 51st.
#     Firthfen Puffins is not in that circle. The bye line still ends at 1107.
#     The twenty-fifth match still ends at 1084.
#     use_season(50) restores the fifty-club game: ninety-eight weeks,
#     twenty-five matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Gorsefen Murres, Quaywharf
#     Godwits at home to Swalefen Auks, and seed 33539 still finishes 1st and
#     beats Brinefen Curlews 8-6, 4-4, and 7-3. The series is 2-0. Lumen
#     Reedmice are home for games 1 and 3. Brinefen Curlews are home for
#     game 2. A fixed Lash drill finishes 50th. Rifefen Guillemots is not in
#     that circle. That season has no bye line. The twenty-fifth match still
#     ends at 1084. The twenty-fourth match still ends at 1061. The
#     twenty-third match still ends at 1038. The twenty-second match still
#     ends at 1015.
#     use_season(49) restores the forty-nine-club game: ninety-eight weeks,
#     twenty-four matches and one bye, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Swalefen Auks, Tidewharf Whimbrels at home to Sloughfen Jaegers,
#     Brinewharf Avocets at home to Fleetfen Skuas, and seed 31533 still
#     finishes 1st and beats Creekwharf Willets 8-4, 3-3, and 5-4. The series
#     is 2-0. Lumen Reedmice are home for games 1 and 3. Creekwharf Willets
#     are home for game 2. A fixed Lash drill finishes 49th. Gorsefen Murres
#     is not in that circle. The bye line still ends at 1084 and sets that
#     season's content at 1280 by 1084. The twenty-fourth match still ends at
#     1061. The twenty-third match still ends at 1038. The twenty-second
#     match still ends at 1015.
#     use_season(48) restores the forty-eight-club game: ninety-four weeks,
#     twenty-four matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Sloughfen Jaegers,
#     Quaywharf Godwits at home to Fleetfen Skuas, Tidewharf Whimbrels at
#     home to Rushfen Noddies, and seed 30558 still finishes 1st and beats
#     Brinewharf Avocets 6-4, 2-2, 5-5, and 8-7. The series is 2-0. Lumen
#     Reedmice are home for games 1 and 3. Brinewharf Avocets are home for
#     games 2 and 4. A fixed Lash drill finishes 48th. Swalefen Auks is not
#     in that circle. That season has no bye line. The twenty-fourth match
#     still ends at 1061 and sets that window at 1280 by 1061. The
#     twenty-third match still ends at 1038. The twenty-second match still
#     ends at 1015.
#     use_season(47) restores the forty-seven-club game: ninety-four weeks,
#     twenty-three matches and one bye, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Fleetfen Skuas, Tidewharf Whimbrels at home to Rushfen Noddies, and
#     seed 29894 still finishes 1st and beats Dykefen Pratincoles 1-8, 8-5,
#     and 7-6. The series is 2-1. Lumen Reedmice are home for games 1 and 3.
#     Dykefen Pratincoles are home for game 2. A fixed Lash drill finishes
#     47th. Sloughfen Jaegers is not in that circle. The bye line still ends
#     at 1061. The twenty-third match still ends at 1038. The twenty-second
#     match still ends at 1015.
#     use_season(46) restores the forty-six-club game: ninety weeks,
#     twenty-three matches and no bye, nobody sits out, Lumen Reedmice at
#     home to Pellfen Terns, Lockfen Snipes at home to Rushfen Noddies,
#     Quaywharf Godwits at home to Barkfen Skimmers, Peatfen Phalaropes at
#     home to Siltfen Sandpipers, and seed 29087 still finishes 1st and
#     beats Saltwharf Gulls 2-5, 6-6, 7-6, and 5-2. The series is 2-1.
#     Lumen Reedmice are home for games 1 and 3. Saltwharf Gulls are home
#     for games 2 and 4. A fixed Lash drill finishes 46th. Fleetfen Skuas
#     is not in that circle. That season has no bye line. The twenty-third
#     match still ends at 1015. The twenty-second match still ends at 992.
#     use_season(45) restores the forty-five-club game: ninety weeks,
#     twenty-two matches and one bye, the Lumen Reedmice week-1 bye, Southspur
#     Glass at home to Pellfen Terns, Quaywharf Godwits at home to Barkfen
#     Skimmers, Tidewharf Whimbrels at home to Shallowfen Jacanas, Brinewharf
#     Avocets at home to Carrfen Seedsnipes, and seed 26879 still finishes
#     1st and beats Pellfen Terns 3-2 and 10-7. The series is 2-0. Lumen
#     Reedmice are home for game 1. Pellfen Terns are home for game 2. A
#     fixed Lash drill finishes 45th. Rushfen Noddies is not in that circle.
#     The bye line still ends at 1015. The twenty-second match still ends at
#     992.
#     use_season(44) restores the forty-four-club game: eighty-six weeks,
#     twenty-two matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Shallowfen Jacanas,
#     Quaywharf Godwits at home to Carrfen Seedsnipes, Tidewharf Whimbrels at
#     home to Wetfen Surfbirds, Brinewharf Avocets at home to Dykefen
#     Pratincoles, Barwharf Sanderlings at home to Heathfen Tattlers, and
#     seed 26641 still finishes 1st and beats Lockfen Snipes 3-5, 5-2, and
#     7-6. The series is 2-1. Lumen Reedmice are home for games 1 and 3.
#     Lockfen Snipes are home for game 2. A fixed Lash drill finishes 44th.
#     Barkfen Skimmers is not in that circle. The twenty-second match still
#     ends at 992, and that season has no bye line. The office window is
#     1280 by 1243. The fifty-seven-club bye line ends at 1243 and sets it.
#     The fifty-five-club bye line still ends at 1197. The fifty-six-club
#     window stays 1280 by 1197.
#     The fifty-four-club twenty-seventh match still ends at 1153. There is no
#     bye line. That season's window stays 1280 by 1153. The fifty-three-club
#     bye line still ends at 1153, and that season's window stays 1280 by
#     1153. The fifty-two-club
#     twenty-sixth match still ends at 1130, and that season has no bye line.
#     The fifty-one-club bye line still ends at 1107. The fifty-club
#     twenty-fifth match still ends at 1084, and that season
#     has no bye line. The forty-nine-club bye line still ends at 1084. The twenty-fourth
#     match of that season ends at 1061. The longer seed
#     rule did not add another row. The forty-eight-club twenty-fourth match
#     still ends at 1061, and that season has no bye line. The forty-seven-club
#     bye line also ends at 1061. The longer seed rule drops the
#     forty-seven-club schedule one row, so the twenty-second match ends at
#     1015 and the twenty-third match ends at 1038. That rule did not add
#     another row for forty-eight clubs. The forty-five-club bye line still
#     ends at 1015. That is why Shallowfen Jacanas is not the office season.
#     use_season(43) restores the forty-three-club game: eighty-six weeks,
#     twenty-one matches and one bye, the Lumen Reedmice week-1 bye, Southspur
#     Glass at home to Pellfen Terns, Quaywharf Godwits at home to Carrfen
#     Seedsnipes, Tidewharf Whimbrels at home to Wetfen Surfbirds, Brinewharf
#     Avocets at home to Dykefen Pratincoles, Barwharf Sanderlings at home to
#     Heathfen Tattlers, and seed 26503 still finishes 1st and beats Millfen
#     Ruffs 6-5, 3-7, 5-5, and 6-4. The tie is not a win. The series is 2-1.
#     Lumen Reedmice are home for games 1 and 3. Millfen Ruffs are home for
#     games 2 and 4. A fixed Lash drill finishes 43rd. Shallowfen Jacanas is
#     not in that circle. The forty-three-club bye line still fits in 992.
#     That is why Carrfen
#     Seedsnipes is not the office season.
#     use_season(42) restores the forty-two-club game: eighty-two weeks,
#     twenty-one matches and no bye, nobody sits out, Lumen Reedmice at home
#     to Pellfen Terns, Lockfen Snipes at home to Wetfen Surfbirds, Quaywharf
#     Godwits at home to Dykefen Pratincoles, Tidewharf Whimbrels at home to
#     Sedgefen Dotterels, Brinewharf Avocets at home to Mirefen Lapwings,
#     Mudwharf Knots at home to Heathfen Tattlers, and seed 26009 still
#     finishes 1st and beats Saltwharf Gulls 5-5, 8-7, 4-5, and 9-6. The tie
#     is not a win. The series is 2-1. Lumen Reedmice are home for games 1
#     and 3. Saltwharf Gulls are home for games 2 and 4. A fixed Lash drill
#     finishes 42nd. Carrfen Seedsnipes is not in that circle. That is why
#     Wetfen Surfbirds is not the office season.
#     use_season(41) restores the forty-one-club game: eighty-two weeks,
#     twenty matches and one bye, the Lumen Reedmice week-1 bye, Southspur
#     Glass at home to Pellfen Terns, Quaywharf Godwits at home to Dykefen
#     Pratincoles, Tidewharf Whimbrels at home to Sedgefen Dotterels,
#     Brinewharf Avocets at home to Mirefen Lapwings, Mudwharf Knots at home
#     to Heathfen Tattlers, and seed 24788 still finishes 1st and beats
#     Tidewharf Whimbrels 3-6, 7-6, and 9-3. The series is 2-1. Lumen Reedmice
#     are home for games 1 and 3. Tidewharf Whimbrels are home for game 2. A
#     fixed Lash drill finishes 41st. The forty-one-club season stays at 82
#     weeks because forty-one is odd: one bye a week, twenty matches,
#     2 × 41 = 82. Wetfen Surfbirds is not in that circle. That is why
#     Dykefen Pratincoles is not the office season.
#     use_season(40) restores the forty-club game: seventy-eight weeks, twenty
#     matches and no bye, Lumen Reedmice at home to Pellfen Terns, Lockfen
#     Snipes at home to Sedgefen Dotterels, Quaywharf Godwits at home to
#     Mirefen Lapwings, Tidewharf Whimbrels at home to Slackfen Oystercatchers,
#     Brinewharf Avocets at home to Heathfen Tattlers, and seed 23756 still
#     finishes 1st and beats Heathfen Tattlers 7-6 and 8-4. The series is 2-0.
#     Lumen Reedmice are home for game 1. Heathfen Tattlers are home for game
#     2. A fixed Lash drill finishes 40th. The forty-club season stays at 78
#     weeks because forty is even: no bye, twenty matches a week,
#     2 × 39 = 78. Dykefen Pratincoles is not in that circle. That is why
#     Sedgefen Dotterels is not the office season.
#     use_season(39) restores the thirty-nine-club game: seventy-eight weeks,
#     nineteen matches and one bye, the Lumen Reedmice week-1 bye, Brinewharf
#     Avocets at home to Heathfen Tattlers, Tidewharf Whimbrels at home to
#     Slackfen Oystercatchers, Quaywharf Godwits at home to Mirefen Lapwings,
#     and seed 23200 still finishes 1st and beats Brinewharf Avocets 7-6 and
#     6-3. The series is 2-0. Lumen Reedmice are home for game 1. Brinewharf
#     Avocets are home for game 2. A fixed Lash drill finishes 39th. The
#     thirty-nine-club season stays at 78 weeks because thirty-nine is odd:
#     one bye a week, nineteen matches, 2 × 39 = 78. Sedgefen Dotterels is not
#     in that circle. That is why Mirefen Lapwings is not the office season.
#     use_season(38) restores the thirty-eight-club game: seventy-four weeks,
#     nineteen matches and no bye, Lumen Reedmice at home to Pellfen Terns,
#     Lockfen Snipes at home to Slackfen Oystercatchers, Quaywharf Godwits at
#     home to Heathfen Tattlers, and seed 23161 still finishes 1st and beats
#     Reedfen Larks 3-5, 7-5, and 7-5. The series is 2-1. Lumen Reedmice are
#     home for games 1 and 3. Reedfen Larks are home for game 2. A fixed Lash
#     drill finishes 38th. The thirty-eight-club season stays at 74 weeks
#     because thirty-eight is even: no bye, nineteen matches a week,
#     2 × 37 = 74. Mirefen Lapwings is not in that circle. That is why Slackfen
#     Oystercatchers is not the office season.
#     use_season(37) restores the thirty-seven-club game: seventy-four weeks,
#     eighteen matches and one bye, the Lumen Reedmice week-1 bye, Tidewharf
#     Whimbrels at home to Bogfen Yellowlegs, Quaywharf Godwits at home to
#     Heathfen Tattlers, and seed 22953 still finishes 1st and beats Marrowfen
#     Owls 1-3, 8-5, and 6-5. The series is 2-1. Lumen Reedmice are home for
#     games 1 and 3. Marrowfen Owls are home for game 2. A fixed Lash drill
#     finishes 37th. The thirty-seven-club season stays at 74 weeks because
#     thirty-seven is odd: one bye a week, eighteen matches, 2 × 37 = 74.
#     Slackfen Oystercatchers is not in that circle. That is why Heathfen
#     Tattlers is not the office season.
#     use_season(36) restores the thirty-six-club game: seventy weeks,
#     eighteen matches and no bye, Lumen Reedmice at home to Pellfen Terns,
#     Lockfen Snipes at home to Bogfen Yellowlegs, Quaywharf Godwits at home
#     to Mossfen Greenshanks, and seed 22590 still finishes 1st and beats
#     Ashwharf Swifts 5-4, 7-7, and 7-6. The tie is not a win. The series is
#     2-0. Lumen Reedmice are home for games 1 and 3. Ashwharf Swifts are
#     home for game 2. A fixed Lash drill finishes 36th. The thirty-six-club
#     season stays at 70 weeks because thirty-six is even: no bye, eighteen
#     matches a week, 2 × 35 = 70. Heathfen Tattlers is not in that circle.
#     That is why Bogfen Yellowlegs is not the office season.
#     use_season(35) restores the thirty-five-club game: seventy weeks,
#     seventeen matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Quaywharf Godwits at home to Mossfen Greenshanks, Tidewharf Whimbrels
#     at home to Marshfen Redshanks, and seed 22478 still finishes 1st and
#     beats Quayfen Knots 6-5 and 6-5. The series is 2-0. Lumen Reedmice are
#     home for game 1. Quayfen Knots are home for game 2. A fixed Lash drill
#     finishes 35th. The thirty-five-club season stays at 70 weeks because
#     thirty-five is odd: one bye a week, seventeen matches, 2 × 35 = 70.
#     Bogfen Yellowlegs is not in that circle. That is why Mossfen
#     Greenshanks is not the office season.
#     use_season(34) restores the thirty-four-club game: sixty-six weeks,
#     seventeen matches and no bye, Lumen Reedmice at home to Pellfen Terns,
#     Lockfen Snipes at home to Marshfen Redshanks, and seed 22213 still
#     finishes 1st and beats Siltfen Sandpipers 2-5, 6-5, and 8-6. The series
#     is 2-1. Lumen Reedmice are home for games 1 and 3. Siltfen Sandpipers
#     are home for game 2. A fixed Lash drill finishes 34th. The
#     thirty-four-club season stays at 66 weeks because thirty-four is even:
#     no bye, seventeen matches a week, 2 × 33 = 66. That is why Marshfen
#     Redshanks is not the office season.
#     use_season(33) restores the thirty-three-club game: sixty-six weeks,
#     sixteen matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Siltfen Sandpipers, and seed 21807 still finishes 1st and beats Tidewharf
#     Whimbrels 4-3 and 6-1. The series is 2-0. Lumen Reedmice are home for
#     game 1. Tidewharf Whimbrels are home for game 2. A fixed Lash drill
#     finishes 33rd. The thirty-three-club season stays at 66 weeks because
#     thirty-three is odd.
#     use_season(32) restores the thirty-two-club game: sixty-two weeks,
#     sixteen matches and no bye, Lumen Reedmice at home to Pellfen Terns,
#     Lockfen Snipes at home to Peatfen Phalaropes, and seed 21505 still
#     finishes 1st and beats Southfen Coots 0-5, 8-4, 8-4. The series is 2-1.
#     Lumen Reedmice are home for games 1 and 3. Southfen Coots are home for
#     game 2. A fixed Lash drill finishes 32nd. The thirty-two-club season
#     stays at 62 weeks because thirty-two is even: no bye, sixteen matches a
#     week, 2 × 31 = 62.
#     use_season(31) restores the thirty-one-club game: sixty-two weeks,
#     fifteen matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Southspur Glass at home to Pellfen Terns, Quaywharf Godwits at home to
#     Holmfen Dowitchers, and seed 3335 still finishes 1st and beats Southfen
#     Coots 2-4, 5-4, 9-7. The series is 2-1. Lumen Reedmice are home for
#     games 1 and 3. Southfen Coots are home for game 2. A fixed Lash drill
#     finishes 31st. The thirty-one-club season stays at 62 weeks because
#     thirty-one is odd.
#     use_season(30) restores the thirty-club game: fifty-eight weeks, fifteen
#     matches and no bye, Lockfen Snipes at home to Creekwharf Willets, Lumen
#     Reedmice at home to Pellfen Terns, Quaywharf Godwits at home to
#     Skerrywharf Plovers, and seed 2267 still finishes 1st and beats Southfen
#     Coots 6-3, 2-3, 6-5. The series is 2-1. Lumen Reedmice are home for
#     games 1 and 3. Southfen Coots are home for game 2. A fixed Lash drill
#     finishes 30th. The thirty-club season stays at 58 weeks because thirty
#     is even: no bye, fifteen matches a week, 2 × 29 = 58.
#     use_season(29) restores the twenty-nine-club game: fifty-eight weeks,
#     fourteen matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Quaywharf Godwits at home to Skerrywharf Plovers, and seed 881 still
#     finishes 1st and beats Quayfen Knots 8-7, 4-7, 6-5. The series is 2-1.
#     Lumen Reedmice are home for games 1 and 3. Quayfen Knots are home for
#     game 2.
#     use_season(28) restores the twenty-eight-club game: fifty-four weeks,
#     fourteen matches and zero byes a week, ring
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11],
#     Lockfen Snipes at home to Shoalwharf Turnstones in week 1, and seed 788
#     still finishes 1st and beats Pellfen Terns 3-2, 3-4, 6-5. The series is
#     2-1. Lumen Reedmice are home for games 1 and 3. Pellfen Terns are home
#     for game 2.
#     use_season(27) restores the twenty-seven-club game: fifty-four weeks,
#     thirteen matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Quaywharf Godwits at home to Spitwharf Stints, and seed 771 still
#     finishes 1st and beats Pellfen Terns 4-3, 6-6, 7-3. The series is 2-0.
#     The tie is not a win.
#     use_season(26) restores the twenty-six-club game: fifty weeks, thirteen
#     matches, zero byes, ring
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11],
#     Lockfen Snipes at home to Barwharf Sanderlings, and seed 677 still
#     finishes 1st and beats Brinefen Curlews 7-6, 1-4, 3-2.
#     use_season(25) restores the twenty-five-club game: fifty weeks, twelve
#     matches and one bye a week, the Lumen Reedmice week-1 bye, Quaywharf
#     Godwits at home to Reefwharf Dunlins, and seed 417 still finishes 1st
#     and beats Saltwharf Gulls 9-5, 5-5, 6-8, 6-6, 3-3, 9-3.
#     use_season(24) restores the twenty-four-club game: forty-six weeks, twelve
#     matches, zero byes, ring
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11],
#     Lockfen Snipes at home to Mudwharf Knots, and seed 493 still finishes 1st
#     and beats Saltwharf Gulls 4-3 and 6-5.
#     use_season(23) restores the twenty-three-club game: forty-six weeks,
#     eleven matches and one bye a week, the Lumen Reedmice week-1 bye,
#     Quaywharf Godwits at home to Saltwharf Curlews, and seed 557 still
#     finishes 1st and beats Saltmere Kites 2-8, 6-6, 9-3, 4-4, 6-4.
#     use_season(22) restores the twenty-two-club game: forty-two weeks, eleven
#     matches, zero byes, ring
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11],
#     and seed 631 still finishes 1st and beats Cinderwharf Pikes 6-4, 3-6, 7-6.
#     use_season(21) restores the twenty-one-club game, including its week-1
#     list and the Lumen Reedmice bye, and seed 651 still beats Ashfen Moths
#     4-2 and 5-3. use_season(20) restores the twenty-club game and seed 349
#     still beats Cinderwharf Pikes 2-11, 7-3, 5-1.
#   * Twenty-one is odd, so the ring has a bye seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     Index 20, Tidewharf Whimbrels, sits immediately after Quaywharf Godwits
#     and immediately before Wickfen Dunlins. The bye is the last seat. Pair
#     from the outside in. The club paired with the bye sits out. The bye stays
#     put. The other twenty-one seats, including the first, rotate one place
#     left. Lumen Reedmice stay in the first seat, so week 1 is their bye.
#   * Rotating all twenty-two seats, including the bye, is not the season.
#     Appending Tidewharf Whimbrels to the twenty-club ring and pairing that
#     21-list from the outside in is not week 1. That appended list is
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11, 20].
#   * The twenty-two-club ring extends that even pattern. The bye seat is
#     gone. Index 21, Brinewharf Avocets, sits immediately after Tidewharf
#     Whimbrels and immediately before Wickfen Dunlins. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other twenty-one seats, including the first,
#     rotate one place left. Pair from the outside in. Weeks 1-21 are one
#     circle. Weeks 22-42 repeat those pairings with home and away reversed.
#     Every club plays 42 games and has zero byes.
#   * Appending Brinewharf Avocets to the twenty-one-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all twenty-two seats, including the last, is not the season.
#   * The twenty-three-club ring follows the odd bye pattern. Index 22,
#     Saltwharf Curlews, sits immediately after Brinewharf Avocets and
#     immediately before Wickfen Dunlins. The bye is the new last seat. The
#     seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other twenty-three seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. Weeks 1-23 are one circle. Weeks
#     24-46 repeat those pairings with home and away reversed. Each week has
#     eleven matches and one bye. Every club plays 44 games and has two byes.
#   * Appending Saltwharf Curlews to the twenty-two-club ring and pairing that
#     23-list from the outside in is not week 1. Rotating all twenty-four
#     seats, including the bye, is not the season.
#   * The twenty-four-club ring extends the even pattern. The bye seat is
#     gone. Index 23, Mudwharf Knots, sits immediately after Saltwharf Curlews
#     and immediately before Wickfen Dunlins. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other twenty-three seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. Weeks 1-23 are one circle. Weeks 24-46 repeat
#     those pairings with home and away reversed. Every club plays 46 games
#     and has zero byes.
#   * Appending Mudwharf Knots to the twenty-three-club ring, which still ends
#     in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all twenty-four seats, including the last, is not the season.
#   * The twenty-five-club ring follows the odd bye pattern. Index 24,
#     Reefwharf Dunlins, sits immediately after Mudwharf Knots and immediately
#     before Wickfen Dunlins. The bye is the new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other twenty-five seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. Weeks 1-25 are one circle. Weeks
#     26-50 repeat those pairings with home and away reversed. Each week has
#     twelve matches and one bye. Every club plays 48 games and has two byes.
#   * Appending Reefwharf Dunlins to the twenty-four-club ring and pairing that
#     25-list from the outside in is not week 1. Rotating all twenty-six seats,
#     including the bye, is not the season.
#   * The twenty-six-club ring extends the even pattern. The bye seat is gone.
#     Index 25, Barwharf Sanderlings, sits immediately after Reefwharf Dunlins
#     and immediately before Wickfen Dunlins. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other twenty-five seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. Weeks 1-25 are one circle. Weeks 26-50 repeat
#     those pairings with home and away reversed. Each week has thirteen
#     matches and zero byes. Every club plays 50 games and has zero byes.
#   * Appending Barwharf Sanderlings to the twenty-five-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all twenty-six seats, including the last, is not the season.
#   * The twenty-seven-club ring follows the odd bye pattern. Index 26,
#     Spitwharf Stints, sits immediately after Barwharf Sanderlings and
#     immediately before Wickfen Dunlins. The bye is the new last seat. The
#     seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other twenty-seven seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Quaywharf
#     Godwits at home to Spitwharf Stints in week 1. Weeks 1-27 are one circle.
#     Weeks 28-54 repeat those pairings with home and away reversed. Each week
#     has thirteen matches and one bye. Every club plays 52 games and has two
#     byes.
#   * Appending Spitwharf Stints to the twenty-six-club ring and pairing that
#     list from the outside in is not week 1. Rotating all twenty-eight seats,
#     including the bye, is not the season.
#   * The twenty-eight-club ring extends the even pattern. The bye seat is
#     gone. Index 27, Shoalwharf Turnstones, sits immediately after Spitwharf
#     Stints and immediately before Wickfen Dunlins. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other twenty-seven seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lockfen Snipes at home to
#     Shoalwharf Turnstones in week 1. Weeks 1-27 are one circle. Weeks 28-54
#     repeat those pairings with home and away reversed. Each week has
#     fourteen matches and zero byes. Every club plays 54 games and has zero
#     byes.
#   * Appending Shoalwharf Turnstones to the twenty-seven-club ring, which
#     still ends in the bye, and pairing that list from the outside in is not
#     week 1. Rotating all twenty-eight seats, including the last, is not the
#     season.
#   * The twenty-nine-club ring follows the odd bye pattern. Index 28,
#     Skerrywharf Plovers, sits immediately after Shoalwharf Turnstones and
#     immediately before Wickfen Dunlins. The bye is the new last seat. The
#     seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other twenty-nine seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Quaywharf
#     Godwits at home to Skerrywharf Plovers in week 1. Weeks 1-29 are one
#     circle. Weeks 30-58 repeat those pairings with home and away reversed.
#     Each week has fourteen matches and one bye. Every club plays 56 games
#     and has two byes.
#   * Appending Skerrywharf Plovers to the twenty-eight-club ring, which has
#     no bye, and pairing that list from the outside in is not week 1.
#     Rotating all thirty seats, including the last, is not the season.
#   * The thirty-club ring extends the even pattern. The bye seat is gone.
#     Index 29, Creekwharf Willets, sits immediately after Skerrywharf Plovers
#     and immediately before Wickfen Dunlins. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other twenty-nine seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lockfen Snipes at home to
#     Creekwharf Willets in week 1. Lumen Reedmice do not have a bye. Quaywharf
#     Godwits are not at home to Creekwharf Willets. Weeks 1-29 are one circle.
#     Weeks 30-58 repeat those pairings with home and away reversed. Each week
#     has fifteen matches and zero byes. Every club plays 58 games and has
#     zero byes.
#   * Appending Creekwharf Willets to the twenty-nine-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all thirty seats, including the last, is not the season.
#   * The thirty-one-club ring follows the odd bye pattern. Index 30,
#     Holmfen Dowitchers, sits immediately after Creekwharf Willets and
#     immediately before Wickfen Dunlins. The bye is the new last seat. The
#     seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other thirty-one seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Quaywharf Godwits at home to Holmfen
#     Dowitchers in week 1. Weeks 1-31 are one circle. Weeks 32-62 repeat
#     those pairings with home and away reversed. Each week has fifteen
#     matches and one bye. Every club plays 60 games and has two byes.
#   * Appending Holmfen Dowitchers to the thirty-club ring, which has no bye,
#     and pairing that list from the outside in is not week 1. Rotating all
#     thirty-two seats, including the bye, is not the season.
#   * The thirty-two-club ring extends the even pattern. The bye seat is gone.
#     Index 31, Peatfen Phalaropes, sits immediately after Holmfen Dowitchers
#     and immediately before Wickfen Dunlins, the same seat the thirty-one-club
#     ring gave Holmfen Dowitchers after Creekwharf Willets. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other thirty-one seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Lockfen Snipes at home to Peatfen Phalaropes in week 1.
#     There is no bye. Weeks 1-31 are one circle. Weeks 32-62 repeat those
#     pairings with home and away reversed. Each week has sixteen matches and
#     zero byes. Every club plays 62 games and has zero byes.
#   * Appending Peatfen Phalaropes to the thirty-one-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all thirty-two seats, including the last, is not the season.
#   * The thirty-three-club ring follows the odd bye pattern. Index 32,
#     Siltfen Sandpipers, sits immediately after Peatfen Phalaropes and
#     immediately before Wickfen Dunlins, the same seat the thirty-two-club
#     ring gave Peatfen Phalaropes after Holmfen Dowitchers. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other thirty-three seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Quaywharf Godwits at home to Siltfen
#     Sandpipers in week 1. Weeks 1-33 are one circle. Weeks 34-66 repeat
#     those pairings with home and away reversed. Each week has sixteen
#     matches and one bye. Every club plays 64 games and has two byes.
#   * Appending Siltfen Sandpipers to the thirty-two-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all thirty-four seats, including the bye, is not the season.
#   * The thirty-four-club ring extends the even pattern. The bye seat is gone.
#     Index 33, Marshfen Redshanks, sits immediately after Siltfen Sandpipers
#     and immediately before Wickfen Dunlins, the same seat the thirty-three-club
#     ring gave Siltfen Sandpipers after Peatfen Phalaropes. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other thirty-three seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Lockfen Snipes at home to Marshfen Redshanks in week 1.
#     There is no bye. Weeks 1-33 are one circle. Weeks 34-66 repeat those
#     pairings with home and away reversed. Each week has seventeen matches and
#     zero byes. Every club plays 66 games and has zero byes.
#   * Appending Marshfen Redshanks to the thirty-three-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all thirty-four seats, including the last, is not the season.
#   * The thirty-five-club ring follows the odd bye pattern. Index 34,
#     Mossfen Greenshanks, sits immediately after Marshfen Redshanks and
#     immediately before Wickfen Dunlins, the same seat the thirty-four-club
#     ring gave Marshfen Redshanks after Siltfen Sandpipers. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other thirty-five seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Quaywharf Godwits at home to Mossfen
#     Greenshanks in week 1. Weeks 1-35 are one circle. Weeks 36-70 repeat
#     those pairings with home and away reversed. Each week has seventeen
#     matches and one bye. Every club plays 68 games and has two byes.
#     Marshfen Redshanks stays in the ring, between Siltfen Sandpipers and
#     Mossfen Greenshanks. Dropping them would not be this season.
#   * Appending Mossfen Greenshanks to the thirty-four-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all thirty-six seats, including the bye, is not the season.
#   * The thirty-six-club ring extends the even pattern. The bye seat is gone.
#     Index 35, Bogfen Yellowlegs, sits immediately after Mossfen Greenshanks
#     and immediately before Wickfen Dunlins, the same seat the thirty-five-club
#     ring gave Mossfen Greenshanks after Marshfen Redshanks. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other thirty-five seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Quaywharf Godwits at home to Mossfen Greenshanks in
#     week 1. There is no bye. Nobody sits out. Weeks 1-35 are one circle.
#     Weeks 36-70 repeat those pairings with home and away reversed. Each week
#     has eighteen matches and zero byes. Every club plays 70 games and has
#     zero byes. Mossfen Greenshanks stays in the ring, between Marshfen
#     Redshanks and Bogfen Yellowlegs. Dropping them would not be this season.
#   * Appending Bogfen Yellowlegs to the thirty-five-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all thirty-six seats, including the last, is not the season.
#   * The thirty-seven-club ring follows the odd bye pattern. Index 36,
#     Heathfen Tattlers, sits immediately after Bogfen Yellowlegs and
#     immediately before Wickfen Dunlins, the same seat the thirty-six-club
#     ring gave Bogfen Yellowlegs after Mossfen Greenshanks. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other thirty-seven seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Tidewharf Whimbrels at home to
#     Bogfen Yellowlegs in week 1. Weeks 1-37 are one circle. Weeks 38-74
#     repeat those pairings with home and away reversed. Each week has
#     eighteen matches and one bye. Every club plays 72 games and has two
#     byes. Bogfen Yellowlegs stays in the ring, between Mossfen Greenshanks
#     and Heathfen Tattlers. Dropping them would not be this season.
#   * Appending Heathfen Tattlers to the thirty-six-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all thirty-eight seats, including the bye, is not the season.
#   * The thirty-eight-club ring extends the even pattern. The bye seat is
#     gone. Index 37, Slackfen Oystercatchers, sits immediately after Heathfen
#     Tattlers and immediately before Wickfen Dunlins, the same seat the
#     thirty-seven-club ring gave Heathfen Tattlers after Bogfen Yellowlegs.
#     The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other thirty-seven seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Quaywharf Godwits at home to Heathfen Tattlers in
#     week 1. There is no bye. Nobody sits out. Weeks 1-37 are one circle.
#     Weeks 38-74 repeat those pairings with home and away reversed. Each week
#     has nineteen matches and zero byes. Every club plays 74 games and has
#     zero byes. Heathfen Tattlers stays in the ring, between Bogfen Yellowlegs
#     and Slackfen Oystercatchers. Dropping them would not be this season.
#   * Appending Slackfen Oystercatchers to the thirty-seven-club ring, which
#     still ends in the bye, and pairing that list from the outside in is not
#     week 1. Rotating all thirty-eight seats, including the last, is not the
#     season.
#   * The fifty-seven-club ring follows the odd bye pattern. Index 56,
#     Stellfen Prions, sits immediately after Sitchfen Fulmars and
#     immediately before Wickfen Dunlins, the same seat the fifty-six-club
#     ring gave Sitchfen Fulmars after Sikefen Petrels. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other fifty-six seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits
#     host Stellfen Prions. Tidewharf Whimbrels host Sitchfen Fulmars.
#     Weeks 1-57 are one circle. Weeks 58-114 repeat those pairings with
#     home and away reversed. Each week has twenty-eight matches and one bye.
#     Every club plays 112 games and has two byes. Sitchfen Fulmars stays in
#     the ring, between Sikefen Petrels and Stellfen Prions. Dropping them
#     would not be this season.
#   * Appending Stellfen Prions to the fifty-six-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     every seat, including the bye, is not the season.
#   * The fifty-six-club ring extends the even pattern. Index 55,
#     Sitchfen Fulmars, sits immediately after Sikefen Petrels and
#     immediately before Wickfen Dunlins, the same seat the fifty-five-club
#     ring gave Sikefen Petrels after Sykefen Shearwaters. There is no bye.
#     The last seat stays Pellfen Terns. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     That last seat stays put. The other fifty-five seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat and
#     Pellfen Terns stay in the last, so week 1 sends Lumen Reedmice home to
#     Pellfen Terns and Lockfen Snipes home to Sitchfen Fulmars. Quaywharf
#     Godwits host Sikefen Petrels. Weeks 1-55 are one circle. Weeks 56-110
#     repeat those pairings with home and away reversed. Each week has
#     twenty-eight matches and no bye. Every club plays 110 games and has
#     zero byes. Sikefen Petrels stays in the ring, between Sykefen Shearwaters
#     and Sitchfen Fulmars. Dropping them would not be this season.
#   * Appending Sitchfen Fulmars to the fifty-five-club ring, which ends
#     in a bye, and pairing that list from the outside in is not week 1.
#     Rotating every seat, including the last, is not the season.
#   * The fifty-five-club ring follows the odd bye pattern. Index 54,
#     Sikefen Petrels, sits immediately after Sykefen Shearwaters and
#     immediately before Wickfen Dunlins, the same seat the fifty-four-club
#     ring gave Sykefen Shearwaters after Voefen Razorbills. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other fifty-four seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits
#     host Sikefen Petrels. Tidewharf Whimbrels host Sykefen Shearwaters.
#     Weeks 1-55 are one circle. Weeks 56-110 repeat those pairings with
#     home and away reversed. Each week has twenty-seven matches and one bye.
#     Every club plays 108 games and has two byes. Sykefen Shearwaters stays in
#     the ring, between Voefen Razorbills and Sikefen Petrels. Dropping them
#     would not be this season.
#   * Appending Sikefen Petrels to the fifty-four-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     every seat, including the bye, is not the season.
#   * The fifty-four-club ring extends the even pattern. Index 53,
#     Sykefen Shearwaters, sits immediately after Voefen Razorbills and
#     immediately before Wickfen Dunlins, the same seat the fifty-three-club
#     ring gave Voefen Razorbills after Firthfen Puffins. There is no bye.
#     The last seat stays Pellfen Terns. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     That last seat stays put. The other fifty-three seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat and
#     Pellfen Terns stay in the last, so week 1 sends Lumen Reedmice home to
#     Pellfen Terns and Lockfen Snipes home to Sykefen Shearwaters. Quaywharf
#     Godwits host Voefen Razorbills. Weeks 1-53 are one circle. Weeks 54-106
#     repeat those pairings with home and away reversed. Each week has
#     twenty-seven matches and no bye. Every club plays 106 games and has
#     zero byes. Voefen Razorbills stays in the ring, between Firthfen Puffins
#     and Sykefen Shearwaters. Dropping them would not be this season.
#   * Appending Sykefen Shearwaters to the fifty-three-club ring, which ends
#     in a bye, and pairing that list from the outside in is not week 1.
#     Rotating every seat, including the last, is not the season.
#   * The fifty-three-club ring follows the odd bye pattern. Index 52,
#     Voefen Razorbills, sits immediately after Firthfen Puffins and
#     immediately before Wickfen Dunlins, the same seat the fifty-two-club
#     ring gave Firthfen Puffins after Rifefen Guillemots. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other fifty-two seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits
#     host Voefen Razorbills. Tidewharf Whimbrels host Firthfen Puffins.
#     Weeks 1-53 are one circle. Weeks 54-106 repeat those pairings with
#     home and away reversed. Each week has twenty-six matches and one bye.
#     Every club plays 104 games and has two byes. Firthfen Puffins stays in
#     the ring, between Rifefen Guillemots and Voefen Razorbills. Dropping
#     them would not be this season.
#   * Appending Voefen Razorbills to the fifty-two-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     every seat, including the bye, is not the season.
#   * The fifty-two-club ring extends the even pattern. Index 51,
#     Firthfen Puffins, sits immediately after Rifefen Guillemots and
#     immediately before Wickfen Dunlins, the same seat the fifty-one-club
#     ring gave Rifefen Guillemots after Gorsefen Murres. There is no bye.
#     The last seat stays Pellfen Terns. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     That last seat stays put. The other fifty-one seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat and
#     Pellfen Terns stay in the last, so week 1 sends Lumen Reedmice home to
#     Pellfen Terns and Lockfen Snipes home to Firthfen Puffins. Quaywharf
#     Godwits host Rifefen Guillemots. Weeks 1-51 are one circle. Weeks 52-102
#     repeat those pairings with home and away reversed. Each week has
#     twenty-six matches and no bye. Every club plays 102 games and has zero
#     byes. Rifefen Guillemots stays in the ring, between Gorsefen Murres and
#     Firthfen Puffins. Dropping them would not be this season.
#   * Appending Firthfen Puffins to the fifty-one-club ring, which ends in a
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     every seat, including the last, is not the season.
#   * The fifty-one-club ring follows the odd bye pattern. Index 50,
#     Rifefen Guillemots, sits immediately after Gorsefen Murres and
#     immediately before Wickfen Dunlins, the same seat the fifty-club ring
#     gave Gorsefen Murres after Swalefen Auks. The bye is the new last seat.
#     The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other fifty seats, including the first, rotate
#     one place left. Lumen Reedmice stay in the first seat, so week 1 is
#     their bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits host
#     Rifefen Guillemots. Weeks 1-51 are one circle. Weeks 52-102 repeat
#     those pairings with home and away reversed. Each week has twenty-five
#     matches and one bye. Every club plays 100 games and has two byes.
#     Gorsefen Murres stays in the ring, between Swalefen Auks and Rifefen
#     Guillemots. Dropping them would not be this season.
#   * Appending Rifefen Guillemots to the fifty-club ring, which has no bye,
#     and pairing that list from the outside in is not week 1. Rotating every
#     seat, including the bye, is not the season.
#   * The fifty-club ring extends the even pattern. Index 49, Gorsefen
#     Murres, sits immediately after Swalefen Auks and immediately before
#     Wickfen Dunlins, the same seat the forty-nine-club ring gave Swalefen
#     Auks after Sloughfen Jaegers. There is no bye. The last seat stays
#     Pellfen Terns. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     That last seat stays put. The other forty-nine seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat and
#     Pellfen Terns stay in the last, so week 1 sends Lumen Reedmice home to
#     Pellfen Terns and Lockfen Snipes home to Gorsefen Murres. Weeks 1-49
#     are one circle. Weeks 50-98 repeat those pairings with home and away
#     reversed. Each week has twenty-five matches and no bye. Every club
#     plays 98 games and has zero byes. Swalefen Auks stays in the ring,
#     between Sloughfen Jaegers and Gorsefen Murres. Dropping them would not
#     be this season.
#   * Appending Gorsefen Murres to the forty-nine-club ring, which ends in a
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     every seat, including the last, is not the season.
#   * The forty-nine-club ring follows the odd bye pattern. Index 48,
#     Swalefen Auks, sits immediately after Sloughfen Jaegers and immediately
#     before Wickfen Dunlins, the same seat the forty-eight-club ring gave
#     Sloughfen Jaegers after Fleetfen Skuas. The bye is the new last seat.
#     The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other forty-eight seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Southspur Glass host Pellfen Terns. Quaywharf Godwits host
#     Swalefen Auks. Weeks 1-49 are one circle. Weeks 50-98 repeat those
#     pairings with home and away reversed. Each week has twenty-four matches
#     and one bye. Every club plays 96 games and has two byes. Sloughfen
#     Jaegers stays in the ring, between Fleetfen Skuas and Swalefen Auks.
#     Dropping them would not be this season.
#   * Appending Swalefen Auks to the forty-eight-club ring, which has no bye,
#     and pairing that list from the outside in is not week 1. Rotating every
#     seat, including the bye, is not the season.
#   * The forty-eight-club ring extends the even pattern. Index 47,
#     Sloughfen Jaegers, sits immediately after Fleetfen Skuas and immediately
#     before Wickfen Dunlins, the same seat the forty-seven-club ring gave
#     Fleetfen Skuas after Rushfen Noddies. There is no bye. The last seat
#     stays Pellfen Terns. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     That last seat stays put. The other forty-seven seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat and
#     Pellfen Terns stay in the last, so week 1 sends Lumen Reedmice home to
#     Pellfen Terns and Lockfen Snipes home to Sloughfen Jaegers. Weeks 1-47
#     are one circle. Weeks 48-94 repeat those pairings with home and away
#     reversed. Each week has twenty-four matches and no bye. Every club
#     plays 94 games and has zero byes. Fleetfen Skuas stays in the ring,
#     between Rushfen Noddies and Sloughfen Jaegers. Dropping them would not
#     be this season.
#   * Appending Sloughfen Jaegers to the forty-seven-club ring, which ends in
#     a bye, and pairing that list from the outside in is not week 1.
#     Rotating every seat, including the last, is not the season.
#   * The forty-seven-club ring follows the odd bye pattern. Index 46,
#     Fleetfen Skuas, sits immediately after Rushfen Noddies and immediately
#     before Wickfen Dunlins, the same seat the forty-six-club ring gave
#     Rushfen Noddies after Barkfen Skimmers. The bye is the new last seat.
#     The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other forty-six seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Quaywharf Godwits at home to
#     Fleetfen Skuas in week 1. Weeks 1-47 are one circle. Weeks 48-94
#     repeat those pairings with home and away reversed. Each week has
#     twenty-three matches and one bye. Every club plays 92 games and has two
#     byes. Rushfen Noddies stays in the ring, between Barkfen Skimmers and
#     Fleetfen Skuas. Barkfen Skimmers stays between Shallowfen Jacanas and
#     Rushfen Noddies. Dropping them would not be this season.
#   * Appending Fleetfen Skuas to the forty-six-club ring, which has no bye,
#     and pairing that list from the outside in is not week 1. Rotating all
#     forty-eight seats, including the bye, is not the season.
#   * The forty-six-club ring extends the even pattern. The bye seat is gone.
#     Index 45, Rushfen Noddies, sits immediately after Barkfen Skimmers and
#     immediately before Wickfen Dunlins, the same seat the forty-five-club
#     ring gave Barkfen Skimmers after Shallowfen Jacanas. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other forty-five seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Lockfen Snipes at home to Rushfen Noddies in week 1.
#     There is no bye. Nobody sits out. Weeks 1-45 are one circle. Weeks
#     46-90 repeat those pairings with home and away reversed. Each week has
#     twenty-three matches and zero byes. Every club plays 90 games and has
#     zero byes. Barkfen Skimmers stays in the ring, between Shallowfen
#     Jacanas and Rushfen Noddies. Heathfen Tattlers stays between Bogfen
#     Yellowlegs and Slackfen Oystercatchers. Dropping them would not be this
#     season.
#   * Appending Rushfen Noddies to the forty-five-club ring, which still ends
#     in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all forty-six seats, including the last, is not the season.
#   * The forty-five-club ring follows the odd bye pattern. Index 44,
#     Barkfen Skimmers, sits immediately after Shallowfen Jacanas and
#     immediately before Wickfen Dunlins, the same seat the forty-four-club
#     ring gave Shallowfen Jacanas after Carrfen Seedsnipes. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other forty-four seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Quaywharf Godwits at home to Barkfen
#     Skimmers in week 1. Weeks 1-45 are one circle. Weeks 46-90 repeat those
#     pairings with home and away reversed. Each week has twenty-two matches
#     and one bye. Every club plays 88 games and has two byes. Shallowfen
#     Jacanas stays in the ring, between Carrfen Seedsnipes and Barkfen
#     Skimmers. Heathfen Tattlers stays between Bogfen Yellowlegs and Slackfen
#     Oystercatchers. Dropping them would not be this season.
#   * Appending Barkfen Skimmers to the forty-four-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all forty-six seats, including the bye, is not the season.
#   * The forty-four-club ring extends the even pattern. The bye seat is gone.
#     Index 43, Shallowfen Jacanas, sits immediately after Carrfen Seedsnipes
#     and immediately before Wickfen Dunlins, the same seat the forty-three-club
#     ring gave Carrfen Seedsnipes after Wetfen Surfbirds. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other forty-three seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Lockfen Snipes at home to Shallowfen Jacanas in
#     week 1. There is no bye. Nobody sits out. Weeks 1-43 are one circle.
#     Weeks 44-86 repeat those pairings with home and away reversed. Each week
#     has twenty-two matches and zero byes. Every club plays 86 games and has
#     zero byes. Carrfen Seedsnipes stays in the ring, between Wetfen
#     Surfbirds and Shallowfen Jacanas. Heathfen Tattlers stays between Bogfen
#     Yellowlegs and Slackfen Oystercatchers. Dropping them would not be this
#     season.
#   * Appending Shallowfen Jacanas to the forty-three-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not
#     week 1. Rotating all forty-four seats, including the last, is not the
#     season.
#   * The forty-three-club ring follows the odd bye pattern. Index 42,
#     Carrfen Seedsnipes, sits immediately after Wetfen Surfbirds and
#     immediately before Wickfen Dunlins, the same seat the forty-two-club
#     ring gave Wetfen Surfbirds after Dykefen Pratincoles. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other forty-three seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Barwharf Sanderlings at home to
#     Heathfen Tattlers in week 1. Weeks 1-43 are one circle. Weeks 44-86
#     repeat those pairings with home and away reversed. Each week has
#     twenty-one matches and one bye. Every club plays 84 games and has two
#     byes. Wetfen Surfbirds stays in the ring, between Dykefen Pratincoles
#     and Carrfen Seedsnipes. Heathfen Tattlers stays between Bogfen Yellowlegs
#     and Slackfen Oystercatchers. Dropping them would not be this season.
#   * Appending Carrfen Seedsnipes to the forty-two-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all forty-four seats, including the bye, is not the season.
#   * The forty-two-club ring extends the even pattern. The bye seat is gone.
#     Index 41, Wetfen Surfbirds, sits immediately after Dykefen Pratincoles
#     and immediately before Wickfen Dunlins, the same seat the forty-one-club
#     ring gave Dykefen Pratincoles after Sedgefen Dotterels. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other forty-one seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Quaywharf Godwits at home to Dykefen Pratincoles in
#     week 1. There is no bye. Nobody sits out. Weeks 1-41 are one circle.
#     Weeks 42-82 repeat those pairings with home and away reversed. Each week
#     has twenty-one matches and zero byes. Every club plays 82 games and has
#     zero byes. Dykefen Pratincoles stays in the ring, between Sedgefen
#     Dotterels and Wetfen Surfbirds. Heathfen Tattlers stays between Bogfen
#     Yellowlegs and Slackfen Oystercatchers. Dropping them would not be this
#     season.
#   * Appending Wetfen Surfbirds to the forty-one-club ring, which still ends
#     in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all forty-two seats, including the last, is not the season.
#   * The forty-one-club ring follows the odd bye pattern. Index 40,
#     Dykefen Pratincoles, sits immediately after Sedgefen Dotterels and
#     immediately before Wickfen Dunlins, the same seat the forty-club
#     ring gave Sedgefen Dotterels after Mirefen Lapwings. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other forty-one seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Mudwharf Knots at home to Heathfen
#     Tattlers in week 1. Weeks 1-41 are one circle. Weeks 42-82 repeat those
#     pairings with home and away reversed. Each week has twenty matches and
#     one bye. Every club plays 80 games and has two byes. Sedgefen Dotterels
#     stays in the ring, between Mirefen Lapwings and Dykefen Pratincoles.
#     Heathfen Tattlers stays between Bogfen Yellowlegs and Slackfen
#     Oystercatchers. Dropping them would not be this season.
#   * Appending Dykefen Pratincoles to the forty-club ring, which has no bye,
#     and pairing that list from the outside in is not week 1. Rotating all
#     forty-two seats, including the bye, is not the season.
#   * The forty-club ring extends the even pattern. The bye seat is gone.
#     Index 39, Sedgefen Dotterels, sits immediately after Mirefen Lapwings
#     and immediately before Wickfen Dunlins, the same seat the thirty-nine-club
#     ring gave Mirefen Lapwings after Slackfen Oystercatchers. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     The last seat stays put. The other thirty-nine seats, including the
#     first, rotate one place left. Lumen Reedmice stay in the first seat.
#     Pair from the outside in. That pairing puts Lumen Reedmice at home to
#     Pellfen Terns and Quaywharf Godwits at home to Mirefen Lapwings in
#     week 1. There is no bye. Nobody sits out. Weeks 1-39 are one circle.
#     Weeks 40-78 repeat those pairings with home and away reversed. Each week
#     has twenty matches and zero byes. Every club plays 78 games and has
#     zero byes. Mirefen Lapwings stays in the ring, between Slackfen
#     Oystercatchers and Sedgefen Dotterels. Heathfen Tattlers stays between
#     Bogfen Yellowlegs and Slackfen Oystercatchers. Dropping them would not
#     be this season.
#   * Appending Sedgefen Dotterels to the thirty-nine-club ring, which still
#     ends in the bye, and pairing that list from the outside in is not week 1.
#     Rotating all forty seats, including the last, is not the season.
#   * The thirty-nine-club ring follows the odd bye pattern. Index 38,
#     Mirefen Lapwings, sits immediately after Slackfen Oystercatchers and
#     immediately before Wickfen Dunlins, the same seat the thirty-eight-club
#     ring gave Slackfen Oystercatchers after Heathfen Tattlers. The bye is the
#     new last seat. The seats are
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, bye].
#     The bye stays put. The other thirty-nine seats, including the first,
#     rotate one place left. Lumen Reedmice stay in the first seat, so week 1
#     is their bye. Pair from the outside in. That pairing puts Southspur
#     Glass at home to Pellfen Terns and Brinewharf Avocets at home to
#     Heathfen Tattlers in week 1. Weeks 1-39 are one circle. Weeks 40-78
#     repeat those pairings with home and away reversed. Each week has
#     nineteen matches and one bye. Every club plays 76 games and has two
#     byes. Slackfen Oystercatchers stays in the ring, between Heathfen
#     Tattlers and Mirefen Lapwings. Heathfen Tattlers stays between Bogfen
#     Yellowlegs and Slackfen Oystercatchers. Dropping them would not be this
#     season.
#   * Appending Mirefen Lapwings to the thirty-eight-club ring, which has no
#     bye, and pairing that list from the outside in is not week 1. Rotating
#     all forty seats, including the bye, is not the season.
#   * The twenty-club ring, kept for use_season(20), is
#     [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11].
#     Its last seat stays. The other nineteen, including the first, rotate one
#     place left. Appending Quaywharf Godwits to the nineteen-club ring is not
#     that season. Weeks 20-38 reverse home and away.
#   * Weeks 1-21 of the twenty-one-club season are one circle. Weeks 22-42
#     repeat those pairings with home and away reversed. Every club plays every
#     other club once at home and once away (40 games) and has two byes.
#   * Week 1 is Southspur Glass vs Pellfen Terns, Pellwick Cinders vs Ashwharf
#     Swifts, Marrowgate Herons vs Marrowfen Owls, Saltmere Kites vs Saltwharf
#     Gulls, Ashfen Moths vs Cinderwharf Pikes, Southfen Coots vs Reedfen Larks,
#     Brinefen Curlews vs Tidefen Grebes, Millfen Ruffs vs Quayfen Knots,
#     Lockfen Snipes vs Wickfen Dunlins, and Quaywharf Godwits vs Tidewharf
#     Whimbrels. Lumen Reedmice have the bye and play week 2.
#   * The office season has a bye. Training still adds 1, capped at 20.
#     One hundred fourteen weeks means one hundred fourteen drills. On a bye week in an odd season
#     there is no match to watch. The other matches are recorded, and training
#     still drills.
#   * A win is WIN_POINTS (2) and a tie is TIE_POINTS (1).
#   * Table order is points per game, then run difference, then the series
#     seed. Rates are compared as fractions. An equal rate is not ahead.
#     Divide the series seed by the club count. Remainder 0 starts with Lumen
#     Reedmice. In the fifty-seven-club season, remainder 56 starts with
#     Stellfen Prions. In the fifty-six-club season, remainder 55 starts with
#     Sitchfen Fulmars. In the fifty-five-club season, remainder 54 starts with
#     Sikefen Petrels. In the fifty-four-club season, remainder 53 starts with
#     Sykefen Shearwaters. In the fifty-three-club season, remainder 52 starts with
#     Voefen Razorbills. In the fifty-two-club season, remainder 51 starts with
#     Firthfen Puffins. In the fifty-one-club season, remainder 50 starts with
#     Rifefen Guillemots. In the fifty-club season, remainder 49 starts with Gorsefen
#     Murres. In the forty-nine-club season, remainder 48 starts with
#     Swalefen Auks. In the forty-eight-club season, remainder 47 starts with
#     Sloughfen Jaegers. In the forty-seven-club season, remainder 46 starts with
#     Fleetfen Skuas. In the forty-six-club season, remainder 45 starts with
#     Rushfen Noddies. In the forty-five-club season, remainder 44 starts with
#     Barkfen Skimmers. In the forty-four-club season, remainder 43 starts with
#     Shallowfen Jacanas. In the forty-three-club season, remainder 42 starts with
#     Carrfen Seedsnipes. In the forty-two-club season, remainder 41 starts with
#     Wetfen Surfbirds. In the forty-one-club season, remainder 40 starts with
#     Dykefen Pratincoles. In the forty-club season, remainder 39 starts with
#     Sedgefen Dotterels. In the thirty-nine-club season, remainder 38 starts with
#     Mirefen Lapwings. In the thirty-eight-club season, remainder 37 starts with
#     Slackfen Oystercatchers. In the thirty-seven-club season, remainder 36 starts with
#     Heathfen Tattlers. In the thirty-six-club season, remainder 35 starts with
#     Bogfen Yellowlegs. In the thirty-five-club season, remainder 34 starts with
#     Mossfen Greenshanks. In the thirty-four-club season, remainder 33 starts with
#     Marshfen Redshanks. In the thirty-three-club season, remainder 32 starts with
#     Siltfen Sandpipers. In the thirty-two-club season, remainder 31 starts with
#     Peatfen Phalaropes. In the thirty-one-club season, remainder 30 starts with
#     Holmfen Dowitchers. In the thirty-club season, remainder 29 starts with
#     Creekwharf Willets. In the twenty-nine-club season, remainder 28 starts with
#     Skerrywharf Plovers. In the twenty-eight-club season, remainder 27 starts
#     with Shoalwharf Turnstones. In the twenty-seven-club season, remainder 26
#     starts with Spitwharf Stints. In the twenty-six-club season, remainder 25 starts with
#     Barwharf Sanderlings. In the twenty-five-club season, remainder 24 starts
#     with Reefwharf Dunlins. In the twenty-four-club season, remainder 23 starts with
#     Mudwharf Knots. In the twenty-three-club season, remainder 22 starts with
#     Saltwharf Curlews. In the twenty-two-club season, remainder 21 starts
#     with Brinewharf Avocets. In the twenty-one-club season, remainder 20
#     starts with Tidewharf Whimbrels. In the twenty-club game, remainder 19
#     starts with Quaywharf Godwits.
#   * After the league the top two play a best-of-three final. The club that
#     led is home for game 1, game 3, and every later odd game. The other
#     finalist is home for the even games. If Lumen Reedmice are in the final
#     and led the league, they are home for games 1 and 3. A tie is not a win.
#     The final does not change the table. If Lumen Reedmice finish 3rd through
#     last, the season ends with no final. GOAL_TEXT states the board goal.
#   * An AI club's tactic is TACTICS[(week + club index) % 3]. Final game N
#     uses week index SERIES_WEEKS + N (0-based). Training is the stat with
#     the lowest roster total.
#
# Tactics (one per club per match, used on offense and on defense)
#   * Aggressive: Lash +3 and Eye -2 for the zone weights. The drive contests
#     the zone fielder's Arm using Lash +3. Score line 10, mark line 0.
#   * Patient: Eye +3 and Lash -2 for the zone weights. The placement contests
#     the zone fielder's Glove using Eye +3. Score line 14, mark line -8.
#   * Field: defense Arm +3, Glove +1, rover Arm +1. Batting uses the integer
#     blend (Lash + Eye) / 2 against the defender's (Glove + Arm) / 2, and
#     Read drops by 1. Score line 6, mark line -4.
#   Zone weights use the shifted Lash and Eye. The contact rating uses only
#   the stat named above (Aggressive does not put the Eye penalty into the
#   drive, and Patient does not put the Lash penalty into the placement).
#
# Zone weights (each at least ZONE_MIN)
#   * Near = max(8, 20 + Eye - Lash)
#   * Mid  = 20
#   * Far  = max(8, 20 + Lash - Eye)
#   A zone roll picks one. High Lash leans Far. High Eye leans Near.
#
# Plate appearance (pure function)
#   Seed a RandomNumberGenerator with the match seed. For every plate
#   appearance, in order, draw three integers and no others:
#     1. zone roll, uniform on 0 .. weight total - 1
#     2. roll (luck), uniform on 0 .. 29
#     3. throw roll, uniform on 0 .. 19
#   The throw roll is drawn even when the play is not close.
#   Let bat be the batting rating and de the defender rating described above.
#   margin = (bat - de) * 2 + (bat_read - fielder_read) + roll - 15
#   * margin >= score line → Score. The throw is not used.
#   * margin >= mark line  → close. Mark if Legs + throw roll >= rover Arm + 10,
#     otherwise Out.
#   * otherwise → Out. The throw is not used.
#   Mark state, per half-inning, starts empty:
#   * Out: no run. The mark stays.
#   * Mark, none on: no run. A mark is placed.
#   * Mark, one on: 1 run. The old mark scores and the batter is the new mark.
#   * Score, none on: 1 run. No mark remains.
#   * Score, one on: 2 runs. The mark scores too and the base is empty.
#   Same seed, same stats, same tactics, same lineup order → the same
#   plate appearances, including the explanation strings.
#
# Names
#   Given name and family name are each two entries from SYLLABLES joined
#   with no extra letters. The list was reviewed for slurs, profanity, and
#   well-known athlete names: every syllable is three letters, none contains
#   "c", and the closed joins were checked against a blocklist (see tests).

const TOWN := "Lumen Quay"
const PLAYER_CLUB := "Lumen Reedmice"
const OPPONENT_CLUB := "Southspur Glass"
const THIRD_CLUB := "Pellwick Cinders"
const FOURTH_CLUB := "Marrowgate Herons"
const FIFTH_CLUB := "Saltmere Kites"
const SIXTH_CLUB := "Ashfen Moths"
const SEVENTH_CLUB := "Reedfen Larks"
const EIGHTH_CLUB := "Cinderwharf Pikes"
const NINTH_CLUB := "Saltwharf Gulls"
const TENTH_CLUB := "Marrowfen Owls"
const ELEVENTH_CLUB := "Ashwharf Swifts"
const TWELFTH_CLUB := "Pellfen Terns"
const THIRTEENTH_CLUB := "Southfen Coots"
const FOURTEENTH_CLUB := "Tidefen Grebes"
const FIFTEENTH_CLUB := "Brinefen Curlews"
const SIXTEENTH_CLUB := "Quayfen Knots"
const SEVENTEENTH_CLUB := "Millfen Ruffs"
const EIGHTEENTH_CLUB := "Wickfen Dunlins"
const NINETEENTH_CLUB := "Lockfen Snipes"
const TWENTIETH_CLUB := "Quaywharf Godwits"
const TWENTY_FIRST_CLUB := "Tidewharf Whimbrels"
const TWENTY_SECOND_CLUB := "Brinewharf Avocets"
const TWENTY_THIRD_CLUB := "Saltwharf Curlews"
const TWENTY_FOURTH_CLUB := "Mudwharf Knots"
const TWENTY_FIFTH_CLUB := "Reefwharf Dunlins"
const TWENTY_SIXTH_CLUB := "Barwharf Sanderlings"
const TWENTY_SEVENTH_CLUB := "Spitwharf Stints"
const TWENTY_EIGHTH_CLUB := "Shoalwharf Turnstones"
const TWENTY_NINTH_CLUB := "Skerrywharf Plovers"
const THIRTIETH_CLUB := "Creekwharf Willets"
const THIRTY_FIRST_CLUB := "Holmfen Dowitchers"
const THIRTY_SECOND_CLUB := "Peatfen Phalaropes"
const THIRTY_THIRD_CLUB := "Siltfen Sandpipers"
const THIRTY_FOURTH_CLUB := "Marshfen Redshanks"
const THIRTY_FIFTH_CLUB := "Mossfen Greenshanks"
const THIRTY_SIXTH_CLUB := "Bogfen Yellowlegs"
const THIRTY_SEVENTH_CLUB := "Heathfen Tattlers"
const THIRTY_EIGHTH_CLUB := "Slackfen Oystercatchers"
const THIRTY_NINTH_CLUB := "Mirefen Lapwings"
const FORTIETH_CLUB := "Sedgefen Dotterels"
const FORTY_FIRST_CLUB := "Dykefen Pratincoles"
const FORTY_SECOND_CLUB := "Wetfen Surfbirds"
const FORTY_THIRD_CLUB := "Carrfen Seedsnipes"
const FORTY_FOURTH_CLUB := "Shallowfen Jacanas"
const FORTY_FIFTH_CLUB := "Barkfen Skimmers"
const FORTY_SIXTH_CLUB := "Rushfen Noddies"
const FORTY_SEVENTH_CLUB := "Fleetfen Skuas"
const FORTY_EIGHTH_CLUB := "Sloughfen Jaegers"
const FORTY_NINTH_CLUB := "Swalefen Auks"
const FIFTIETH_CLUB := "Gorsefen Murres"
const FIFTY_FIRST_CLUB := "Rifefen Guillemots"
const FIFTY_SECOND_CLUB := "Firthfen Puffins"
const FIFTY_THIRD_CLUB := "Voefen Razorbills"
const FIFTY_FOURTH_CLUB := "Sykefen Shearwaters"
const FIFTY_FIFTH_CLUB := "Sikefen Petrels"
const FIFTY_SIXTH_CLUB := "Sitchfen Fulmars"
const FIFTY_SEVENTH_CLUB := "Stellfen Prions"
const PLAYER_INDEX := 0
const BYE := -1


const STAT_FLOOR := 1
const STAT_CAP := 20
const GEN_MIN := 9
const GEN_MAX := 15
const TRAINING_GAIN := 1
const ROSTER_SIZE := 6
const LINEUP_SIZE := 4
const INNINGS := 3
const FINAL_WINS_NEEDED := 2

static var CLUB_COUNT: int = 57
static var SERIES_WEEKS: int = 114
static var MATCHES_PER_WEEK: int = 28
static var BYES_EACH: int = 2
static var GAMES_EACH: int = 112
static var RING: Array = []
static var APPENDED_RING: Array = []
static var CLUB_NAMES: Array = []
static var SCHEDULE_TEXT: String = ""
static var SEED_RULE: String = ""
static var FINAL_TEXT: String = ""
const PAS_PER_MATCH := INNINGS * 2 * LINEUP_SIZE
const WIN_POINTS := 2
const TIE_POINTS := 1

const GOAL_TEXT := "Board goal: reach the final and win the series."
const FINAL_TIE_TEXT := "A tie in a final game is not a win for either side. The series continues with another game until one club has two wins. The club that led after the league is home for game 1, game 3, and every later odd-numbered game. The other finalist is home for game 2 and every later even-numbered game."
const TIE_RULE := "Ties in the table break by run difference, then by the existing series seed."

const _NAMES_TWENTY: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits"]
const _NAMES_TWENTY_ONE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels"]
const _NAMES_TWENTY_TWO: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets"]
const _NAMES_TWENTY_THREE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews"]
const _NAMES_TWENTY_FOUR: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots"]
const _NAMES_TWENTY_FIVE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins"]
const _NAMES_TWENTY_SIX: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings"]
const _NAMES_TWENTY_SEVEN: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints"]
const _NAMES_TWENTY_EIGHT: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones"]
const _NAMES_TWENTY_NINE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers"]
const _NAMES_THIRTY: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets"]
const _NAMES_THIRTY_ONE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers"]
const _NAMES_THIRTY_TWO: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes"]
const _NAMES_THIRTY_THREE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers"]
const _NAMES_THIRTY_FOUR: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks"]
const _NAMES_THIRTY_FIVE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks"]
const _NAMES_THIRTY_SIX: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs"]
const _NAMES_THIRTY_SEVEN: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers"]
const _NAMES_THIRTY_EIGHT: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers"]
const _NAMES_THIRTY_NINE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings"]
const _NAMES_FORTY: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels"]
const _NAMES_FORTY_ONE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles"]
const _NAMES_FORTY_TWO: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds"]
const _NAMES_FORTY_THREE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes"]
const _NAMES_FORTY_FOUR: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas"]
const _NAMES_FORTY_FIVE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers"]
const _NAMES_FORTY_SIX: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies"]
const _NAMES_FORTY_SEVEN: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas"]
const _NAMES_FORTY_EIGHT: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers"]
const _NAMES_FORTY_NINE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks"]
const _NAMES_FIFTY: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres"]
const _NAMES_FIFTY_ONE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots"]
const _NAMES_FIFTY_TWO: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins"]
const _NAMES_FIFTY_THREE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins", "Voefen Razorbills"]
const _NAMES_FIFTY_FOUR: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins", "Voefen Razorbills", "Sykefen Shearwaters"]
const _NAMES_FIFTY_FIVE: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins", "Voefen Razorbills", "Sykefen Shearwaters", "Sikefen Petrels"]
const _NAMES_FIFTY_SIX: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins", "Voefen Razorbills", "Sykefen Shearwaters", "Sikefen Petrels", "Sitchfen Fulmars"]
const _NAMES_FIFTY_SEVEN: Array = ["Lumen Reedmice", "Southspur Glass", "Pellwick Cinders", "Marrowgate Herons", "Saltmere Kites", "Ashfen Moths", "Reedfen Larks", "Cinderwharf Pikes", "Saltwharf Gulls", "Marrowfen Owls", "Ashwharf Swifts", "Pellfen Terns", "Southfen Coots", "Tidefen Grebes", "Brinefen Curlews", "Quayfen Knots", "Millfen Ruffs", "Wickfen Dunlins", "Lockfen Snipes", "Quaywharf Godwits", "Tidewharf Whimbrels", "Brinewharf Avocets", "Saltwharf Curlews", "Mudwharf Knots", "Reefwharf Dunlins", "Barwharf Sanderlings", "Spitwharf Stints", "Shoalwharf Turnstones", "Skerrywharf Plovers", "Creekwharf Willets", "Holmfen Dowitchers", "Peatfen Phalaropes", "Siltfen Sandpipers", "Marshfen Redshanks", "Mossfen Greenshanks", "Bogfen Yellowlegs", "Heathfen Tattlers", "Slackfen Oystercatchers", "Mirefen Lapwings", "Sedgefen Dotterels", "Dykefen Pratincoles", "Wetfen Surfbirds", "Carrfen Seedsnipes", "Shallowfen Jacanas", "Barkfen Skimmers", "Rushfen Noddies", "Fleetfen Skuas", "Sloughfen Jaegers", "Swalefen Auks", "Gorsefen Murres", "Rifefen Guillemots", "Firthfen Puffins", "Voefen Razorbills", "Sykefen Shearwaters", "Sikefen Petrels", "Sitchfen Fulmars", "Stellfen Prions"]

const SEASONS := {
	20: {
		"weeks": 38,
		"matches": 10,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 17, 15, 13, 6, 7, 8, 9, 10, 11, 18, 19],
		"names": _NAMES_TWENTY,
		"schedule": "Thirty-eight weeks. Each week has ten matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 20 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, and remainder 19 with Quaywharf Godwits. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 38 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 20th, the season ends with no final. The final does not change the table.",
	},
	21: {
		"weeks": 42,
		"matches": 10,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11, 20],
		"names": _NAMES_TWENTY_ONE,
		"schedule": "Forty-two weeks. Each week has ten matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 21 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, and remainder 20 with Tidewharf Whimbrels. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 42 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 21st, the season ends with no final. The final does not change the table.",
	},
	22: {
		"weeks": 42,
		"matches": 11,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 21],
		"names": _NAMES_TWENTY_TWO,
		"schedule": "Forty-two weeks. Each week has eleven matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 22 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, and remainder 21 with Brinewharf Avocets. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 42 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 22nd, the season ends with no final. The final does not change the table.",
	},
	23: {
		"weeks": 46,
		"matches": 11,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11, 22],
		"names": _NAMES_TWENTY_THREE,
		"schedule": "Forty-six weeks. Each week has eleven matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 23 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, and remainder 22 with Saltwharf Curlews. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 46 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 23rd, the season ends with no final. The final does not change the table.",
	},
	24: {
		"weeks": 46,
		"matches": 12,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 23],
		"names": _NAMES_TWENTY_FOUR,
		"schedule": "Forty-six weeks. Each week has twelve matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 24 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, and remainder 23 with Mudwharf Knots. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 46 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 24th, the season ends with no final. The final does not change the table.",
	},
	25: {
		"weeks": 50,
		"matches": 12,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11, 24],
		"names": _NAMES_TWENTY_FIVE,
		"schedule": "Fifty weeks. Each week has twelve matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 25 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, and remainder 24 with Reefwharf Dunlins. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 50 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 25th, the season ends with no final. The final does not change the table.",
	},
	26: {
		"weeks": 50,
		"matches": 13,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 25],
		"names": _NAMES_TWENTY_SIX,
		"schedule": "Fifty weeks. Each week has thirteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 26 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, and remainder 25 with Barwharf Sanderlings. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 50 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 26th, the season ends with no final. The final does not change the table.",
	},
	27: {
		"weeks": 54,
		"matches": 13,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11, 26],
		"names": _NAMES_TWENTY_SEVEN,
		"schedule": "Fifty-four weeks. Each week has thirteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 27 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, and remainder 26 with Spitwharf Stints. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 54 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 27th, the season ends with no final. The final does not change the table.",
	},
	28: {
		"weeks": 54,
		"matches": 14,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 27],
		"names": _NAMES_TWENTY_EIGHT,
		"schedule": "Fifty-four weeks. Each week has fourteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 28 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, and remainder 27 with Shoalwharf Turnstones. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 54 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 28th, the season ends with no final. The final does not change the table.",
	},
	29: {
		"weeks": 58,
		"matches": 14,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11, 28],
		"names": _NAMES_TWENTY_NINE,
		"schedule": "Fifty-eight weeks. Each week has fourteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 29 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, and remainder 28 with Skerrywharf Plovers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 58 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 29th, the season ends with no final. The final does not change the table.",
	},
	30: {
		"weeks": 58,
		"matches": 15,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 29],
		"names": _NAMES_THIRTY,
		"schedule": "Fifty-eight weeks. Each week has fifteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 30 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, and remainder 29 with Creekwharf Willets. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 58 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 30th, the season ends with no final. The final does not change the table.",
	},
	31: {
		"weeks": 62,
		"matches": 15,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11, 30],
		"names": _NAMES_THIRTY_ONE,
		"schedule": "Sixty-two weeks. Each week has fifteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 31 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, and remainder 30 with Holmfen Dowitchers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 62 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 31st, the season ends with no final. The final does not change the table.",
	},
	32: {
		"weeks": 62,
		"matches": 16,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 31],
		"names": _NAMES_THIRTY_TWO,
		"schedule": "Sixty-two weeks. Each week has sixteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 32 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, and remainder 31 with Peatfen Phalaropes. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 62 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 32nd, the season ends with no final. The final does not change the table.",
	},
	33: {
		"weeks": 66,
		"matches": 16,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11, 32],
		"names": _NAMES_THIRTY_THREE,
		"schedule": "Sixty-six weeks. Each week has sixteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 33 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, and remainder 32 with Siltfen Sandpipers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 66 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 33rd, the season ends with no final. The final does not change the table.",
	},
	34: {
		"weeks": 66,
		"matches": 17,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 33],
		"names": _NAMES_THIRTY_FOUR,
		"schedule": "Sixty-six weeks. Each week has seventeen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 34 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, and remainder 33 with Marshfen Redshanks. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 66 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 34th, the season ends with no final. The final does not change the table.",
	},
	35: {
		"weeks": 70,
		"matches": 17,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11, 34],
		"names": _NAMES_THIRTY_FIVE,
		"schedule": "Seventy weeks. Each week has seventeen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 35 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, and remainder 34 with Mossfen Greenshanks. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 70 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 35th, the season ends with no final. The final does not change the table.",
	},
	36: {
		"weeks": 70,
		"matches": 18,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 35],
		"names": _NAMES_THIRTY_SIX,
		"schedule": "Seventy weeks. Each week has eighteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 36 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, and remainder 35 with Bogfen Yellowlegs. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 70 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 36th, the season ends with no final. The final does not change the table.",
	},
	37: {
		"weeks": 74,
		"matches": 18,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11, 36],
		"names": _NAMES_THIRTY_SEVEN,
		"schedule": "Seventy-four weeks. Each week has eighteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 37 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, and remainder 36 with Heathfen Tattlers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 74 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 37th, the season ends with no final. The final does not change the table.",
	},
	38: {
		"weeks": 74,
		"matches": 19,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 37],
		"names": _NAMES_THIRTY_EIGHT,
		"schedule": "Seventy-four weeks. Each week has nineteen matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 38 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, and remainder 37 with Slackfen Oystercatchers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 74 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 38th, the season ends with no final. The final does not change the table.",
	},
	39: {
		"weeks": 78,
		"matches": 19,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11, 38],
		"names": _NAMES_THIRTY_NINE,
		"schedule": "Seventy-eight weeks. Each week has nineteen matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 39 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, and remainder 38 with Mirefen Lapwings. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 78 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 39th, the season ends with no final. The final does not change the table.",
	},
	40: {
		"weeks": 78,
		"matches": 20,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 39],
		"names": _NAMES_FORTY,
		"schedule": "Seventy-eight weeks. Each week has twenty matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 40 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, and remainder 39 with Sedgefen Dotterels. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 78 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 40th, the season ends with no final. The final does not change the table.",
	},
	41: {
		"weeks": 82,
		"matches": 20,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11, 40],
		"names": _NAMES_FORTY_ONE,
		"schedule": "Eighty-two weeks. Each week has twenty matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 41 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, and remainder 40 with Dykefen Pratincoles. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 82 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 41st, the season ends with no final. The final does not change the table.",
	},
	42: {
		"weeks": 82,
		"matches": 21,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 41],
		"names": _NAMES_FORTY_TWO,
		"schedule": "Eighty-two weeks. Each week has twenty-one matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 42 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, and remainder 41 with Wetfen Surfbirds. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 82 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 42nd, the season ends with no final. The final does not change the table.",
	},
	43: {
		"weeks": 86,
		"matches": 21,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11, 42],
		"names": _NAMES_FORTY_THREE,
		"schedule": "Eighty-six weeks. Each week has twenty-one matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 43 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, and remainder 42 with Carrfen Seedsnipes. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 86 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 43rd, the season ends with no final. The final does not change the table.",
	},
	44: {
		"weeks": 86,
		"matches": 22,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 43],
		"names": _NAMES_FORTY_FOUR,
		"schedule": "Eighty-six weeks. Each week has twenty-two matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 44 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, and remainder 43 with Shallowfen Jacanas. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 86 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 44th, the season ends with no final. The final does not change the table.",
	},
	45: {
		"weeks": 90,
		"matches": 22,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11, 44],
		"names": _NAMES_FORTY_FIVE,
		"schedule": "Ninety weeks. Each week has twenty-two matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 45 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, and remainder 44 with Barkfen Skimmers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 90 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 45th, the season ends with no final. The final does not change the table.",
	},
	46: {
		"weeks": 90,
		"matches": 23,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 45],
		"names": _NAMES_FORTY_SIX,
		"schedule": "Ninety weeks. Each week has twenty-three matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 46 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, and remainder 45 with Rushfen Noddies. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 90 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 46th, the season ends with no final. The final does not change the table.",
	},
	47: {
		"weeks": 94,
		"matches": 23,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 17, 15, 13, 6, 7, 8, 9, 10, 11, 46],
		"names": _NAMES_FORTY_SEVEN,
		"schedule": "Ninety-four weeks. Each week has twenty-three matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 47 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, and remainder 46 with Fleetfen Skuas. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 94 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 47th, the season ends with no final. The final does not change the table.",
	},

	48: {
		"weeks": 94,
		"matches": 24,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 47],
		"names": _NAMES_FORTY_EIGHT,
		"schedule": "Ninety-four weeks. Each week has twenty-four matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 48 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, and remainder 47 with Sloughfen Jaegers. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 94 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 48th, the season ends with no final. The final does not change the table.",
	},

	49: {
		"weeks": 98,
		"matches": 24,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 17, 15, 13, 6, 7, 8, 9, 10, 11, 48],
		"names": _NAMES_FORTY_NINE,
		"schedule": "Ninety-eight weeks. Each week has twenty-four matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 49 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, and remainder 48 with Swalefen Auks. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 98 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 49th, the season ends with no final. The final does not change the table.",
	},

	50: {
		"weeks": 98,
		"matches": 25,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 49],
		"names": _NAMES_FIFTY,
		"schedule": "Ninety-eight weeks. Each week has twenty-five matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 50 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, and remainder 49 with Gorsefen Murres. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 98 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 50th, the season ends with no final. The final does not change the table.",
	},
	51: {
		"weeks": 102,
		"matches": 25,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 17, 15, 13, 6, 7, 8, 9, 10, 11, 50],
		"names": _NAMES_FIFTY_ONE,
		"schedule": "One hundred two weeks. Each week has twenty-five matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 51 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, and remainder 50 with Rifefen Guillemots. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 102 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 51st, the season ends with no final. The final does not change the table.",
	},
	52: {
		"weeks": 102,
		"matches": 26,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 51],
		"names": _NAMES_FIFTY_TWO,
		"schedule": "One hundred two weeks. Each week has twenty-six matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 52 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, and remainder 51 with Firthfen Puffins. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 102 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 52nd, the season ends with no final. The final does not change the table.",
	},
	53: {
		"weeks": 106,
		"matches": 26,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 17, 15, 13, 6, 7, 8, 9, 10, 11, 52],
		"names": _NAMES_FIFTY_THREE,
		"schedule": "One hundred six weeks. Each week has twenty-six matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
				"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 53 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, remainder 51 with Firthfen Puffins, and remainder 52 with Voefen Razorbills. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 106 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 53rd, the season ends with no final. The final does not change the table.",
	},
	54: {
		"weeks": 106,
		"matches": 27,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE, 53],
		"names": _NAMES_FIFTY_FOUR,
		"schedule": "One hundred six weeks. Each week has twenty-seven matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 54 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, remainder 51 with Firthfen Puffins, remainder 52 with Voefen Razorbills, and remainder 53 with Sykefen Shearwaters. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 106 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 54th, the season ends with no final. The final does not change the table.",
	},
	55: {
		"weeks": 110,
		"matches": 27,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 17, 15, 13, 6, 7, 8, 9, 10, 11, 54],
		"names": _NAMES_FIFTY_FIVE,
		"schedule": "One hundred ten weeks. Each week has twenty-seven matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 55 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, remainder 51 with Firthfen Puffins, remainder 52 with Voefen Razorbills, and remainder 53 with Sykefen Shearwaters, and remainder 54 with Sikefen Petrels. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 110 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 55th, the season ends with no final. The final does not change the table.",
	},
	56: {
		"weeks": 110,
		"matches": 28,
		"byes_each": 0,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 17, 15, 13, 6, 7, 8, 9, 10, 11],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 17, 15, 13, 6, 7, 8, 9, 10, 11, 55],
		"names": _NAMES_FIFTY_SIX,
		"schedule": "One hundred ten weeks. Each week has twenty-eight matches and no bye. A double round-robin: every club plays every other club once at home and once away, and every club has zero byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 56 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, remainder 51 with Firthfen Puffins, remainder 52 with Voefen Razorbills, remainder 53 with Sykefen Shearwaters, remainder 54 with Sikefen Petrels, and remainder 55 with Sitchfen Fulmars. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 110 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 56th, the season ends with no final. The final does not change the table.",
	},
	57: {
		"weeks": 114,
		"matches": 28,
		"byes_each": 2,
		"ring": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 17, 15, 13, 6, 7, 8, 9, 10, 11, BYE],
		"appended": [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 17, 15, 13, 6, 7, 8, 9, 10, 11, 56],
		"names": _NAMES_FIFTY_SEVEN,
		"schedule": "One hundred fourteen weeks. Each week has twenty-eight matches and one bye. A double round-robin: every club plays every other club once at home and once away, and every club has two byes. Home is listed first and bats second.",
		"seed_rule": "Run difference is runs scored minus runs allowed. Divide the series seed by 57 and keep the remainder. Remainder 0 starts with Lumen Reedmice, remainder 1 with Southspur Glass, remainder 2 with Pellwick Cinders, remainder 3 with Marrowgate Herons, remainder 4 with Saltmere Kites, remainder 5 with Ashfen Moths, remainder 6 with Reedfen Larks, remainder 7 with Cinderwharf Pikes, remainder 8 with Saltwharf Gulls, remainder 9 with Marrowfen Owls, remainder 10 with Ashwharf Swifts, remainder 11 with Pellfen Terns, remainder 12 with Southfen Coots, remainder 13 with Tidefen Grebes, remainder 14 with Brinefen Curlews, remainder 15 with Quayfen Knots, remainder 16 with Millfen Ruffs, remainder 17 with Wickfen Dunlins, remainder 18 with Lockfen Snipes, remainder 19 with Quaywharf Godwits, remainder 20 with Tidewharf Whimbrels, remainder 21 with Brinewharf Avocets, remainder 22 with Saltwharf Curlews, remainder 23 with Mudwharf Knots, remainder 24 with Reefwharf Dunlins, remainder 25 with Barwharf Sanderlings, remainder 26 with Spitwharf Stints, remainder 27 with Shoalwharf Turnstones, remainder 28 with Skerrywharf Plovers, remainder 29 with Creekwharf Willets, remainder 30 with Holmfen Dowitchers, remainder 31 with Peatfen Phalaropes, remainder 32 with Siltfen Sandpipers, remainder 33 with Marshfen Redshanks, remainder 34 with Mossfen Greenshanks, remainder 35 with Bogfen Yellowlegs, remainder 36 with Heathfen Tattlers, remainder 37 with Slackfen Oystercatchers, remainder 38 with Mirefen Lapwings, remainder 39 with Sedgefen Dotterels, remainder 40 with Dykefen Pratincoles, remainder 41 with Wetfen Surfbirds, remainder 42 with Carrfen Seedsnipes, remainder 43 with Shallowfen Jacanas, remainder 44 with Barkfen Skimmers, remainder 45 with Rushfen Noddies, remainder 46 with Fleetfen Skuas, remainder 47 with Sloughfen Jaegers, remainder 48 with Swalefen Auks, remainder 49 with Gorsefen Murres, remainder 50 with Rifefen Guillemots, remainder 51 with Firthfen Puffins, remainder 52 with Voefen Razorbills, remainder 53 with Sykefen Shearwaters, remainder 54 with Sikefen Petrels, remainder 55 with Sitchfen Fulmars, and remainder 56 with Stellfen Prions. The order then walks that club list and wraps, and the earlier club is ahead.",
		"final_text": "After week 114 the top two clubs play a best-of-three final. The first club to two wins takes the series. The club that led after the league is home for game 1 and, if needed, game 3. Home alternates. A win is 2 points and a tie is 1. An equal rate is not ahead. If Lumen Reedmice finish 3rd through 57th, the season ends with no final. The final does not change the table.",
	},
}


static func _static_init() -> void:
	use_season(57)


static func use_season(clubs: int) -> void:
	var spec: Dictionary = SEASONS[clubs]
	CLUB_COUNT = clubs
	SERIES_WEEKS = int(spec["weeks"])
	MATCHES_PER_WEEK = int(spec["matches"])
	BYES_EACH = int(spec["byes_each"])
	GAMES_EACH = SERIES_WEEKS - BYES_EACH
	RING = (spec["ring"] as Array).duplicate()
	APPENDED_RING = (spec["appended"] as Array).duplicate()
	CLUB_NAMES = (spec["names"] as Array).duplicate()
	SCHEDULE_TEXT = str(spec["schedule"])
	SEED_RULE = str(spec["seed_rule"])
	FINAL_TEXT = str(spec["final_text"])

const STATS: Array = ["lash", "eye", "legs", "glove", "arm", "read"]
const TACTICS: Array = ["aggressive", "patient", "field"]
const SLOT_ROLE: Array = ["Near", "Mid", "Far", "Rover"]

const STAT_LABEL := {
	"lash": "Lash",
	"eye": "Eye",
	"legs": "Legs",
	"glove": "Glove",
	"arm": "Arm",
	"read": "Read",
}
const TACTIC_LABEL := {
	"aggressive": "Aggressive",
	"patient": "Patient",
	"field": "Field",
}
const ZONE_LABEL := {
	"near": "Near",
	"mid": "Mid",
	"far": "Far",
}

const SYLLABLES: Array = [
	"bri", "dax", "fex", "gar", "hol", "jex", "kor", "lum",
	"mav", "nel", "pim", "quo", "rel", "sen", "tiv", "uln",
	"vex", "wyl", "yor", "zek",
]

const ZONE_MIN := 8
const ZONE_BASE := 20
const TACTIC_BUMP := 3
const FIELD_ARM := 3
const FIELD_GLOVE := 1
const FIELD_ROVER := 1
const LUCK_SPAN := 30
const LUCK_CENTER := 15
const THROW_SPAN := 20
const THROW_BIAS := 10
const SCORE_AT := {"aggressive": 10, "patient": 14, "field": 6}
const MARK_AT := {"aggressive": 0, "patient": -8, "field": -4}


static func get_stat(player: Dictionary, key: String) -> int:
	return int(player[key])


static func set_stat(player: Dictionary, key: String, value: int) -> void:
	player[key] = clampi(value, STAT_FLOOR, STAT_CAP)


static func make_player(player_name: String, stats: Dictionary) -> Dictionary:
	var player := {
		"player_name": player_name,
		"lash": 1,
		"eye": 1,
		"legs": 1,
		"glove": 1,
		"arm": 1,
		"read": 1,
	}
	for key in STATS:
		set_stat(player, key, int(stats[key]))
	return player


static func family_name(full_name: String) -> String:
	var parts := full_name.split(" ")
	if parts.is_empty():
		return full_name
	return str(parts[parts.size() - 1])


static func is_generated_name(full_name: String) -> bool:
	var parts := full_name.split(" ")
	if parts.size() != 2:
		return false
	return _is_syllable_word(str(parts[0])) and _is_syllable_word(str(parts[1]))


static func _is_syllable_word(word: String) -> bool:
	var lower := word.to_lower()
	if lower.length() != 6:
		return false
	return SYLLABLES.has(lower.substr(0, 3)) and SYLLABLES.has(lower.substr(3, 3))


static func _syllable_word(rng: RandomNumberGenerator) -> String:
	var first: String = SYLLABLES[rng.randi_range(0, SYLLABLES.size() - 1)]
	var second: String = SYLLABLES[rng.randi_range(0, SYLLABLES.size() - 1)]
	return first.substr(0, 1).to_upper() + first.substr(1) + second


static func _join_syllables(a: int, b: int) -> String:
	var first: String = SYLLABLES[a]
	var second: String = SYLLABLES[b]
	return first.substr(0, 1).to_upper() + first.substr(1) + second


static func _unique_name(rng: RandomNumberGenerator, used: Dictionary) -> String:
	for _attempt in 64:
		var candidate := _syllable_word(rng) + " " + _syllable_word(rng)
		if not used.has(candidate):
			used[candidate] = true
			return candidate
	var count := SYLLABLES.size()
	for a in count:
		for b in count:
			for c in count:
				for d in count:
					var candidate := _join_syllables(a, b) + " " + _join_syllables(c, d)
					if not used.has(candidate):
						used[candidate] = true
						return candidate
	return _join_syllables(0, 0) + " " + _join_syllables(0, 1)


static func _shuffle(rng: RandomNumberGenerator, items: Array) -> void:
	for i in range(items.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = items[i]
		items[i] = items[j]
		items[j] = tmp


static func create_clubs(series_seed: int) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = series_seed
	var lines: Array = []
	for _n in ROSTER_SIZE:
		var stats := {}
		for key in STATS:
			stats[key] = rng.randi_range(GEN_MIN, GEN_MAX)
		lines.append(stats)
	# Every club is dealt the same stat lines. Later clubs are shuffled copies
	# so no club is generated stronger than another, and none share objects.
	# Each later club is one more shuffle, so the earlier sheets stay put.
	# Quaywharf Godwits are the shuffle after Lockfen Snipes. Tidewharf Whimbrels
	# are one more shuffle after Quaywharf Godwits. Brinewharf Avocets are one
	# more shuffle after Tidewharf Whimbrels. Saltwharf Curlews are one more
	# shuffle after Brinewharf Avocets. Mudwharf Knots are one more shuffle
	# after Saltwharf Curlews. Reefwharf Dunlins are one more shuffle after
	# Mudwharf Knots. Barwharf Sanderlings are one more shuffle after Reefwharf
	# Dunlins. Spitwharf Stints are one more shuffle after Barwharf Sanderlings.
	# Shoalwharf Turnstones are one more shuffle after Spitwharf Stints.
	# Skerrywharf Plovers are one more shuffle after Shoalwharf Turnstones.
	# Creekwharf Willets are one more shuffle after Skerrywharf Plovers.
	# Holmfen Dowitchers are one more shuffle after Creekwharf Willets.
	# Peatfen Phalaropes are one more shuffle after Holmfen Dowitchers.
	# Siltfen Sandpipers are one more shuffle after Peatfen Phalaropes.
	# Marshfen Redshanks are one more shuffle after Siltfen Sandpipers.
	# Mossfen Greenshanks are one more shuffle after Marshfen Redshanks.
	# Bogfen Yellowlegs are one more shuffle after Mossfen Greenshanks.
	# Heathfen Tattlers are one more shuffle after Bogfen Yellowlegs.
	# Slackfen Oystercatchers are one more shuffle after Heathfen Tattlers.
	# Mirefen Lapwings are one more shuffle after Slackfen Oystercatchers.
	# Sedgefen Dotterels are one more shuffle after Mirefen Lapwings.
	# Dykefen Pratincoles are one more shuffle after Sedgefen Dotterels.
	# Wetfen Surfbirds are one more shuffle after Dykefen Pratincoles.
	# Carrfen Seedsnipes are one more shuffle after Wetfen Surfbirds.
	# Shallowfen Jacanas are one more shuffle after Carrfen Seedsnipes.
	# Barkfen Skimmers are one more shuffle after Shallowfen Jacanas.
	# Rushfen Noddies are one more shuffle after Barkfen Skimmers.
	# Fleetfen Skuas are one more shuffle after Rushfen Noddies.
	# Sloughfen Jaegers are one more shuffle after Fleetfen Skuas.
	# Swalefen Auks are one more shuffle after Sloughfen Jaegers.
	# Gorsefen Murres are one more shuffle after Swalefen Auks.
	# Rifefen Guillemots are one more shuffle after Gorsefen Murres.
	# Firthfen Puffins are one more shuffle after Rifefen Guillemots.
	# Voefen Razorbills are one more shuffle after Firthfen Puffins.
	# Sykefen Shearwaters are one more shuffle after Voefen Razorbills.
	# Sikefen Petrels are one more shuffle after Sykefen Shearwaters.
	# Sitchfen Fulmars are one more shuffle after Sikefen Petrels.
	# Stellfen Prions are one more shuffle after Sitchfen Fulmars. A
	# smaller season stops before the extra shuffle, so the earlier sheets stay
	# put.
	var sheets: Array = [lines]
	for _club in CLUB_COUNT - 1:
		var copy_lines: Array = []
		for stats in lines:
			var copy := {}
			for key in STATS:
				copy[key] = int(stats[key])
			copy_lines.append(copy)
		_shuffle(rng, copy_lines)
		sheets.append(copy_lines)
	var used := {}
	var rosters: Array = []
	for _club in CLUB_COUNT:
		rosters.append([])
	for i in ROSTER_SIZE:
		for club_index in CLUB_COUNT:
			rosters[club_index].append(make_player(_unique_name(rng, used), sheets[club_index][i]))
	return {
		"town": TOWN,
		"clubs": CLUB_NAMES.duplicate(),
		"rosters": rosters,
		"player_club": PLAYER_CLUB,
		"opponent_club": OPPONENT_CLUB,
		"third_club": THIRD_CLUB,
		"fourth_club": FOURTH_CLUB,
		"fifth_club": FIFTH_CLUB,
		"sixth_club": SIXTH_CLUB,
		"seventh_club": SEVENTH_CLUB,
		"eighth_club": EIGHTH_CLUB,
		"ninth_club": NINTH_CLUB,
		"tenth_club": TENTH_CLUB,
		"eleventh_club": ELEVENTH_CLUB,
		"twelfth_club": TWELFTH_CLUB,
		"thirteenth_club": THIRTEENTH_CLUB,
		"fourteenth_club": FOURTEENTH_CLUB,
		"fifteenth_club": FIFTEENTH_CLUB,
		"sixteenth_club": SIXTEENTH_CLUB,
		"seventeenth_club": SEVENTEENTH_CLUB,
		"eighteenth_club": EIGHTEENTH_CLUB,
		"nineteenth_club": NINETEENTH_CLUB,
		"twentieth_club": TWENTIETH_CLUB,
		"twenty_first_club": TWENTY_FIRST_CLUB if CLUB_COUNT > 20 else "",
		"twenty_second_club": TWENTY_SECOND_CLUB if CLUB_COUNT > 21 else "",
		"twenty_third_club": TWENTY_THIRD_CLUB if CLUB_COUNT > 22 else "",
		"twenty_fourth_club": TWENTY_FOURTH_CLUB if CLUB_COUNT > 23 else "",
		"twenty_fifth_club": TWENTY_FIFTH_CLUB if CLUB_COUNT > 24 else "",
		"twenty_sixth_club": TWENTY_SIXTH_CLUB if CLUB_COUNT > 25 else "",
		"twenty_seventh_club": TWENTY_SEVENTH_CLUB if CLUB_COUNT > 26 else "",
		"twenty_eighth_club": TWENTY_EIGHTH_CLUB if CLUB_COUNT > 27 else "",
		"twenty_ninth_club": TWENTY_NINTH_CLUB if CLUB_COUNT > 28 else "",
		"thirtieth_club": THIRTIETH_CLUB if CLUB_COUNT > 29 else "",
		"thirty_first_club": THIRTY_FIRST_CLUB if CLUB_COUNT > 30 else "",
		"thirty_second_club": THIRTY_SECOND_CLUB if CLUB_COUNT > 31 else "",
		"thirty_third_club": THIRTY_THIRD_CLUB if CLUB_COUNT > 32 else "",
		"thirty_fourth_club": THIRTY_FOURTH_CLUB if CLUB_COUNT > 33 else "",
		"thirty_fifth_club": THIRTY_FIFTH_CLUB if CLUB_COUNT > 34 else "",
		"thirty_sixth_club": THIRTY_SIXTH_CLUB if CLUB_COUNT > 35 else "",
		"thirty_seventh_club": THIRTY_SEVENTH_CLUB if CLUB_COUNT > 36 else "",
		"thirty_eighth_club": THIRTY_EIGHTH_CLUB if CLUB_COUNT > 37 else "",
		"thirty_ninth_club": THIRTY_NINTH_CLUB if CLUB_COUNT > 38 else "",
		"fortieth_club": FORTIETH_CLUB if CLUB_COUNT > 39 else "",
		"forty_first_club": FORTY_FIRST_CLUB if CLUB_COUNT > 40 else "",
		"forty_second_club": FORTY_SECOND_CLUB if CLUB_COUNT > 41 else "",
		"forty_third_club": FORTY_THIRD_CLUB if CLUB_COUNT > 42 else "",
		"forty_fourth_club": FORTY_FOURTH_CLUB if CLUB_COUNT > 43 else "",
		"forty_fifth_club": FORTY_FIFTH_CLUB if CLUB_COUNT > 44 else "",
		"forty_sixth_club": FORTY_SIXTH_CLUB if CLUB_COUNT > 45 else "",
		"forty_seventh_club": FORTY_SEVENTH_CLUB if CLUB_COUNT > 46 else "",
		"forty_eighth_club": FORTY_EIGHTH_CLUB if CLUB_COUNT > 47 else "",
		"forty_ninth_club": FORTY_NINTH_CLUB if CLUB_COUNT > 48 else "",
		"fiftieth_club": FIFTIETH_CLUB if CLUB_COUNT > 49 else "",
		"fifty_first_club": FIFTY_FIRST_CLUB if CLUB_COUNT > 50 else "",
		"fifty_second_club": FIFTY_SECOND_CLUB if CLUB_COUNT > 51 else "",
		"fifty_third_club": FIFTY_THIRD_CLUB if CLUB_COUNT > 52 else "",
		"fifty_fourth_club": FIFTY_FOURTH_CLUB if CLUB_COUNT > 53 else "",
		"fifty_fifth_club": FIFTY_FIFTH_CLUB if CLUB_COUNT > 54 else "",
		"fifty_sixth_club": FIFTY_SIXTH_CLUB if CLUB_COUNT > 55 else "",
		"fifty_seventh_club": FIFTY_SEVENTH_CLUB if CLUB_COUNT > 56 else "",
		"player_roster": rosters[0],
		"opponent_roster": rosters[1],
		"third_roster": rosters[2],
		"fourth_roster": rosters[3],
		"fifth_roster": rosters[4],
		"sixth_roster": rosters[5],
		"seventh_roster": rosters[6],
		"eighth_roster": rosters[7],
		"ninth_roster": rosters[8],
		"tenth_roster": rosters[9],
		"eleventh_roster": rosters[10],
		"twelfth_roster": rosters[11],
		"thirteenth_roster": rosters[12],
		"fourteenth_roster": rosters[13],
		"fifteenth_roster": rosters[14],
		"sixteenth_roster": rosters[15],
		"seventeenth_roster": rosters[16],
		"eighteenth_roster": rosters[17],
		"nineteenth_roster": rosters[18],
		"twentieth_roster": rosters[19],
		"twenty_first_roster": rosters[20] if rosters.size() > 20 else [],
		"twenty_second_roster": rosters[21] if rosters.size() > 21 else [],
		"twenty_third_roster": rosters[22] if rosters.size() > 22 else [],
		"twenty_fourth_roster": rosters[23] if rosters.size() > 23 else [],
		"twenty_fifth_roster": rosters[24] if rosters.size() > 24 else [],
		"twenty_sixth_roster": rosters[25] if rosters.size() > 25 else [],
		"twenty_seventh_roster": rosters[26] if rosters.size() > 26 else [],
		"twenty_eighth_roster": rosters[27] if rosters.size() > 27 else [],
		"twenty_ninth_roster": rosters[28] if rosters.size() > 28 else [],
		"thirtieth_roster": rosters[29] if rosters.size() > 29 else [],
		"thirty_first_roster": rosters[30] if rosters.size() > 30 else [],
		"thirty_second_roster": rosters[31] if rosters.size() > 31 else [],
		"thirty_third_roster": rosters[32] if rosters.size() > 32 else [],
		"thirty_fourth_roster": rosters[33] if rosters.size() > 33 else [],
		"thirty_fifth_roster": rosters[34] if rosters.size() > 34 else [],
		"thirty_sixth_roster": rosters[35] if rosters.size() > 35 else [],
		"thirty_seventh_roster": rosters[36] if rosters.size() > 36 else [],
		"thirty_eighth_roster": rosters[37] if rosters.size() > 37 else [],
	}


static func is_legal_lineup(roster_size: int, indices: Array) -> bool:
	if indices.size() != LINEUP_SIZE:
		return false
	var seen := {}
	for raw in indices:
		var i := int(raw)
		if i < 0 or i >= roster_size:
			return false
		if seen.has(i):
			return false
		seen[i] = true
	return true


static func random_lineup(rng: RandomNumberGenerator, roster_size: int) -> Array:
	var available: Array = []
	for i in roster_size:
		available.append(i)
	var lineup: Array = []
	for _k in LINEUP_SIZE:
		var j := rng.randi_range(0, available.size() - 1)
		lineup.append(int(available[j]))
		available.remove_at(j)
	return lineup


static func lineup_players(roster: Array, indices: Array) -> Array:
	var picked: Array = []
	for raw in indices:
		picked.append(roster[int(raw)])
	return picked


static func apply_training(roster: Array, focus: String) -> Array:
	var notes: Array = []
	if not STATS.has(focus):
		return notes
	for player in roster:
		var before := get_stat(player, focus)
		var after := clampi(before + TRAINING_GAIN, STAT_FLOOR, STAT_CAP)
		set_stat(player, focus, after)
		notes.append({
			"name": str(player["player_name"]),
			"stat": focus,
			"before": before,
			"after": after,
		})
	return notes


static func preview_training(roster: Array, focus: String) -> Array:
	var notes: Array = []
	if not STATS.has(focus):
		return notes
	for player in roster:
		var before := get_stat(player, focus)
		var after := clampi(before + TRAINING_GAIN, STAT_FLOOR, STAT_CAP)
		notes.append({
			"name": str(player["player_name"]),
			"stat": focus,
			"before": before,
			"after": after,
		})
	return notes


static func _tactic_key(player: Dictionary, tactic: String) -> int:
	if tactic == "aggressive":
		return get_stat(player, "lash") * 4 + get_stat(player, "legs") * 2 + get_stat(player, "read")
	if tactic == "patient":
		return get_stat(player, "eye") * 4 + get_stat(player, "legs") * 2 + get_stat(player, "read")
	return get_stat(player, "glove") * 3 + get_stat(player, "arm") * 3 + get_stat(player, "read") * 2


static func _better_index(roster: Array, i: int, j: int, tactic: String) -> bool:
	var left := _tactic_key(roster[i], tactic)
	var right := _tactic_key(roster[j], tactic)
	if left != right:
		return left > right
	return i < j


static func opponent_plan(roster: Array, week: int, club_index: int = 0) -> Dictionary:
	var tactic: String = TACTICS[(week + club_index) % TACTICS.size()]
	var order: Array = []
	for i in roster.size():
		order.append(i)
	for a in order.size():
		var best: int = a
		for b in range(a + 1, order.size()):
			if _better_index(roster, int(order[b]), int(order[best]), tactic):
				best = b
		var tmp = order[a]
		order[a] = order[best]
		order[best] = tmp
	var lineup: Array = []
	for n in LINEUP_SIZE:
		lineup.append(int(order[n]))
	var focus: String = STATS[0]
	var best_sum := 1 << 30
	for key in STATS:
		var total := 0
		for player in roster:
			total += get_stat(player, key)
		if total < best_sum:
			best_sum = total
			focus = key
	return {"tactic": tactic, "lineup": lineup, "training": focus}


# Hold the last seat. Left-rotate the other seats, including the first.
# The last seat is a club in an even circle and the bye in the twenty-one-club,
# twenty-three-club, twenty-five-club, twenty-seven-club, twenty-nine-club,
# thirty-one-club, thirty-three-club, thirty-five-club, thirty-seven-club, thirty-nine-club, forty-one-club, forty-three-club, forty-five-club, forty-seven-club, forty-nine-club, fifty-one-club, fifty-three-club, fifty-five-club, and fifty-seven-club circles. The twenty-two-club,
# twenty-four-club, twenty-six-club, twenty-eight-club, thirty-club,
# thirty-two-club, thirty-four-club, thirty-six-club, thirty-eight-club, forty-club, forty-two-club, forty-four-club, forty-six-club, forty-eight-club, fifty-club, fifty-two-club, fifty-four-club, and fifty-six-club circles are even, so the last seat is
# Pellfen Terns and there is no bye.
# Rotating every seat, including the last, is not the season.
static func rotate_ring(ring: Array) -> void:
	var last = ring[ring.size() - 1]
	ring.remove_at(ring.size() - 1)
	var first = ring[0]
	ring.remove_at(0)
	ring.append(first)
	ring.append(last)


static func outside_in(ring: Array) -> Array:
	var pairs: Array = []
	var last := ring.size() - 1
	for i in int(ring.size() / 2):
		pairs.append([int(ring[i]), int(ring[last - i])])
	return pairs


static func _ring_for_week(week: int) -> Array:
	var ring: Array = RING.duplicate()
	var half := int(SERIES_WEEKS / 2)
	var turn := week % half
	for _step in turn:
		rotate_ring(ring)
	return ring


static func _playing_pairs(ring: Array) -> Array:
	var pairs: Array = []
	for pair in outside_in(ring):
		if int(pair[0]) == BYE or int(pair[1]) == BYE:
			continue
		pairs.append([int(pair[0]), int(pair[1])])
	return pairs


static func week_pairs(week: int) -> Array:
	var pairs := _playing_pairs(_ring_for_week(week))
	if week >= int(SERIES_WEEKS / 2):
		var flipped: Array = []
		for pair in pairs:
			flipped.append([int(pair[1]), int(pair[0])])
		return flipped
	return pairs


static func week_bye(week: int) -> int:
	for pair in outside_in(_ring_for_week(week)):
		if int(pair[0]) == BYE:
			return int(pair[1])
		if int(pair[1]) == BYE:
			return int(pair[0])
	return -1


static func week_fixtures(week: int) -> Array:
	var cards: Array = []
	var bye := week_bye(week)
	for pair in week_pairs(week):
		var home := int(pair[0])
		var away := int(pair[1])
		var card := {
			"home": home,
			"away": away,
			"slot": cards.size(),
			"home_club": str(CLUB_NAMES[home]),
			"away_club": str(CLUB_NAMES[away]),
		}
		if bye >= 0:
			card["bye"] = bye
			card["bye_club"] = str(CLUB_NAMES[bye])
		cards.append(card)
	return cards


static func empty_table() -> Array:
	var rows: Array = []
	for club_index in CLUB_COUNT:
		rows.append({
			"index": club_index,
			"club": str(CLUB_NAMES[club_index]),
			"wins": 0,
			"losses": 0,
			"ties": 0,
			"points": 0,
			"played": 0,
			"runs_for": 0,
			"runs_against": 0,
			"run_diff": 0,
			"seed_rank": club_index,
		})
	return rows


static func _add_runs(row: Dictionary, scored: int, allowed: int) -> void:
	row["runs_for"] = int(row.get("runs_for", 0)) + scored
	row["runs_against"] = int(row.get("runs_against", 0)) + allowed
	row["run_diff"] = int(row["runs_for"]) - int(row["runs_against"])


static func apply_result_to_table(rows: Array, home_index: int, away_index: int, home_score: int, away_score: int) -> void:
	var home: Dictionary = rows[home_index]
	var away: Dictionary = rows[away_index]
	home["played"] = int(home["played"]) + 1
	away["played"] = int(away["played"]) + 1
	if home_score > away_score:
		home["wins"] = int(home["wins"]) + 1
		home["points"] = int(home["points"]) + WIN_POINTS
		away["losses"] = int(away["losses"]) + 1
	elif away_score > home_score:
		away["wins"] = int(away["wins"]) + 1
		away["points"] = int(away["points"]) + WIN_POINTS
		home["losses"] = int(home["losses"]) + 1
	else:
		home["ties"] = int(home["ties"]) + 1
		away["ties"] = int(away["ties"]) + 1
		home["points"] = int(home["points"]) + TIE_POINTS
		away["points"] = int(away["points"]) + TIE_POINTS
	_add_runs(home, home_score, away_score)
	_add_runs(away, away_score, home_score)


static func table_from_results(results: Array) -> Array:
	var rows := empty_table()
	for result in results:
		if bool(result.get("is_final", false)):
			continue
		apply_result_to_table(
			rows,
			int(result["home_index"]),
			int(result["away_index"]),
			int(result["home_score"]),
			int(result["away_score"])
		)
	return rows


static func seed_start(series_seed: int) -> int:
	var start := series_seed % CLUB_COUNT
	if start < 0:
		start += CLUB_COUNT
	return start


# Club indexes, best seed tie-break first. This uses only the series seed.
static func seed_order(series_seed: int) -> Array:
	var start := seed_start(series_seed)
	var order: Array = []
	for step in CLUB_COUNT:
		order.append((start + step) % CLUB_COUNT)
	return order


static func seed_order_names(series_seed: int) -> String:
	var names: Array = []
	for club_index in seed_order(series_seed):
		names.append(str(CLUB_NAMES[int(club_index)]))
	return ", ".join(names)


static func apply_seed_ranks(rows: Array, series_seed: int) -> void:
	var order := seed_order(series_seed)
	for place in order.size():
		rows[int(order[place])]["seed_rank"] = place


# Positive when the first row has the better points-per-game.
# Clubs that have not played rank below clubs that have.
# An equal rate returns 0. It does not put either club ahead.
static func rate_compare(a: Dictionary, b: Dictionary) -> int:
	var a_played := int(a["played"])
	var b_played := int(b["played"])
	var a_points := int(a["points"])
	var b_points := int(b["points"])
	if a_played == 0 and b_played == 0:
		return 0
	if a_played == 0:
		return -1
	if b_played == 0:
		return 1
	return a_points * b_played - b_points * a_played


# Full table order: points per game, then run difference, then series seed.
# Positive when the first row is ahead.
static func compare_rows(a: Dictionary, b: Dictionary) -> int:
	var rate := rate_compare(a, b)
	if rate != 0:
		return rate
	var run_gap := int(a.get("run_diff", 0)) - int(b.get("run_diff", 0))
	if run_gap != 0:
		return run_gap
	var a_rank := int(a.get("seed_rank", a["index"]))
	var b_rank := int(b.get("seed_rank", b["index"]))
	if a_rank != b_rank:
		return b_rank - a_rank
	return int(b["index"]) - int(a["index"])


static func ranks_ahead(a: Dictionary, b: Dictionary) -> bool:
	return compare_rows(a, b) > 0


static func sorted_table(rows: Array) -> Array:
	var copy: Array = rows.duplicate(true)
	for i in copy.size():
		var best: int = i
		for j in range(i + 1, copy.size()):
			var cmp := compare_rows(copy[j], copy[best])
			if cmp > 0 or (cmp == 0 and int(copy[j]["index"]) < int(copy[best]["index"])):
				best = j
		if best != i:
			var tmp = copy[i]
			copy[i] = copy[best]
			copy[best] = tmp
	return copy


# Home index, then away index. Home is the club ahead in the table.
static func finalist_pair(rows: Array) -> Array:
	var ordered := sorted_table(rows)
	return [int(ordered[0]["index"]), int(ordered[1]["index"])]


# Strict points-per-game. An equal rate is not ahead. The board goal itself
# is reaching the final and winning the series; this helper is only the rate rule.
static func goal_reached(rows: Array) -> bool:
	var player: Dictionary = rows[PLAYER_INDEX]
	for club_index in CLUB_COUNT:
		if club_index == PLAYER_INDEX:
			continue
		if rate_compare(player, rows[club_index]) <= 0:
			return false
	return true


# Regular matches use week 0-37 and slot 0-8. Final game N (0-based) uses week
# SERIES_WEEKS + N and slot 0. The formula stays fixed so the same series seed
# still repeats every at-bat, including every final game.
static func match_seed_for(series_seed: int, week: int, slot: int = 0) -> int:
	return series_seed * 1009 + week * 10007 + slot * 131 + 3


# game_index is 0-based. Even indexes are game 1, game 3, and later odd games:
# the club that led after the league is home.
static func final_home_away(ahead: int, trailer: int, game_index: int) -> Array:
	if game_index % 2 == 0:
		return [ahead, trailer]
	return [trailer, ahead]


static func simulate_match(
	match_seed: int,
	home_lineup: Array,
	away_lineup: Array,
	home_tactic: String,
	away_tactic: String,
	home_club: String,
	away_club: String,
	explain: bool = true
) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = match_seed
	var home_score := 0
	var away_score := 0
	var plate_appearances: Array = []
	for inning in range(1, INNINGS + 1):
		for half_index in 2:
			var top := half_index == 0
			var batting: Array = away_lineup if top else home_lineup
			var fielding: Array = home_lineup if top else away_lineup
			var bat_tactic: String = away_tactic if top else home_tactic
			var def_tactic: String = home_tactic if top else away_tactic
			var bat_club: String = away_club if top else home_club
			var def_club: String = home_club if top else away_club
			var half_name := "top" if top else "bottom"
			var mark := false
			for slot in LINEUP_SIZE:
				var resolved := _resolve_plate(
					rng,
					batting[slot],
					fielding,
					bat_tactic,
					def_tactic,
					mark
				)
				var runs := int(resolved["runs"])
				if top:
					away_score += runs
				else:
					home_score += runs
				mark = bool(resolved["mark_after"])
				resolved["inning"] = inning
				resolved["half"] = half_name
				resolved["slot"] = slot
				resolved["batting_club"] = bat_club
				resolved["fielding_club"] = def_club
				resolved["batting_tactic"] = bat_tactic
				resolved["fielding_tactic"] = def_tactic
				resolved["home_score"] = home_score
				resolved["away_score"] = away_score
				resolved["index"] = plate_appearances.size()
				resolved["explanation"] = _explain(resolved) if explain else ""
				plate_appearances.append(resolved)
	var winner := "tie"
	if home_score > away_score:
		winner = "home"
	elif away_score > home_score:
		winner = "away"
	var explanations: Array = []
	var home_names: Array = []
	var away_names: Array = []
	for player in home_lineup:
		home_names.append(str(player["player_name"]))
	for player in away_lineup:
		away_names.append(str(player["player_name"]))
	for pa in plate_appearances:
		explanations.append(str(pa["explanation"]))
	return {
		"seed": match_seed,
		"home_club": home_club,
		"away_club": away_club,
		"home_tactic": home_tactic,
		"away_tactic": away_tactic,
		"home_score": home_score,
		"away_score": away_score,
		"winner": winner,
		"home_names": home_names,
		"away_names": away_names,
		"plate_appearances": plate_appearances,
		"explanations": explanations,
	}


static func _resolve_plate(
	rng: RandomNumberGenerator,
	batter: Dictionary,
	fielding: Array,
	bat_tactic: String,
	def_tactic: String,
	mark_before: bool
) -> Dictionary:
	var base_lash := get_stat(batter, "lash")
	var base_eye := get_stat(batter, "eye")
	var base_legs := get_stat(batter, "legs")
	var base_read := get_stat(batter, "read")
	var zone_lash := base_lash
	var zone_eye := base_eye
	if bat_tactic == "aggressive":
		zone_lash += TACTIC_BUMP
		zone_eye -= 2
	elif bat_tactic == "patient":
		zone_eye += TACTIC_BUMP
		zone_lash -= 2
	var near_w := maxi(ZONE_MIN, ZONE_BASE + zone_eye - zone_lash)
	var far_w := maxi(ZONE_MIN, ZONE_BASE + zone_lash - zone_eye)
	var mid_w := ZONE_BASE
	var total_w := near_w + mid_w + far_w
	var zone_roll := rng.randi_range(0, total_w - 1)
	var zone := "near"
	var zone_index := 0
	if zone_roll >= near_w and zone_roll < near_w + mid_w:
		zone = "mid"
		zone_index = 1
	elif zone_roll >= near_w + mid_w:
		zone = "far"
		zone_index = 2
	var fielder: Dictionary = fielding[zone_index]
	var rover: Dictionary = fielding[LINEUP_SIZE - 1]
	var base_glove := get_stat(fielder, "glove")
	var base_arm := get_stat(fielder, "arm")
	var fielder_read := get_stat(fielder, "read")
	var glove := base_glove
	var arm := base_arm
	if def_tactic == "field":
		glove += FIELD_GLOVE
		arm += FIELD_ARM
	var bat_rating := 0
	var def_rating := 0
	var bat_read := base_read
	if bat_tactic == "aggressive":
		bat_rating = base_lash + TACTIC_BUMP
		def_rating = arm
	elif bat_tactic == "patient":
		bat_rating = base_eye + TACTIC_BUMP
		def_rating = glove
	else:
		bat_rating = int((base_lash + base_eye) / 2.0)
		def_rating = int((glove + arm) / 2.0)
		bat_read = base_read - 1
	var luck := rng.randi_range(0, LUCK_SPAN - 1)
	var throw_roll := rng.randi_range(0, THROW_SPAN - 1)
	var margin := (bat_rating - def_rating) * 2 + (bat_read - fielder_read) + luck - LUCK_CENTER
	var score_at := int(SCORE_AT[bat_tactic])
	var mark_at := int(MARK_AT[bat_tactic])
	var rover_arm := get_stat(rover, "arm")
	if def_tactic == "field":
		rover_arm += FIELD_ROVER
	var outcome := "out"
	var throw_checked := false
	if margin >= score_at:
		outcome = "score"
	elif margin >= mark_at:
		throw_checked = true
		if base_legs + throw_roll >= rover_arm + THROW_BIAS:
			outcome = "mark"
		else:
			outcome = "out"
	var runs := 0
	var mark_after := mark_before
	if outcome == "mark":
		if mark_before:
			runs = 1
		mark_after = true
	elif outcome == "score":
		runs = 2 if mark_before else 1
		mark_after = false
	return {
		"batter_name": str(batter["player_name"]),
		"fielder_name": str(fielder["player_name"]),
		"rover_name": str(rover["player_name"]),
		"zone": zone,
		"outcome": outcome,
		"runs": runs,
		"mark_before": mark_before,
		"mark_after": mark_after,
		"throw_checked": throw_checked,
		"zone_lash": zone_lash,
		"zone_eye": zone_eye,
		"base_lash": base_lash,
		"base_eye": base_eye,
		"base_read": base_read,
		"base_legs": base_legs,
		"batter_glove": get_stat(batter, "glove"),
		"batter_arm": get_stat(batter, "arm"),
		"base_glove": base_glove,
		"base_arm": base_arm,
		"bat_rating": bat_rating,
		"def_rating": def_rating,
		"bat_read": bat_read,
		"fielder_read": fielder_read,
		"luck": luck,
		"margin": margin,
		"score_at": score_at,
		"mark_at": mark_at,
		"rover_arm": rover_arm,
		"def_field": def_tactic == "field",
	}


static func _explain(ctx: Dictionary) -> String:
	var parts: Array = []
	parts.append(
		"Inning %d %s: %s, %s, to the %s zone (Lash %d, Eye %d)." % [
			int(ctx["inning"]),
			str(ctx["half"]),
			str(ctx["batter_name"]),
			TACTIC_LABEL[str(ctx["batting_tactic"])],
			ZONE_LABEL[str(ctx["zone"])],
			int(ctx["zone_lash"]),
			int(ctx["zone_eye"]),
		]
	)
	var tactic := str(ctx["batting_tactic"])
	var fielder := str(ctx["fielder_name"])
	if tactic == "aggressive":
		if bool(ctx["def_field"]):
			parts.append(
				"Aggressive lifts Lash from %d to %d against %s's Arm %d (Field lifted it from %d)." % [
					int(ctx["base_lash"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]), int(ctx["base_arm"]),
				]
			)
		else:
			parts.append(
				"Aggressive lifts Lash from %d to %d against %s's Arm %d." % [
					int(ctx["base_lash"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]),
				]
			)
	elif tactic == "patient":
		if bool(ctx["def_field"]):
			parts.append(
				"Patient lifts Eye from %d to %d against %s's Glove %d (Field lifted it from %d)." % [
					int(ctx["base_eye"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]), int(ctx["base_glove"]),
				]
			)
		else:
			parts.append(
				"Patient lifts Eye from %d to %d against %s's Glove %d." % [
					int(ctx["base_eye"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]),
				]
			)
	else:
		var blend_before := int((int(ctx["base_glove"]) + int(ctx["base_arm"])) / 2.0)
		if bool(ctx["def_field"]):
			parts.append(
				"Field drops Read from %d to %d. Lash/Eye blend %d against %s's Glove/Arm blend %d (Field lifted it from %d)." % [
					int(ctx["base_read"]), int(ctx["bat_read"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]), blend_before,
				]
			)
		else:
			parts.append(
				"Field drops Read from %d to %d. Lash/Eye blend %d against %s's Glove/Arm blend %d." % [
					int(ctx["base_read"]), int(ctx["bat_read"]), int(ctx["bat_rating"]), fielder, int(ctx["def_rating"]),
				]
			)
	parts.append(
		"Read %d plays against %s's Read %d. Roll %d sets the margin at %d." % [
			int(ctx["bat_read"]), fielder, int(ctx["fielder_read"]), int(ctx["luck"]), int(ctx["margin"]),
		]
	)
	var outcome := str(ctx["outcome"])
	if bool(ctx["throw_checked"]):
		var beat: bool = outcome == "mark"
		if beat:
			parts.append(
				"Margin %d is in the close band from the mark line %d to the score line %d, so Legs %d beat %s's Arm %d." % [
					int(ctx["margin"]), int(ctx["mark_at"]), int(ctx["score_at"]),
					int(ctx["base_legs"]), str(ctx["rover_name"]), int(ctx["rover_arm"]),
				]
			)
		else:
			parts.append(
				"Margin %d is in the close band from the mark line %d to the score line %d, so Legs %d lose to %s's Arm %d." % [
					int(ctx["margin"]), int(ctx["mark_at"]), int(ctx["score_at"]),
					int(ctx["base_legs"]), str(ctx["rover_name"]), int(ctx["rover_arm"]),
				]
			)
	elif outcome == "out":
		parts.append(
			"Margin %d is short of the mark line %d." % [int(ctx["margin"]), int(ctx["mark_at"])]
		)
	else:
		parts.append(
			"Margin %d meets the score line %d." % [int(ctx["margin"]), int(ctx["score_at"])]
		)
	parts.append(_result_sentence(ctx))
	return " ".join(parts)


static func _result_sentence(ctx: Dictionary) -> String:
	var outcome := str(ctx["outcome"])
	var runs := int(ctx["runs"])
	if outcome == "out":
		return "Out."
	if outcome == "mark":
		if runs == 1:
			return "Mark. The existing mark scores. 1 run."
		return "Mark. No run."
	if runs == 2:
		return "Score. The mark scores too. 2 runs."
	return "Score. 1 run."
