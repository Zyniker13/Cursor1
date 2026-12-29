extends SceneTree

const Sport = preload("res://scripts/sport.gd")
const SeriesScript = preload("res://scripts/series.gd")

const LINEUP: Array = [0, 1, 2, 3]
const ALT_LINEUP: Array = [5, 4, 3, 2]
const TACTIC := "aggressive"
const FOCUS := "lash"
# Seed 349 drills the lowest stat, finishes 1st, and beats Cinderwharf Pikes:
# Lumen Reedmice 2, Cinderwharf Pikes 11; then Cinderwharf Pikes 3, Lumen Reedmice 7;
# then Lumen Reedmice 5, Cinderwharf Pikes 1. The series is 2 wins to 1 win.
# A fixed Lash drill on that seed finishes 20th and does not reach the final.
const SWEEP_SEED := 349
# Twenty-one-club season. Seed 651 drills the lowest stat, finishes 1st, and
# beats Ashfen Moths: Lumen Reedmice 4, Ashfen Moths 2; then Ashfen Moths 3,
# Lumen Reedmice 5. The series is 2 wins to 0 wins. Lumen Reedmice are home
# for game 1 and would be home for game 3. Ashfen Moths are home for game 2.
# A fixed Lash drill on that seed finishes 21st and does not reach the final.
const SWEEP_SEED_21 := 651
# Twenty-two-club season. Seed 631 drills the lowest stat, finishes 1st, and
# beats Cinderwharf Pikes: Lumen Reedmice 6, Cinderwharf Pikes 4; then
# Cinderwharf Pikes 6, Lumen Reedmice 3; then Lumen Reedmice 7, Cinderwharf
# Pikes 6. The series is 2 wins to 1 win. Lumen Reedmice are home for games
# 1 and 3. Cinderwharf Pikes are home for game 2. A fixed Lash drill on that
# seed finishes 22nd and does not reach the final.
const SWEEP_SEED_22 := 631
# Twenty-three-club season. Seed 557 drills the lowest stat, finishes 1st, and
# beats Saltmere Kites. From Lumen Reedmice's side the games are 2-8, 6-6,
# 9-3, 4-4, and 6-4. Ties are not wins. The series is 2 wins to 1 win.
# Lumen Reedmice are home for games 1, 3, and 5. A fixed Lash drill on that
# seed finishes 23rd and does not reach the final.
const SWEEP_SEED_23 := 557
# Twenty-four-club season. Seed 493 drills the lowest stat, finishes 1st, and
# beats Saltwharf Gulls: Lumen Reedmice 4, Saltwharf Gulls 3; then Saltwharf
# Gulls 5, Lumen Reedmice 6. The series is 2 wins to 0 wins. Lumen Reedmice
# are home for game 1. Saltwharf Gulls are home for game 2. A fixed Lash drill
# on that seed finishes 24th and does not reach the final.
const SWEEP_SEED_24 := 493
# Twenty-five-club season. Seed 417 drills the lowest stat, finishes 1st, and
# beats Saltwharf Gulls. From Lumen Reedmice's side the games are 9-5, 5-5,
# 6-8, 6-6, 3-3, and 9-3. Ties are not wins. The series is 2 wins to 1 win.
# Lumen Reedmice are home for games 1, 3, and 5. Saltwharf Gulls are home for
# games 2, 4, and 6. A fixed Lash drill on that seed finishes 25th and does
# not reach the final.
const SWEEP_SEED_25 := 417
# Twenty-six-club season. Seed 417 also finishes 1st, wins its series, and
# leaves a fixed Lash drill 26th, but 417 is already locked to the
# twenty-five-club circle. The next higher seed is 677. It drills the lowest
# stat, finishes 1st, and beats Brinefen Curlews. From Lumen Reedmice's side
# the games are 7-6, 1-4, and 3-2. The series is 2 wins to 1 win. Lumen
# Reedmice are home for games 1 and 3. Brinefen Curlews are home for game 2.
# A fixed Lash drill on that seed finishes 26th and does not reach the final.
const SWEEP_SEED_26 := 677
# Twenty-seven-club season. Seed 677 stays locked to the twenty-six-club
# circle. The next seed is 771. It drills the lowest stat, finishes 1st, and
# beats Pellfen Terns. From Lumen Reedmice's side the games are 4-3, 6-6, and
# 7-3. The tie is not a win. The series is 2 wins to 0 wins. Lumen Reedmice
# are home for games 1 and 3. Pellfen Terns are home for game 2. A fixed Lash
# drill on that seed finishes 27th and does not reach the final.
const SWEEP_SEED_27 := 771
# Twenty-eight-club season. Seed 771 stays locked to the twenty-seven-club
# circle. The next seed is 788. It drills the lowest stat, finishes 1st, and
# beats Pellfen Terns. From Lumen Reedmice's side the games are 3-2, 3-4, and
# 6-5. The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and
# 3. Pellfen Terns are home for game 2. A fixed Lash drill on that seed
# finishes 28th and does not reach the final.
const SWEEP_SEED_28 := 788
# Twenty-nine-club season. Seed 788 stays locked to the twenty-eight-club
# circle. The next seed is 881. It drills the lowest stat, finishes 1st, and
# beats Quayfen Knots. From Lumen Reedmice's side the games are 8-7, 4-7, and
# 6-5. The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and
# 3. Quayfen Knots are home for game 2. A fixed Lash drill on that seed
# finishes 29th and does not reach the final.
const SWEEP_SEED_29 := 881
# Thirty-club season. Seeds 881, 788, and 771 stay locked to their circles.
# The next seed is 2267. It drills the lowest stat, finishes 1st, and beats
# Southfen Coots. From Lumen Reedmice's side the games are 6-3, 2-3, and 6-5.
# The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and 3.
# Southfen Coots are home for game 2. A fixed Lash drill on that seed finishes
# 30th and does not reach the final.
const SWEEP_SEED_30 := 2267
# Thirty-one-club season. Seeds 2267, 881, 788, and 771 stay locked to their
# circles. The next seed is 3335. It drills the lowest stat, finishes 1st, and
# beats Southfen Coots. From Lumen Reedmice's side the games are 2-4, 5-4, and
# 9-7. The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and 3.
# Southfen Coots are home for game 2. A fixed Lash drill on that seed finishes
# 31st and does not reach the final.
const SWEEP_SEED_31 := 3335
# Thirty-two-club season. Seeds 3335, 2267, 881, 788, and 771 stay locked to
# their circles. The next seed is 21505. It drills the lowest stat, finishes
# 1st, and beats Southfen Coots. From Lumen Reedmice's side the games are
# 0-5, 8-4, and 8-4.
# The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and 3.
# Southfen Coots are home for game 2. A fixed Lash drill on that seed finishes
# 32nd and does not reach the final.
const SWEEP_SEED_32 := 21505
# Thirty-three-club season. Seeds 21505, 3335, 2267, 881, 788, and 771 stay
# locked to their circles. The next seed is 21807. It drills the lowest stat,
# finishes 1st, and beats Tidewharf Whimbrels. From Lumen Reedmice's side the
# games are 4-3 and 6-1. The series is 2 wins to 0 wins. Lumen Reedmice are
# home for game 1. Tidewharf Whimbrels are home for game 2. A fixed Lash drill
# on that seed finishes 33rd and does not reach the final.
const SWEEP_SEED_33 := 21807
# Thirty-four-club season. Seeds 21807, 21505, 3335, 2267, 881, and 771 stay
# locked to their circles. The next seed is 22213. It drills the lowest stat,
# finishes 1st, and beats Siltfen Sandpipers. From Lumen Reedmice's side the
# games are 2-5, 6-5, and 8-6. The series is 2 wins to 1 win. Lumen Reedmice
# are home for games 1 and 3. Siltfen Sandpipers are home for game 2. A fixed
# Lash drill on that seed finishes 34th and does not reach the final.
const SWEEP_SEED_34 := 22213
# Thirty-five-club season. Seeds 22213, 21807, 21505, 3335, 2267, and 771 stay
# locked to their circles. The next seed is 22478. It drills the lowest stat,
# finishes 1st, and beats Quayfen Knots. From Lumen Reedmice's side the games
# are 6-5 and 6-5. The series is 2 wins to 0 wins. Lumen Reedmice are home
# for game 1. Quayfen Knots are home for game 2. A fixed Lash drill on that
# seed finishes 35th and does not reach the final.
const SWEEP_SEED_35 := 22478
# Thirty-six-club season. Seeds 22478, 22213, 21807, 21505, 3335, and 771 stay
# locked to their circles. The next seed is 22590. It drills the lowest stat,
# finishes 1st, and beats Ashwharf Swifts. From Lumen Reedmice's side the
# games are 5-4, 7-7, and 7-6. The tie is not a win. The series is 2 wins to
# 0 wins. Lumen Reedmice are home for games 1 and 3. Ashwharf Swifts are home
# for game 2. A fixed Lash drill on that seed finishes 36th and does not reach
# the final.
const SWEEP_SEED_36 := 22590
# Thirty-seven-club season. Seeds 22590, 22478, 22213, 21807, 21505, and 771 stay
# locked to their circles. The next seed is 22953. It drills the lowest stat,
# finishes 1st, and beats Marrowfen Owls. From Lumen Reedmice's side the games
# are 1-3, 8-5, and 6-5. The first game is a loss. The series is 2 wins to 1
# win. Lumen Reedmice are home for games 1 and 3. Marrowfen Owls are home for
# game 2. A fixed Lash drill on that seed finishes 37th and does not reach
# the final.
const SWEEP_SEED_37 := 22953
# Thirty-eight-club season. Seeds 22953, 22590, 22478, 22213, 21807, and 771 stay
# locked to their circles. The next seed is 23161. It drills the lowest stat,
# finishes 1st, and beats Reedfen Larks. From Lumen Reedmice's side the games
# are 3-5, 7-5, and 7-5. The first game is a loss. The series is 2 wins to 1
# win. Lumen Reedmice are home for games 1 and 3. Reedfen Larks are home for
# game 2. A fixed Lash drill on that seed finishes 38th and does not reach
# the final.
const SWEEP_SEED_38 := 23161
# Thirty-nine-club season. Seeds 23161, 22953, 22590, 22213, 21807, and 771 stay
# locked to their circles. The next seed is 23200. It drills the lowest stat,
# finishes 1st, and beats Brinewharf Avocets. From Lumen Reedmice's side the
# games are 7-6 and 6-3. The series is 2 wins to 0 wins. Lumen Reedmice are
# home for game 1. Brinewharf Avocets are home for game 2. A fixed Lash drill
# on that seed finishes 39th and does not reach the final.
const SWEEP_SEED_39 := 23200
# Forty-club season. Seeds 23200, 23161, 22953, 22590, 22213, and 771 stay
# locked to their circles. The next seed is 23756. It drills the lowest stat,
# finishes 1st, and beats Heathfen Tattlers. From Lumen Reedmice's side the
# games are 7-6 and 8-4. The series is 2 wins to 0 wins. Lumen Reedmice are
# home for game 1. Heathfen Tattlers are home for game 2. A fixed Lash drill
# on that seed finishes 40th and does not reach the final.
const SWEEP_SEED_40 := 23756
# Forty-one-club season. Seeds 23756, 23200, 23161, 22953, 22590, and 22213 stay
# locked to their circles. The next seed is 24788. It drills the lowest stat,
# finishes 1st, and beats Tidewharf Whimbrels. From Lumen Reedmice's side the
# games are 3-6, 7-6, and 9-3. The series is 2 wins to 1 win. Lumen Reedmice
# are home for games 1 and 3. Tidewharf Whimbrels are home for game 2. A fixed
# Lash drill on that seed finishes 41st and does not reach the final.
const SWEEP_SEED_41 := 24788
# Forty-two-club season. Seeds 24788, 23756, 23200, 23161, 22953, and 22590 stay
# locked to their circles. The next seed is 26009. It drills the lowest stat,
# finishes 1st, and beats Saltwharf Gulls. From Lumen Reedmice's side the
# games are 5-5, 8-7, 4-5, and 9-6. The tie is not a win. The series is 2
# wins to 1 win. Lumen Reedmice are home for games 1 and 3. Saltwharf Gulls
# are home for games 2 and 4. A fixed Lash drill on that seed finishes 42nd
# and does not reach the final.
const SWEEP_SEED_42 := 26009
# Forty-three-club season. Seeds 26009, 24788, 23756, 23200, 23161, and 22953 stay
# locked to their circles. The next seed is 26503. It drills the lowest stat,
# finishes 1st, and beats Millfen Ruffs. From Lumen Reedmice's side the games
# are 6-5, 3-7, 5-5, and 6-4. The tie is not a win. The series is 2 wins to 1
# win. Lumen Reedmice are home for games 1 and 3. Millfen Ruffs are home for
# games 2 and 4. A fixed Lash drill on that seed finishes 43rd and does not
# reach the final.
const SWEEP_SEED_43 := 26503
# Forty-four-club season. Seeds 26503, 26009, 24788, 23756, 23200, and 23161 stay
# locked to their circles. The next seed is 26641. It drills the lowest stat,
# finishes 1st, and beats Lockfen Snipes. From Lumen Reedmice's side the games
# are 3-5, 5-2, and 7-6. The series is 2 wins to 1 win. Lumen Reedmice are home
# for games 1 and 3. Lockfen Snipes are home for game 2. A fixed Lash drill on
# that seed finishes 44th and does not reach the final.
const SWEEP_SEED_44 := 26641
# Forty-five-club season. Seeds 26641, 26503, 26009, 24788, 23756, 23200, and 23161 stay
# locked to their circles. The next seed is 26879. It drills the lowest stat,
# finishes 1st, and beats Pellfen Terns. From Lumen Reedmice's side the games
# are 3-2 and 10-7. The series is 2 wins to 0. Lumen Reedmice are home for
# game 1. Pellfen Terns are home for game 2. A fixed Lash drill on that seed
# finishes 45th and does not reach the final.
const SWEEP_SEED_45 := 26879
const SWEEP_SEED_46 := 29087
# Forty-seven-club season. Seeds 29087, 26879, 26641, and 26503 stay locked
# to their circles. The next seed is 29894. It drills the lowest stat,
# finishes 1st, and beats Dykefen Pratincoles. From Lumen Reedmice's side the
# games are 1-8, 8-5, and 7-6. The series is 2 wins to 1 win. Lumen Reedmice
# are home for games 1 and 3. Dykefen Pratincoles are home for game 2. A fixed
# Lash drill on that seed finishes 47th and does not reach the final.
const SWEEP_SEED_47 := 29894
# Forty-eight-club season. Seeds 29894, 29087, 26879, 26641, and 26503 stay
# locked to their circles. The next seed is 30558. It drills the lowest stat,
# finishes 1st, and beats Brinewharf Avocets. From Lumen Reedmice's side the
# games are 6-4, 2-2, 5-5, and 8-7. The ties are not wins. The series is 2
# wins to 0. Lumen Reedmice are home for games 1 and 3. Brinewharf Avocets
# are home for games 2 and 4. A fixed Lash drill on that seed finishes 48th
# and does not reach the final.
const SWEEP_SEED_48 := 30558
# Forty-nine-club season. Seeds 30558, 29894, 29087, 26879, 26641, and 26503
# stay locked to their circles. The next seed is 31533. It drills the lowest
# stat, finishes 1st, and beats Creekwharf Willets. From Lumen Reedmice's side
# the games are 8-4, 3-3, and 5-4. The tie is not a win. The series is 2 wins
# to 0. Lumen Reedmice are home for games 1 and 3. Creekwharf Willets are home
# for game 2. A fixed Lash drill on that seed finishes 49th and does not reach
# the final.
const SWEEP_SEED_49 := 31533
const SWEEP_SEED_50 := 33539
# Fifty-one-club season. Seed 33539 stays locked to the fifty-club circle.
# The next seed is 34561. It drills the lowest stat, finishes 1st, and beats
# Wickfen Dunlins. From Lumen Reedmice's side the games are 3-6, 10-6, and
# 7-5. The series is 2 wins to 1 win. Lumen Reedmice are home for games 1 and
# 3. Wickfen Dunlins are home for game 2. A fixed Lash drill on that seed
# finishes 51st and does not reach the final.
const SWEEP_SEED_51 := 34561
# Fifty-two-club season. Seed 34561 stays locked to the fifty-one-club circle.
# The next seed is 36327. It drills the lowest stat, finishes 1st, and beats
# Sedgefen Dotterels. From Lumen Reedmice's side the games are 8-3 and 8-5.
# The series is 2 wins to 0 wins. Lumen Reedmice are home for game 1.
# Sedgefen Dotterels are home for game 2. A fixed Lash drill on that seed
# finishes 52nd and does not reach the final.
const SWEEP_SEED_52 := 36327
# Fifty-three-club season. Seed 36327 stays locked to the fifty-two-club circle.
# The next seed is 36691. It drills the lowest stat, finishes 1st, and beats
# Lockfen Snipes. From Lumen Reedmice's side the games are 3-7, 1-1, 4-4,
# 7-4, and 3-2. The series is 2 wins to 1 win. Lumen Reedmice are home for
# games 1, 3, and 5. Lockfen Snipes are home for games 2 and 4. A fixed Lash
# drill on that seed finishes 53rd and does not reach the final.
const SWEEP_SEED_53 := 36691
# Fifty-four-club season. Seed 36691 stays locked to the fifty-three-club circle.
# The next seed is 38001. It drills the lowest stat, finishes 1st, and beats
# Bogfen Yellowlegs. From Lumen Reedmice's side the games are 8-1 and 6-3.
# The series is 2 wins to 0 wins. Lumen Reedmice are home for game 1.
# Bogfen Yellowlegs are home for game 2. A fixed Lash drill on that seed
# finishes 54th and does not reach the final.
const SWEEP_SEED_54 := 38001
# Fifty-five-club season. Seed 38001 stays locked to the fifty-four-club circle.
# The next seed is 39628. It drills the lowest stat, finishes 1st, and beats
# Heathfen Tattlers. From Lumen Reedmice's side the games are 3-2 and 7-5.
# The series is 2 wins to 0 wins. Lumen Reedmice are home for game 1.
# Heathfen Tattlers are home for game 2. A fixed Lash drill on that seed
# finishes 55th and does not reach the final.
const SWEEP_SEED_55 := 39628
# Fifty-six-club season. Seed 39628 stays locked to the fifty-five-club circle.
# The next seed is 41678. It drills the lowest stat, finishes 1st, and beats
# Brinewharf Avocets. From Lumen Reedmice's side the games are 3-1, 6-6, and
# 7-4. Ties are not wins. The series is 2 wins to 0 wins. Lumen Reedmice are
# home for games 1 and 3. Brinewharf Avocets are home for game 2. A fixed
# Lash drill on that seed finishes 56th and does not reach the final.
const SWEEP_SEED_56 := 41678
const THIRD_SEED := 63
const MISS_SEED := 16067
const TIE_SEED := 77
const LOSS_SEED := 562

var _failures: Array = []


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	_failures = []
	Sport.use_season(20)
	_test_names()
	_test_round_robin()
	_test_table_order()
	_test_determinism()
	_test_scripted_series()
	_test_fairness_and_cap()
	await _test_game_flow()
	Sport.use_season(21)
	_test_twenty_one_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_one()
	Sport.use_season(22)
	_test_twenty_two_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_two()
	Sport.use_season(23)
	_test_twenty_three_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_three()
	Sport.use_season(24)
	_test_twenty_four_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_four()
	Sport.use_season(25)
	_test_twenty_five_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_five()
	Sport.use_season(26)
	_test_twenty_six_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_six()
	Sport.use_season(27)
	_test_twenty_seven_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_seven()
	Sport.use_season(28)
	_test_twenty_eight_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_eight()
	Sport.use_season(29)
	_test_twenty_nine_club()
	_test_fairness_and_cap()
	await _test_game_flow_twenty_nine()
	Sport.use_season(30)
	_test_thirty_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty()
	Sport.use_season(31)
	_test_thirty_one_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_one()
	Sport.use_season(32)
	_test_thirty_two_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_two()
	Sport.use_season(33)
	_test_thirty_three_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_three()
	Sport.use_season(34)
	_test_thirty_four_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_four()
	Sport.use_season(35)
	_test_thirty_five_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_five()
	Sport.use_season(36)
	_test_thirty_six_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_six()
	Sport.use_season(37)
	_test_thirty_seven_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_seven()
	Sport.use_season(38)
	_test_thirty_eight_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_eight()
	Sport.use_season(39)
	_test_thirty_nine_club()
	_test_fairness_and_cap()
	await _test_game_flow_thirty_nine()
	Sport.use_season(40)
	_test_forty_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty()
	Sport.use_season(41)
	_test_forty_one_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_one()
	Sport.use_season(42)
	_test_forty_two_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_two()
	Sport.use_season(43)
	_test_forty_three_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_three()
	Sport.use_season(44)
	_test_forty_four_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_four()
	Sport.use_season(45)
	_test_forty_five_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_five()
	Sport.use_season(46)
	_test_forty_six_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_six()
	Sport.use_season(47)
	_test_forty_seven_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_seven()
	Sport.use_season(48)
	_test_forty_eight_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_eight()
	Sport.use_season(49)
	_test_forty_nine_club()
	_test_fairness_and_cap()
	await _test_game_flow_forty_nine()
	Sport.use_season(50)
	_test_fifty_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty()
	Sport.use_season(51)
	_test_fifty_one_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_one()
	Sport.use_season(52)
	_test_fifty_two_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_two()
	Sport.use_season(53)
	_test_fifty_three_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_three()
	Sport.use_season(54)
	_test_fifty_four_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_four()
	Sport.use_season(55)
	_test_fifty_five_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_five()
	Sport.use_season(56)
	_test_fifty_six_club()
	_test_fairness_and_cap()
	await _test_game_flow_fifty_six()
	if _failures.is_empty():
		print("ALL TESTS PASSED")
		quit(0)
	else:
		printerr("FAILED %d check(s)" % _failures.size())
		for msg in _failures:
			printerr(" - " + str(msg))
		quit(1)


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
		printerr("FAIL: " + message)


func _key(code: Key) -> InputEventKey:
	var event := InputEventKey.new()
	event.pressed = true
	event.echo = false
	event.keycode = code
	return event


func _lineup_of(roster: Array, indices: Array) -> Array:
	return Sport.lineup_players(roster, indices)


func _test_names() -> void:
	print("TEST names")
	_check(Sport.SYLLABLES.size() >= 8, "syllable list is too small")
	var seen := {}
	for syllable in Sport.SYLLABLES:
		var text := str(syllable)
		_check(text == text.to_lower(), "syllable is not lowercase: " + text)
		_check(text.length() == 3, "syllable is not 3 letters: " + text)
		_check(not seen.has(text), "duplicate syllable: " + text)
		seen[text] = true
		_check(text.find("c") < 0, "syllable contains c: " + text)
	var blocked := [
		"fuck", "shit", "cunt", "nigg", "fag", "rape", "porn", "sex", "ass", "tit",
		"cum", "dick", "cock", "pussy", "slut", "nazi", "kike", "spic", "chink",
		"whore", "damn", "hell", "piss", "crap", "anus", "anal", "penis", "vagina",
		"dyke", "twat", "wank", "homo", "kill", "hate", "hitler", "stalin", "bitch",
	]
	var athletes := [
		"jordan", "bryant", "mantle", "gehrig", "ripken", "rivera", "suzuki", "pujols",
		"harper", "lindor", "altuve", "freeman", "stanton", "shohei", "mickey", "willie",
		"jackie", "clemens", "maddux", "trout", "bonds", "ohtani", "messi",
	]
	for a in Sport.SYLLABLES:
		for b in Sport.SYLLABLES:
			var word: String = str(a) + str(b)
			for bad in blocked:
				_check(word.find(bad) < 0, "syllable join '%s' contains '%s'" % [word, bad])
			for athlete in athletes:
				_check(word != athlete, "syllable join matches athlete token " + athlete)
	var generated := 0
	for seed in 40:
		var clubs: Dictionary = Sport.create_clubs(seed)
		_check((clubs["rosters"] as Array).size() == Sport.CLUB_COUNT, "create_clubs dropped a club")
		for roster in clubs["rosters"]:
			for player in roster:
				var full_name := str(player["player_name"])
				_check(Sport.is_generated_name(full_name), "name is not a syllable join: " + full_name)
				generated += 1
	_check(generated == 40 * Sport.ROSTER_SIZE * Sport.CLUB_COUNT, "unexpected generated name count")
	_check(not Sport.is_generated_name("John Smith"), "plain name was accepted")
	_check(not Sport.is_generated_name("Bridax"), "one-word name was accepted")
	_check(not Sport.is_generated_name("Bridax Fexnel Extra"), "three-word name was accepted")


func _same_players(left: Array, right: Array) -> bool:
	if left.size() != right.size():
		return false
	for i in left.size():
		if str(left[i]["player_name"]) != str(right[i]["player_name"]):
			return false
		for key in Sport.STATS:
			if Sport.get_stat(left[i], key) != Sport.get_stat(right[i], key):
				return false
	return true


func _stat_order(roster: Array) -> String:
	var bag: Array = []
	for player in roster:
		var bits: Array = []
		for key in Sport.STATS:
			bits.append(str(Sport.get_stat(player, key)))
		bag.append("-".join(bits))
	return ",".join(bag)


func _stat_bag(roster: Array) -> String:
	var bag: Array = []
	for player in roster:
		var bits: Array = []
		for key in Sport.STATS:
			bits.append(str(Sport.get_stat(player, key)))
		bag.append("-".join(bits))
	bag.sort()
	return ",".join(bag)


func _sum_stat(roster: Array, key: String) -> int:
	var total := 0
	for player in roster:
		total += Sport.get_stat(player, key)
	return total


func _same_pair(card: Dictionary, pair: Array) -> bool:
	return int(card["home"]) == int(pair[0]) and int(card["away"]) == int(pair[1])


func _pair_key(card: Dictionary) -> String:
	var home := int(card["home"])
	var away := int(card["away"])
	return "%d-%d" % [mini(home, away), maxi(home, away)]


func _test_round_robin() -> void:
	print("TEST twenty clubs and thirty-eight-week schedule")
	_check(Sport.CLUB_COUNT == 20, "club count is not twenty")
	_check(Sport.CLUB_NAMES.size() == 20, "club list is not twenty clubs")
	_check(Sport.PLAYER_CLUB == "Lumen Reedmice", "player club drifted")
	_check(Sport.OPPONENT_CLUB == "Southspur Glass", "second club drifted")
	_check(Sport.THIRD_CLUB == "Pellwick Cinders", "third club drifted")
	_check(Sport.FOURTH_CLUB == "Marrowgate Herons", "fourth club drifted")
	_check(Sport.FIFTH_CLUB == "Saltmere Kites", "fifth club drifted")
	_check(Sport.SIXTH_CLUB == "Ashfen Moths", "sixth club drifted")
	_check(Sport.SEVENTH_CLUB == "Reedfen Larks", "seventh club drifted")
	_check(Sport.EIGHTH_CLUB == "Cinderwharf Pikes", "eighth club drifted")
	_check(Sport.NINTH_CLUB == "Saltwharf Gulls", "ninth club drifted")
	_check(Sport.TENTH_CLUB == "Marrowfen Owls", "tenth club drifted")
	_check(Sport.ELEVENTH_CLUB == "Ashwharf Swifts", "eleventh club drifted")
	_check(Sport.TWELFTH_CLUB == "Pellfen Terns", "twelfth club drifted")
	_check(Sport.THIRTEENTH_CLUB == "Southfen Coots", "thirteenth club drifted")
	_check(Sport.FOURTEENTH_CLUB == "Tidefen Grebes", "fourteenth club drifted")
	_check(Sport.FIFTEENTH_CLUB == "Brinefen Curlews", "fifteenth club drifted")
	_check(Sport.SIXTEENTH_CLUB == "Quayfen Knots", "sixteenth club drifted")
	_check(Sport.SEVENTEENTH_CLUB == "Millfen Ruffs", "seventeenth club drifted")
	_check(Sport.EIGHTEENTH_CLUB == "Wickfen Dunlins", "eighteenth club drifted")
	_check(Sport.NINETEENTH_CLUB == "Lockfen Snipes", "nineteenth club drifted")
	_check(Sport.TWENTIETH_CLUB == "Quaywharf Godwits", "twentieth club drifted")
	_check(Sport.PLAYER_INDEX == 0, "player index drifted")
	for club_index in Sport.CLUB_COUNT:
		_check(str(Sport.CLUB_NAMES[club_index]) != "", "a club name is blank")
	_check(str(Sport.CLUB_NAMES[18]) == Sport.NINETEENTH_CLUB, "Lockfen Snipes is missing from the club list")
	_check(str(Sport.CLUB_NAMES[19]) == Sport.TWENTIETH_CLUB, "Quaywharf Godwits is missing from the club list")
	_check(Sport.SERIES_WEEKS == 38, "series is not thirty-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 10, "a week does not hold ten matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 38, "a club does not play thirty-eight games")
	_check(Sport.FINAL_WINS_NEEDED == 2, "the final is not first to two wins")
	_check(Sport.WIN_POINTS == 2 and Sport.TIE_POINTS == 1, "points values drifted")
	_check(Sport.GOAL_TEXT == "Board goal: reach the final and win the series.", "goal text drifted")
	_check(Sport.FINAL_TEXT.contains("3rd through 20th"), "missing the final does not run through 20th")
	_check(not Sport.FINAL_TEXT.contains("19th"), "missing the final still stops at 19th")
	_check(Sport.FINAL_TIE_TEXT.contains("not a win for either side"), "tie rule is missing from the final text")
	_check(Sport.FINAL_TIE_TEXT.contains("series continues"), "the final text does not say how a tie continues")
	_check(Sport.FINAL_TEXT.contains("best-of-three"), "the final is not described as a best of three")
	_check(Sport.FINAL_TEXT.contains("game 1") and Sport.FINAL_TEXT.contains("game 3"), "home for game 1 and game 3 is missing")
	_check(Sport.SCHEDULE_TEXT.contains("double round-robin"), "schedule shape is not described")
	_check(Sport.SCHEDULE_TEXT.contains("ten matches"), "ten matches a week is not described")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(not Sport.SCHEDULE_TEXT.contains("nine matches"), "the schedule still says nine matches")
	_check(not Sport.SCHEDULE_TEXT.contains("eight matches"), "the schedule still says eight matches")
	_check(Sport.SEED_RULE.contains("by 20"), "the series seed is not divided by 20")
	_check(not Sport.SEED_RULE.contains("by 19"), "the series seed is still divided by 19")
	_check(Sport.SEED_RULE.contains("Lockfen Snipes"), "the seed rule omits Lockfen Snipes")
	_check(Sport.SEED_RULE.contains("Quaywharf Godwits"), "the seed rule omits Quaywharf Godwits")
	_check(Sport.SEED_RULE.contains("remainder 19"), "remainder 19 is missing from the seed rule")
	_check(Sport.TIE_RULE == "Ties in the table break by run difference, then by the existing series seed.", "tie rule text drifted")
	var appended_pairs: Array = Sport.outside_in(Sport.APPENDED_RING.duplicate())
	_check(appended_pairs.size() == 10, "the appended ring did not pair ten matches")
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 19, "the appended ring did not send Lumen Reedmice home to Quaywharf Godwits")
	_check(not (int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 11), "appending Quaywharf Godwits was treated as week 1")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "the appended ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_pairs: Array = Sport.outside_in(spun)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_pairs[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	for _turn in int(Sport.SERIES_WEEKS / 2):
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 190, "rotating every seat was a full round-robin")
	var pair_counts := {}
	var directed := {}
	var played_weeks: Array = []
	for _club in Sport.CLUB_COUNT:
		played_weeks.append(0)
	var player_weeks: Array = []
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 10, "week %d does not list ten matches" % (week_index + 1))
		_check(not cards[0].has("bye") and not cards[0].has("bye_club"), "week %d still stores a bye" % (week_index + 1))
		var seen := {}
		var player_on := false
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(home >= 0 and home < Sport.CLUB_COUNT and away >= 0 and away < Sport.CLUB_COUNT, "fixture index out of range")
			_check(str(card["home_club"]) == str(Sport.CLUB_NAMES[home]), "home club name drifted")
			_check(str(card["away_club"]) == str(Sport.CLUB_NAMES[away]), "away club name drifted")
			seen[home] = true
			seen[away] = true
			if home == Sport.PLAYER_INDEX or away == Sport.PLAYER_INDEX:
				player_on = true
			played_weeks[home] = int(played_weeks[home]) + 1
			played_weeks[away] = int(played_weeks[away]) + 1
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
		_check(seen.size() == Sport.CLUB_COUNT, "week %d does not play all twenty clubs" % (week_index + 1))
		if player_on:
			player_weeks.append(week_index + 1)
	for count in played_weeks:
		_check(int(count) == Sport.GAMES_EACH, "a club does not play thirty-eight games")
	_check(player_weeks.has(1), "Lumen Reedmice do not play week 1")
	_check(player_weeks.has(2), "Lumen Reedmice do not play week 2")
	_check(player_weeks.size() == Sport.GAMES_EACH, "Lumen Reedmice do not play thirty-eight games")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			_check(directed.has("%d>%d" % [a, b]) and directed.has("%d>%d" % [b, a]), "pair %s did not swap home" % pair_name)
			pair_total += 1
	_check(pair_total == 190, "the twentieth club is missing from the pair list")
	_check(int(pair_counts.get("0-19", 0)) == 2, "Quaywharf Godwits does not meet Lumen Reedmice home and away")
	_check(int(pair_counts.get("0-18", 0)) == 2, "Lockfen Snipes does not meet Lumen Reedmice home and away")
	_check(opening.size() == 10, "week 1 does not list ten matches")
	_check(str(opening[0]["home_club"]) == Sport.PLAYER_CLUB and str(opening[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 1 does not list Lumen Reedmice at home to Pellfen Terns")
	_check(str(opening[1]["home_club"]) == Sport.OPPONENT_CLUB and str(opening[1]["away_club"]) == Sport.ELEVENTH_CLUB, "week 1 is missing Southspur Glass against Ashwharf Swifts")
	_check(str(opening[2]["home_club"]) == Sport.THIRD_CLUB and str(opening[2]["away_club"]) == Sport.TENTH_CLUB, "week 1 is missing Pellwick Cinders against Marrowfen Owls")
	_check(str(opening[3]["home_club"]) == Sport.FOURTH_CLUB and str(opening[3]["away_club"]) == Sport.NINTH_CLUB, "week 1 is missing Marrowgate Herons against Saltwharf Gulls")
	_check(str(opening[4]["home_club"]) == Sport.FIFTH_CLUB and str(opening[4]["away_club"]) == Sport.EIGHTH_CLUB, "week 1 is missing Saltmere Kites against Cinderwharf Pikes")
	_check(str(opening[5]["home_club"]) == Sport.SIXTH_CLUB and str(opening[5]["away_club"]) == Sport.SEVENTH_CLUB, "week 1 is missing Ashfen Moths against Reedfen Larks")
	_check(str(opening[6]["home_club"]) == Sport.THIRTEENTH_CLUB and str(opening[6]["away_club"]) == Sport.FOURTEENTH_CLUB, "week 1 does not list Southfen Coots at home to Tidefen Grebes")
	_check(str(opening[7]["home_club"]) == Sport.FIFTEENTH_CLUB and str(opening[7]["away_club"]) == Sport.SIXTEENTH_CLUB, "week 1 does not list Brinefen Curlews at home to Quayfen Knots")
	_check(str(opening[8]["home_club"]) == Sport.SEVENTEENTH_CLUB and str(opening[8]["away_club"]) == Sport.EIGHTEENTH_CLUB, "week 1 does not list Millfen Ruffs at home to Wickfen Dunlins")
	_check(str(opening[9]["home_club"]) == Sport.NINETEENTH_CLUB and str(opening[9]["away_club"]) == Sport.TWENTIETH_CLUB, "week 1 does not list Lockfen Snipes at home to Quaywharf Godwits")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not open with Southspur Glass against Pellfen Terns")
	_check(str(second[1]["home_club"]) == Sport.THIRD_CLUB and str(second[1]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	var ring: Array = Sport.RING.duplicate()
	_check(ring.size() == Sport.CLUB_COUNT, "the ring is not the twenty clubs")
	_check(_same_indexes(ring, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11]), "the ring drifted")
	var half := int(Sport.SERIES_WEEKS / 2)
	for week_index in half:
		var early: Array = Sport.week_fixtures(week_index)
		var late: Array = Sport.week_fixtures(week_index + half)
		_check(early.size() == 10 and late.size() == 10, "a half week dropped a match")
		for slot in 10:
			_check(int(early[slot]["home"]) == int(ring[slot]), "week %d is not paired from the outside in" % (week_index + 1))
			_check(int(early[slot]["away"]) == int(ring[19 - slot]), "week %d away side is not outside in" % (week_index + 1))
			_check(int(late[slot]["home"]) == int(early[slot]["away"]), "second half did not reverse home")
			_check(int(late[slot]["away"]) == int(early[slot]["home"]), "second half did not reverse away")
		Sport.rotate_ring(ring)
	var first_half := {}
	for week_index in half:
		for card in Sport.week_fixtures(week_index):
			var pair_name := _pair_key(card)
			first_half[pair_name] = int(first_half.get(pair_name, 0)) + 1
	_check(first_half.size() == 190, "weeks 1-19 are not a full round-robin")
	for pair_name in first_half:
		_check(int(first_half[pair_name]) == 1, "weeks 1-19 repeat a pair")
	var dealt := Sport.create_clubs(42)
	var bag := _stat_bag(dealt["rosters"][0])
	for club_index in Sport.CLUB_COUNT:
		_check(bag == _stat_bag(dealt["rosters"][club_index]), "club %d was not dealt the same stat lines" % club_index)
	var kept := {
		0: "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		11: "15-9-11-11-9-10,15-11-11-15-12-15,9-13-13-10-10-15,9-15-9-13-9-14,14-9-10-14-13-15,9-9-9-10-12-11",
		12: "9-15-9-13-9-14,9-9-9-10-12-11,9-13-13-10-10-15,15-11-11-15-12-15,15-9-11-11-9-10,14-9-10-14-13-15",
		15: "9-9-9-10-12-11,15-11-11-15-12-15,9-13-13-10-10-15,9-15-9-13-9-14,15-9-11-11-9-10,14-9-10-14-13-15",
		16: "14-9-10-14-13-15,9-13-13-10-10-15,15-11-11-15-12-15,9-9-9-10-12-11,15-9-11-11-9-10,9-15-9-13-9-14",
		17: "9-13-13-10-10-15,14-9-10-14-13-15,9-15-9-13-9-14,15-11-11-15-12-15,15-9-11-11-9-10,9-9-9-10-12-11",
		18: "15-11-11-15-12-15,14-9-10-14-13-15,9-15-9-13-9-14,9-9-9-10-12-11,9-13-13-10-10-15,15-9-11-11-9-10",
		19: "14-9-10-14-13-15,9-15-9-13-9-14,15-9-11-11-9-10,9-9-9-10-12-11,15-11-11-15-12-15,9-13-13-10-10-15",
	}
	for club_index in kept:
		_check(_stat_order(dealt["rosters"][club_index]) == str(kept[club_index]), "club %d did not keep its stat lines" % club_index)
	var tied := Sport.empty_table()
	Sport.apply_result_to_table(tied, 0, 1, 3, 1)
	Sport.apply_result_to_table(tied, 2, 3, 2, 0)
	_check(int(tied[0]["points"]) == 2 and int(tied[2]["points"]) == 2, "a win did not award 2 points")
	_check(not Sport.goal_reached(tied), "an equal points-per-game met the rate rule")
	Sport.apply_result_to_table(tied, 0, 2, 4, 0)
	_check(Sport.goal_reached(tied), "a better points-per-game missed the rate rule")
	var tie_rows := Sport.empty_table()
	Sport.apply_result_to_table(tie_rows, 0, 1, 2, 2)
	_check(int(tie_rows[0]["points"]) == 1 and int(tie_rows[1]["points"]) == 1, "a tie did not award 1 point to each club")
	var sides: Array = Sport.final_home_away(0, 3, 0)
	_check(int(sides[0]) == 0 and int(sides[1]) == 3, "game 1 did not give home to the club ahead")
	sides = Sport.final_home_away(0, 3, 1)
	_check(int(sides[0]) == 3 and int(sides[1]) == 0, "game 2 did not alternate home")
	sides = Sport.final_home_away(0, 3, 2)
	_check(int(sides[0]) == 0 and int(sides[1]) == 3, "game 3 did not return home to the club ahead")
	sides = Sport.final_home_away(0, 3, 3)
	_check(int(sides[0]) == 3 and int(sides[1]) == 0, "a later even game did not alternate home")


func _ordered_indexes(rows: Array) -> Array:
	var ordered: Array = Sport.sorted_table(rows)
	var indexes: Array = []
	for row in ordered:
		indexes.append(int(row["index"]))
	return indexes


func _fill_rate(row: Dictionary, points: int, played_games: int, run_diff: int) -> void:
	row["points"] = points
	row["played"] = played_games
	row["run_diff"] = run_diff


func _same_indexes(left: Array, right: Array) -> bool:
	if left.size() != right.size():
		return false
	for i in left.size():
		if int(left[i]) != int(right[i]):
			return false
	return true


func _test_table_order() -> void:
	print("TEST table tie break")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(1) == 1, "seed 1 did not start with Southspur Glass")
	_check(Sport.seed_start(2) == 2, "seed 2 did not start with Pellwick Cinders")
	_check(Sport.seed_start(3) == 3, "seed 3 did not start with Marrowgate Herons")
	_check(Sport.seed_start(4) == 4, "seed 4 did not start with Saltmere Kites")
	_check(Sport.seed_start(5) == 5, "seed 5 did not start with Ashfen Moths")
	_check(Sport.seed_start(6) == 6, "seed 6 did not start with Reedfen Larks")
	_check(Sport.seed_start(7) == 7, "seed 7 did not start with Cinderwharf Pikes")
	_check(Sport.seed_start(8) == 8, "seed 8 did not start with Saltwharf Gulls")
	_check(Sport.seed_start(9) == 9, "seed 9 did not start with Marrowfen Owls")
	_check(Sport.seed_start(10) == 10, "seed 10 did not start with Ashwharf Swifts")
	_check(Sport.seed_start(11) == 11, "seed 11 did not start with Pellfen Terns")
	_check(Sport.seed_start(12) == 12, "seed 12 did not start with Southfen Coots")
	_check(Sport.seed_start(13) == 13, "seed 13 did not start with Tidefen Grebes")
	_check(Sport.seed_start(14) == 14, "seed 14 did not start with Brinefen Curlews")
	_check(Sport.seed_start(15) == 15, "seed 15 did not start with Quayfen Knots")
	_check(Sport.seed_start(16) == 16, "seed 16 did not start with Millfen Ruffs")
	_check(Sport.seed_start(17) == 17, "seed 17 did not start with Wickfen Dunlins")
	_check(Sport.seed_start(18) == 18, "seed 18 did not start with Lockfen Snipes")
	_check(Sport.seed_start(19) == 19, "seed 19 did not start with Quaywharf Godwits")
	_check(Sport.seed_start(20) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 19, "a negative series seed broke the remainder")
	_check(
		Sport.seed_order_names(5) == "Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots, Millfen Ruffs, Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites",
		"seed order names drifted"
	)
	_check(
		Sport.seed_order_names(14) == "Brinefen Curlews, Quayfen Knots, Millfen Ruffs, Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes",
		"Brinefen Curlews did not lead the seed order"
	)
	_check(
		Sport.seed_order_names(15) == "Quayfen Knots, Millfen Ruffs, Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews",
		"Quayfen Knots did not lead the seed order"
	)
	_check(
		Sport.seed_order_names(16) == "Millfen Ruffs, Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots",
		"Millfen Ruffs did not lead the seed order"
	)
	_check(
		Sport.seed_order_names(17) == "Wickfen Dunlins, Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots, Millfen Ruffs",
		"Wickfen Dunlins did not lead the seed order"
	)
	_check(
		Sport.seed_order_names(18) == "Lockfen Snipes, Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots, Millfen Ruffs, Wickfen Dunlins",
		"Lockfen Snipes did not lead the seed order"
	)
	_check(
		Sport.seed_order_names(19) == "Quaywharf Godwits, Lumen Reedmice, Southspur Glass, Pellwick Cinders, Marrowgate Herons, Saltmere Kites, Ashfen Moths, Reedfen Larks, Cinderwharf Pikes, Saltwharf Gulls, Marrowfen Owls, Ashwharf Swifts, Pellfen Terns, Southfen Coots, Tidefen Grebes, Brinefen Curlews, Quayfen Knots, Millfen Ruffs, Wickfen Dunlins, Lockfen Snipes",
		"Quaywharf Godwits did not lead the seed order"
	)
	var rated := Sport.empty_table()
	_fill_rate(rated[0], 2, 1, 1)
	_fill_rate(rated[1], 4, 2, 9)
	_fill_rate(rated[2], 0, 2, 20)
	_fill_rate(rated[3], 1, 1, 0)
	_fill_rate(rated[4], 0, 1, -3)
	_fill_rate(rated[5], 1, 2, 4)
	_fill_rate(rated[6], 3, 2, 1)
	_fill_rate(rated[7], 1, 1, 8)
	_fill_rate(rated[8], 0, 1, -5)
	_fill_rate(rated[9], 0, 1, -6)
	_fill_rate(rated[10], 0, 1, -8)
	_fill_rate(rated[11], 0, 1, -9)
	_fill_rate(rated[12], 0, 1, -10)
	_fill_rate(rated[13], 0, 1, -11)
	_fill_rate(rated[14], 0, 1, -12)
	_fill_rate(rated[15], 0, 1, -13)
	_fill_rate(rated[16], 0, 1, -14)
	_fill_rate(rated[17], 0, 1, -15)
	_fill_rate(rated[18], 0, 1, -16)
	_fill_rate(rated[19], 0, 1, -17)
	_check(Sport.rate_compare(rated[0], rated[1]) == 0, "an equal rate ranked a club ahead")
	_check(not Sport.goal_reached(rated), "an equal points-per-game met the rate rule")
	_check(Sport.compare_rows(rated[1], rated[0]) > 0, "higher run difference did not break the tie")
	_check(Sport.compare_rows(rated[0], rated[3]) > 0, "a better rate lost to a worse rate")
	var rated_pair: Array = Sport.finalist_pair(rated)
	_check(int(rated_pair[0]) == 1 and int(rated_pair[1]) == 0, "finalists ignored rate then run difference")
	var seeded := Sport.empty_table()
	for row in seeded:
		_fill_rate(row, 4, 4, 0)
	Sport.apply_seed_ranks(seeded, 5)
	var seeded_order: Array = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 0, 1, 2, 3, 4]), "the series seed did not break a level table")
	Sport.apply_seed_ranks(seeded, 0)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]), "seed 0 order drifted")
	Sport.apply_seed_ranks(seeded, 4)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 0, 1, 2, 3]), "seed 4 order drifted")
	Sport.apply_seed_ranks(seeded, 9)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8]), "seed 9 order drifted")
	Sport.apply_seed_ranks(seeded, 14)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [14, 15, 16, 17, 18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]), "seed 14 order drifted")
	Sport.apply_seed_ranks(seeded, 15)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [15, 16, 17, 18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), "seed 15 order drifted")
	Sport.apply_seed_ranks(seeded, 16)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [16, 17, 18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]), "seed 16 order drifted")
	Sport.apply_seed_ranks(seeded, 17)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [17, 18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]), "seed 17 order drifted")
	Sport.apply_seed_ranks(seeded, 18)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [18, 19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]), "seed 18 order drifted")
	Sport.apply_seed_ranks(seeded, 19)
	seeded_order = _ordered_indexes(seeded)
	_check(_same_indexes(seeded_order, [19, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]), "seed 19 order drifted")


func _explanations(match_result: Dictionary) -> Array:
	var lines: Array = []
	for pa in match_result["plate_appearances"]:
		lines.append(str(pa["explanation"]))
	return lines


func _matches_in_slot_order(started: Dictionary) -> Array:
	var matches: Array = []
	for _slot in Sport.MATCHES_PER_WEEK:
		matches.append({})
	matches[int(started["slot"])] = started
	for raw_other in started["other_matches"]:
		var other: Dictionary = raw_other
		matches[int(other["slot"])] = other
	return matches


func _same_lines(left: Array, right: Array) -> bool:
	if left.size() != right.size():
		return false
	for i in left.size():
		if str(left[i]) != str(right[i]):
			return false
	return true


func _append_match(lines: Array, match_result: Dictionary) -> void:
	for pa in match_result["plate_appearances"]:
		lines.append(str(pa["explanation"]))


func _lowest_focus(roster: Array) -> String:
	return str(Sport.opponent_plan(roster, 0, 0)["training"])


func _script_focus(played, balance: bool) -> String:
	if balance:
		return _lowest_focus(played.player_roster)
	return FOCUS


func _collect_lines(series_seed: int, lineup: Array, balance: bool = false) -> Array:
	var played = SeriesScript.new(series_seed)
	var lines: Array = []
	for _week in Sport.SERIES_WEEKS:
		var started: Dictionary = played.begin_match(lineup, TACTIC, _script_focus(played, balance))
		for match_result in _matches_in_slot_order(started):
			_append_match(lines, match_result)
		played.commit_match()
	var guard := 0
	while played.reached_final() and not played.is_over() and guard < 8:
		var fin: Dictionary = played.begin_match(lineup, TACTIC, _script_focus(played, balance))
		_append_match(lines, fin)
		played.commit_match()
		guard += 1
	return lines


func _test_determinism() -> void:
	print("TEST determinism")
	var first_clubs := Sport.create_clubs(42)
	var second_clubs := Sport.create_clubs(42)
	_check((first_clubs["rosters"] as Array).size() == 20, "twentieth club roster is missing")
	for club_index in Sport.CLUB_COUNT:
		_check(
			_same_players(first_clubs["rosters"][club_index], second_clubs["rosters"][club_index]),
			"roster %d drifted" % club_index
		)
	var fixed_a := _play_fixed(Sport.create_clubs(42))
	var fixed_b := _play_fixed(Sport.create_clubs(42))
	_check(_same_lines(_explanations(fixed_a), _explanations(fixed_b)), "one match did not repeat its at-bats")
	_check(_explanations(fixed_a).size() == Sport.PAS_PER_MATCH, "plate appearance count is not 24")
	var regular_matches := Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK
	var sweep_a := _collect_lines(SWEEP_SEED, LINEUP, true)
	var sweep_b := _collect_lines(SWEEP_SEED, LINEUP, true)
	_check(sweep_a.size() == (regular_matches + 3) * Sport.PAS_PER_MATCH, "sweep at-bat count did not include every final game")
	_check(_same_lines(sweep_a, sweep_b), "the same seed and lineup did not repeat the at-bats, including the final")
	var third_a := _collect_lines(THIRD_SEED, LINEUP, true)
	var third_b := _collect_lines(THIRD_SEED, LINEUP, true)
	_check(third_a.size() == (regular_matches + 4) * Sport.PAS_PER_MATCH, "third-game at-bat count drifted")
	_check(_same_lines(third_a, third_b), "a series that reaches game 3 did not repeat its at-bats")
	var tie_a := _collect_lines(TIE_SEED, LINEUP, true)
	var tie_b := _collect_lines(TIE_SEED, LINEUP, true)
	_check(tie_a.size() == (regular_matches + 4) * Sport.PAS_PER_MATCH, "tied-final at-bat count drifted")
	_check(_same_lines(tie_a, tie_b), "a tied final game did not repeat its at-bats")
	var loss_a := _collect_lines(LOSS_SEED, LINEUP, true)
	var loss_b := _collect_lines(LOSS_SEED, LINEUP, true)
	_check(loss_a.size() == (regular_matches + 2) * Sport.PAS_PER_MATCH, "the lost series did not keep both final games")
	_check(_same_lines(loss_a, loss_b), "the extended final did not repeat its at-bats")
	var other_lineup := _collect_lines(SWEEP_SEED, ALT_LINEUP, true)
	var lineup_differs := sweep_a.size() != other_lineup.size()
	if not lineup_differs:
		for i in sweep_a.size():
			if str(sweep_a[i]) != str(other_lineup[i]):
				lineup_differs = true
				break
	_check(lineup_differs, "a different lineup repeated the same at-bats")
	var left_pair := _opening_pair(LINEUP, TACTIC)
	var right_pair := _opening_pair(ALT_LINEUP, "field")
	_check(not _same_lines(left_pair[0], right_pair[0]), "the player's match ignored the lineup")
	_check(_same_lines(left_pair[1], right_pair[1]), "the first other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[2], right_pair[2]), "the second other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[3], right_pair[3]), "the third other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[4], right_pair[4]), "the fourth other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[5], right_pair[5]), "the fifth other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[6], right_pair[6]), "the sixth other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[7], right_pair[7]), "the seventh other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[8], right_pair[8]), "the eighth other match changed when the player's lineup changed")
	_check(_same_lines(left_pair[9], right_pair[9]), "the ninth other match changed when the player's lineup changed")
	_check(left_pair[9].size() == Sport.PAS_PER_MATCH, "week 1 did not record the other nine matches")
	var week_a := _week_bundle(SWEEP_SEED, 2, LINEUP, TACTIC)
	var week_b := _week_bundle(SWEEP_SEED, 2, ALT_LINEUP, "field")
	_check(not _same_lines(week_a[0], week_b[0]), "week 3 ignored the lineup")
	_check(_others_same(week_a, week_b), "the other matches changed when the lineup changed")
	_check(week_a[1].size() == Sport.PAS_PER_MATCH and week_a[9].size() == Sport.PAS_PER_MATCH, "week 3 did not record the other nine matches")
	var second_week_a := _week_bundle(SWEEP_SEED, 1, LINEUP, TACTIC)
	var second_week_b := _week_bundle(SWEEP_SEED, 1, ALT_LINEUP, "field")
	_check(not _same_lines(second_week_a[0], second_week_b[0]), "week 2 ignored Lumen Reedmice's lineup")
	_check(_others_same(second_week_a, second_week_b), "week 2 changed another match when the lineup changed")
	var week_17_a := _week_bundle(SWEEP_SEED, 16, LINEUP, TACTIC)
	var week_17_b := _week_bundle(SWEEP_SEED, 16, ALT_LINEUP, "field")
	_check(not _same_lines(week_17_a[0], week_17_b[0]), "week 17 ignored Lumen Reedmice's lineup")
	_check(_others_same(week_17_a, week_17_b), "week 17 changed another match when the player's lineup changed")
	var week_19_a := _week_bundle(SWEEP_SEED, 18, LINEUP, TACTIC)
	var week_19_b := _week_bundle(SWEEP_SEED, 18, ALT_LINEUP, "field")
	_check(not _same_lines(week_19_a[0], week_19_b[0]), "week 19 ignored Lumen Reedmice's lineup")
	_check(_others_same(week_19_a, week_19_b), "week 19 changed another match when the player's lineup changed")
	var week_21_a := _week_bundle(SWEEP_SEED, 20, LINEUP, TACTIC)
	var week_21_b := _week_bundle(SWEEP_SEED, 20, ALT_LINEUP, "field")
	_check(not _same_lines(week_21_a[0], week_21_b[0]), "week 21 ignored Lumen Reedmice's lineup")
	_check(_others_same(week_21_a, week_21_b), "week 21 changed a match when the lineup changed")
	var lash_week := _player_week_lines(SWEEP_SEED, 2, "lash")
	var eye_week := _player_week_lines(SWEEP_SEED, 2, "eye")
	_check(not _same_lines(lash_week, eye_week), "training did not change a later week's at-bats")
	var played = SeriesScript.new(SWEEP_SEED)
	_play_regular(played, true)
	var fin: Dictionary = played.begin_match(LINEUP, TACTIC, _script_focus(played, true))
	var replay: Dictionary = Sport.simulate_match(
		int(fin["seed"]),
		Sport.lineup_players(played.rosters[int(fin["home_index"])], fin["home_lineup"]),
		Sport.lineup_players(played.rosters[int(fin["away_index"])], fin["away_lineup"]),
		str(fin["home_tactic"]),
		str(fin["away_tactic"]),
		str(fin["home_club"]),
		str(fin["away_club"])
	)
	_check(_same_lines(_explanations(fin), _explanations(replay)), "final game 1 was not the pure match function")
	_check(int(fin["seed"]) == Sport.match_seed_for(SWEEP_SEED, Sport.SERIES_WEEKS, 0), "final game 1 seed drifted")
	var again: Dictionary = played.begin_match(ALT_LINEUP, TACTIC, _script_focus(played, true))
	_check(not _same_lines(_explanations(fin), _explanations(again)), "a different final lineup repeated game 1")
	var restored: Dictionary = played.begin_match(LINEUP, TACTIC, _script_focus(played, true))
	_check(_same_lines(_explanations(fin), _explanations(restored)), "repeating the final lineup did not repeat game 1")
	played.commit_match()
	var second: Dictionary = played.begin_match(LINEUP, TACTIC, _script_focus(played, true))
	var second_replay: Dictionary = Sport.simulate_match(
		int(second["seed"]),
		Sport.lineup_players(played.rosters[int(second["home_index"])], second["home_lineup"]),
		Sport.lineup_players(played.rosters[int(second["away_index"])], second["away_lineup"]),
		str(second["home_tactic"]),
		str(second["away_tactic"]),
		str(second["home_club"]),
		str(second["away_club"])
	)
	_check(_same_lines(_explanations(second), _explanations(second_replay)), "final game 2 was not the pure match function")
	_check(int(second["seed"]) == Sport.match_seed_for(SWEEP_SEED, Sport.SERIES_WEEKS + 1, 0), "final game 2 seed drifted")
	_check(int(fin["seed"]) != int(second["seed"]), "final games shared one seed")


func _play_fixed(clubs: Dictionary) -> Dictionary:
	return Sport.simulate_match(
		12345,
		_lineup_of(clubs["player_roster"], LINEUP),
		_lineup_of(clubs["opponent_roster"], LINEUP),
		"patient",
		"field",
		Sport.PLAYER_CLUB,
		Sport.OPPONENT_CLUB
	)


func _opening_pair(lineup: Array, tactic: String) -> Array:
	var played = SeriesScript.new(SWEEP_SEED)
	var started: Dictionary = played.begin_match(lineup, tactic, FOCUS)
	return _bundle_from(started)


func _week_bundle(series_seed: int, target_week: int, lineup: Array, tactic: String) -> Array:
	var played = SeriesScript.new(series_seed)
	var started: Dictionary = {}
	for week_index in target_week + 1:
		started = played.begin_match(lineup, tactic, FOCUS)
		if week_index < target_week:
			played.commit_match()
	return _bundle_from(started)


func _bundle_from(started: Dictionary) -> Array:
	var others: Array = started["other_matches"]
	var lines: Array = [_explanations(started)]
	for other in others:
		lines.append(_explanations(other))
	return lines


func _others_same(left: Array, right: Array) -> bool:
	if left.size() != 10 or right.size() != 10:
		return false
	for i in range(1, 10):
		if not _same_lines(left[i], right[i]):
			return false
	return true


func _player_week_lines(series_seed: int, target_week: int, first_focus: String) -> Array:
	var played = SeriesScript.new(series_seed)
	var lines: Array = []
	for week_index in target_week + 1:
		var focus := FOCUS if week_index > 0 else first_focus
		var started: Dictionary = played.begin_match(LINEUP, TACTIC, focus)
		if week_index == target_week:
			_append_match(lines, started)
		played.commit_match()
	return lines


func _play_regular(played, balance: bool = false) -> void:
	for week_index in Sport.SERIES_WEEKS:
		var focus := _script_focus(played, balance)
		var before_focus := _sum_stat(played.player_roster, focus)
		var room := _room_below_cap(played.player_roster, focus)
		var started: Dictionary = played.begin_match(LINEUP, TACTIC, focus)
		_check(bool(started.get("ok", false)), "week %d failed to start" % (week_index + 1))
		if not bool(started.get("ok", false)):
			return
		_check((started["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH, "week %d was not a full match" % (week_index + 1))
		_check(bool(started.get("player_played", false)), "week %d left Lumen Reedmice off the field" % (week_index + 1))
		_check(not started.has("bye_index") and not started.has("bye_club"), "week %d still stores a bye" % (week_index + 1))
		_check(str(started.get("player_result", "")) != "bye", "week %d was marked as a bye" % (week_index + 1))
		_check(started.has("other_matches"), "week %d did not play the other matches" % (week_index + 1))
		if started.has("other_matches"):
			var others: Array = started["other_matches"]
			_check(others.size() == Sport.MATCHES_PER_WEEK - 1, "week %d did not record the other nine matches" % (week_index + 1))
			var seeds := {int(started["seed"]): true}
			var present := {}
			present[int(started["home_index"])] = true
			present[int(started["away_index"])] = true
			for raw_other in others:
				var other: Dictionary = raw_other
				_check(
					(other["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH,
					"an other match in week %d was not a full match" % (week_index + 1)
				)
				_check(not seeds.has(int(other["seed"])), "two matches in week %d shared a seed" % (week_index + 1))
				seeds[int(other["seed"])] = true
				_check(not bool(other["player_played"]), "an other match in week %d was the player's match" % (week_index + 1))
				_check(not other.has("bye_index"), "week %d stored a bye on another match" % (week_index + 1))
				present[int(other["home_index"])] = true
				present[int(other["away_index"])] = true
			_check(present.size() == Sport.CLUB_COUNT, "week %d did not play all twenty clubs" % (week_index + 1))
		var committed: Dictionary = played.commit_match()
		_check(bool(committed.get("ok", false)), "week %d failed to record" % (week_index + 1))
		_check(not bool(committed.get("final", false)), "week %d was stored as a final game" % (week_index + 1))
		if balance:
			_check(
				_sum_stat(played.player_roster, focus) == before_focus + room,
				"week %d did not add 1 %s up to the cap" % [week_index + 1, focus]
			)


func _assert_schedule(played, label: String) -> void:
	var match_count := Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK
	_check(played.results.size() == match_count, label + " did not play all three hundred eighty matches")
	_check(int(played.week) == Sport.SERIES_WEEKS, label + " did not finish week 38")
	var seen := {}
	var player_games := 0
	var bye_results := 0
	var played_count: Array = []
	for _club in Sport.CLUB_COUNT:
		played_count.append(0)
	for result in played.results:
		_check((result["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH, label + " stored a short match")
		_check(not bool(result.get("is_final", false)), label + " stored a final game in the table")
		_check(not result.has("bye_index") and not result.has("bye_club"), label + " stored a bye")
		_check(str(result.get("player_result", "")) != "bye", label + " marked a bye")
		seen[str(result["home_club"])] = true
		seen[str(result["away_club"])] = true
		played_count[int(result["home_index"])] = int(played_count[int(result["home_index"])]) + 1
		played_count[int(result["away_index"])] = int(played_count[int(result["away_index"])]) + 1
		if bool(result["player_played"]):
			player_games += 1
		if str(result.get("player_result", "")) == "bye":
			bye_results += 1
	_check(player_games == Sport.GAMES_EACH, label + " did not give the player thirty-eight matches")
	_check(bye_results == 0, label + " marked a bye")
	_check(seen.has(Sport.TWENTIETH_CLUB), label + " left Quaywharf Godwits off the schedule")
	_check(seen.has(Sport.NINETEENTH_CLUB), label + " left Lockfen Snipes off the schedule")
	_check(seen.has(Sport.EIGHTEENTH_CLUB), label + " left Wickfen Dunlins off the schedule")
	_check(seen.has(Sport.SEVENTEENTH_CLUB), label + " left Millfen Ruffs off the schedule")
	_check(seen.has(Sport.SIXTEENTH_CLUB), label + " left Quayfen Knots off the schedule")
	_check(seen.size() == Sport.CLUB_COUNT, label + " left a club out of the schedule")
	for count in played_count:
		_check(int(count) == Sport.GAMES_EACH, label + " did not give every club thirty-eight games")
	for week_index in Sport.SERIES_WEEKS:
		var week_clubs := {}
		var player_slots := 0
		var cards: Array = Sport.week_fixtures(week_index)
		for slot in Sport.MATCHES_PER_WEEK:
			var result: Dictionary = played.results[week_index * Sport.MATCHES_PER_WEEK + slot]
			_check(int(result["week"]) == week_index, label + " week %d was stored on the wrong week" % (week_index + 1))
			_check(int(result["slot"]) == slot, label + " week %d stored a match out of order" % (week_index + 1))
			_check(int(result["home_index"]) == int(cards[slot]["home"]), label + " week %d home drifted" % (week_index + 1))
			_check(int(result["away_index"]) == int(cards[slot]["away"]), label + " week %d away drifted" % (week_index + 1))
			_check(not result.has("bye_index"), label + " week %d stored a bye" % (week_index + 1))
			week_clubs[int(result["home_index"])] = true
			week_clubs[int(result["away_index"])] = true
			if bool(result["player_played"]):
				player_slots += 1
		_check(player_slots == 1, label + " week %d did not record exactly one Lumen Reedmice match" % (week_index + 1))
		_check(week_clubs.size() == Sport.CLUB_COUNT, label + " week %d did not play all twenty clubs" % (week_index + 1))
	_check(_stats_in_range(played.rosters), label + " left a stat outside 1-20")


func _snapshot(played) -> Array:
	var snap: Array = []
	for row in played.table():
		snap.append([int(row["points"]), int(row["run_diff"]), int(row["played"])])
	return snap


func _same_snapshot(left: Array, right: Array) -> bool:
	if left.size() != right.size():
		return false
	for i in left.size():
		var a: Array = left[i]
		var b: Array = right[i]
		if int(a[0]) != int(b[0]) or int(a[1]) != int(b[1]) or int(a[2]) != int(b[2]):
			return false
	return true


func _lash_list(roster: Array) -> Array:
	var values: Array = []
	for player in roster:
		values.append(Sport.get_stat(player, "lash"))
	return values


func _eye_list(roster: Array) -> Array:
	return _stat_list(roster, "eye")


func _stat_list(roster: Array, stat_name: String) -> Array:
	var values: Array = []
	for player in roster:
		values.append(Sport.get_stat(player, stat_name))
	return values


func _room_below_cap(roster: Array, stat_name: String) -> int:
	var room := 0
	for player in roster:
		if Sport.get_stat(player, stat_name) < Sport.STAT_CAP:
			room += 1
	return room


func _assert_plus(roster: Array, before: Array, stat_name: String, gain: int, message: String) -> void:
	for i in roster.size():
		_check(
			Sport.get_stat(roster[i], stat_name) == mini(int(before[i]) + gain, Sport.STAT_CAP),
			message
		)


func _play_final_game(played, home_index: int, outcome: String, player_score: int, opponent_score: int, balance: bool = false) -> Dictionary:
	var game_index: int = played.final_games.size()
	_check(played.final_home_index(game_index) == home_index, "final game %d home drifted" % (game_index + 1))
	var focus := _script_focus(played, balance)
	var before_focus := _sum_stat(played.player_roster, focus)
	var room := _room_below_cap(played.player_roster, focus)
	var started: Dictionary = played.begin_match(LINEUP, TACTIC, focus)
	_check(bool(started.get("ok", false)), "final game %d did not start" % (game_index + 1))
	if not bool(started.get("ok", false)):
		return started
	_check(bool(started.get("is_final", false)), "final game %d was a regular week" % (game_index + 1))
	_check(int(started.get("final_game", 0)) == game_index + 1, "final game number drifted")
	_check((started["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH, "final game %d was not a full match" % (game_index + 1))
	_check(int(started["home_index"]) == home_index, "final game %d was played at the wrong home" % (game_index + 1))
	_check(str(started.get("player_result", "")) == outcome, "final game %d result drifted" % (game_index + 1))
	_check(int(started["player_score"]) == player_score and int(started["opponent_score"]) == opponent_score, "final game %d score drifted" % (game_index + 1))
	var before := _snapshot(played)
	var committed: Dictionary = played.commit_match()
	_check(bool(committed.get("ok", false)) and bool(committed.get("final", false)), "final game %d did not record" % (game_index + 1))
	_check(_same_snapshot(before, _snapshot(played)), "final game %d changed the table" % (game_index + 1))
	_check(played.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "final game %d was added to the table" % (game_index + 1))
	if balance:
		_check(
			_sum_stat(played.player_roster, focus) == before_focus + room,
			"final game %d did not add 1 %s up to the cap" % [game_index + 1, focus]
		)
	return started


func _test_scripted_series() -> void:
	print("TEST scripted series")
	var blocked = SeriesScript.new(MISS_SEED)
	var bad: Dictionary = blocked.begin_match([0, 0, 1, 2], TACTIC, FOCUS)
	_check(not bool(bad.get("ok", false)), "an illegal lineup was accepted")
	_check(blocked.results.is_empty(), "a rejected lineup recorded a match")

	var missed = SeriesScript.new(MISS_SEED)
	var missed_lash := _lash_list(missed.player_roster)
	var missed_eye := _eye_list(missed.player_roster)
	_play_regular(missed)
	_assert_schedule(missed, "scripted miss")
	_check(missed.place() == 3, "scripted miss did not finish 3rd")
	_check(not missed.reached_final(), "scripted miss reached the final")
	_check(missed.is_over(), "scripted miss did not end after week 38")
	_check(missed.final_games.is_empty(), "scripted miss stored a final")
	_check(not missed.goal_met(), "missing the final met the goal")
	var miss_rows: Array = missed.table()
	var miss_order: Array = _ordered_indexes(miss_rows)
	_check(int(miss_order[0]) == 18 and int(miss_order[1]) == 3 and int(miss_order[2]) == 0, "the table did not place the player 3rd")
	_check(int(miss_rows[0]["points"]) == 43 and int(miss_rows[18]["points"]) == 48 and int(miss_rows[3]["points"]) == 47, "points per game did not place the player behind the top two")
	_check(int(miss_rows[0]["run_diff"]) == 7 and int(miss_rows[18]["run_diff"]) == 19 and int(miss_rows[3]["run_diff"]) == 24, "run difference did not keep the top two ahead")
	_check(int(miss_rows[0]["played"]) == Sport.GAMES_EACH, "a week was not recorded for Lumen Reedmice")
	var denied: Dictionary = missed.begin_match(LINEUP, TACTIC, FOCUS)
	_check(not bool(denied.get("ok", false)), "a match after a missed final was allowed")
	_assert_plus(missed.player_roster, missed_lash, "lash", Sport.SERIES_WEEKS, "thirty-eight weeks did not add 1 Lash up to the cap")
	for i in missed.player_roster.size():
		_check(Sport.get_stat(missed.player_roster[i], "eye") == int(missed_eye[i]), "lash training changed Eye")
	_check_opening_week()
	_check_outside_final(564, 4)
	_check_outside_final(2447, 5)
	_check_outside_final(7802, 6)
	_check_outside_final(683, 7)
	_check_outside_final(77, 8)
	_check_outside_final(1442, 9)
	_check_outside_final(1297, 10)
	_check_outside_final(566, 11)
	_check_outside_final(428, 12)
	_check_outside_final(874, 13)
	_check_outside_final(103, 14)
	_check_outside_final(17, 15)
	_check_outside_final(20, 16)
	_check_outside_final(0, 17)
	_check_outside_final(84, 18)
	_check_outside_final(24, 19)
	_check_outside_final(1, 20)
	print("Scripted miss: finished 3rd, with later places also ending without a final")

	var sweep = SeriesScript.new(SWEEP_SEED)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "winning final")
	_check(sweep.reached_final(), "winning script missed the final")
	_check(not sweep.is_over(), "winning script ended before the final")
	_check(sweep.place() == 1, "the winning script did not finish 1st")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 7, "Cinderwharf Pikes was not the second finalist")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 2, 11, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[7]) == 1, "game 1 did not count as one loss")
	_check(str(sweep.final_games[0]["player_focus"]) == "read", "game 1 did not drill the lowest stat")
	_play_final_game(sweep, 7, "win", 7, 3, true)
	_check(not sweep.is_over(), "a 1-1 series did not reach game 3")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[7]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "legs", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 5, 1, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the winning final stored the wrong number of games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner drifted")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[7]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "glove", "game 3 did not drill the lowest stat")
	_check(_stats_in_range(sweep.rosters), "the winning series left a stat outside 1-20")
	var fixed = SeriesScript.new(SWEEP_SEED)
	_play_regular(fixed)
	_check(fixed.place() == 20, "a fixed Lash drill did not finish 20th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	_check(fixed.final_games.is_empty(), "a fixed Lash drill stored a final")
	print("Scripted final: seed 349 drills the lowest stat, finishes 1st, and beats Cinderwharf Pikes 2-1 after 2-11, 7-3, and 5-1")

	var third = SeriesScript.new(THIRD_SEED)
	_play_regular(third, true)
	_assert_schedule(third, "third game")
	_check(third.reached_final(), "split series missed the final")
	_check(third.place() == 1, "split series did not finish 1st")
	_check(int(third.finalist_indices()[0]) == Sport.PLAYER_INDEX, "game 1 home was not the club ahead")
	_check(int(third.finalist_indices()[1]) == 12, "the opponent was not Southfen Coots")
	_play_final_game(third, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(not third.is_over(), "game 1 closed the series")
	_play_final_game(third, 12, "loss", 6, 7, true)
	_check(not third.is_over(), "a 1-1 series did not reach game 3")
	_check(int(third.series_win_counts()[0]) == 1 and int(third.series_win_counts()[12]) == 1, "the split was not 1-1")
	_play_final_game(third, Sport.PLAYER_INDEX, "tie", 5, 5, true)
	_check(not third.is_over(), "a tie in game 3 ended the series")
	_check(int(third.series_win_counts()[0]) == 1 and int(third.series_win_counts()[12]) == 1, "the tie counted as a win")
	_play_final_game(third, 12, "loss", 3, 5, true)
	_check(third.is_over() and not third.goal_met(), "losing game 4 did not end the series")
	_check(third.series_winner_index() == 12, "the series winner was not Southfen Coots")
	_check(third.final_games.size() == 4, "the series did not stay open through game 3")
	_check(str(third.final_games[0]["player_focus"]) == "read", "game 1 did not drill the lowest stat")
	_check(str(third.final_games[1]["player_focus"]) == "legs", "game 2 did not drill the lowest stat")
	_check(str(third.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_check(str(third.final_games[3]["player_focus"]) == "eye", "game 4 did not drill the lowest stat")
	_check(third.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the final changed the table length")
	print("Scripted final: reached game 3 at 1-1, tied 5-5, then lost 3-5")

	var tied = SeriesScript.new(TIE_SEED)
	_play_regular(tied, true)
	_assert_schedule(tied, "tied final game")
	_check(tied.reached_final(), "tie script missed the final")
	_check(tied.place() == 1, "the tie script did not finish 1st")
	_check(int(tied.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the tie script")
	_check(int(tied.finalist_indices()[1]) == 5, "Ashfen Moths were not the second finalist")
	var tied_before: Array = tied.series_win_counts()
	_play_final_game(tied, Sport.PLAYER_INDEX, "tie", 8, 8, true)
	_check(not tied.is_over(), "a tied final game ended the series")
	_check(_same_indexes(tied_before, tied.series_win_counts()), "a tie counted as a win")
	_check(str(tied.final_games[0]["winner"]) == "tie", "the tied game was stored as a win")
	_check(str(tied.final_games[0]["player_focus"]) == "arm", "the tied final did not drill the lowest stat")
	_play_final_game(tied, 5, "loss", 2, 7, true)
	_check(not tied.is_over(), "one loss ended the series")
	_check(int(tied.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(tied.series_win_counts()[5]) == 1, "game 2 did not count as one loss")
	_play_final_game(tied, Sport.PLAYER_INDEX, "win", 9, 3, true)
	_check(not tied.is_over(), "a 1-1 series ended before two wins")
	_check(int(tied.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(tied.series_win_counts()[5]) == 1, "the series was not 1-1")
	_check(str(tied.final_games[2]["player_focus"]) == "read", "game 3 did not drill the lowest stat")
	_play_final_game(tied, 5, "win", 4, 1, true)
	_check(tied.is_over() and tied.goal_met(), "the games after a tie did not decide the series")
	_check(int(tied.series_win_counts()[Sport.PLAYER_INDEX]) == 2, "the tie gave the series the wrong win total")
	_check(int(tied.series_win_counts()[5]) == 1, "the tie counted as a win for Ashfen Moths")
	_check(tied.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(tied.final_games.size() == 4, "the tie did not keep the series open")
	print("Scripted final: game 1 tied 8-8 and the series continued")

	var lost = SeriesScript.new(LOSS_SEED)
	_play_regular(lost, true)
	_assert_schedule(lost, "lost series")
	_check(lost.reached_final(), "loss script missed the final")
	_check(lost.place() == 1, "loss script did not finish 1st")
	_check(int(lost.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the loss script")
	_check(int(lost.finalist_indices()[1]) == 18, "Lockfen Snipes were not the second finalist")
	_play_final_game(lost, Sport.PLAYER_INDEX, "loss", 0, 3, true)
	_check(not lost.is_over(), "one loss ended the series")
	_check(int(lost.series_win_counts()[0]) == 0 and int(lost.series_win_counts()[18]) == 1, "game 1 did not count as one loss")
	_check(str(lost.final_games[0]["player_focus"]) == "legs", "game 1 of the lost series did not drill the lowest stat")
	_play_final_game(lost, 18, "loss", 5, 6, true)
	_check(lost.is_over(), "two wins for the other club did not end the series")
	_check(not lost.goal_met(), "losing the series met the goal")
	_check(lost.series_winner_index() == 18, "the series winner was not Lockfen Snipes")
	_check(lost.final_games.size() == 2, "the lost series did not stop at two wins")
	_check(str(lost.final_games[1]["player_focus"]) == "eye", "game 2 of the lost series did not drill the lowest stat")
	_check(lost.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "a lost series changed the table")
	print("Scripted final: lost the series in two games, 0-3 then 5-6")


func _roster_total(roster: Array) -> int:
	var total := 0
	for player in roster:
		for key in Sport.STATS:
			total += Sport.get_stat(player, key)
	return total


func _check_opening_week() -> void:
	var probe = SeriesScript.new(3)
	var coot_total := _roster_total(probe.rosters[12])
	var tern_total := _roster_total(probe.rosters[11])
	var grebe_total := _roster_total(probe.rosters[13])
	var curlew_total := _roster_total(probe.rosters[14])
	var knot_total := _roster_total(probe.rosters[15])
	var ruff_total := _roster_total(probe.rosters[16])
	var dunlin_total := _roster_total(probe.rosters[17])
	var snipe_total := _roster_total(probe.rosters[18])
	var godwit_total := _roster_total(probe.rosters[19])
	var player_before := _lash_list(probe.player_roster)
	var first: Dictionary = probe.begin_match(LINEUP, TACTIC, FOCUS)
	_check(bool(first.get("ok", false)), "week 1 did not start")
	_check(bool(first.get("player_played", false)), "week 1 left Lumen Reedmice off the field")
	_check(str(first.get("opponent_club", "")) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check((first["other_matches"] as Array).size() == 9, "week 1 did not record the other nine matches")
	_check(not first.has("bye_index") and not first.has("bye_club"), "week 1 still stores a bye")
	var found_grebes := false
	var found_knots := false
	var found_dunlins := false
	var found_godwits := false
	for raw_other in first["other_matches"]:
		var other: Dictionary = raw_other
		if int(other["home_index"]) == 12 and int(other["away_index"]) == 13:
			found_grebes = true
		if int(other["home_index"]) == 14 and int(other["away_index"]) == 15:
			found_knots = true
		if int(other["home_index"]) == 16 and int(other["away_index"]) == 17:
			found_dunlins = true
		if int(other["home_index"]) == 18 and int(other["away_index"]) == 19:
			found_godwits = true
	_check(found_grebes, "week 1 did not record Southfen Coots against Tidefen Grebes")
	_check(found_knots, "week 1 did not record Brinefen Curlews against Quayfen Knots")
	_check(found_dunlins, "week 1 did not record Millfen Ruffs against Wickfen Dunlins")
	_check(found_godwits, "week 1 did not record Lockfen Snipes against Quaywharf Godwits")
	probe.commit_match()
	_check(_roster_total(probe.rosters[12]) == coot_total + Sport.ROSTER_SIZE, "week 1 did not drill Southfen Coots")
	_check(_roster_total(probe.rosters[11]) == tern_total + Sport.ROSTER_SIZE, "week 1 did not drill Pellfen Terns")
	_check(_roster_total(probe.rosters[13]) == grebe_total + Sport.ROSTER_SIZE, "week 1 did not drill Tidefen Grebes")
	_check(_roster_total(probe.rosters[14]) == curlew_total + Sport.ROSTER_SIZE, "week 1 did not drill Brinefen Curlews")
	_check(_roster_total(probe.rosters[15]) == knot_total + Sport.ROSTER_SIZE, "week 1 did not drill Quayfen Knots")
	_check(_roster_total(probe.rosters[16]) == ruff_total + Sport.ROSTER_SIZE, "week 1 did not drill Millfen Ruffs")
	_check(_roster_total(probe.rosters[17]) == dunlin_total + Sport.ROSTER_SIZE, "week 1 did not drill Wickfen Dunlins")
	_check(_roster_total(probe.rosters[18]) == snipe_total + Sport.ROSTER_SIZE, "week 1 did not drill Lockfen Snipes")
	_check(_roster_total(probe.rosters[19]) == godwit_total + Sport.ROSTER_SIZE, "week 1 did not drill Quaywharf Godwits")
	_check(int(probe.table()[16]["played"]) == 1, "week 1 did not record a match for Millfen Ruffs")
	_check(int(probe.table()[17]["played"]) == 1, "week 1 did not record a match for Wickfen Dunlins")
	_check(int(probe.table()[18]["played"]) == 1, "week 1 did not record a match for Lockfen Snipes")
	_check(int(probe.table()[19]["played"]) == 1, "week 1 did not record a match for Quaywharf Godwits")
	_check(int(probe.table()[12]["played"]) == 1, "week 1 did not record a match for Southfen Coots")
	_check(int(probe.table()[13]["played"]) == 1, "week 1 did not record a match for Tidefen Grebes")
	_check(int(probe.table()[14]["played"]) == 1, "week 1 did not record a match for Brinefen Curlews")
	_check(int(probe.table()[15]["played"]) == 1, "week 1 did not record a match for Quayfen Knots")
	_check(int(probe.table()[11]["played"]) == 1, "week 1 did not record a match for Pellfen Terns")
	_check(int(probe.table()[Sport.PLAYER_INDEX]["played"]) == 1, "week 1 did not record a match for Lumen Reedmice")
	_assert_plus(probe.player_roster, player_before, "lash", 1, "week 1 did not add 1 Lash")
	var lash_after := _lash_list(probe.player_roster)
	var second: Dictionary = probe.begin_match(LINEUP, TACTIC, FOCUS)
	_check(bool(second.get("player_played", false)), "week 2 left Lumen Reedmice off the field")
	_check(str(second.get("player_result", "")) != "bye", "week 2 was a bye for Lumen Reedmice")
	_check(int(second["home_index"]) == 2 and int(second["away_index"]) == Sport.PLAYER_INDEX, "week 2 did not send Lumen Reedmice away to Pellwick Cinders")
	_check((second["other_matches"] as Array).size() == 9, "week 2 did not record the other nine matches")
	var involved := {}
	involved[int(second["home_index"])] = true
	involved[int(second["away_index"])] = true
	for raw_other in second["other_matches"]:
		var week_other: Dictionary = raw_other
		involved[int(week_other["home_index"])] = true
		involved[int(week_other["away_index"])] = true
	_check(involved.has(Sport.PLAYER_INDEX), "week 2 left Lumen Reedmice out of the matches")
	_check(involved.size() == Sport.CLUB_COUNT, "week 2 did not play all twenty clubs")
	probe.commit_match()
	_check(int(probe.table()[Sport.PLAYER_INDEX]["played"]) == 2, "week 2 did not record a match for Lumen Reedmice")
	_assert_plus(probe.player_roster, lash_after, "lash", 1, "week 2 did not add 1 Lash")


func _check_outside_final(series_seed: int, expected_place: int) -> void:
	var played = SeriesScript.new(series_seed)
	_play_regular(played)
	_check(played.place() == expected_place, "seed %d did not finish outside the top two" % series_seed)
	_check(not played.reached_final(), "seed %d reached the final from outside the top two" % series_seed)
	_check(played.is_over(), "seed %d did not end after week 38" % series_seed)
	_check(played.final_games.is_empty(), "seed %d stored a final" % series_seed)
	_check(int(played.table()[Sport.PLAYER_INDEX]["played"]) == Sport.GAMES_EACH, "seed %d did not play thirty-eight games" % series_seed)


func _stats_in_range(rosters: Array) -> bool:
	for roster in rosters:
		for player in roster:
			for key in Sport.STATS:
				var value := Sport.get_stat(player, key)
				if value < Sport.STAT_FLOOR or value > Sport.STAT_CAP:
					return false
	return true


func _score_matches_runs(result: Dictionary) -> bool:
	var home := 0
	var away := 0
	for pa in result["plate_appearances"]:
		if str(pa["batting_club"]) == str(result["home_club"]):
			home += int(pa["runs"])
		else:
			away += int(pa["runs"])
	return home == int(result["home_score"]) and away == int(result["away_score"])


func _outcome_runs_ok(pa: Dictionary) -> bool:
	var outcome := str(pa["outcome"])
	var runs := int(pa["runs"])
	if outcome == "out":
		return runs == 0
	if outcome == "mark":
		return runs == 0 or runs == 1
	if outcome == "score":
		return runs == 1 or runs == 2
	return false


func _test_fairness_and_cap() -> void:
	print("TEST fairness and training cap")
	var wins := {}
	for club_name in Sport.CLUB_NAMES:
		wins[str(club_name)] = 0
	var ties := 0
	for series_index in 200:
		var clubs: Dictionary = Sport.create_clubs(1000 + series_index)
		var rng := RandomNumberGenerator.new()
		rng.seed = 5000 + series_index
		var rosters: Array = clubs["rosters"]
		for week in Sport.SERIES_WEEKS:
			for pair in Sport.week_pairs(week):
				var home_i := int(pair[0])
				var away_i := int(pair[1])
				var home_roster: Array = rosters[home_i]
				var away_roster: Array = rosters[away_i]
				var home_line: Array = Sport.random_lineup(rng, home_roster.size())
				var away_line: Array = Sport.random_lineup(rng, away_roster.size())
				_check(Sport.is_legal_lineup(home_roster.size(), home_line), "illegal home lineup")
				_check(Sport.is_legal_lineup(away_roster.size(), away_line), "illegal away lineup")
				var home_tactic: String = Sport.TACTICS[rng.randi_range(0, Sport.TACTICS.size() - 1)]
				var away_tactic: String = Sport.TACTICS[rng.randi_range(0, Sport.TACTICS.size() - 1)]
				var home_focus: String = Sport.STATS[rng.randi_range(0, Sport.STATS.size() - 1)]
				var away_focus: String = Sport.STATS[rng.randi_range(0, Sport.STATS.size() - 1)]
				var result: Dictionary = Sport.simulate_match(
					8000 + series_index * 256 + week * 10 + home_i,
					_lineup_of(home_roster, home_line),
					_lineup_of(away_roster, away_line),
					home_tactic,
					away_tactic,
					str(Sport.CLUB_NAMES[home_i]),
					str(Sport.CLUB_NAMES[away_i])
				)
				if int(result["home_score"]) > int(result["away_score"]):
					wins[str(Sport.CLUB_NAMES[home_i])] = int(wins[str(Sport.CLUB_NAMES[home_i])]) + 1
				elif int(result["away_score"]) > int(result["home_score"]):
					wins[str(Sport.CLUB_NAMES[away_i])] = int(wins[str(Sport.CLUB_NAMES[away_i])]) + 1
				else:
					ties += 1
				_check(_score_matches_runs(result), "score/runs mismatch in series %d" % series_index)
				for pa in result["plate_appearances"]:
					_check(_outcome_runs_ok(pa), "bad outcome runs")
					_check(str(pa["explanation"]).find("\n") < 0, "explanation contains a newline")
				Sport.apply_training(home_roster, home_focus)
				Sport.apply_training(away_roster, away_focus)
			for roster in rosters:
				for player in roster:
					_check(Sport.is_generated_name(str(player["player_name"])), "trained roster has a bad name")
					for key in Sport.STATS:
						var value := Sport.get_stat(player, key)
						if value < Sport.STAT_FLOOR or value > Sport.STAT_CAP:
							_check(false, "stat %s left 1-20 at %d" % [key, value])
	print("Fairness over 200 series, ties %d" % ties)
	for club_name in Sport.CLUB_NAMES:
		var club_wins := int(wins[str(club_name)])
		print("%s wins %d" % [str(club_name), club_wins])
		_check(club_wins > 0, str(club_name) + " never won a match")
		_check(club_wins >= 20, str(club_name) + " won too rarely to be able to win in general")

	var sample: Dictionary = Sport.create_clubs(3)
	var sixth_lash := _sum_stat(sample["rosters"][5], "lash")
	var ninth_lash := _sum_stat(sample["rosters"][8], "lash")
	var tenth_lash := _sum_stat(sample["rosters"][9], "lash")
	var eleventh_lash := _sum_stat(sample["rosters"][10], "lash")
	var twelfth_lash := _sum_stat(sample["rosters"][11], "lash")
	var thirteenth_lash := _sum_stat(sample["rosters"][12], "lash")
	var fourteenth_lash := _sum_stat(sample["rosters"][13], "lash")
	var fifteenth_lash := _sum_stat(sample["rosters"][14], "lash")
	var sixteenth_lash := _sum_stat(sample["rosters"][15], "lash")
	var seventeenth_lash := _sum_stat(sample["rosters"][16], "lash")
	var eighteenth_lash := _sum_stat(sample["rosters"][17], "lash")
	var nineteenth_lash := _sum_stat(sample["rosters"][18], "lash")
	var twentieth_lash := _sum_stat(sample["rosters"][19], "lash")
	var twenty_first_lash := 0
	if Sport.CLUB_COUNT > 20:
		twenty_first_lash = _sum_stat(sample["rosters"][20], "lash")
	var twenty_second_lash := 0
	if Sport.CLUB_COUNT > 21:
		twenty_second_lash = _sum_stat(sample["rosters"][21], "lash")
	var twenty_third_lash := 0
	if Sport.CLUB_COUNT > 22:
		twenty_third_lash = _sum_stat(sample["rosters"][22], "lash")
	var twenty_fourth_lash := 0
	if Sport.CLUB_COUNT > 23:
		twenty_fourth_lash = _sum_stat(sample["rosters"][23], "lash")
	var twenty_fifth_lash := 0
	if Sport.CLUB_COUNT > 24:
		twenty_fifth_lash = _sum_stat(sample["rosters"][24], "lash")
	var twenty_sixth_lash := 0
	if Sport.CLUB_COUNT > 25:
		twenty_sixth_lash = _sum_stat(sample["rosters"][25], "lash")
	var twenty_seventh_lash := 0
	if Sport.CLUB_COUNT > 26:
		twenty_seventh_lash = _sum_stat(sample["rosters"][26], "lash")
	var twenty_eighth_lash := 0
	if Sport.CLUB_COUNT > 27:
		twenty_eighth_lash = _sum_stat(sample["rosters"][27], "lash")
	var twenty_ninth_lash := 0
	if Sport.CLUB_COUNT > 28:
		twenty_ninth_lash = _sum_stat(sample["rosters"][28], "lash")
	var thirtieth_lash := 0
	if Sport.CLUB_COUNT > 29:
		thirtieth_lash = _sum_stat(sample["rosters"][29], "lash")
	var thirty_first_lash := 0
	if Sport.CLUB_COUNT > 30:
		thirty_first_lash = _sum_stat(sample["rosters"][30], "lash")
	var thirty_second_lash := 0
	if Sport.CLUB_COUNT > 31:
		thirty_second_lash = _sum_stat(sample["rosters"][31], "lash")
	var thirty_third_lash := 0
	if Sport.CLUB_COUNT > 32:
		thirty_third_lash = _sum_stat(sample["rosters"][32], "lash")
	var thirty_fourth_lash := 0
	if Sport.CLUB_COUNT > 33:
		thirty_fourth_lash = _sum_stat(sample["rosters"][33], "lash")
	var thirty_fifth_lash := 0
	if Sport.CLUB_COUNT > 34:
		thirty_fifth_lash = _sum_stat(sample["rosters"][34], "lash")
	var thirty_sixth_lash := 0
	if Sport.CLUB_COUNT > 35:
		thirty_sixth_lash = _sum_stat(sample["rosters"][35], "lash")
	var thirty_seventh_lash := 0
	if Sport.CLUB_COUNT > 36:
		thirty_seventh_lash = _sum_stat(sample["rosters"][36], "lash")
	var thirty_eighth_lash := 0
	if Sport.CLUB_COUNT > 37:
		thirty_eighth_lash = _sum_stat(sample["rosters"][37], "lash")
	var thirty_ninth_lash := 0
	if Sport.CLUB_COUNT > 38:
		thirty_ninth_lash = _sum_stat(sample["rosters"][38], "lash")
	var fortieth_lash := 0
	if Sport.CLUB_COUNT > 39:
		fortieth_lash = _sum_stat(sample["rosters"][39], "lash")
	var forty_first_lash := 0
	if Sport.CLUB_COUNT > 40:
		forty_first_lash = _sum_stat(sample["rosters"][40], "lash")
	var forty_second_lash := 0
	if Sport.CLUB_COUNT > 41:
		forty_second_lash = _sum_stat(sample["rosters"][41], "lash")
	var forty_third_lash := 0
	if Sport.CLUB_COUNT > 42:
		forty_third_lash = _sum_stat(sample["rosters"][42], "lash")
	var forty_fourth_lash := 0
	if Sport.CLUB_COUNT > 43:
		forty_fourth_lash = _sum_stat(sample["rosters"][43], "lash")
	var forty_fifth_lash := 0
	if Sport.CLUB_COUNT > 44:
		forty_fifth_lash = _sum_stat(sample["rosters"][44], "lash")
	var forty_sixth_lash := 0
	if Sport.CLUB_COUNT > 45:
		forty_sixth_lash = _sum_stat(sample["rosters"][45], "lash")
	var forty_seventh_lash := 0
	if Sport.CLUB_COUNT > 46:
		forty_seventh_lash = _sum_stat(sample["rosters"][46], "lash")
	var forty_eighth_lash := 0
	if Sport.CLUB_COUNT > 47:
		forty_eighth_lash = _sum_stat(sample["rosters"][47], "lash")
	var forty_ninth_lash := 0
	if Sport.CLUB_COUNT > 48:
		forty_ninth_lash = _sum_stat(sample["rosters"][48], "lash")
	var fiftieth_lash := 0
	if Sport.CLUB_COUNT > 49:
		fiftieth_lash = _sum_stat(sample["rosters"][49], "lash")
	var fifty_first_lash := 0
	if Sport.CLUB_COUNT > 50:
		fifty_first_lash = _sum_stat(sample["rosters"][50], "lash")
	var fifty_second_lash := 0
	if Sport.CLUB_COUNT > 51:
		fifty_second_lash = _sum_stat(sample["rosters"][51], "lash")
	var fifty_third_lash := 0
	if Sport.CLUB_COUNT > 52:
		fifty_third_lash = _sum_stat(sample["rosters"][52], "lash")
	var fifty_fourth_lash := 0
	if Sport.CLUB_COUNT > 53:
		fifty_fourth_lash = _sum_stat(sample["rosters"][53], "lash")
	var fifty_fifth_lash := 0
	if Sport.CLUB_COUNT > 54:
		fifty_fifth_lash = _sum_stat(sample["rosters"][54], "lash")
	var fifty_sixth_lash := 0
	if Sport.CLUB_COUNT > 55:
		fifty_sixth_lash = _sum_stat(sample["rosters"][55], "lash")
	var player_lash := _sum_stat(sample["rosters"][0], "lash")
	Sport.apply_training(sample["rosters"][0], "lash")
	_check(_sum_stat(sample["rosters"][0], "lash") == player_lash + Sport.ROSTER_SIZE, "training did not add 1 to each Lumen Reedmice player")
	_check(_sum_stat(sample["rosters"][5], "lash") == sixth_lash, "training the player changed Ashfen Moths")
	_check(_sum_stat(sample["rosters"][8], "lash") == ninth_lash, "training the player changed Saltwharf Gulls")
	_check(_sum_stat(sample["rosters"][9], "lash") == tenth_lash, "training the player changed Marrowfen Owls")
	_check(_sum_stat(sample["rosters"][10], "lash") == eleventh_lash, "training the player changed Ashwharf Swifts")
	_check(_sum_stat(sample["rosters"][11], "lash") == twelfth_lash, "training the player changed Pellfen Terns")
	_check(_sum_stat(sample["rosters"][12], "lash") == thirteenth_lash, "training the player changed Southfen Coots")
	_check(_sum_stat(sample["rosters"][13], "lash") == fourteenth_lash, "training the player changed Tidefen Grebes")
	_check(_sum_stat(sample["rosters"][14], "lash") == fifteenth_lash, "training the player changed Brinefen Curlews")
	_check(_sum_stat(sample["rosters"][15], "lash") == sixteenth_lash, "training the player changed Quayfen Knots")
	_check(_sum_stat(sample["rosters"][16], "lash") == seventeenth_lash, "training the player changed Millfen Ruffs")
	_check(_sum_stat(sample["rosters"][17], "lash") == eighteenth_lash, "training the player changed Wickfen Dunlins")
	_check(_sum_stat(sample["rosters"][18], "lash") == nineteenth_lash, "training the player changed Lockfen Snipes")
	_check(_sum_stat(sample["rosters"][19], "lash") == twentieth_lash, "training the player changed Quaywharf Godwits")
	if Sport.CLUB_COUNT > 20:
		_check(_sum_stat(sample["rosters"][20], "lash") == twenty_first_lash, "training the player changed Tidewharf Whimbrels")
	if Sport.CLUB_COUNT > 21:
		_check(_sum_stat(sample["rosters"][21], "lash") == twenty_second_lash, "training the player changed Brinewharf Avocets")
	if Sport.CLUB_COUNT > 22:
		_check(_sum_stat(sample["rosters"][22], "lash") == twenty_third_lash, "training the player changed Saltwharf Curlews")
	if Sport.CLUB_COUNT > 23:
		_check(_sum_stat(sample["rosters"][23], "lash") == twenty_fourth_lash, "training the player changed Mudwharf Knots")
	if Sport.CLUB_COUNT > 24:
		_check(_sum_stat(sample["rosters"][24], "lash") == twenty_fifth_lash, "training the player changed Reefwharf Dunlins")
	if Sport.CLUB_COUNT > 25:
		_check(_sum_stat(sample["rosters"][25], "lash") == twenty_sixth_lash, "training the player changed Barwharf Sanderlings")
	if Sport.CLUB_COUNT > 26:
		_check(_sum_stat(sample["rosters"][26], "lash") == twenty_seventh_lash, "training the player changed Spitwharf Stints")
	if Sport.CLUB_COUNT > 27:
		_check(_sum_stat(sample["rosters"][27], "lash") == twenty_eighth_lash, "training the player changed Shoalwharf Turnstones")
	if Sport.CLUB_COUNT > 28:
		_check(_sum_stat(sample["rosters"][28], "lash") == twenty_ninth_lash, "training the player changed Skerrywharf Plovers")
	if Sport.CLUB_COUNT > 29:
		_check(_sum_stat(sample["rosters"][29], "lash") == thirtieth_lash, "training the player changed Creekwharf Willets")
	if Sport.CLUB_COUNT > 30:
		_check(_sum_stat(sample["rosters"][30], "lash") == thirty_first_lash, "training the player changed Holmfen Dowitchers")
	if Sport.CLUB_COUNT > 31:
		_check(_sum_stat(sample["rosters"][31], "lash") == thirty_second_lash, "training the player changed Peatfen Phalaropes")
	if Sport.CLUB_COUNT > 32:
		_check(_sum_stat(sample["rosters"][32], "lash") == thirty_third_lash, "training the player changed Siltfen Sandpipers")
	if Sport.CLUB_COUNT > 33:
		_check(_sum_stat(sample["rosters"][33], "lash") == thirty_fourth_lash, "training the player changed Marshfen Redshanks")
	if Sport.CLUB_COUNT > 34:
		_check(_sum_stat(sample["rosters"][34], "lash") == thirty_fifth_lash, "training the player changed Mossfen Greenshanks")
	if Sport.CLUB_COUNT > 35:
		_check(_sum_stat(sample["rosters"][35], "lash") == thirty_sixth_lash, "training the player changed Bogfen Yellowlegs")
	if Sport.CLUB_COUNT > 36:
		_check(_sum_stat(sample["rosters"][36], "lash") == thirty_seventh_lash, "training the player changed Heathfen Tattlers")
	if Sport.CLUB_COUNT > 37:
		_check(_sum_stat(sample["rosters"][37], "lash") == thirty_eighth_lash, "training the player changed Slackfen Oystercatchers")
	if Sport.CLUB_COUNT > 38:
		_check(_sum_stat(sample["rosters"][38], "lash") == thirty_ninth_lash, "training the player changed Mirefen Lapwings")
	if Sport.CLUB_COUNT > 39:
		_check(_sum_stat(sample["rosters"][39], "lash") == fortieth_lash, "training the player changed Sedgefen Dotterels")
	if Sport.CLUB_COUNT > 40:
		_check(_sum_stat(sample["rosters"][40], "lash") == forty_first_lash, "training the player changed Dykefen Pratincoles")
	if Sport.CLUB_COUNT > 41:
		_check(_sum_stat(sample["rosters"][41], "lash") == forty_second_lash, "training the player changed Wetfen Surfbirds")
	if Sport.CLUB_COUNT > 42:
		_check(_sum_stat(sample["rosters"][42], "lash") == forty_third_lash, "training the player changed Carrfen Seedsnipes")
	if Sport.CLUB_COUNT > 43:
		_check(_sum_stat(sample["rosters"][43], "lash") == forty_fourth_lash, "training the player changed Shallowfen Jacanas")
	if Sport.CLUB_COUNT > 44:
		_check(_sum_stat(sample["rosters"][44], "lash") == forty_fifth_lash, "training the player changed Barkfen Skimmers")
	if Sport.CLUB_COUNT > 45:
		_check(_sum_stat(sample["rosters"][45], "lash") == forty_sixth_lash, "training the player changed Rushfen Noddies")
	if Sport.CLUB_COUNT > 46:
		_check(_sum_stat(sample["rosters"][46], "lash") == forty_seventh_lash, "training the player changed Fleetfen Skuas")
	if Sport.CLUB_COUNT > 47:
		_check(_sum_stat(sample["rosters"][47], "lash") == forty_eighth_lash, "training the player changed Sloughfen Jaegers")
	if Sport.CLUB_COUNT > 48:
		_check(_sum_stat(sample["rosters"][48], "lash") == forty_ninth_lash, "training the player changed Swalefen Auks")
	if Sport.CLUB_COUNT > 49:
		_check(_sum_stat(sample["rosters"][49], "lash") == fiftieth_lash, "training the player changed Gorsefen Murres")
	if Sport.CLUB_COUNT > 50:
		_check(_sum_stat(sample["rosters"][50], "lash") == fifty_first_lash, "training the player changed Rifefen Guillemots")
	if Sport.CLUB_COUNT > 51:
		_check(_sum_stat(sample["rosters"][51], "lash") == fifty_second_lash, "training the player changed Firthfen Puffins")
	if Sport.CLUB_COUNT > 52:
		_check(_sum_stat(sample["rosters"][52], "lash") == fifty_third_lash, "training the player changed Voefen Razorbills")
	if Sport.CLUB_COUNT > 53:
		_check(_sum_stat(sample["rosters"][53], "lash") == fifty_fourth_lash, "training the player changed Sykefen Shearwaters")
	if Sport.CLUB_COUNT > 54:
		_check(_sum_stat(sample["rosters"][54], "lash") == fifty_fifth_lash, "training the player changed Sikefen Petrels")
	if Sport.CLUB_COUNT > 55:
		_check(_sum_stat(sample["rosters"][55], "lash") == fifty_sixth_lash, "training the player changed Sitchfen Fulmars")
	var player: Dictionary = sample["player_roster"][0]
	var untouched := Sport.get_stat(player, "eye")
	Sport.set_stat(player, "lash", Sport.STAT_CAP + 5)
	_check(Sport.get_stat(player, "lash") == Sport.STAT_CAP, "set_stat did not clamp the cap")
	Sport.apply_training([player], "lash")
	_check(Sport.get_stat(player, "lash") == Sport.STAT_CAP, "training pushed Lash past the cap")
	_check(Sport.get_stat(player, "eye") == untouched, "training changed a stat that was not the focus")
	Sport.set_stat(player, "legs", 10)
	Sport.apply_training([player], "legs")
	_check(Sport.get_stat(player, "legs") == 11, "training did not raise Legs by 1")
	Sport.set_stat(player, "glove", Sport.STAT_FLOOR - 3)
	_check(Sport.get_stat(player, "glove") == Sport.STAT_FLOOR, "set_stat did not clamp the floor")


func _count_outcome_token(line: String, token: String) -> int:
	var count := 0
	var from := 0
	while true:
		var found := line.find(token, from)
		if found < 0:
			return count
		count += 1
		from = found + token.length()
	return count


func _line_explains(line: String, batter: String) -> bool:
	if line.strip_edges() == "":
		return false
	if line.find("\n") >= 0:
		return false
	if not line.contains(batter):
		return false
	var stat_hit := false
	for word in ["Lash", "Eye", "Legs", "Glove", "Arm", "Read"]:
		if line.contains(word):
			stat_hit = true
	if not stat_hit:
		return false
	var digit := false
	for i in line.length():
		var ch := line.unicode_at(i)
		if ch >= 48 and ch <= 57:
			digit = true
			break
	if not digit:
		return false
	var zone_hit := line.contains("Near") or line.contains("Mid") or line.contains("Far")
	if not zone_hit:
		return false
	var tokens := 0
	tokens += _count_outcome_token(line, "Out.")
	tokens += _count_outcome_token(line, "Mark.")
	tokens += _count_outcome_token(line, "Score.")
	return tokens == 1


func _collect_buttons(node: Node, buttons: Array) -> void:
	if node is Button:
		buttons.append(node)
	for child in node.get_children():
		_collect_buttons(child, buttons)


func _eighth_overlaps_control(game, row: Rect2) -> bool:
	var buttons: Array = []
	_collect_buttons(game.office_panel, buttons)
	for raw in buttons:
		var button: Control = raw
		if not button.visible:
			continue
		if row.intersects(button.get_global_rect()):
			return true
	return false


func _check_week_rows_fit(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var lines := str(label.text).split("\n")
	_check(lines.size() >= 10, "week 1 does not list ten matches")
	var index := 0
	var eighth_bottom := 0.0
	var eighth_rect := Rect2()
	for i in 8:
		var line := str(lines[i])
		var start := index
		var end := index + line.length() - 1
		var first: Rect2 = label.get_character_bounds(start)
		var last: Rect2 = label.get_character_bounds(end)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		if i == 6:
			_check(line.contains("Southfen Coots vs Tidefen Grebes"), "the seventh match is not on its own line")
			_check(not line.contains("Quayfen Knots"), "the eighth match was pushed onto the seventh line")
			_check(not line.contains("Wickfen Dunlins"), "the ninth match was pushed onto the seventh line")
		if i == 7:
			_check(line.contains("Brinefen Curlews vs Quayfen Knots"), "the eighth match is not on its own line")
			_check(not line.contains("Wickfen Dunlins"), "the ninth match was pushed onto the eighth line")
			eighth_bottom = bottom
			eighth_rect = Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		index += line.length() + 1
	_check(eighth_bottom > 0.0, "the eighth match has no glyph bounds")
	_check(not _eighth_overlaps_control(game, eighth_rect), "the eighth match overlaps a control")
	var ninth_line := str(lines[8])
	var ninth_last: Rect2 = label.get_character_bounds(index + ninth_line.length() - 1)
	var ninth_first: Rect2 = label.get_character_bounds(index)
	_check(ninth_first.size.y > 0.0 and ninth_last.size.y > 0.0, "the ninth match has no glyphs")
	_check(is_equal_approx(ninth_first.position.y, ninth_last.position.y), "the ninth match wrapped")
	_check(ninth_line.ends_with("Millfen Ruffs vs Wickfen Dunlins"), "the ninth match is not Millfen Ruffs vs Wickfen Dunlins")
	_check(not ninth_line.contains("Godwits"), "the tenth match was pushed onto the ninth line")
	_check(not ninth_line.contains("bye"), "week 1 still lists a bye")
	var ninth_global: Rect2 = label.get_global_transform() * ninth_last
	var ninth_bottom := ninth_global.position.y + ninth_global.size.y
	var ninth_right := ninth_global.position.x + ninth_global.size.x
	var ninth_rect := Rect2((label.get_global_transform() * ninth_first).position, Vector2(ninth_global.end.x - (label.get_global_transform() * ninth_first).position.x, ninth_bottom - (label.get_global_transform() * ninth_first).position.y))
	_check(ninth_bottom > eighth_bottom, "the ninth match is not below the eighth match")
	_check(ninth_bottom <= float(window_height), "the ninth match ends at %s and does not fit the %d window" % [ninth_bottom, window_height])
	_check(ninth_right <= float(window_width) and ninth_global.position.x >= 0.0, "the ninth match runs off the window")
	_check(not _eighth_overlaps_control(game, ninth_rect), "the ninth match overlaps a control")
	index += ninth_line.length() + 1
	var tenth_line := str(lines[9])
	var tenth_last: Rect2 = label.get_character_bounds(index + tenth_line.length() - 1)
	var tenth_first: Rect2 = label.get_character_bounds(index)
	_check(tenth_first.size.y > 0.0 and tenth_last.size.y > 0.0, "the tenth match has no glyphs")
	_check(is_equal_approx(tenth_first.position.y, tenth_last.position.y), "the tenth match wrapped")
	_check(tenth_line.ends_with("Lockfen Snipes vs Quaywharf Godwits"), "the tenth match is not Lockfen Snipes vs Quaywharf Godwits")
	_check(not tenth_line.contains("bye"), "week 1 still lists a bye")
	var tenth_global: Rect2 = label.get_global_transform() * tenth_last
	var tenth_bottom := tenth_global.position.y + tenth_global.size.y
	var tenth_right := tenth_global.position.x + tenth_global.size.x
	var tenth_rect := Rect2((label.get_global_transform() * tenth_first).position, Vector2(tenth_global.end.x - (label.get_global_transform() * tenth_first).position.x, tenth_bottom - (label.get_global_transform() * tenth_first).position.y))
	_check(tenth_bottom > ninth_bottom, "the tenth match is not below the ninth match")
	_check(tenth_bottom <= float(window_height), "the tenth match ends at %s and does not fit the %d window" % [tenth_bottom, window_height])
	_check(tenth_right <= float(window_width) and tenth_global.position.x >= 0.0, "the tenth match runs off the window")
	_check(not _eighth_overlaps_control(game, tenth_rect), "the tenth match overlaps a control")


func _check_office(game, where: String) -> void:
	_check(game.phase == "office", where + " is not the office")
	_check(game.office_panel.visible, where + " hides the office")
	_check(str(game.goal_label.text).contains("reach the final and win the series"), where + " is missing the series goal")
	_check(str(game.rule_label.text).contains(Sport.FINAL_TEXT), where + " is missing the final rule")
	_check(str(game.rule_label.text).contains(Sport.FINAL_TIE_TEXT), where + " is missing the tie rule")
	_check(str(game.rule_label.text).contains("not a win for either side"), where + " does not say a tie is not a win")
	_check(str(game.rule_label.text).contains("series continues"), where + " does not say how the series continues")
	_check(str(game.rule_label.text).contains(Sport.TIE_RULE), where + " is missing the table tie rule")
	_check(str(game.rule_label.text).contains(Sport.SEED_RULE), where + " is missing the seed rule")
	_check(str(game.shape_label.text).contains("double round-robin"), where + " is missing the schedule shape")
	_check(str(game.shape_label.text).contains("ten matches"), where + " does not say each week has ten matches")
	_check(str(game.shape_label.text).contains("no bye"), where + " does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), where + " does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), where + " still says there is one bye")
	_check(not str(game.shape_label.text).contains("two byes"), where + " still says two byes")
	_check(not str(game.shape_label.text).contains("nine matches"), where + " still says nine matches")
	_check(not str(game.shape_label.text).contains("eight matches"), where + " still says eight matches")
	_check(not str(game.shape_label.text).contains("seven matches"), where + " still says seven matches")
	_check(not str(game.shape_label.text).contains("six matches"), where + " still says six matches")
	var schedule := str(game.schedule_label.text)
	for club_name in Sport.CLUB_NAMES:
		_check(schedule.contains(str(club_name)), where + " schedule is missing " + str(club_name))
	for week_no in Sport.SERIES_WEEKS:
		_check(schedule.contains("Week %d" % (week_no + 1)), where + " schedule is missing week %d" % (week_no + 1))
	_check(schedule.contains(Sport.TWELFTH_CLUB), where + " schedule is missing Pellfen Terns")
	_check(schedule.contains(Sport.THIRTEENTH_CLUB), where + " schedule is missing Southfen Coots")
	_check(schedule.contains(Sport.FOURTEENTH_CLUB), where + " schedule is missing Tidefen Grebes")
	_check(schedule.contains(Sport.FIFTEENTH_CLUB), where + " schedule is missing Brinefen Curlews")
	_check(schedule.contains(Sport.SIXTEENTH_CLUB), where + " schedule is missing Quayfen Knots")
	_check(schedule.contains(Sport.SEVENTEENTH_CLUB), where + " schedule is missing Millfen Ruffs")
	_check(schedule.contains(Sport.EIGHTEENTH_CLUB), where + " schedule is missing Wickfen Dunlins")
	_check(schedule.contains(Sport.NINETEENTH_CLUB), where + " schedule is missing Lockfen Snipes")
	_check(schedule.contains(Sport.TWENTIETH_CLUB), where + " schedule is missing Quaywharf Godwits")
	_check(_count_outcome_token(schedule, " bye") == 0, where + " still lists a bye")
	_check(not schedule.contains("Lumen Reedmice bye"), where + " still gives Lumen Reedmice a bye")
	if int(game.series.week) == 0:
		_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), where + " is missing the week 1 match")
		_check(schedule.contains("Southspur Glass vs Ashwharf Swifts"), where + " is missing the second week 1 match")
		_check(schedule.contains("Pellwick Cinders vs Marrowfen Owls"), where + " is missing the third week 1 match")
		_check(schedule.contains("Marrowgate Herons vs Saltwharf Gulls"), where + " is missing the fourth week 1 match")
		_check(schedule.contains("Saltmere Kites vs Cinderwharf Pikes"), where + " is missing the fifth week 1 match")
		_check(schedule.contains("Ashfen Moths vs Reedfen Larks"), where + " is missing the sixth week 1 match")
		_check(schedule.contains("Southfen Coots vs Tidefen Grebes"), where + " is missing Southfen Coots against Tidefen Grebes")
		_check(schedule.contains("Brinefen Curlews vs Quayfen Knots"), where + " is missing Brinefen Curlews against Quayfen Knots")
		_check(schedule.contains("Millfen Ruffs vs Wickfen Dunlins"), where + " is missing Millfen Ruffs against Wickfen Dunlins")
		_check(schedule.contains("Lockfen Snipes vs Quaywharf Godwits"), where + " week 1 does not list Lockfen Snipes against Quaywharf Godwits")
		_check(schedule.contains("Pellfen Terns vs Lumen Reedmice"), where + " is missing the return match")
		_check(schedule.contains("Lumen Reedmice vs Southspur Glass"), where + " is missing a home match")
		_check(schedule.contains("Tidefen Grebes vs Lumen Reedmice"), where + " is missing the Tidefen return")
		_check(schedule.contains("Lumen Reedmice vs Quayfen Knots"), where + " is missing Lumen Reedmice at home to Quayfen Knots")
		_check(schedule.contains("Quayfen Knots vs Lumen Reedmice"), where + " is missing Quayfen Knots at home to Lumen Reedmice")
		_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, where + " does not list ten matches every week")
		_check_week_rows_fit(game)
	var standings := str(game.standings_label.text)
	for club_name in Sport.CLUB_NAMES:
		_check(standings.contains(str(club_name)), where + " standings are missing " + str(club_name))
	_check(standings.contains(Sport.TIE_RULE), where + " standings are missing the tie rule")
	_check(standings.contains("run diff"), where + " standings are missing run difference")
	_check(
		standings.contains("Series seed order: %s." % Sport.seed_order_names(int(game.series.seed))),
		where + " standings are missing the series seed order"
	)


func _skip_regular(game, balance: bool = false) -> void:
	for week in Sport.SERIES_WEEKS:
		if balance:
			game.training = _lowest_focus(game.series.player_roster)
		_check(game.phase == "office", "week %d did not return to the office" % (week + 1))
		_check(int(game.series.week) == week, "office week counter is not %d" % (week + 1))
		_check(str(game.schedule_label.text).contains(Sport.THIRTEENTH_CLUB), "Southfen Coots left the office")
		_check(str(game.schedule_label.text).contains(Sport.FOURTEENTH_CLUB), "Tidefen Grebes left the office")
		_check(str(game.schedule_label.text).contains(Sport.FIFTEENTH_CLUB), "Brinefen Curlews left the office")
		_check(str(game.schedule_label.text).contains(Sport.SIXTEENTH_CLUB), "Quayfen Knots left the office")
		_check(str(game.schedule_label.text).contains(Sport.SEVENTEENTH_CLUB), "Millfen Ruffs left the office")
		_check(str(game.schedule_label.text).contains(Sport.NINETEENTH_CLUB), "Lockfen Snipes left the office")
		_check(str(game.schedule_label.text).contains(Sport.TWENTIETH_CLUB), "Quaywharf Godwits left the office")
		_check(_count_outcome_token(str(game.schedule_label.text), " bye") == 0, "week %d still lists a bye" % (week + 1))
		_check(game.series.player_plays(), "week %d left Lumen Reedmice off the field" % (week + 1))
		_check(_count_outcome_token(str(game.opponent_label.text), "Other match:") == 9, "week %d did not list the other nine matches" % (week + 1))
		_check(str(game.record_label.text).contains("You bat"), "week %d does not say which side bats" % (week + 1))
		_check(str(game.fixture_title.text) != "Bye week", "week %d title is a bye" % (week + 1))
		game.skip_button.pressed.emit()
		_check(game.phase == "result", "skip did not reach the result in week %d" % (week + 1))
		_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "skip log length in week %d" % (week + 1))
		_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 9, "the other nine matches were not shown in week %d" % (week + 1))
		_check(not str(game.result_label.text).begins_with("Bye."), "week %d result is a bye" % (week + 1))
		game.continue_button.pressed.emit()


func _exercise_final_choices(game) -> void:
	var slot_before := int(game.lineup[0])
	game._unhandled_input(_key(KEY_RIGHT))
	_check(int(game.lineup[0]) != slot_before, "Right did not change the final lineup")
	_check(Sport.is_legal_lineup(Sport.ROSTER_SIZE, game.lineup), "final lineup became illegal")
	game._unhandled_input(_key(KEY_LEFT))
	_check(int(game.lineup[0]) == slot_before, "Left did not restore the final lineup")
	game._unhandled_input(_key(KEY_T))
	_check(str(game.tactic) == "patient", "T did not change the final tactic")
	game._unhandled_input(_key(KEY_T))
	game._unhandled_input(_key(KEY_T))
	_check(str(game.tactic) == "aggressive", "T did not cycle the final tactic back")
	var focus_before := str(game.training)
	game._unhandled_input(_key(KEY_Y))
	_check(str(game.training) != focus_before, "Y did not change the final training focus")
	game.training_buttons[Sport.STATS.find(focus_before)].pressed.emit()
	_check(str(game.training) == focus_before, "the training button did not restore the final focus")


func _watch_skip_final(game) -> void:
	var game_no := int(game.series.final_game_index()) + 1
	_check(str(game.week_label.text) == "Final game %d" % game_no, "final office is not labeled with the game number")
	_check(str(game.goal_label.text).contains("win the series"), "final office lost the series goal")
	_check(str(game.rule_label.text).contains("not a win for either side"), "final office lost the tie rule")
	_check(str(game.tactic_help.text).contains("series continues"), "final office does not say how a tie continues")
	_check(is_equal_approx(float(game.ticker.wait_time), 1.0), "final watch is not one plate appearance per second")
	_exercise_final_choices(game)
	game.watch_button.pressed.emit()
	_check(game.phase == "watch", "final watch did not start")
	await process_frame
	_check(game.watch_log.size() == 1, "final watch did not show the first plate appearance")
	_check(game.field_board.size.y >= 200.0, "final field did not lay out")
	game.match_skip_button.pressed.emit()
	_check(game.phase == "result", "final skip did not reach the result")
	var appearances: Array = game.current_match["plate_appearances"]
	_check(appearances.size() == Sport.PAS_PER_MATCH, "final plate count")
	_check(game.watch_log.size() == appearances.size(), "final watch log is not one line per plate appearance")
	for i in appearances.size():
		_check(str(game.watch_log[i]) == str(appearances[i]["explanation"]), "final watch line %d drifted" % i)
	_check(str(game.result_label.text).begins_with("Final game %d:" % game_no), "final result is not labeled with the game")


func _test_game_flow() -> void:
	print("TEST game flow")
	var packed: PackedScene = load("res://scenes/main.tscn")
	_check(packed != null, "main scene failed to load")
	if packed == null:
		return
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	_check(game.get_script() != null, "game script failed to parse")
	if game.get_script() == null:
		game.queue_free()
		return
	_check_office(game, "open")

	game.start_new_series(42)
	await process_frame
	_check_office(game, "start")
	_check(str(game.week_label.text) == "Week 1 of 38", "office does not open on a thirty-eight-week series")
	_check(str(game.tactic) == "aggressive", "default tactic is not aggressive")
	_check(str(game.training) == "lash", "default training is not lash")
	_check(is_equal_approx(float(game.ticker.wait_time), 1.0), "watch is not one plate appearance per second")
	game.watch_button.pressed.emit()
	_check(game.phase == "watch", "watch did not start")
	await process_frame
	_check(game.field_board.size.y >= 200.0, "match field did not lay out")
	_check(game.watch_log.size() == 1, "watch did not show the first plate appearance")
	game.fast_forward_watch()
	var appearances: Array = game.current_match["plate_appearances"]
	_check(appearances.size() == Sport.PAS_PER_MATCH, "fixed match plate count")
	_check(game.watch_log.size() == appearances.size(), "watch log is not one line per plate appearance")
	_check(game.phase == "watch", "fast forward left the watch")
	for i in appearances.size():
		var line := str(game.watch_log[i])
		var pa: Dictionary = appearances[i]
		_check(line == str(pa["explanation"]), "watch log line %d does not match the plate appearance" % i)
		_check(_line_explains(line, str(pa["batter_name"])), "watch line %d is not an explanation" % i)
	_check(str(game.explanation_label.text) == str(game.watch_log[game.watch_log.size() - 1]), "explanation label is not the latest watch line")

	game.start_new_series(MISS_SEED)
	_check_office(game, "scripted miss")
	_skip_regular(game)
	_check(game.phase == "board", "a missed final did not end on the board")
	_check(game.series.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the miss did not store three hundred eighty matches")
	_check(int(game.series.week) == 38, "the miss did not finish week 38")
	_check(not game.series.reached_final(), "the miss reached the final")
	_check(game.series.final_games.is_empty(), "the miss stored a final")
	var board_text := str(game.board_label.text)
	_check(board_text.contains("reach the final and win the series"), "board is missing the series goal")
	_check(board_text.contains(Sport.FINAL_TIE_TEXT), "board is missing the tie rule")
	_check(board_text.contains("Result: MISSED"), "a missed final should be MISSED")
	_check(not board_text.contains("Result: MET"), "goal text contradicts MISSED")
	_check(board_text.contains("The final: not played."), "a missed final was played on the board")
	_check(board_text.contains("finished 3rd"), "the board does not give the finishing place")
	_check(board_text.contains("without a final"), "the board does not end the season without a final")
	_check(board_text.contains("Week 38:"), "week 38 was not played")
	_check(not board_text.contains("Week 39:"), "an extra week was played")
	_check(board_text.contains(Sport.SIXTH_CLUB), "Ashfen Moths did not reach the board")
	_check(board_text.contains(Sport.ELEVENTH_CLUB), "Ashwharf Swifts did not reach the board")
	_check(board_text.contains(Sport.TWELFTH_CLUB), "Pellfen Terns did not reach the board")
	_check(board_text.contains(Sport.THIRTEENTH_CLUB), "Southfen Coots did not reach the board")
	_check(board_text.contains(Sport.FOURTEENTH_CLUB), "Tidefen Grebes did not reach the board")
	_check(board_text.contains(Sport.FIFTEENTH_CLUB), "Brinefen Curlews did not reach the board")
	_check(board_text.contains(Sport.SIXTEENTH_CLUB), "Quayfen Knots did not reach the board")
	_check(board_text.contains(Sport.SEVENTEENTH_CLUB), "Millfen Ruffs did not reach the board")
	_check(board_text.contains(Sport.EIGHTEENTH_CLUB), "Wickfen Dunlins did not reach the board")
	_check(board_text.contains(Sport.NINETEENTH_CLUB), "Lockfen Snipes did not reach the board")
	_check(board_text.contains(Sport.TWENTIETH_CLUB), "Quaywharf Godwits did not reach the board")
	_check(_count_outcome_token(board_text, "You had the bye.") == 0, "the board still lists a bye")
	_check(board_text.contains("Lockfen Snipes at home and Marrowgate Herons away."), "the clubs ahead were not named")
	_check(not game.series.goal_met(), "a missed final met the goal")
	print("Scripted miss from the office: MISSED")
	var seed_before := int(game.series.seed)
	game.board_restart_button.pressed.emit()
	_check(game.phase == "office", "restart did not return to the office")
	_check(int(game.series.week) == 0, "restart did not reset the week")
	_check(game.series.results.is_empty(), "restart kept old results")
	_check(game.series.final_games.is_empty(), "restart kept a final")
	_check(int(game.series.seed) == seed_before + 1, "restart did not advance the seed")

	game.start_new_series(SWEEP_SEED)
	_check_office(game, "series final")
	_skip_regular(game, true)
	_check(game.phase == "office", "reaching the final skipped the final office")
	_check(game.series.in_final(), "winning script did not open the final")
	_check(str(game.fixture_title.text) == "Final game 1: Cinderwharf Pikes", "final game 1 opponent was not shown")
	_check(str(game.record_label.text).contains("You bat second."), "the club ahead did not bat second on screen")
	_check(str(game.schedule_label.text).contains("> Final game 1   Lumen Reedmice vs Cinderwharf Pikes"), "game 1 did not list Lumen Reedmice at home")
	var sweep_table := _snapshot(game.series)
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["player_result"]) == "loss", "watched final game 1 was not a loss")
	_check(str(game.result_label.text).contains("The series continues to game 2."), "game 1 did not say the series continues")
	_check(str(game.result_label.text).contains("Neither club has two wins."), "game 1 does not say the series is still open")
	_check(str(game.result_label.text).contains("Cinderwharf Pikes will be home and bat second."), "game 2 home was not named")
	game.continue_button.pressed.emit()
	_check(game.phase == "office", "game 1 sent the series to the board")
	_check(str(game.week_label.text) == "Final game 2", "the office did not open game 2")
	_check(str(game.record_label.text).contains("Series 0-1."), "game 1 did not count as one loss")
	_check(str(game.record_label.text).contains("You bat first."), "game 2 did not send the club ahead on the road")
	_check(str(game.schedule_label.text).contains("> Final game 2   Cinderwharf Pikes vs Lumen Reedmice"), "game 2 did not list Cinderwharf Pikes at home")
	_check(_same_snapshot(sweep_table, _snapshot(game.series)), "game 1 changed the table")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["player_result"]) == "win", "watched final game 2 was not a win")
	_check(str(game.result_label.text).contains("The series continues to game 3."), "game 2 did not continue the series")
	_check(str(game.result_label.text).contains("Lumen Reedmice will be home and bat second."), "game 3 home was not Lumen Reedmice")
	game.continue_button.pressed.emit()
	_check(str(game.week_label.text) == "Final game 3", "the office did not open game 3")
	_check(str(game.record_label.text).contains("Series 1-1."), "game 2 did not level the series")
	_check(str(game.record_label.text).contains("You bat second."), "game 3 did not give the club ahead the odd game at home")
	_check(_same_snapshot(sweep_table, _snapshot(game.series)), "game 2 changed the table")
	game.training = _lowest_focus(game.series.player_roster)
	var glove_before: Array = _stat_list(game.series.player_roster, "glove")
	await _watch_skip_final(game)
	_check(str(game.result_label.text).contains("Lumen Reedmice won the series, 2 wins to 1 win."), "game 3 did not award the series")
	game.continue_button.pressed.emit()
	_check(game.phase == "board", "winning the series did not reach the board")
	var win_board := str(game.board_label.text)
	_check(win_board.contains("Result: MET"), "winning the series should be MET")
	_check(not win_board.contains("Result: MISSED"), "goal text contradicts MET")
	_check(win_board.contains("reached the final and won the series, 2 wins to 1 win."), "board does not say the series was won")
	_check(win_board.contains("Final game 1:"), "board is missing final game 1")
	_check(win_board.contains("Final game 2:"), "board is missing final game 2")
	_check(win_board.contains("Final game 3:"), "board is missing final game 3")
	_check(not win_board.contains("Final game 4:"), "the board stored a fourth final game")
	_check(win_board.contains("The final does not change the table."), "board does not keep the table fixed")
	_check(win_board.contains("Week 38:"), "win board skipped week 38")
	_check(win_board.contains(Sport.SIXTH_CLUB), "Ashfen Moths left the win board")
	_check(win_board.contains(Sport.ELEVENTH_CLUB), "Ashwharf Swifts left the win board")
	_check(win_board.contains(Sport.TWELFTH_CLUB), "Pellfen Terns left the win board")
	_check(win_board.contains(Sport.THIRTEENTH_CLUB), "Southfen Coots left the win board")
	_check(win_board.contains(Sport.FOURTEENTH_CLUB), "Tidefen Grebes left the win board")
	_check(win_board.contains(Sport.FIFTEENTH_CLUB), "Brinefen Curlews left the win board")
	_check(win_board.contains(Sport.SIXTEENTH_CLUB), "Quayfen Knots left the win board")
	_check(win_board.contains(Sport.SEVENTEENTH_CLUB), "Millfen Ruffs left the win board")
	_check(win_board.contains(Sport.EIGHTEENTH_CLUB), "Wickfen Dunlins left the win board")
	_check(win_board.contains(Sport.NINETEENTH_CLUB), "Lockfen Snipes left the win board")
	_check(win_board.contains(Sport.TWENTIETH_CLUB), "Quaywharf Godwits left the win board")
	_check(_count_outcome_token(win_board, "You had the bye.") == 0, "the win board still lists a bye")
	_check(game.series.goal_met(), "the board goal was not met")
	_check(game.series.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the final was stored in the table")
	_check(game.series.final_games.size() == 3, "the board series did not play three games")
	_check(_stats_in_range(game.series.rosters), "the series left a stat outside 1-20")
	_assert_plus(game.series.player_roster, glove_before, "glove", 1, "game 3 training did not add 1 Glove")
	print("Scripted final from the office: lost game 1, then won games 2 and 3")

	game.start_new_series(TIE_SEED)
	_skip_regular(game, true)
	_check(game.series.in_final(), "tie script did not open the final")
	_check(str(game.fixture_title.text) == "Final game 1: Ashfen Moths", "tie script game 1 opponent was not shown")
	_check(str(game.record_label.text).contains("You bat second."), "game 1 did not give Lumen Reedmice the odd game at home")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["winner"]) == "tie", "tie script game 1 was not a tie")
	_check(str(game.result_label.text).contains("A tie is not a win for either side."), "the result does not say a tie is not a win")
	_check(str(game.result_label.text).contains("The series continues to game 2."), "the result does not continue the series")
	_check(str(game.result_label.text).contains("Ashfen Moths will be home and bat second."), "game 2 home was not Ashfen Moths")
	game.continue_button.pressed.emit()
	_check(game.phase == "office", "a tie ended the season")
	_check(str(game.week_label.text) == "Final game 2", "the tie script skipped game 2")
	_check(str(game.goal_label.text).contains("Game 1 was a tie, so it was not a win for either side. The series continues."), "the office hid the tie")
	_check(str(game.record_label.text).contains("Series 0-0."), "the tie changed the series score")
	_check(str(game.record_label.text).contains("You bat first."), "game 2 did not send Lumen Reedmice on the road")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["player_result"]) == "loss", "tie script game 2 drifted")
	_check(str(game.result_label.text).contains("The series continues to game 3."), "one loss ended the series")
	_check(str(game.result_label.text).contains("Lumen Reedmice will be home and bat second."), "game 3 home was not Lumen Reedmice")
	game.continue_button.pressed.emit()
	_check(str(game.week_label.text) == "Final game 3", "the series did not open game 3")
	_check(str(game.record_label.text).contains("Series 0-1."), "game 2 did not count as one loss")
	_check(str(game.record_label.text).contains("You bat second."), "game 3 did not give Lumen Reedmice the odd game at home")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["player_result"]) == "win", "tie script game 3 drifted")
	_check(str(game.result_label.text).contains("The series continues to game 4."), "a 1-1 series ended before two wins")
	_check(str(game.result_label.text).contains("Ashfen Moths will be home and bat second."), "game 4 home was not Ashfen Moths")
	game.continue_button.pressed.emit()
	_check(str(game.week_label.text) == "Final game 4", "the series did not open game 4")
	_check(str(game.record_label.text).contains("Series 1-1."), "game 3 did not level the series")
	_check(str(game.record_label.text).contains("You bat first."), "game 4 did not send Lumen Reedmice on the road")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.result_label.text).contains("Lumen Reedmice won the series, 2 wins to 1 win."), "the games after the tie did not decide the series")
	game.continue_button.pressed.emit()
	_check(game.phase == "board", "the series after a tie did not reach the board")
	_check(str(game.board_label.text).contains("Result: MET"), "winning after a tie should be MET")
	_check(str(game.board_label.text).contains("Game 1 was a tie."), "the board dropped the tie")
	_check(game.series.final_games.size() == 4, "the tie did not keep the series open")
	print("Scripted final from the office: a tie continued the series")

	game.start_new_series(LOSS_SEED)
	_skip_regular(game, true)
	var loss_games := 0
	while game.phase == "office" and game.series.in_final() and loss_games < 8:
		game.training = _lowest_focus(game.series.player_roster)
		await _watch_skip_final(game)
		loss_games += 1
		var outcome := str(game.current_match.get("winner", ""))
		if outcome == "tie":
			_check(str(game.result_label.text).contains("A tie is not a win for either side."), "a later tie was treated as a win")
			_check(str(game.result_label.text).contains("The series continues"), "a later tie did not continue the series")
		game.continue_button.pressed.emit()
	_check(loss_games == 2, "the lost series did not stop at two wins")
	_check(game.phase == "board", "losing the series did not reach the board")
	var loss_board := str(game.board_label.text)
	_check(loss_board.contains("Result: MISSED"), "losing the series should be MISSED")
	_check(loss_board.contains("reached the final and lost the series, 0 wins to 2 wins."), "the board does not say the series was lost")
	_check(not game.series.goal_met(), "losing the series met the goal")
	_check(game.series.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the lost series changed the table")
	_check(_stats_in_range(game.series.rosters), "the lost series left a stat outside 1-20")
	print("Scripted final from the office: lost the series")

	game.start_new_series(7)
	var before_slot := int(game.lineup[0])
	game._unhandled_input(_key(KEY_RIGHT))
	_check(int(game.lineup[0]) != before_slot, "Right did not change the lineup slot")
	_check(Sport.is_legal_lineup(Sport.ROSTER_SIZE, game.lineup), "keyboard lineup became illegal")
	game._unhandled_input(_key(KEY_T))
	_check(str(game.tactic) == "patient", "T did not cycle the tactic")
	game._unhandled_input(_key(KEY_Y))
	_check(str(game.training) == "eye", "Y did not cycle the training focus")
	game._unhandled_input(_key(KEY_2))
	_check(int(game.selected_slot) == 1, "key 2 did not select slot 2")
	game.roster_buttons[5].pressed.emit()
	_check(int(game.lineup[1]) == 5, "roster button did not assign the selected slot")
	game._unhandled_input(_key(KEY_S))
	_check(game.phase == "result", "S did not skip to the result")
	game._unhandled_input(_key(KEY_N))
	_check(game.phase == "office", "N did not continue to the next office")
	_check(int(game.series.week) == 1, "continue did not advance the week")
	game.queue_free()
	await process_frame


func _other_lines(started: Dictionary) -> Array:
	var lines: Array = []
	for other in started["other_matches"]:
		_append_match(lines, other)
	return lines


func _finish_league(played, balance: bool) -> void:
	for week_index in Sport.SERIES_WEEKS:
		var focus := _script_focus(played, balance)
		var before_focus := _sum_stat(played.player_roster, focus)
		var room := _room_below_cap(played.player_roster, focus)
		var started: Dictionary = played.begin_match(LINEUP, TACTIC, focus)
		_check(bool(started.get("ok", false)), "week %d failed to start" % (week_index + 1))
		if not bool(started.get("ok", false)):
			return
		var bye_week: bool = str(started.get("player_result", "")) == "bye"
		if bye_week:
			_check(not bool(started.get("player_played", false)), "week %d bye put Lumen Reedmice on the field" % (week_index + 1))
			_check((started["plate_appearances"] as Array).is_empty(), "week %d bye still had a match to watch" % (week_index + 1))
			_check((started["other_matches"] as Array).size() == Sport.MATCHES_PER_WEEK, "week %d bye did not record ten matches" % (week_index + 1))
			_check(started.has("bye_index"), "week %d bye index missing" % (week_index + 1))
		else:
			_check(bool(started.get("player_played", false)), "week %d left Lumen Reedmice off the field" % (week_index + 1))
			_check((started["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH, "week %d was not a full match" % (week_index + 1))
			_check((started["other_matches"] as Array).size() == Sport.MATCHES_PER_WEEK - 1, "week %d did not record the other nine matches" % (week_index + 1))
		var committed: Dictionary = played.commit_match()
		_check(bool(committed.get("ok", false)), "week %d failed to record" % (week_index + 1))
		if balance:
			_check(
				_sum_stat(played.player_roster, focus) == before_focus + room,
				"week %d did not add 1 %s up to the cap" % [week_index + 1, focus]
			)
	_check(int(played.week) == Sport.SERIES_WEEKS, "the league did not finish week 42")
	_check(played.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the league did not record ten matches a week")
	var bye_counts: Array = []
	var played_counts: Array = []
	for _club in Sport.CLUB_COUNT:
		bye_counts.append(0)
		played_counts.append(0)
	for week_index in Sport.SERIES_WEEKS:
		var first: Dictionary = played.results[week_index * Sport.MATCHES_PER_WEEK]
		var bye_index := int(first.get("bye_index", -1))
		_check(bye_index >= 0 and bye_index < Sport.CLUB_COUNT, "week %d did not name a bye" % (week_index + 1))
		if bye_index >= 0:
			bye_counts[bye_index] = int(bye_counts[bye_index]) + 1
		var seen := {}
		for slot in Sport.MATCHES_PER_WEEK:
			var result: Dictionary = played.results[week_index * Sport.MATCHES_PER_WEEK + slot]
			seen[int(result["home_index"])] = true
			seen[int(result["away_index"])] = true
			played_counts[int(result["home_index"])] = int(played_counts[int(result["home_index"])]) + 1
			played_counts[int(result["away_index"])] = int(played_counts[int(result["away_index"])]) + 1
			_check(int(result.get("bye_index", -1)) == bye_index, "week %d stored two byes" % (week_index + 1))
		_check(seen.size() == Sport.CLUB_COUNT - 1, "week %d did not sit exactly one club" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the club on a bye" % (week_index + 1))
	for count in bye_counts:
		_check(int(count) == Sport.BYES_EACH, "a club does not have two byes")
	for count in played_counts:
		_check(int(count) == Sport.GAMES_EACH, "a club does not play forty games")
	_check(int(played.results[0].get("bye_index", -1)) == Sport.PLAYER_INDEX, "week 1 bye was not Lumen Reedmice")
	_check(int(played.results[21 * Sport.MATCHES_PER_WEEK].get("bye_index", -1)) == Sport.PLAYER_INDEX, "week 22 bye was not Lumen Reedmice")


func _check_twenty_one_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Tidewharf Whimbrels",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list ten matches and the bye")
	var index := 0
	var tenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 9:
			tenth_bottom = bottom
			_check(not line.contains("bye"), "the tenth match was replaced by the bye")
		if i == 10:
			_check(bottom > tenth_bottom, "the bye line is not below the tenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_twenty_one_club() -> void:
	print("TEST twenty-one clubs and forty-two-week schedule")
	_check(Sport.CLUB_COUNT == 21, "club count is not twenty-one")
	_check(Sport.CLUB_NAMES.size() == 21, "club list is not twenty-one clubs")
	_check(str(Sport.CLUB_NAMES[19]) == Sport.TWENTIETH_CLUB, "Quaywharf Godwits was renamed")
	_check(str(Sport.CLUB_NAMES[20]) == Sport.TWENTY_FIRST_CLUB, "Tidewharf Whimbrels is missing")
	_check(Sport.TWENTY_FIRST_CLUB == "Tidewharf Whimbrels", "the twenty-first club drifted")
	for earlier in range(20):
		_check(str(Sport.CLUB_NAMES[earlier]) != Sport.TWENTY_FIRST_CLUB, "Tidewharf Whimbrels reused an earlier name")
	_check(Sport.SERIES_WEEKS == 42, "series is not forty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 10, "a week does not hold ten matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 40, "a club does not play forty games")
	_check(Sport.SCHEDULE_TEXT.contains("ten matches"), "ten matches a week is not described")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 21st"), "missing the final does not run through 21st")
	_check(not Sport.FINAL_TEXT.contains("20th"), "missing the final still stops at 20th")
	_check(Sport.FINAL_TEXT.contains("week 42"), "the final does not follow week 42")
	_check(Sport.SEED_RULE.contains("by 21"), "the series seed is not divided by 21")
	_check(not Sport.SEED_RULE.contains("by 20"), "the series seed is still divided by 20")
	_check(Sport.SEED_RULE.contains("remainder 20"), "remainder 20 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Tidewharf Whimbrels"), "the seed rule omits Tidewharf Whimbrels")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(20) == 20, "seed 20 did not start with Tidewharf Whimbrels")
	_check(Sport.seed_start(21) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 20, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(20).begins_with("Tidewharf Whimbrels"), "remainder 20 did not start with Tidewharf Whimbrels")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-one-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 17, 15, 13, 6, 7, 8, 9, 10, 11, 20]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(appended_pairs.size() == 10, "the appended ring did not pair ten matches")
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 20, "the appended ring did not send Lumen Reedmice home to Tidewharf Whimbrels")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Tidewharf Whimbrels was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(spun_playing.size() == 10, "a full rotation did not leave ten matches")
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 210, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_FIRST_CLUB],
	]
	_check(opening.size() == 10, "week 1 does not list ten matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 22 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 22 did not repeat the Lumen Reedmice bye")
	for slot in 10:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 10, "week %d does not list ten matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 20, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 210, "the twenty-one clubs are not a full double round-robin")
	var dealt: Dictionary = Sport.create_clubs(42)
	Sport.use_season(20)
	var dealt_twenty: Dictionary = Sport.create_clubs(42)
	Sport.use_season(21)
	for club_index in 20:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_twenty["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][20]) == _stat_bag(dealt["rosters"][0]), "Tidewharf Whimbrels were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_check(
		_stat_order(dealt["rosters"][19]) == "14-9-10-14-13-15,9-15-9-13-9-14,15-9-11-11-9-10,9-9-9-10-12-11,15-11-11-15-12-15,9-13-13-10-10-15",
		"Quaywharf Godwits did not keep their stat lines"
	)
	var left = SeriesScript.new(4)
	var right = SeriesScript.new(4)
	var left_week: Dictionary = left.begin_match(LINEUP, TACTIC, FOCUS)
	var right_week: Dictionary = right.begin_match(LINEUP, TACTIC, FOCUS)
	_check(str(left_week.get("player_result", "")) == "bye", "week 1 was not a bye")
	_check(_same_lines(_other_lines(left_week), _other_lines(right_week)), "a bye week did not repeat its ten matches")
	var blocked = SeriesScript.new(SWEEP_SEED_21)
	var bad: Dictionary = blocked.begin_match([0, 0, 1, 2], TACTIC, FOCUS)
	_check(not bool(bad.get("ok", false)), "an illegal lineup was accepted on a bye week")
	var probe_week = SeriesScript.new(3)
	var before_totals: Array = []
	for roster in probe_week.rosters:
		before_totals.append(_roster_total(roster))
	var player_before := _lash_list(probe_week.player_roster)
	var first: Dictionary = probe_week.begin_match(LINEUP, TACTIC, FOCUS)
	_check((first["other_matches"] as Array).size() == 10, "week 1 did not record the other ten matches")
	_check((first["plate_appearances"] as Array).is_empty(), "week 1 still had a match to watch")
	var found_whimbrels := false
	for raw_other in first["other_matches"]:
		var other: Dictionary = raw_other
		if int(other["home_index"]) == 19 and int(other["away_index"]) == 20:
			found_whimbrels = true
	_check(found_whimbrels, "week 1 did not record Quaywharf Godwits against Tidewharf Whimbrels")
	probe_week.commit_match()
	for club_index in Sport.CLUB_COUNT:
		_check(_roster_total(probe_week.rosters[club_index]) == int(before_totals[club_index]) + Sport.ROSTER_SIZE, "week 1 did not drill every club")
	_check(int(probe_week.table()[Sport.PLAYER_INDEX]["played"]) == 0, "the bye counted as a game for Lumen Reedmice")
	_check(int(probe_week.table()[20]["played"]) == 1, "week 1 did not record a match for Tidewharf Whimbrels")
	_assert_plus(probe_week.player_roster, player_before, "lash", 1, "the bye week did not add 1 Lash")
	var second_week: Dictionary = probe_week.begin_match(LINEUP, TACTIC, FOCUS)
	_check(bool(second_week.get("player_played", false)), "week 2 left Lumen Reedmice off the field")
	_check(int(second_week["home_index"]) == 2 and int(second_week["away_index"]) == Sport.PLAYER_INDEX, "week 2 home drifted")
	var sweep = SeriesScript.new(SWEEP_SEED_21)
	_finish_league(sweep, true)
	_check(sweep.place() == 1, "seed 651 did not finish 1st")
	_check(sweep.reached_final(), "seed 651 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 5, "Ashfen Moths were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 5, "game 2 did not give Ashfen Moths home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 would not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 4, 2, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "glove", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 5:
			left_out += 1
	_check(left_out == 19, "the final did not leave nineteen clubs out")
	_play_final_game(sweep, 5, "win", 5, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[5]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "arm", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_21)
	_finish_league(fixed, false)
	_check(fixed.place() == 21, "a fixed Lash drill did not finish 21st")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 651 drills the lowest stat, finishes 1st, and beats Ashfen Moths 2-0 after 4-2 and 5-3")


func _skip_twenty_one(game, balance: bool) -> void:
	for week in Sport.SERIES_WEEKS:
		if balance:
			game.training = _lowest_focus(game.series.player_roster)
		var bye_week: bool = not game.series.player_plays()
		_check(game.phase == "office", "week %d did not return to the office" % (week + 1))
		_check(str(game.schedule_label.text).contains(Sport.TWENTY_FIRST_CLUB), "Tidewharf Whimbrels left the office")
		if bye_week:
			_check(str(game.fixture_title.text) == "Bye week", "week %d title is not a bye" % (week + 1))
			_check(str(game.record_label.text).contains("Bye week."), "week %d does not say it is a bye" % (week + 1))
			_check(_count_outcome_token(str(game.opponent_label.text), "Other match:") == 10, "week %d did not list the other ten matches" % (week + 1))
			game.skip_button.pressed.emit()
			_check(game.phase == "result", "skip did not reach the bye result in week %d" % (week + 1))
			_check(game.watch_log.is_empty(), "a bye week watched a plate appearance")
			_check(str(game.result_label.text).begins_with("Bye."), "week %d result is not a bye" % (week + 1))
			_check(str(game.result_label.text).contains("no match to watch"), "week %d does not say there is no match to watch" % (week + 1))
			_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 10, "the other ten matches were not shown in week %d" % (week + 1))
		else:
			_check(str(game.fixture_title.text) != "Bye week", "week %d title is a bye" % (week + 1))
			_check(_count_outcome_token(str(game.opponent_label.text), "Other match:") == 9, "week %d did not list the other nine matches" % (week + 1))
			game.skip_button.pressed.emit()
			_check(game.phase == "result", "skip did not reach the result in week %d" % (week + 1))
			_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "skip log length in week %d" % (week + 1))
			_check(not str(game.result_label.text).begins_with("Bye."), "week %d result is a bye" % (week + 1))
			_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 9, "the other nine matches were not shown in week %d" % (week + 1))
		game.continue_button.pressed.emit()


func _test_game_flow_twenty_one() -> void:
	print("TEST twenty-one-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 42", "office does not open on a forty-two-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(str(game.rule_label.text).contains("by 21"), "the office does not divide the seed by 21")
	_check(str(game.rule_label.text).contains("Tidewharf Whimbrels"), "the office omits Tidewharf Whimbrels")
	_check(str(game.rule_label.text).contains("3rd through 21st"), "the office still ends the miss at 20th")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Forty-two weeks means forty-two drills"), "the office does not count forty-two drills")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Tidewharf Whimbrels"), "week 1 does not list Quaywharf Godwits against Tidewharf Whimbrels")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list ten matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_FIRST_CLUB), "the table omits Tidewharf Whimbrels")
	_check_twenty_one_rows(game)
	var lash_before := _lash_list(game.series.player_roster)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("Tidewharf Whimbrels"), "week 1 did not show Tidewharf Whimbrels")
	game.continue_button.pressed.emit()
	_assert_plus(game.series.player_roster, lash_before, "lash", 1, "the bye week did not drill Lash")
	_check(str(game.week_label.text) == "Week 2 of 42", "week 2 did not open")
	_check(game.series.player_plays(), "Lumen Reedmice did not play week 2")
	_check(str(game.fixture_title.text) == Sport.THIRD_CLUB, "week 2 opponent was not Pellwick Cinders")
	game.start_new_series(SWEEP_SEED_21)
	await process_frame
	_skip_twenty_one(game, true)
	_check(game.phase == "office", "reaching the final skipped the final office")
	_check(game.series.in_final(), "seed 651 did not open the final")
	_check(str(game.fixture_title.text) == "Final game 1: Ashfen Moths", "final game 1 opponent was not shown")
	_check(str(game.record_label.text).contains("You bat second."), "game 1 did not give Lumen Reedmice home")
	_check(str(game.schedule_label.text).contains("> Final game 1   Lumen Reedmice vs Ashfen Moths"), "game 1 did not list Lumen Reedmice at home")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.current_match["player_result"]) == "win", "watched final game 1 was not a win")
	_check(str(game.result_label.text).contains("Lumen Reedmice 4, Ashfen Moths 2"), "game 1 score was not 4-2")
	_check(str(game.result_label.text).contains("Ashfen Moths will be home and bat second."), "game 2 home was not Ashfen Moths")
	game.continue_button.pressed.emit()
	_check(str(game.week_label.text) == "Final game 2", "the office did not open game 2")
	_check(str(game.record_label.text).contains("You bat first."), "game 2 did not send Lumen Reedmice on the road")
	_check(str(game.schedule_label.text).contains("> Final game 2   Ashfen Moths vs Lumen Reedmice"), "game 2 did not list Ashfen Moths at home")
	game.training = _lowest_focus(game.series.player_roster)
	await _watch_skip_final(game)
	_check(str(game.result_label.text).contains("Lumen Reedmice 5, Ashfen Moths 3"), "game 2 score was not 5-3")
	_check(str(game.result_label.text).contains("Lumen Reedmice won the series, 2 wins to 0 wins."), "game 2 did not award the series")
	game.continue_button.pressed.emit()
	_check(game.phase == "board", "winning the series did not reach the board")
	var board := str(game.board_label.text)
	_check(board.contains("Result: MET"), "winning the series should be MET")
	_check(board.contains("reached the final and won the series, 2 wins to 0 wins."), "the board does not say the series was won")
	_check(_count_outcome_token(board, "You had the bye.") == 2, "the board did not keep both bye weeks")
	_check(board.contains("Tidewharf Whimbrels"), "Tidewharf Whimbrels did not reach the board")
	_check(board.contains("Week 42:"), "week 42 was not played")
	_check(not board.contains("Week 43:"), "an extra week was played")
	_check(game.series.goal_met(), "the board goal was not met")
	print("Scripted final from the office: seed 651 beat Ashfen Moths 4-2 and 5-3")
	game.queue_free()
	await process_frame


func _test_twenty_two_club() -> void:
	print("TEST twenty-two clubs and the even ring")
	_check(Sport.CLUB_COUNT == 22, "club count is not twenty-two")
	_check(Sport.CLUB_NAMES.size() == 22, "club list is not twenty-two clubs")
	_check(str(Sport.CLUB_NAMES[20]) == Sport.TWENTY_FIRST_CLUB, "Tidewharf Whimbrels was renamed")
	_check(str(Sport.CLUB_NAMES[21]) == Sport.TWENTY_SECOND_CLUB, "Brinewharf Avocets is missing")
	_check(Sport.TWENTY_SECOND_CLUB == "Brinewharf Avocets", "the twenty-second club drifted")
	for earlier in range(21):
		_check(str(Sport.CLUB_NAMES[earlier]) != Sport.TWENTY_SECOND_CLUB, "Brinewharf Avocets reused an earlier name")
	_check(Sport.SERIES_WEEKS == 42, "series is not forty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 11, "a week does not hold eleven matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 42, "a club does not play forty-two games")
	_check(Sport.SCHEDULE_TEXT.contains("eleven matches"), "eleven matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(Sport.FINAL_TEXT.contains("3rd through 22nd"), "missing the final does not run through 22nd")
	_check(not Sport.FINAL_TEXT.contains("21st"), "missing the final still stops at 21st")
	_check(Sport.FINAL_TEXT.contains("week 42"), "the final does not follow week 42")
	_check(Sport.SEED_RULE.contains("by 22"), "the series seed is not divided by 22")
	_check(not Sport.SEED_RULE.contains("by 21"), "the series seed is still divided by 21")
	_check(Sport.SEED_RULE.contains("remainder 21"), "remainder 21 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Brinewharf Avocets"), "the seed rule omits Brinewharf Avocets")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(21) == 21, "seed 21 did not start with Brinewharf Avocets")
	_check(Sport.seed_start(22) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 21, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(21).begins_with("Brinewharf Avocets"), "remainder 21 did not start with Brinewharf Avocets")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-two-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 21]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 21, "appending Brinewharf Avocets did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Brinewharf Avocets to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 231, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.TWENTY_SECOND_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_FIRST_CLUB],
	]
	_check(opening.size() == 11, "week 1 does not list eleven matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 22 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 22 still has a bye")
	for slot in 11:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 11, "week %d does not list eleven matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 22, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 231, "the twenty-two clubs are not a full double round-robin")
	Sport.use_season(21)
	var kept: Array = Sport.week_fixtures(0)
	var kept_names: Array = [
		["Southspur Glass", "Pellfen Terns"],
		["Pellwick Cinders", "Ashwharf Swifts"],
		["Marrowgate Herons", "Marrowfen Owls"],
		["Saltmere Kites", "Saltwharf Gulls"],
		["Ashfen Moths", "Cinderwharf Pikes"],
		["Southfen Coots", "Reedfen Larks"],
		["Brinefen Curlews", "Tidefen Grebes"],
		["Millfen Ruffs", "Quayfen Knots"],
		["Lockfen Snipes", "Wickfen Dunlins"],
		["Quaywharf Godwits", "Tidewharf Whimbrels"],
	]
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-one-club week 1 bye moved")
	_check(kept.size() == 10, "the twenty-one-club week 1 no longer lists ten matches")
	for slot in kept_names.size():
		_check(str(kept[slot]["home_club"]) == str(kept_names[slot][0]) and str(kept[slot]["away_club"]) == str(kept_names[slot][1]), "the twenty-one-club week 1 list changed")
	var dealt_21: Dictionary = Sport.create_clubs(42)
	Sport.use_season(22)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 21:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_21["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][21]) == _stat_bag(dealt["rosters"][0]), "Brinewharf Avocets were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_22)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 631")
	_check(sweep.place() == 1, "seed 631 did not finish 1st")
	_check(sweep.reached_final(), "seed 631 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 7, "Cinderwharf Pikes were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 7, "game 2 did not give Cinderwharf Pikes home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 4, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "glove", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 7:
			left_out += 1
	_check(left_out == 20, "the final did not leave twenty clubs out")
	_play_final_game(sweep, 7, "loss", 3, 6, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "arm", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not reach a third game")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[7]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "eye", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_22)
	_play_regular(fixed, false)
	_check(fixed.place() == 22, "a fixed Lash drill did not finish 22nd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 631 drills the lowest stat, finishes 1st, and beats Cinderwharf Pikes 2-1 after 6-4, 3-6, and 7-6")


func _check_twenty_two_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Brinewharf Avocets",
		"Quaywharf Godwits vs Tidewharf Whimbrels",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list eleven matches")
	var index := 0
	var tenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 9:
			tenth_bottom = bottom
		if i == 10:
			_check(bottom > tenth_bottom, "the eleventh match is not below the tenth match")
		index += line.length() + 1


func _test_game_flow_twenty_two() -> void:
	print("TEST twenty-two-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 42", "office does not open on a forty-two-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("eleven matches"), "the office does not say there are eleven matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 22"), "the office does not divide the seed by 22")
	_check(str(game.rule_label.text).contains("Brinewharf Avocets"), "the office omits Brinewharf Avocets")
	_check(str(game.rule_label.text).contains("3rd through 22nd"), "the office still ends the miss at 21st")
	_check(str(game.help_label.text).contains("eleven matches"), "the office help does not say eleven matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other ten matches"), "the office help does not count the other ten matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Brinewharf Avocets"), "week 1 does not list Lockfen Snipes against Brinewharf Avocets")
	_check(schedule.contains("Quaywharf Godwits vs Tidewharf Whimbrels"), "week 1 does not list Quaywharf Godwits against Tidewharf Whimbrels")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list eleven matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_SECOND_CLUB), "the table omits Brinewharf Avocets")
	_check_twenty_two_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 10, "week 1 did not show the other ten matches")
	_check(str(game.result_label.text).contains("Brinewharf Avocets"), "week 1 did not show Brinewharf Avocets")
	game.queue_free()
	await process_frame


func _finish_odd_league(played, balance: bool) -> void:
	for week_index in Sport.SERIES_WEEKS:
		var focus := _script_focus(played, balance)
		var before_focus := _sum_stat(played.player_roster, focus)
		var room := _room_below_cap(played.player_roster, focus)
		var started: Dictionary = played.begin_match(LINEUP, TACTIC, focus)
		_check(bool(started.get("ok", false)), "week %d failed to start" % (week_index + 1))
		if not bool(started.get("ok", false)):
			return
		var bye_week: bool = str(started.get("player_result", "")) == "bye"
		if bye_week:
			_check(not bool(started.get("player_played", false)), "week %d bye put Lumen Reedmice on the field" % (week_index + 1))
			_check((started["plate_appearances"] as Array).is_empty(), "week %d bye still had a match to watch" % (week_index + 1))
			_check((started["other_matches"] as Array).size() == Sport.MATCHES_PER_WEEK, "week %d bye did not record every other match" % (week_index + 1))
			_check(started.has("bye_index"), "week %d bye index missing" % (week_index + 1))
		else:
			_check(bool(started.get("player_played", false)), "week %d left Lumen Reedmice off the field" % (week_index + 1))
			_check((started["plate_appearances"] as Array).size() == Sport.PAS_PER_MATCH, "week %d was not a full match" % (week_index + 1))
			_check((started["other_matches"] as Array).size() == Sport.MATCHES_PER_WEEK - 1, "week %d did not record the other matches" % (week_index + 1))
		var committed: Dictionary = played.commit_match()
		_check(bool(committed.get("ok", false)), "week %d failed to record" % (week_index + 1))
		if balance:
			_check(
				_sum_stat(played.player_roster, focus) == before_focus + room,
				"week %d did not add 1 %s up to the cap" % [week_index + 1, focus]
			)
	_check(int(played.week) == Sport.SERIES_WEEKS, "the league did not finish")
	_check(played.results.size() == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the league did not record eleven matches a week")
	var bye_counts: Array = []
	var played_counts: Array = []
	for _club in Sport.CLUB_COUNT:
		bye_counts.append(0)
		played_counts.append(0)
	for week_index in Sport.SERIES_WEEKS:
		var first: Dictionary = played.results[week_index * Sport.MATCHES_PER_WEEK]
		var bye_index := int(first.get("bye_index", -1))
		_check(bye_index >= 0 and bye_index < Sport.CLUB_COUNT, "week %d did not name a bye" % (week_index + 1))
		if bye_index >= 0:
			bye_counts[bye_index] = int(bye_counts[bye_index]) + 1
		var seen := {}
		for slot in Sport.MATCHES_PER_WEEK:
			var result: Dictionary = played.results[week_index * Sport.MATCHES_PER_WEEK + slot]
			seen[int(result["home_index"])] = true
			seen[int(result["away_index"])] = true
			played_counts[int(result["home_index"])] = int(played_counts[int(result["home_index"])]) + 1
			played_counts[int(result["away_index"])] = int(played_counts[int(result["away_index"])]) + 1
			_check(int(result.get("bye_index", -1)) == bye_index, "week %d stored two byes" % (week_index + 1))
		_check(seen.size() == Sport.CLUB_COUNT - 1, "week %d did not sit exactly one club" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the club on a bye" % (week_index + 1))
	for count in bye_counts:
		_check(int(count) == Sport.BYES_EACH, "a club does not have two byes")
	for count in played_counts:
		_check(int(count) == Sport.GAMES_EACH, "a club does not play forty-four games")
	var second_bye := int(Sport.SERIES_WEEKS / 2) * Sport.MATCHES_PER_WEEK
	_check(int(played.results[0].get("bye_index", -1)) == Sport.PLAYER_INDEX, "week 1 bye was not Lumen Reedmice")
	_check(int(played.results[second_bye].get("bye_index", -1)) == Sport.PLAYER_INDEX, "the second circle did not repeat the Lumen Reedmice bye")


func _test_twenty_three_club() -> void:
	print("TEST twenty-three clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 23, "club count is not twenty-three")
	_check(Sport.CLUB_NAMES.size() == 23, "club list is not twenty-three clubs")
	_check(str(Sport.CLUB_NAMES[21]) == Sport.TWENTY_SECOND_CLUB, "Brinewharf Avocets was renamed")
	_check(str(Sport.CLUB_NAMES[22]) == Sport.TWENTY_THIRD_CLUB, "Saltwharf Curlews is missing")
	_check(Sport.TWENTY_THIRD_CLUB == "Saltwharf Curlews", "the twenty-third club drifted")
	_check(Sport.TWENTY_THIRD_CLUB != Sport.NINTH_CLUB, "Saltwharf Curlews reused Saltwharf Gulls")
	for earlier in range(22):
		_check(str(Sport.CLUB_NAMES[earlier]) != Sport.TWENTY_THIRD_CLUB, "Saltwharf Curlews reused an earlier name")
	_check(Sport.SERIES_WEEKS == 46, "series is not forty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 11, "a week does not hold eleven matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 44, "a club does not play forty-four games")
	_check(Sport.SCHEDULE_TEXT.contains("eleven matches"), "eleven matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 23rd"), "missing the final does not run through 23rd")
	_check(not Sport.FINAL_TEXT.contains("22nd"), "missing the final still stops at 22nd")
	_check(Sport.FINAL_TEXT.contains("week 46"), "the final does not follow week 46")
	_check(Sport.SEED_RULE.contains("by 23"), "the series seed is not divided by 23")
	_check(not Sport.SEED_RULE.contains("by 22"), "the series seed is still divided by 22")
	_check(Sport.SEED_RULE.contains("remainder 22"), "remainder 22 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Saltwharf Curlews"), "the seed rule omits Saltwharf Curlews")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(22) == 22, "seed 22 did not start with Saltwharf Curlews")
	_check(Sport.seed_start(23) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 22, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(22).begins_with("Saltwharf Curlews"), "remainder 22 did not start with Saltwharf Curlews")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-three-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11, 22]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 22, "appending Saltwharf Curlews did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Saltwharf Curlews to the twenty-two-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 253, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_SECOND_CLUB],
	]
	_check(opening.size() == 11, "week 1 does not list eleven matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 24 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 24 did not repeat the Lumen Reedmice bye")
	for slot in 11:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 11, "week %d does not list eleven matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 22, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 253, "the twenty-three clubs are not a full double round-robin")
	Sport.use_season(22)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-two-club ring changed"
	)
	_check(Sport.week_bye(0) == -1, "the twenty-two-club season gained a bye")
	var dealt_22: Dictionary = Sport.create_clubs(42)
	Sport.use_season(21)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-one-club week 1 bye moved")
	_check(kept.size() == 10, "the twenty-one-club week 1 no longer lists ten matches")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Tidewharf Whimbrels", "the twenty-one-club week 1 list changed")
	Sport.use_season(23)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 22:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_22["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][22]) == _stat_bag(dealt["rosters"][0]), "Saltwharf Curlews were not dealt the same stat lines")
	var sweep = SeriesScript.new(SWEEP_SEED_23)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 557 did not finish 1st")
	_check(sweep.reached_final(), "seed 557 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 4, "Saltmere Kites were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 4, "game 2 did not give Saltmere Kites home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(4) == Sport.PLAYER_INDEX, "game 5 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 2, 8, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "read", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 4:
			left_out += 1
	_check(left_out == 21, "the final did not leave twenty-one clubs out")
	_play_final_game(sweep, 4, "tie", 6, 6, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "eye", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 9, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[2]["player_focus"]) == "legs", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 4, "tie", 4, 4, true)
	_check(not sweep.is_over(), "the second tie ended the series")
	_check(str(sweep.final_games[3]["player_focus"]) == "arm", "game 4 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 5, "the series did not play five games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[4]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[4]["player_focus"]) == "glove", "game 5 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_23)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 23, "a fixed Lash drill did not finish 23rd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 557 drills the lowest stat, finishes 1st, and beats Saltmere Kites 2-1 after 2-8, 6-6, 9-3, 4-4, and 6-4")


func _check_twenty_three_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Saltwharf Curlews",
		"Tidewharf Whimbrels vs Brinewharf Avocets",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list eleven matches and the bye")
	var index := 0
	var eleventh_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 10:
			eleventh_bottom = bottom
			_check(not line.contains("bye"), "the eleventh match was replaced by the bye")
		if i == 11:
			_check(bottom > eleventh_bottom, "the bye line is not below the eleventh match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_twenty_three() -> void:
	print("TEST twenty-three-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 46", "office does not open on a forty-six-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("eleven matches"), "the office does not say there are eleven matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(str(game.rule_label.text).contains("by 23"), "the office does not divide the seed by 23")
	_check(str(game.rule_label.text).contains("Saltwharf Curlews"), "the office omits Saltwharf Curlews")
	_check(str(game.rule_label.text).contains("3rd through 23rd"), "the office still ends the miss at 22nd")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Forty-six weeks means forty-six drills"), "the office does not count forty-six drills")
	_check(str(game.help_label.text).contains("other eleven matches"), "the office help does not count the other eleven matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Saltwharf Curlews"), "week 1 does not list Quaywharf Godwits against Saltwharf Curlews")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list eleven matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_THIRD_CLUB), "the table omits Saltwharf Curlews")
	_check_twenty_three_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 11, "week 1 did not show the other eleven matches")
	_check(str(game.result_label.text).contains("Saltwharf Curlews"), "week 1 did not show Saltwharf Curlews")
	game.queue_free()
	await process_frame


func _test_twenty_four_club() -> void:
	print("TEST twenty-four clubs and the even ring")
	_check(Sport.CLUB_COUNT == 24, "club count is not twenty-four")
	_check(Sport.CLUB_NAMES.size() == 24, "club list is not twenty-four clubs")
	_check(str(Sport.CLUB_NAMES[22]) == Sport.TWENTY_THIRD_CLUB, "Saltwharf Curlews was renamed")
	_check(str(Sport.CLUB_NAMES[23]) == Sport.TWENTY_FOURTH_CLUB, "Mudwharf Knots is missing")
	_check(Sport.TWENTY_FOURTH_CLUB == "Mudwharf Knots", "the twenty-fourth club drifted")
	_check(Sport.TWENTY_FOURTH_CLUB != Sport.SIXTEENTH_CLUB, "Mudwharf Knots reused Quayfen Knots")
	for earlier in range(23):
		_check(str(Sport.CLUB_NAMES[earlier]) != Sport.TWENTY_FOURTH_CLUB, "Mudwharf Knots reused an earlier name")
	_check(Sport.SERIES_WEEKS == 46, "series is not forty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 12, "a week does not hold twelve matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 46, "a club does not play forty-six games")
	_check(Sport.SCHEDULE_TEXT.contains("twelve matches"), "twelve matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("eleven matches"), "the schedule still says eleven matches")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 24th"), "missing the final does not run through 24th")
	_check(not Sport.FINAL_TEXT.contains("23rd"), "missing the final still stops at 23rd")
	_check(Sport.FINAL_TEXT.contains("week 46"), "the final does not follow week 46")
	_check(Sport.SEED_RULE.contains("by 24"), "the series seed is not divided by 24")
	_check(not Sport.SEED_RULE.contains("by 23"), "the series seed is still divided by 23")
	_check(Sport.SEED_RULE.contains("remainder 23"), "remainder 23 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Mudwharf Knots"), "the seed rule omits Mudwharf Knots")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(23) == 23, "seed 23 did not start with Mudwharf Knots")
	_check(Sport.seed_start(24) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 23, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(23).begins_with("Mudwharf Knots"), "remainder 23 did not start with Mudwharf Knots")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-four-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var knots_at: int = Sport.RING.find(23)
	_check(int(Sport.RING[knots_at - 1]) == 22 and int(Sport.RING[knots_at + 1]) == 17, "Mudwharf Knots is not between Saltwharf Curlews and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 23]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 23, "appending Mudwharf Knots did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Mudwharf Knots to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 276, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.TWENTY_FOURTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_SECOND_CLUB],
	]
	_check(opening.size() == 12, "week 1 does not list twelve matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 24 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 24 still has a bye")
	for slot in 12:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 12, "week %d does not list twelve matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 24, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 276, "the twenty-four clubs are not a full double round-robin")
	Sport.use_season(23)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-three-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-three-club week 1 bye moved")
	_check(kept.size() == 11, "the twenty-three-club week 1 no longer lists eleven matches")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Saltwharf Curlews", "the twenty-three-club week 1 list changed")
	var dealt_23: Dictionary = Sport.create_clubs(42)
	Sport.use_season(24)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 23:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_23["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][23]) == _stat_bag(dealt["rosters"][0]), "Mudwharf Knots were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_24)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 493")
	_check(sweep.place() == 1, "seed 493 did not finish 1st")
	_check(sweep.reached_final(), "seed 493 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 8, "Saltwharf Gulls were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 8, "game 2 did not give Saltwharf Gulls home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 4, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "glove", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 8:
			left_out += 1
	_check(left_out == 22, "the final did not leave twenty-two clubs out")
	_play_final_game(sweep, 8, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[8]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_24)
	_play_regular(fixed, false)
	_check(fixed.place() == 24, "a fixed Lash drill did not finish 24th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 493 drills the lowest stat, finishes 1st, and beats Saltwharf Gulls 2-0 after 4-3 and 6-5")


func _check_twenty_four_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Mudwharf Knots",
		"Quaywharf Godwits vs Saltwharf Curlews",
		"Tidewharf Whimbrels vs Brinewharf Avocets",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twelve matches")
	var index := 0
	var eleventh_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 10:
			eleventh_bottom = bottom
		if i == 11:
			_check(bottom > eleventh_bottom, "the twelfth match is not below the eleventh match")
		index += line.length() + 1


func _test_game_flow_twenty_four() -> void:
	print("TEST twenty-four-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 46", "office does not open on a forty-six-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twelve matches"), "the office does not say there are twelve matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 24"), "the office does not divide the seed by 24")
	_check(str(game.rule_label.text).contains("Mudwharf Knots"), "the office omits Mudwharf Knots")
	_check(str(game.rule_label.text).contains("3rd through 24th"), "the office still ends the miss at 23rd")
	_check(str(game.help_label.text).contains("twelve matches"), "the office help does not say twelve matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other eleven matches"), "the office help does not count the other eleven matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Mudwharf Knots"), "week 1 does not list Lockfen Snipes against Mudwharf Knots")
	_check(schedule.contains("Quaywharf Godwits vs Saltwharf Curlews"), "week 1 does not list Quaywharf Godwits against Saltwharf Curlews")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twelve matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_FOURTH_CLUB), "the table omits Mudwharf Knots")
	_check_twenty_four_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 11, "week 1 did not show the other eleven matches")
	_check(str(game.result_label.text).contains("Mudwharf Knots"), "week 1 did not show Mudwharf Knots")
	game.queue_free()
	await process_frame


func _test_twenty_five_club() -> void:
	print("TEST twenty-five clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 25, "club count is not twenty-five")
	_check(Sport.CLUB_NAMES.size() == 25, "club list is not twenty-five clubs")
	_check(str(Sport.CLUB_NAMES[23]) == Sport.TWENTY_FOURTH_CLUB, "Mudwharf Knots was renamed")
	_check(str(Sport.CLUB_NAMES[24]) == Sport.TWENTY_FIFTH_CLUB, "Reefwharf Dunlins is missing")
	_check(Sport.TWENTY_FIFTH_CLUB == "Reefwharf Dunlins", "the twenty-fifth club drifted")
	_check(Sport.TWENTY_FIFTH_CLUB != Sport.EIGHTEENTH_CLUB, "Reefwharf Dunlins reused Wickfen Dunlins")
	for earlier in range(24):
		_check(str(Sport.CLUB_NAMES[earlier]) != Sport.TWENTY_FIFTH_CLUB, "Reefwharf Dunlins reused an earlier name")
	_check(Sport.SERIES_WEEKS == 50, "series is not fifty weeks")
	_check(Sport.MATCHES_PER_WEEK == 12, "a week does not hold twelve matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 48, "a club does not play forty-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("twelve matches"), "twelve matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("eleven matches"), "the schedule still says eleven matches")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 25th"), "missing the final does not run through 25th")
	_check(not Sport.FINAL_TEXT.contains("24th"), "missing the final still stops at 24th")
	_check(Sport.FINAL_TEXT.contains("week 50"), "the final does not follow week 50")
	_check(Sport.SEED_RULE.contains("by 25"), "the series seed is not divided by 25")
	_check(not Sport.SEED_RULE.contains("by 24"), "the series seed is still divided by 24")
	_check(Sport.SEED_RULE.contains("remainder 24"), "remainder 24 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Reefwharf Dunlins"), "the seed rule omits Reefwharf Dunlins")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(24) == 24, "seed 24 did not start with Reefwharf Dunlins")
	_check(Sport.seed_start(25) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 24, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(24).begins_with("Reefwharf Dunlins"), "remainder 24 did not start with Reefwharf Dunlins")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-five-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var dunlins_at: int = Sport.RING.find(24)
	_check(int(Sport.RING[dunlins_at - 1]) == 23 and int(Sport.RING[dunlins_at + 1]) == 17, "Reefwharf Dunlins is not between Mudwharf Knots and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11, 24]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 24, "appending Reefwharf Dunlins did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Reefwharf Dunlins to the twenty-four-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 300, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_THIRD_CLUB],
	]
	_check(opening.size() == 12, "week 1 does not list twelve matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 26 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 26 did not repeat the Lumen Reedmice bye")
	for slot in 12:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 12, "week %d does not list twelve matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 24, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 300, "the twenty-five clubs are not a full double round-robin")
	Sport.use_season(24)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-four-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the twenty-four-club season gained a bye")
	_check(kept.size() == 12, "the twenty-four-club week 1 no longer lists twelve matches")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Mudwharf Knots", "the twenty-four-club week 1 list changed")
	var dealt_24: Dictionary = Sport.create_clubs(42)
	Sport.use_season(25)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 24:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_24["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][24]) == _stat_bag(dealt["rosters"][0]), "Reefwharf Dunlins were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_25)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 417 did not finish 1st")
	_check(sweep.reached_final(), "seed 417 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 8, "Saltwharf Gulls were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 8, "game 2 did not give Saltwharf Gulls home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(4) == Sport.PLAYER_INDEX, "game 5 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 9, 5, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "read", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 8:
			left_out += 1
	_check(left_out == 23, "the final did not leave twenty-three clubs out")
	_play_final_game(sweep, 8, "tie", 5, 5, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "glove", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 6, 8, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[2]["player_focus"]) == "arm", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 8, "tie", 6, 6, true)
	_check(not sweep.is_over(), "the second tie ended the series")
	_check(str(sweep.final_games[3]["player_focus"]) == "eye", "game 4 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "tie", 3, 3, true)
	_check(not sweep.is_over(), "the third tie ended the series")
	_check(str(sweep.final_games[4]["player_focus"]) == "read", "game 5 did not drill the lowest stat")
	_play_final_game(sweep, 8, "win", 9, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 6, "the series did not play six games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[8]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[5]["player_focus"]) == "lash", "game 6 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_25)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 25, "a fixed Lash drill did not finish 25th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 417 drills the lowest stat, finishes 1st, and beats Saltwharf Gulls 2-1 after 9-5, 5-5, 6-8, 6-6, 3-3, and 9-3")


func _check_twenty_five_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Reefwharf Dunlins",
		"Tidewharf Whimbrels vs Mudwharf Knots",
		"Brinewharf Avocets vs Saltwharf Curlews",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twelve matches and the bye")
	var index := 0
	var twelfth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 11:
			twelfth_bottom = bottom
			_check(not line.contains("bye"), "the twelfth match was replaced by the bye")
		if i == 12:
			_check(bottom > twelfth_bottom, "the bye line is not below the twelfth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_twenty_five() -> void:
	print("TEST twenty-five-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 50", "office does not open on a fifty-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twelve matches"), "the office does not say there are twelve matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(str(game.rule_label.text).contains("by 25"), "the office does not divide the seed by 25")
	_check(str(game.rule_label.text).contains("Reefwharf Dunlins"), "the office omits Reefwharf Dunlins")
	_check(str(game.rule_label.text).contains("3rd through 25th"), "the office still ends the miss at 24th")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Fifty weeks means fifty drills"), "the office does not count fifty drills")
	_check(str(game.help_label.text).contains("other twelve matches"), "the office help does not count the other twelve matches")
	_check(str(game.help_label.text).contains("other eleven matches"), "the office help does not count the other eleven matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Reefwharf Dunlins"), "week 1 does not list Quaywharf Godwits against Reefwharf Dunlins")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twelve matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_FIFTH_CLUB), "the table omits Reefwharf Dunlins")
	_check_twenty_five_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 12, "week 1 did not show the other twelve matches")
	_check(str(game.result_label.text).contains("Reefwharf Dunlins"), "week 1 did not show Reefwharf Dunlins")
	game.queue_free()
	await process_frame


func _test_twenty_six_club() -> void:
	print("TEST twenty-six clubs and the even ring")
	_check(Sport.CLUB_COUNT == 26, "club count is not twenty-six")
	_check(Sport.CLUB_NAMES.size() == 26, "club list is not twenty-six clubs")
	_check(str(Sport.CLUB_NAMES[24]) == Sport.TWENTY_FIFTH_CLUB, "Reefwharf Dunlins was renamed")
	_check(str(Sport.CLUB_NAMES[25]) == Sport.TWENTY_SIXTH_CLUB, "Barwharf Sanderlings is missing")
	_check(Sport.TWENTY_SIXTH_CLUB == "Barwharf Sanderlings", "the twenty-sixth club drifted")
	_check(Sport.TWENTY_SIXTH_CLUB != Sport.EIGHTEENTH_CLUB, "Barwharf Sanderlings reused Wickfen Dunlins")
	_check(Sport.TWENTY_SIXTH_CLUB != Sport.TWENTY_FIFTH_CLUB, "Barwharf Sanderlings reused Reefwharf Dunlins")
	for earlier in range(25):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.TWENTY_SIXTH_CLUB, "Barwharf Sanderlings reused an earlier name")
		_check(not earlier_name.contains("Barwharf"), "Barwharf was already a club name")
		_check(not earlier_name.contains("Sanderlings"), "Sanderlings was already a club name")
	_check(Sport.SERIES_WEEKS == 50, "series is not fifty weeks")
	_check(Sport.MATCHES_PER_WEEK == 13, "a week does not hold thirteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 50, "a club does not play fifty games")
	_check(Sport.SCHEDULE_TEXT.contains("thirteen matches"), "thirteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twelve matches"), "the schedule still says twelve matches")
	_check(not Sport.SCHEDULE_TEXT.contains("eleven matches"), "the schedule still says eleven matches")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 26th"), "missing the final does not run through 26th")
	_check(not Sport.FINAL_TEXT.contains("25th"), "missing the final still stops at 25th")
	_check(Sport.FINAL_TEXT.contains("week 50"), "the final does not follow week 50")
	_check(Sport.SEED_RULE.contains("by 26"), "the series seed is not divided by 26")
	_check(not Sport.SEED_RULE.contains("by 25"), "the series seed is still divided by 25")
	_check(Sport.SEED_RULE.contains("remainder 25"), "remainder 25 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Barwharf Sanderlings"), "the seed rule omits Barwharf Sanderlings")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(25) == 25, "seed 25 did not start with Barwharf Sanderlings")
	_check(Sport.seed_start(26) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 25, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(25).begins_with("Barwharf Sanderlings"), "remainder 25 did not start with Barwharf Sanderlings")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-six-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var sanderlings_at: int = Sport.RING.find(25)
	_check(int(Sport.RING[sanderlings_at - 1]) == 24 and int(Sport.RING[sanderlings_at + 1]) == 17, "Barwharf Sanderlings is not between Reefwharf Dunlins and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 25]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 25, "appending Barwharf Sanderlings did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Barwharf Sanderlings to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 325, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.TWENTY_SIXTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_THIRD_CLUB],
	]
	_check(opening.size() == 13, "week 1 does not list thirteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 26 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 26 still has a bye")
	for slot in 13:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 13, "week %d does not list thirteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 26, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 325, "the twenty-six clubs are not a full double round-robin")
	Sport.use_season(25)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-five-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-five-club week 1 bye moved")
	_check(kept.size() == 12, "the twenty-five-club week 1 no longer lists twelve matches")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Reefwharf Dunlins", "the twenty-five-club week 1 list changed")
	var dealt_25: Dictionary = Sport.create_clubs(42)
	Sport.use_season(26)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 25:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_25["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][25]) == _stat_bag(dealt["rosters"][0]), "Barwharf Sanderlings were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_26)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 677")
	_check(sweep.place() == 1, "seed 677 did not finish 1st")
	_check(sweep.reached_final(), "seed 677 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 14, "Brinefen Curlews were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 14, "game 2 did not give Brinefen Curlews home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "glove", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 14:
			left_out += 1
	_check(left_out == 24, "the final did not leave twenty-four clubs out")
	_play_final_game(sweep, 14, "loss", 1, 4, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "legs", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[14]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "arm", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_26)
	_play_regular(fixed, false)
	_check(fixed.place() == 26, "a fixed Lash drill did not finish 26th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 677 drills the lowest stat, finishes 1st, and beats Brinefen Curlews 2-1 after 7-6, 1-4, and 3-2")


func _check_twenty_six_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Barwharf Sanderlings",
		"Quaywharf Godwits vs Reefwharf Dunlins",
		"Tidewharf Whimbrels vs Mudwharf Knots",
		"Brinewharf Avocets vs Saltwharf Curlews",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list thirteen matches")
	var index := 0
	var twelfth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 11:
			twelfth_bottom = bottom
		if i == 12:
			_check(bottom > twelfth_bottom, "the thirteenth match is not below the twelfth match")
		index += line.length() + 1


func _test_game_flow_twenty_six() -> void:
	print("TEST twenty-six-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 50", "office does not open on a fifty-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("thirteen matches"), "the office does not say there are thirteen matches")
	_check(not str(game.shape_label.text).contains("twelve matches"), "the office still says twelve matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 26"), "the office does not divide the seed by 26")
	_check(not str(game.rule_label.text).contains("by 25"), "the office still divides the seed by 25")
	_check(str(game.rule_label.text).contains("Barwharf Sanderlings"), "the office omits Barwharf Sanderlings")
	_check(str(game.rule_label.text).contains("3rd through 26th"), "the office still ends the miss at 25th")
	_check(str(game.rule_label.text).contains("week 50"), "the office final does not follow week 50")
	_check(str(game.help_label.text).contains("thirteen matches"), "the office help does not say thirteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twelve matches"), "the office help does not count the other twelve matches")
	_check(not str(game.help_label.text).contains("other eleven matches"), "the office help still counts eleven other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Barwharf Sanderlings"), "week 1 does not list Lockfen Snipes against Barwharf Sanderlings")
	_check(schedule.contains("Quaywharf Godwits vs Reefwharf Dunlins"), "week 1 does not list Quaywharf Godwits against Reefwharf Dunlins")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list thirteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_SIXTH_CLUB), "the table omits Barwharf Sanderlings")
	_check_twenty_six_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 12, "week 1 did not show the other twelve matches")
	_check(str(game.result_label.text).contains("Barwharf Sanderlings"), "week 1 did not show Barwharf Sanderlings")
	game.queue_free()
	await process_frame


func _test_twenty_seven_club() -> void:
	print("TEST twenty-seven clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 27, "club count is not twenty-seven")
	_check(Sport.CLUB_NAMES.size() == 27, "club list is not twenty-seven clubs")
	_check(str(Sport.CLUB_NAMES[25]) == Sport.TWENTY_SIXTH_CLUB, "Barwharf Sanderlings was renamed")
	_check(str(Sport.CLUB_NAMES[26]) == Sport.TWENTY_SEVENTH_CLUB, "Spitwharf Stints is missing")
	_check(Sport.TWENTY_SEVENTH_CLUB == "Spitwharf Stints", "the twenty-seventh club drifted")
	_check(Sport.TWENTY_SEVENTH_CLUB != Sport.TWENTY_SIXTH_CLUB, "Spitwharf Stints reused Barwharf Sanderlings")
	_check(Sport.TWENTY_SEVENTH_CLUB != Sport.EIGHTEENTH_CLUB, "Spitwharf Stints reused Wickfen Dunlins")
	for earlier in range(26):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.TWENTY_SEVENTH_CLUB, "Spitwharf Stints reused an earlier name")
		_check(not earlier_name.contains("Spitwharf"), "Spitwharf was already a club name")
		_check(not earlier_name.contains("Stints"), "Stints was already a club name")
	_check(Sport.SERIES_WEEKS == 54, "series is not fifty-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 13, "a week does not hold thirteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 52, "a club does not play fifty-two games")
	_check(Sport.SCHEDULE_TEXT.contains("thirteen matches"), "thirteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twelve matches"), "the schedule still says twelve matches")
	_check(not Sport.SCHEDULE_TEXT.contains("eleven matches"), "the schedule still says eleven matches")
	_check(not Sport.SCHEDULE_TEXT.contains("ten matches"), "the schedule still says ten matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 27th"), "missing the final does not run through 27th")
	_check(not Sport.FINAL_TEXT.contains("26th"), "missing the final still stops at 26th")
	_check(Sport.FINAL_TEXT.contains("week 54"), "the final does not follow week 54")
	_check(Sport.SEED_RULE.contains("by 27"), "the series seed is not divided by 27")
	_check(not Sport.SEED_RULE.contains("by 26"), "the series seed is still divided by 26")
	_check(Sport.SEED_RULE.contains("remainder 26"), "remainder 26 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Spitwharf Stints"), "the seed rule omits Spitwharf Stints")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(26) == 26, "seed 26 did not start with Spitwharf Stints")
	_check(Sport.seed_start(27) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 26, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(26).begins_with("Spitwharf Stints"), "remainder 26 did not start with Spitwharf Stints")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-seven-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var stints_at: int = Sport.RING.find(26)
	_check(int(Sport.RING[stints_at - 1]) == 25 and int(Sport.RING[stints_at + 1]) == 17, "Spitwharf Stints is not between Barwharf Sanderlings and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11, 26]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 26, "appending Spitwharf Stints did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Spitwharf Stints to the twenty-six-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 351, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_FOURTH_CLUB],
	]
	_check(opening.size() == 13, "week 1 does not list thirteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 28 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 28 did not repeat the Lumen Reedmice bye")
	for slot in 13:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 13, "week %d does not list thirteen matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 26, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 351, "the twenty-seven clubs are not a full double round-robin")
	Sport.use_season(26)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-six-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the twenty-six-club season gained a bye")
	_check(kept.size() == 13, "the twenty-six-club week 1 no longer lists thirteen matches")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Barwharf Sanderlings", "the twenty-six-club week 1 list changed")
	var dealt_26: Dictionary = Sport.create_clubs(42)
	Sport.use_season(27)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 26:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_26["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][26]) == _stat_bag(dealt["rosters"][0]), "Spitwharf Stints were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_27)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 771 did not finish 1st")
	_check(sweep.reached_final(), "seed 771 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 11, "Pellfen Terns were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 11, "game 2 did not give Pellfen Terns home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 4, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "glove", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 11:
			left_out += 1
	_check(left_out == 25, "the final did not leave twenty-five clubs out")
	_play_final_game(sweep, 11, "tie", 6, 6, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "read", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not play three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[11]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "eye", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_27)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 27, "a fixed Lash drill did not finish 27th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 771 drills the lowest stat, finishes 1st, and beats Pellfen Terns 2-0 after 4-3, 6-6, and 7-3")


func _check_twenty_seven_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Spitwharf Stints",
		"Tidewharf Whimbrels vs Barwharf Sanderlings",
		"Brinewharf Avocets vs Reefwharf Dunlins",
		"Saltwharf Curlews vs Mudwharf Knots",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list thirteen matches and the bye")
	var index := 0
	var thirteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 12:
			thirteenth_bottom = bottom
			_check(not line.contains("bye"), "the thirteenth match was replaced by the bye")
		if i == 13:
			_check(bottom > thirteenth_bottom, "the bye line is not below the thirteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_twenty_seven() -> void:
	print("TEST twenty-seven-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 54", "office does not open on a fifty-four-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("thirteen matches"), "the office does not say there are thirteen matches")
	_check(not str(game.shape_label.text).contains("twelve matches"), "the office still says twelve matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 27"), "the office does not divide the seed by 27")
	_check(not str(game.rule_label.text).contains("by 26"), "the office still divides the seed by 26")
	_check(str(game.rule_label.text).contains("Spitwharf Stints"), "the office omits Spitwharf Stints")
	_check(str(game.rule_label.text).contains("3rd through 27th"), "the office still ends the miss at 26th")
	_check(str(game.rule_label.text).contains("week 54"), "the office final does not follow week 54")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Fifty-four weeks means fifty-four drills"), "the office does not count fifty-four drills")
	_check(str(game.help_label.text).contains("other thirteen matches"), "the office help does not count the other thirteen matches")
	_check(str(game.help_label.text).contains("other twelve matches"), "the office help does not count the other twelve matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Spitwharf Stints"), "week 1 does not list Quaywharf Godwits against Spitwharf Stints")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list thirteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_SEVENTH_CLUB), "the table omits Spitwharf Stints")
	_check_twenty_seven_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other thirteen matches"), "week 1 does not count the other thirteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 13, "week 1 did not show the other thirteen matches")
	_check(str(game.result_label.text).contains("Spitwharf Stints"), "week 1 did not show Spitwharf Stints")
	game.queue_free()
	await process_frame


func _test_twenty_eight_club() -> void:
	print("TEST twenty-eight clubs and the even ring")
	_check(Sport.CLUB_COUNT == 28, "club count is not twenty-eight")
	_check(Sport.CLUB_NAMES.size() == 28, "club list is not twenty-eight clubs")
	_check(str(Sport.CLUB_NAMES[26]) == Sport.TWENTY_SEVENTH_CLUB, "Spitwharf Stints was renamed")
	_check(str(Sport.CLUB_NAMES[27]) == Sport.TWENTY_EIGHTH_CLUB, "Shoalwharf Turnstones is missing")
	_check(Sport.TWENTY_EIGHTH_CLUB == "Shoalwharf Turnstones", "the twenty-eighth club drifted")
	_check(Sport.TWENTY_EIGHTH_CLUB != Sport.TWENTY_SEVENTH_CLUB, "Shoalwharf Turnstones reused Spitwharf Stints")
	for earlier in range(27):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.TWENTY_EIGHTH_CLUB, "Shoalwharf Turnstones reused an earlier name")
		_check(not earlier_name.contains("Shoalwharf"), "Shoalwharf was already a club name")
		_check(not earlier_name.contains("Turnstones"), "Turnstones was already a club name")
	_check(Sport.SERIES_WEEKS == 54, "series is not fifty-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 14, "a week does not hold fourteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 54, "a club does not play fifty-four games")
	_check(Sport.SCHEDULE_TEXT.contains("fourteen matches"), "fourteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("thirteen matches"), "the schedule still says thirteen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("twelve matches"), "the schedule still says twelve matches")
	_check(not Sport.SCHEDULE_TEXT.contains("eleven matches"), "the schedule still says eleven matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 28th"), "missing the final does not run through 28th")
	_check(not Sport.FINAL_TEXT.contains("27th"), "missing the final still stops at 27th")
	_check(Sport.FINAL_TEXT.contains("week 54"), "the final does not follow week 54")
	_check(Sport.SEED_RULE.contains("by 28"), "the series seed is not divided by 28")
	_check(not Sport.SEED_RULE.contains("by 27"), "the series seed is still divided by 27")
	_check(Sport.SEED_RULE.contains("remainder 27"), "remainder 27 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Shoalwharf Turnstones"), "the seed rule omits Shoalwharf Turnstones")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(27) == 27, "seed 27 did not start with Shoalwharf Turnstones")
	_check(Sport.seed_start(28) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 27, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(27).begins_with("Shoalwharf Turnstones"), "remainder 27 did not start with Shoalwharf Turnstones")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-eight-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var turnstones_at: int = Sport.RING.find(27)
	_check(int(Sport.RING[turnstones_at - 1]) == 26 and int(Sport.RING[turnstones_at + 1]) == 17, "Shoalwharf Turnstones is not between Spitwharf Stints and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 27]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 27, "appending Shoalwharf Turnstones did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Shoalwharf Turnstones to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 378, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_FOURTH_CLUB],
	]
	_check(opening.size() == 14, "week 1 does not list fourteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 28 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 28 still has a bye")
	for slot in 14:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 14, "week %d does not list fourteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 28, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 378, "the twenty-eight clubs are not a full double round-robin")
	Sport.use_season(27)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-seven-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-seven-club week 1 bye moved")
	_check(kept.size() == 13, "the twenty-seven-club week 1 no longer lists thirteen matches")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Spitwharf Stints", "the twenty-seven-club week 1 list changed")
	var dealt_27: Dictionary = Sport.create_clubs(42)
	Sport.use_season(28)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 27:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_27["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][27]) == _stat_bag(dealt["rosters"][0]), "Shoalwharf Turnstones were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_28)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 788")
	_check(sweep.place() == 1, "seed 788 did not finish 1st")
	_check(sweep.reached_final(), "seed 788 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 11, "Pellfen Terns were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 11, "game 2 did not give Pellfen Terns home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "arm", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 11:
			left_out += 1
	_check(left_out == 26, "the final did not leave twenty-six clubs out")
	_play_final_game(sweep, 11, "loss", 3, 4, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[11]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "eye", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_28)
	_play_regular(fixed, false)
	_check(fixed.place() == 28, "a fixed Lash drill did not finish 28th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 788 drills the lowest stat, finishes 1st, and beats Pellfen Terns 2-1 after 3-2, 3-4, and 6-5")


func _check_twenty_eight_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Shoalwharf Turnstones",
		"Quaywharf Godwits vs Spitwharf Stints",
		"Tidewharf Whimbrels vs Barwharf Sanderlings",
		"Brinewharf Avocets vs Reefwharf Dunlins",
		"Saltwharf Curlews vs Mudwharf Knots",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list fourteen matches")
	var index := 0
	var thirteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 12:
			thirteenth_bottom = bottom
		if i == 13:
			_check(bottom > thirteenth_bottom, "the fourteenth match is not below the thirteenth match")
		index += line.length() + 1


func _test_game_flow_twenty_eight() -> void:
	print("TEST twenty-eight-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 54", "office does not open on a fifty-four-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("fourteen matches"), "the office does not say there are fourteen matches")
	_check(not str(game.shape_label.text).contains("thirteen matches"), "the office still says thirteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 28"), "the office does not divide the seed by 28")
	_check(not str(game.rule_label.text).contains("by 27"), "the office still divides the seed by 27")
	_check(str(game.rule_label.text).contains("Shoalwharf Turnstones"), "the office omits Shoalwharf Turnstones")
	_check(str(game.rule_label.text).contains("3rd through 28th"), "the office still ends the miss at 27th")
	_check(str(game.rule_label.text).contains("week 54"), "the office final does not follow week 54")
	_check(str(game.help_label.text).contains("fourteen matches"), "the office help does not say fourteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other thirteen matches"), "the office help does not count the other thirteen matches")
	_check(not str(game.help_label.text).contains("other twelve matches"), "the office help still counts twelve other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Shoalwharf Turnstones"), "week 1 does not list Lockfen Snipes against Shoalwharf Turnstones")
	_check(schedule.contains("Quaywharf Godwits vs Spitwharf Stints"), "week 1 does not list Quaywharf Godwits against Spitwharf Stints")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list fourteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_EIGHTH_CLUB), "the table omits Shoalwharf Turnstones")
	_check_twenty_eight_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 13, "week 1 did not show the other thirteen matches")
	_check(str(game.result_label.text).contains("Shoalwharf Turnstones"), "week 1 did not show Shoalwharf Turnstones")
	game.queue_free()
	await process_frame


func _test_twenty_nine_club() -> void:
	print("TEST twenty-nine clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 29, "club count is not twenty-nine")
	_check(Sport.CLUB_NAMES.size() == 29, "club list is not twenty-nine clubs")
	_check(str(Sport.CLUB_NAMES[27]) == Sport.TWENTY_EIGHTH_CLUB, "Shoalwharf Turnstones was renamed")
	_check(str(Sport.CLUB_NAMES[28]) == Sport.TWENTY_NINTH_CLUB, "Skerrywharf Plovers is missing")
	_check(Sport.TWENTY_NINTH_CLUB == "Skerrywharf Plovers", "the twenty-ninth club drifted")
	_check(Sport.TWENTY_NINTH_CLUB != Sport.TWENTY_EIGHTH_CLUB, "Skerrywharf Plovers reused Shoalwharf Turnstones")
	_check(Sport.TWENTY_NINTH_CLUB != Sport.TWENTIETH_CLUB, "Skerrywharf Plovers reused Quaywharf Godwits")
	_check(Sport.TWENTY_NINTH_CLUB != Sport.TWENTY_SIXTH_CLUB, "Skerrywharf Plovers reused Barwharf Sanderlings")
	_check(Sport.TWENTY_NINTH_CLUB != Sport.TWENTY_SEVENTH_CLUB, "Skerrywharf Plovers reused Spitwharf Stints")
	for earlier in range(28):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.TWENTY_NINTH_CLUB, "Skerrywharf Plovers reused an earlier name")
		_check(not earlier_name.contains("Skerrywharf"), "Skerrywharf was already a club name")
		_check(not earlier_name.contains("Plovers"), "Plovers was already a club name")
	_check(Sport.SERIES_WEEKS == 58, "series is not fifty-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 14, "a week does not hold fourteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 56, "a club does not play fifty-six games")
	_check(Sport.SCHEDULE_TEXT.contains("fourteen matches"), "fourteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("thirteen matches"), "the schedule still says thirteen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("twelve matches"), "the schedule still says twelve matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 29th"), "missing the final does not run through 29th")
	_check(not Sport.FINAL_TEXT.contains("28th"), "missing the final still stops at 28th")
	_check(Sport.FINAL_TEXT.contains("week 58"), "the final does not follow week 58")
	_check(Sport.SEED_RULE.contains("by 29"), "the series seed is not divided by 29")
	_check(not Sport.SEED_RULE.contains("by 28"), "the series seed is still divided by 28")
	_check(Sport.SEED_RULE.contains("remainder 28"), "remainder 28 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Skerrywharf Plovers"), "the seed rule omits Skerrywharf Plovers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(28) == 28, "seed 28 did not start with Skerrywharf Plovers")
	_check(Sport.seed_start(29) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 28, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(28).begins_with("Skerrywharf Plovers"), "remainder 28 did not start with Skerrywharf Plovers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-nine-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var plovers_at: int = Sport.RING.find(28)
	_check(int(Sport.RING[plovers_at - 1]) == 27 and int(Sport.RING[plovers_at + 1]) == 17, "Skerrywharf Plovers is not between Shoalwharf Turnstones and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11, 28]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 28, "appending Skerrywharf Plovers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Skerrywharf Plovers to the twenty-eight-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 406, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_FIFTH_CLUB],
	]
	_check(opening.size() == 14, "week 1 does not list fourteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 30 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 30 did not repeat the Lumen Reedmice bye")
	for slot in 14:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 14, "week %d does not list fourteen matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 28, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 406, "the twenty-nine clubs are not a full double round-robin")
	Sport.use_season(28)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the twenty-eight-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the twenty-eight-club season gained a bye")
	_check(kept.size() == 14, "the twenty-eight-club week 1 no longer lists fourteen matches")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Shoalwharf Turnstones", "the twenty-eight-club week 1 list changed")
	var dealt_28: Dictionary = Sport.create_clubs(42)
	Sport.use_season(29)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 28:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_28["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][28]) == _stat_bag(dealt["rosters"][0]), "Skerrywharf Plovers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_29)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 881 did not finish 1st")
	_check(sweep.reached_final(), "seed 881 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 15, "Quayfen Knots were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 15, "game 2 did not give Quayfen Knots home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 7, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "arm", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 15:
			left_out += 1
	_check(left_out == 27, "the final did not leave twenty-seven clubs out")
	_play_final_game(sweep, 15, "loss", 4, 7, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "read", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[15]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_29)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 29, "a fixed Lash drill did not finish 29th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 881 drills the lowest stat, finishes 1st, and beats Quayfen Knots 2-1 after 8-7, 4-7, and 6-5")


func _check_twenty_nine_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Skerrywharf Plovers",
		"Tidewharf Whimbrels vs Shoalwharf Turnstones",
		"Brinewharf Avocets vs Spitwharf Stints",
		"Saltwharf Curlews vs Barwharf Sanderlings",
		"Mudwharf Knots vs Reefwharf Dunlins",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list fourteen matches and the bye")
	var index := 0
	var fourteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 13:
			fourteenth_bottom = bottom
			_check(not line.contains("bye"), "the fourteenth match was replaced by the bye")
		if i == 14:
			_check(bottom > fourteenth_bottom, "the bye line is not below the fourteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_twenty_nine() -> void:
	print("TEST twenty-nine-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 58", "office does not open on a fifty-eight-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("fourteen matches"), "the office does not say there are fourteen matches")
	_check(not str(game.shape_label.text).contains("thirteen matches"), "the office still says thirteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 29"), "the office does not divide the seed by 29")
	_check(not str(game.rule_label.text).contains("by 28"), "the office still divides the seed by 28")
	_check(str(game.rule_label.text).contains("Skerrywharf Plovers"), "the office omits Skerrywharf Plovers")
	_check(str(game.rule_label.text).contains("3rd through 29th"), "the office still ends the miss at 28th")
	_check(str(game.rule_label.text).contains("week 58"), "the office final does not follow week 58")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Fifty-eight weeks means fifty-eight drills"), "the office does not count fifty-eight drills")
	_check(str(game.help_label.text).contains("other fourteen matches"), "the office help does not count the other fourteen matches")
	_check(str(game.help_label.text).contains("other thirteen matches"), "the office help does not count the other thirteen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Skerrywharf Plovers"), "week 1 does not list Quaywharf Godwits against Skerrywharf Plovers")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list fourteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.TWENTY_NINTH_CLUB), "the table omits Skerrywharf Plovers")
	_check_twenty_nine_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other fourteen matches"), "week 1 does not count the other fourteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 14, "week 1 did not show the other fourteen matches")
	_check(str(game.result_label.text).contains("Skerrywharf Plovers"), "week 1 did not show Skerrywharf Plovers")
	game.queue_free()
	await process_frame


func _test_thirty_club() -> void:
	print("TEST thirty clubs and the even ring")
	_check(Sport.CLUB_COUNT == 30, "club count is not thirty")
	_check(Sport.CLUB_NAMES.size() == 30, "club list is not thirty clubs")
	_check(str(Sport.CLUB_NAMES[28]) == Sport.TWENTY_NINTH_CLUB, "Skerrywharf Plovers was renamed")
	_check(str(Sport.CLUB_NAMES[29]) == Sport.THIRTIETH_CLUB, "Creekwharf Willets is missing")
	_check(Sport.THIRTIETH_CLUB == "Creekwharf Willets", "the thirtieth club drifted")
	_check(Sport.THIRTIETH_CLUB != Sport.TWENTY_NINTH_CLUB, "Creekwharf Willets reused Skerrywharf Plovers")
	for earlier in range(29):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTIETH_CLUB, "Creekwharf Willets reused an earlier name")
		_check(not earlier_name.contains("Creekwharf"), "Creekwharf was already a club name")
		_check(not earlier_name.contains("Willets"), "Willets was already a club name")
	_check(Sport.SERIES_WEEKS == 58, "series is not fifty-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 15, "a week does not hold fifteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 58, "a club does not play fifty-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("fifteen matches"), "fifteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("fourteen matches"), "the schedule still says fourteen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("thirteen matches"), "the schedule still says thirteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 30th"), "missing the final does not run through 30th")
	_check(not Sport.FINAL_TEXT.contains("29th"), "missing the final still stops at 29th")
	_check(Sport.FINAL_TEXT.contains("week 58"), "the final does not follow week 58")
	_check(Sport.SEED_RULE.contains("by 30"), "the series seed is not divided by 30")
	_check(not Sport.SEED_RULE.contains("by 29"), "the series seed is still divided by 29")
	_check(Sport.SEED_RULE.contains("remainder 29"), "remainder 29 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Creekwharf Willets"), "the seed rule omits Creekwharf Willets")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(29) == 29, "seed 29 did not start with Creekwharf Willets")
	_check(Sport.seed_start(30) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 29, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(29).begins_with("Creekwharf Willets"), "remainder 29 did not start with Creekwharf Willets")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var willets_at: int = Sport.RING.find(29)
	_check(int(Sport.RING[willets_at - 1]) == 28 and int(Sport.RING[willets_at + 1]) == 17, "Creekwharf Willets is not between Skerrywharf Plovers and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 29]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 29, "appending Creekwharf Willets did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Creekwharf Willets to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 435, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_FIFTH_CLUB],
	]
	_check(opening.size() == 15, "week 1 does not list fifteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 30 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 30 still has a bye")
	for slot in 15:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 15, "week %d does not list fifteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 30, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 435, "the thirty clubs are not a full double round-robin")
	Sport.use_season(29)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the twenty-nine-club ring changed"
	)
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the twenty-nine-club week 1 bye moved")
	_check(kept.size() == 14, "the twenty-nine-club week 1 no longer lists fourteen matches")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Skerrywharf Plovers", "the twenty-nine-club week 1 list changed")
	var dealt_29: Dictionary = Sport.create_clubs(42)
	Sport.use_season(30)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 29:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_29["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][29]) == _stat_bag(dealt["rosters"][0]), "Creekwharf Willets were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_30)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 2267")
	_check(sweep.place() == 1, "seed 2267 did not finish 1st")
	_check(sweep.reached_final(), "seed 2267 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 12, "Southfen Coots were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 12, "game 2 did not give Southfen Coots home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 12:
			left_out += 1
	_check(left_out == 28, "the final did not leave twenty-eight clubs out")
	_play_final_game(sweep, 12, "loss", 2, 3, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "legs", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[12]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "arm", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_30)
	_play_regular(fixed, false)
	_check(fixed.place() == 30, "a fixed Lash drill did not finish 30th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 2267 drills the lowest stat, finishes 1st, and beats Southfen Coots 2-1 after 6-3, 2-3, and 6-5")


func _check_thirty_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Creekwharf Willets",
		"Quaywharf Godwits vs Skerrywharf Plovers",
		"Tidewharf Whimbrels vs Shoalwharf Turnstones",
		"Brinewharf Avocets vs Spitwharf Stints",
		"Saltwharf Curlews vs Barwharf Sanderlings",
		"Mudwharf Knots vs Reefwharf Dunlins",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list fifteen matches")
	var index := 0
	var fourteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 13:
			fourteenth_bottom = bottom
		if i == 14:
			_check(bottom > fourteenth_bottom, "the fifteenth match is not below the fourteenth match")
		index += line.length() + 1


func _test_game_flow_thirty() -> void:
	print("TEST thirty-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 58", "office does not open on a fifty-eight-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("fifteen matches"), "the office does not say there are fifteen matches")
	_check(not str(game.shape_label.text).contains("fourteen matches"), "the office still says fourteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 30"), "the office does not divide the seed by 30")
	_check(not str(game.rule_label.text).contains("by 29"), "the office still divides the seed by 29")
	_check(str(game.rule_label.text).contains("Creekwharf Willets"), "the office omits Creekwharf Willets")
	_check(str(game.rule_label.text).contains("3rd through 30th"), "the office still ends the miss at 29th")
	_check(str(game.rule_label.text).contains("week 58"), "the office final does not follow week 58")
	_check(str(game.help_label.text).contains("fifteen matches"), "the office help does not say fifteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other fourteen matches"), "the office help does not count the other fourteen matches")
	_check(not str(game.help_label.text).contains("other thirteen matches"), "the office help still counts thirteen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Creekwharf Willets"), "week 1 does not list Lockfen Snipes against Creekwharf Willets")
	_check(schedule.contains("Quaywharf Godwits vs Skerrywharf Plovers"), "week 1 does not list Quaywharf Godwits against Skerrywharf Plovers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list fifteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTIETH_CLUB), "the table omits Creekwharf Willets")
	_check_thirty_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 14, "week 1 did not show the other fourteen matches")
	_check(str(game.result_label.text).contains("Creekwharf Willets"), "week 1 did not show Creekwharf Willets")
	game.queue_free()
	await process_frame


func _test_thirty_one_club() -> void:
	print("TEST thirty-one clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 31, "club count is not thirty-one")
	_check(Sport.CLUB_NAMES.size() == 31, "club list is not thirty-one clubs")
	_check(str(Sport.CLUB_NAMES[29]) == Sport.THIRTIETH_CLUB, "Creekwharf Willets was renamed")
	_check(str(Sport.CLUB_NAMES[30]) == Sport.THIRTY_FIRST_CLUB, "Holmfen Dowitchers is missing")
	_check(Sport.THIRTY_FIRST_CLUB == "Holmfen Dowitchers", "the thirty-first club drifted")
	_check(Sport.THIRTY_FIRST_CLUB != Sport.THIRTIETH_CLUB, "Holmfen Dowitchers reused Creekwharf Willets")
	for earlier in range(30):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_FIRST_CLUB, "Holmfen Dowitchers reused an earlier name")
		_check(not earlier_name.contains("Holmfen"), "Holmfen was already a club name")
		_check(not earlier_name.contains("Dowitchers"), "Dowitchers was already a club name")
	_check(Sport.SERIES_WEEKS == 62, "series is not sixty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 15, "a week does not hold fifteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 60, "a club does not play sixty games")
	_check(Sport.SCHEDULE_TEXT.contains("fifteen matches"), "fifteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("fourteen matches"), "the schedule still says fourteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 31st"), "missing the final does not run through 31st")
	_check(not Sport.FINAL_TEXT.contains("30th"), "missing the final still stops at 30th")
	_check(Sport.FINAL_TEXT.contains("week 62"), "the final does not follow week 62")
	_check(Sport.SEED_RULE.contains("by 31"), "the series seed is not divided by 31")
	_check(not Sport.SEED_RULE.contains("by 30"), "the series seed is still divided by 30")
	_check(Sport.SEED_RULE.contains("remainder 30"), "remainder 30 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Holmfen Dowitchers"), "the seed rule omits Holmfen Dowitchers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(30) == 30, "seed 30 did not start with Holmfen Dowitchers")
	_check(Sport.seed_start(31) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 30, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(30).begins_with("Holmfen Dowitchers"), "remainder 30 did not start with Holmfen Dowitchers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-one-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var dowitchers_at: int = Sport.RING.find(30)
	_check(int(Sport.RING[dowitchers_at - 1]) == 29 and int(Sport.RING[dowitchers_at + 1]) == 17, "Holmfen Dowitchers is not between Creekwharf Willets and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11, 30]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 30, "appending Holmfen Dowitchers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Holmfen Dowitchers to the thirty-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 465, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.TWENTY_SIXTH_CLUB],
	]
	_check(opening.size() == 15, "week 1 does not list fifteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 32 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 32 did not repeat the Lumen Reedmice bye")
	for slot in 15:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 15, "week %d does not list fifteen matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 30, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 465, "the thirty-one clubs are not a full double round-robin")
	Sport.use_season(30)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-club ring changed"
	)
	_check(Sport.SERIES_WEEKS == 58, "the thirty-club season did not stay at fifty-eight weeks")
	_check(Sport.BYES_EACH == 0, "the thirty-club season gained a bye")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-club week 1 gained a bye")
	_check(kept.size() == 15, "the thirty-club week 1 no longer lists fifteen matches")
	_check(str(kept[0]["home_club"]) == "Lumen Reedmice" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Creekwharf Willets", "the thirty-club week 1 list changed")
	_check(str(kept[10]["home_club"]) == "Quaywharf Godwits" and str(kept[10]["away_club"]) == "Skerrywharf Plovers", "the thirty-club week 1 Godwits fixture changed")
	var dealt_30: Dictionary = Sport.create_clubs(42)
	Sport.use_season(31)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 30:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_30["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][30]) == _stat_bag(dealt["rosters"][0]), "Holmfen Dowitchers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_31)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 3335 did not finish 1st")
	_check(sweep.reached_final(), "seed 3335 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 12, "Southfen Coots were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 12, "game 2 did not give Southfen Coots home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 2, 4, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "read", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 12:
			left_out += 1
	_check(left_out == 29, "the final did not leave twenty-nine clubs out")
	_play_final_game(sweep, 12, "win", 5, 4, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 9, 7, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[12]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_31)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 31, "a fixed Lash drill did not finish 31st")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 3335 drills the lowest stat, finishes 1st, and beats Southfen Coots 2-1 after 2-4, 5-4, and 9-7")


func _check_thirty_one_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Holmfen Dowitchers",
		"Tidewharf Whimbrels vs Creekwharf Willets",
		"Brinewharf Avocets vs Skerrywharf Plovers",
		"Saltwharf Curlews vs Shoalwharf Turnstones",
		"Mudwharf Knots vs Spitwharf Stints",
		"Reefwharf Dunlins vs Barwharf Sanderlings",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list fifteen matches and the bye")
	var index := 0
	var fifteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 14:
			fifteenth_bottom = bottom
			_check(not line.contains("bye"), "the fifteenth match was replaced by the bye")
		if i == 15:
			_check(bottom > fifteenth_bottom, "the bye line is not below the fifteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_thirty_one() -> void:
	print("TEST thirty-one-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 62", "office does not open on a sixty-two-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("fifteen matches"), "the office does not say there are fifteen matches")
	_check(not str(game.shape_label.text).contains("fourteen matches"), "the office still says fourteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 31"), "the office does not divide the seed by 31")
	_check(not str(game.rule_label.text).contains("by 30"), "the office still divides the seed by 30")
	_check(str(game.rule_label.text).contains("Holmfen Dowitchers"), "the office omits Holmfen Dowitchers")
	_check(str(game.rule_label.text).contains("3rd through 31st"), "the office still ends the miss at 30th")
	_check(str(game.rule_label.text).contains("week 62"), "the office final does not follow week 62")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Sixty-two weeks means sixty-two drills"), "the office does not count sixty-two drills")
	_check(str(game.help_label.text).contains("other fifteen matches"), "the office help does not count the other fifteen matches")
	_check(str(game.help_label.text).contains("other fourteen matches"), "the office help does not count the other fourteen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Holmfen Dowitchers"), "week 1 does not list Quaywharf Godwits against Holmfen Dowitchers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list fifteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_FIRST_CLUB), "the table omits Holmfen Dowitchers")
	_check_thirty_one_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other fifteen matches"), "week 1 does not count the other fifteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 15, "week 1 did not show the other fifteen matches")
	_check(str(game.result_label.text).contains("Holmfen Dowitchers"), "week 1 did not show Holmfen Dowitchers")
	game.queue_free()
	await process_frame

func _test_thirty_two_club() -> void:
	print("TEST thirty-two clubs and the even ring")
	_check(Sport.CLUB_COUNT == 32, "club count is not thirty-two")
	_check(Sport.CLUB_NAMES.size() == 32, "club list is not thirty-two clubs")
	_check(str(Sport.CLUB_NAMES[30]) == Sport.THIRTY_FIRST_CLUB, "Holmfen Dowitchers was renamed")
	_check(str(Sport.CLUB_NAMES[31]) == Sport.THIRTY_SECOND_CLUB, "Peatfen Phalaropes is missing")
	_check(Sport.THIRTY_SECOND_CLUB == "Peatfen Phalaropes", "the thirty-second club drifted")
	_check(Sport.THIRTY_SECOND_CLUB != Sport.THIRTY_FIRST_CLUB, "Peatfen Phalaropes reused Holmfen Dowitchers")
	for earlier in range(31):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_SECOND_CLUB, "Peatfen Phalaropes reused an earlier name")
		_check(not earlier_name.contains("Peatfen"), "Peatfen was already a club name")
		_check(not earlier_name.contains("Phalaropes"), "Phalaropes was already a club name")
	_check(Sport.SERIES_WEEKS == 62, "series is not sixty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 16, "a week does not hold sixteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 62, "a club does not play sixty-two games")
	_check(Sport.SCHEDULE_TEXT.contains("sixteen matches"), "sixteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("fifteen matches"), "the schedule still says fifteen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("fourteen matches"), "the schedule still says fourteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 32nd"), "missing the final does not run through 32nd")
	_check(not Sport.FINAL_TEXT.contains("31st"), "missing the final still stops at 31st")
	_check(Sport.FINAL_TEXT.contains("week 62"), "the final does not follow week 62")
	_check(Sport.SEED_RULE.contains("by 32"), "the series seed is not divided by 32")
	_check(not Sport.SEED_RULE.contains("by 31"), "the series seed is still divided by 31")
	_check(Sport.SEED_RULE.contains("remainder 31"), "remainder 31 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Peatfen Phalaropes"), "the seed rule omits Peatfen Phalaropes")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(31) == 31, "seed 31 did not start with Peatfen Phalaropes")
	_check(Sport.seed_start(32) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 31, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(31).begins_with("Peatfen Phalaropes"), "remainder 31 did not start with Peatfen Phalaropes")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-two-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var phalaropes_at: int = Sport.RING.find(31)
	_check(int(Sport.RING[phalaropes_at - 1]) == 30 and int(Sport.RING[phalaropes_at + 1]) == 17, "Peatfen Phalaropes is not between Holmfen Dowitchers and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 31]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 31, "appending Peatfen Phalaropes did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Peatfen Phalaropes to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 496, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.TWENTY_SIXTH_CLUB],
	]
	_check(opening.size() == 16, "week 1 does not list sixteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 32 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 32 still has a bye")
	for slot in 16:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 16, "week %d does not list sixteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 32, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 496, "the thirty-two clubs are not a full double round-robin")
	Sport.use_season(31)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-one-club ring changed"
	)
	_check(Sport.SERIES_WEEKS == 62, "the thirty-one-club season did not stay at sixty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 15, "the thirty-one-club week no longer holds fifteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 60, "the thirty-one-club season no longer plays sixty games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-one-club week 1 bye moved")
	_check(kept.size() == 15, "the thirty-one-club week 1 no longer lists fifteen matches")
	_check(str(kept[0]["home_club"]) == "Southspur Glass" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-one-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Holmfen Dowitchers", "the thirty-one-club week 1 Godwits fixture changed")
	var dealt_31: Dictionary = Sport.create_clubs(42)
	Sport.use_season(32)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 31:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_31["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][31]) == _stat_bag(dealt["rosters"][0]), "Peatfen Phalaropes were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_32)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 21505")
	_check(sweep.place() == 1, "seed 21505 did not finish 1st")
	_check(sweep.reached_final(), "seed 21505 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 12, "Southfen Coots were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 12, "game 2 did not give Southfen Coots home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 0, 5, true)
	_check(not sweep.is_over(), "one result ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 12:
			left_out += 1
	_check(left_out == 30, "the final did not leave thirty clubs out")
	_play_final_game(sweep, 12, "win", 8, 4, true)
	_check(not sweep.is_over(), "two results ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[12]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_32)
	_play_regular(fixed, false)
	_check(fixed.place() == 32, "a fixed Lash drill did not finish 32nd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 21505 drills the lowest stat, finishes 1st, and beats Southfen Coots 2-1 after 0-5, 8-4, and 8-4")


func _check_thirty_two_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Peatfen Phalaropes",
		"Quaywharf Godwits vs Holmfen Dowitchers",
		"Tidewharf Whimbrels vs Creekwharf Willets",
		"Brinewharf Avocets vs Skerrywharf Plovers",
		"Saltwharf Curlews vs Shoalwharf Turnstones",
		"Mudwharf Knots vs Spitwharf Stints",
		"Reefwharf Dunlins vs Barwharf Sanderlings",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list sixteen matches")
	var index := 0
	var fifteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 14:
			fifteenth_bottom = bottom
		if i == 15:
			_check(bottom > fifteenth_bottom, "the sixteenth match is not below the fifteenth match")
		index += line.length() + 1


func _test_game_flow_thirty_two() -> void:
	print("TEST thirty-two-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 62", "office does not open on a sixty-two-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("sixteen matches"), "the office does not say there are sixteen matches")
	_check(not str(game.shape_label.text).contains("fifteen matches"), "the office still says fifteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 32"), "the office does not divide the seed by 32")
	_check(not str(game.rule_label.text).contains("by 31"), "the office still divides the seed by 31")
	_check(str(game.rule_label.text).contains("Peatfen Phalaropes"), "the office omits Peatfen Phalaropes")
	_check(str(game.rule_label.text).contains("3rd through 32nd"), "the office still ends the miss at 31st")
	_check(str(game.rule_label.text).contains("week 62"), "the office final does not follow week 62")
	_check(str(game.help_label.text).contains("sixteen matches"), "the office help does not say sixteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other fifteen matches"), "the office help does not count the other fifteen matches")
	_check(not str(game.help_label.text).contains("other fourteen matches"), "the office help still counts fourteen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Peatfen Phalaropes"), "week 1 does not list Lockfen Snipes against Peatfen Phalaropes")
	_check(schedule.contains("Quaywharf Godwits vs Holmfen Dowitchers"), "week 1 does not list Quaywharf Godwits against Holmfen Dowitchers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list sixteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SECOND_CLUB), "the table omits Peatfen Phalaropes")
	_check_thirty_two_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 15, "week 1 did not show the other fifteen matches")
	_check(str(game.result_label.text).contains("Peatfen Phalaropes"), "week 1 did not show Peatfen Phalaropes")
	game.queue_free()
	await process_frame


func _test_thirty_three_club() -> void:
	print("TEST thirty-three clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 33, "club count is not thirty-three")
	_check(Sport.CLUB_NAMES.size() == 33, "club list is not thirty-three clubs")
	_check(str(Sport.CLUB_NAMES[31]) == Sport.THIRTY_SECOND_CLUB, "Peatfen Phalaropes was renamed")
	_check(str(Sport.CLUB_NAMES[32]) == Sport.THIRTY_THIRD_CLUB, "Siltfen Sandpipers is missing")
	_check(Sport.THIRTY_THIRD_CLUB == "Siltfen Sandpipers", "the thirty-third club drifted")
	_check(Sport.THIRTY_THIRD_CLUB != Sport.THIRTY_SECOND_CLUB, "Siltfen Sandpipers reused Peatfen Phalaropes")
	for earlier in range(32):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_THIRD_CLUB, "Siltfen Sandpipers reused an earlier name")
		_check(not earlier_name.contains("Siltfen"), "Siltfen was already a club name")
		_check(not earlier_name.contains("Sandpipers"), "Sandpipers was already a club name")
	_check(Sport.SERIES_WEEKS == 66, "series is not sixty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 16, "a week does not hold sixteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 64, "a club does not play sixty-four games")
	_check(Sport.SCHEDULE_TEXT.contains("sixteen matches"), "sixteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("fifteen matches"), "the schedule still says fifteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 33rd"), "missing the final does not run through 33rd")
	_check(not Sport.FINAL_TEXT.contains("32nd"), "missing the final still stops at 32nd")
	_check(Sport.FINAL_TEXT.contains("week 66"), "the final does not follow week 66")
	_check(Sport.SEED_RULE.contains("by 33"), "the series seed is not divided by 33")
	_check(not Sport.SEED_RULE.contains("by 32"), "the series seed is still divided by 32")
	_check(Sport.SEED_RULE.contains("remainder 32"), "remainder 32 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Siltfen Sandpipers"), "the seed rule omits Siltfen Sandpipers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(32) == 32, "seed 32 did not start with Siltfen Sandpipers")
	_check(Sport.seed_start(33) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 32, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(32).begins_with("Siltfen Sandpipers"), "remainder 32 did not start with Siltfen Sandpipers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-three-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var sandpipers_at: int = Sport.RING.find(32)
	_check(int(Sport.RING[sandpipers_at - 1]) == 31 and int(Sport.RING[sandpipers_at + 1]) == 17, "Siltfen Sandpipers is not between Peatfen Phalaropes and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11, 32]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 32, "appending Siltfen Sandpipers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Siltfen Sandpipers to the thirty-two-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 528, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
	]
	_check(opening.size() == 16, "week 1 does not list sixteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 34 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 34 did not repeat the Lumen Reedmice bye")
	for slot in 16:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 16, "week %d does not list sixteen matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 32, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(Sport.week_bye(week_index)), "week %d played the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 528, "the thirty-three clubs are not a full double round-robin")
	Sport.use_season(32)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-two-club ring changed"
	)
	_check(Sport.SERIES_WEEKS == 62, "the thirty-two-club season did not stay at sixty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 16, "the thirty-two-club week no longer holds sixteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-two-club season gained a bye")
	_check(Sport.GAMES_EACH == 62, "the thirty-two-club season no longer plays sixty-two games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-two-club week 1 gained a bye")
	_check(kept.size() == 16, "the thirty-two-club week 1 no longer lists sixteen matches")
	_check(str(kept[0]["home_club"]) == "Lumen Reedmice" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-two-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Peatfen Phalaropes", "the thirty-two-club week 1 list changed")
	var dealt_32: Dictionary = Sport.create_clubs(42)
	Sport.use_season(33)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 32:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_32["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][32]) == _stat_bag(dealt["rosters"][0]), "Siltfen Sandpipers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_33)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 21807 did not finish 1st")
	_check(sweep.reached_final(), "seed 21807 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 20, "Tidewharf Whimbrels were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 20, "game 2 did not give Tidewharf Whimbrels home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 4, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 20:
			left_out += 1
	_check(left_out == 31, "the final did not leave thirty-one clubs out")
	_play_final_game(sweep, 20, "win", 6, 1, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[20]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_33)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 33, "a fixed Lash drill did not finish 33rd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 21807 drills the lowest stat, finishes 1st, and beats Tidewharf Whimbrels 2-0 after 4-3 and 6-1")


func _check_thirty_three_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Siltfen Sandpipers",
		"Tidewharf Whimbrels vs Peatfen Phalaropes",
		"Brinewharf Avocets vs Holmfen Dowitchers",
		"Saltwharf Curlews vs Creekwharf Willets",
		"Mudwharf Knots vs Skerrywharf Plovers",
		"Reefwharf Dunlins vs Shoalwharf Turnstones",
		"Barwharf Sanderlings vs Spitwharf Stints",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list sixteen matches and the bye")
	var index := 0
	var sixteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 15:
			sixteenth_bottom = bottom
			_check(not line.contains("bye"), "the sixteenth match was replaced by the bye")
		if i == 16:
			_check(bottom > sixteenth_bottom, "the bye line is not below the sixteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_thirty_three() -> void:
	print("TEST thirty-three-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 66", "office does not open on a sixty-six-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("sixteen matches"), "the office does not say there are sixteen matches")
	_check(not str(game.shape_label.text).contains("fifteen matches"), "the office still says fifteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 33"), "the office does not divide the seed by 33")
	_check(not str(game.rule_label.text).contains("by 32"), "the office still divides the seed by 32")
	_check(str(game.rule_label.text).contains("Siltfen Sandpipers"), "the office omits Siltfen Sandpipers")
	_check(str(game.rule_label.text).contains("3rd through 33rd"), "the office still ends the miss at 32nd")
	_check(str(game.rule_label.text).contains("week 66"), "the office final does not follow week 66")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Sixty-six weeks means sixty-six drills"), "the office does not count sixty-six drills")
	_check(str(game.help_label.text).contains("other sixteen matches"), "the office help does not count the other sixteen matches")
	_check(str(game.help_label.text).contains("other fifteen matches"), "the office help does not count the other fifteen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Siltfen Sandpipers"), "week 1 does not list Quaywharf Godwits against Siltfen Sandpipers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list sixteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_THIRD_CLUB), "the table omits Siltfen Sandpipers")
	_check_thirty_three_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other sixteen matches"), "week 1 does not count the other sixteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 16, "week 1 did not show the other sixteen matches")
	_check(str(game.result_label.text).contains("Siltfen Sandpipers"), "week 1 did not show Siltfen Sandpipers")
	game.queue_free()
	await process_frame


func _test_thirty_four_club() -> void:
	print("TEST thirty-four clubs and the even ring")
	_check(Sport.CLUB_COUNT == 34, "club count is not thirty-four")
	_check(Sport.CLUB_NAMES.size() == 34, "club list is not thirty-four clubs")
	_check(str(Sport.CLUB_NAMES[32]) == Sport.THIRTY_THIRD_CLUB, "Siltfen Sandpipers was renamed")
	_check(str(Sport.CLUB_NAMES[33]) == Sport.THIRTY_FOURTH_CLUB, "Marshfen Redshanks is missing")
	_check(Sport.THIRTY_FOURTH_CLUB == "Marshfen Redshanks", "the thirty-fourth club drifted")
	_check(Sport.THIRTY_FOURTH_CLUB != Sport.THIRTY_THIRD_CLUB, "Marshfen Redshanks reused Siltfen Sandpipers")
	for earlier in range(33):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_FOURTH_CLUB, "Marshfen Redshanks reused an earlier name")
		_check(not earlier_name.contains("Marshfen"), "Marshfen was already a club name")
		_check(not earlier_name.contains("Redshanks"), "Redshanks was already a club name")
	_check(Sport.SERIES_WEEKS == 66, "series is not sixty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 17, "a week does not hold seventeen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 66, "a club does not play sixty-six games")
	_check(Sport.SCHEDULE_TEXT.contains("seventeen matches"), "seventeen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("sixteen matches"), "the schedule still says sixteen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("fifteen matches"), "the schedule still says fifteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 34th"), "missing the final does not run through 34th")
	_check(not Sport.FINAL_TEXT.contains("33rd"), "missing the final still stops at 33rd")
	_check(Sport.FINAL_TEXT.contains("week 66"), "the final does not follow week 66")
	_check(Sport.SEED_RULE.contains("by 34"), "the series seed is not divided by 34")
	_check(not Sport.SEED_RULE.contains("by 33"), "the series seed is still divided by 33")
	_check(Sport.SEED_RULE.contains("remainder 33"), "remainder 33 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Marshfen Redshanks"), "the seed rule omits Marshfen Redshanks")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(33) == 33, "seed 33 did not start with Marshfen Redshanks")
	_check(Sport.seed_start(34) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 33, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(33).begins_with("Marshfen Redshanks"), "remainder 33 did not start with Marshfen Redshanks")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-four-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var redshanks_at: int = Sport.RING.find(33)
	_check(int(Sport.RING[redshanks_at - 1]) == 32 and int(Sport.RING[redshanks_at + 1]) == 17, "Marshfen Redshanks is not between Siltfen Sandpipers and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 33]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 33, "appending Marshfen Redshanks did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Marshfen Redshanks to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 561, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.TWENTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.TWENTY_SEVENTH_CLUB],
	]
	_check(opening.size() == 17, "week 1 does not list seventeen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 34 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 34 still has a bye")
	for slot in 17:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 17, "week %d does not list seventeen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 34, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 561, "the thirty-four clubs are not a full double round-robin")
	Sport.use_season(33)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-three-club ring changed"
	)
	_check(Sport.SERIES_WEEKS == 66, "the thirty-three-club season did not stay at sixty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 16, "the thirty-three-club week no longer holds sixteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 64, "the thirty-three-club season no longer plays sixty-four games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-three-club week 1 bye moved")
	_check(kept.size() == 16, "the thirty-three-club week 1 no longer lists sixteen matches")
	_check(str(kept[0]["home_club"]) == "Southspur Glass" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-three-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Siltfen Sandpipers", "the thirty-three-club week 1 Godwits fixture changed")
	var dealt_33: Dictionary = Sport.create_clubs(42)
	Sport.use_season(34)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 33:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_33["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][33]) == _stat_bag(dealt["rosters"][0]), "Marshfen Redshanks were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_34)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 22213")
	_check(sweep.place() == 1, "seed 22213 did not finish 1st")
	_check(sweep.reached_final(), "seed 22213 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 32, "Siltfen Sandpipers were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 32, "game 2 did not give Siltfen Sandpipers home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 2, 5, true)
	_check(not sweep.is_over(), "one result ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 32:
			left_out += 1
	_check(left_out == 32, "the final did not leave thirty-two clubs out")
	_play_final_game(sweep, 32, "win", 6, 5, true)
	_check(not sweep.is_over(), "two results ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[32]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_34)
	_play_regular(fixed, false)
	_check(fixed.place() == 34, "a fixed Lash drill did not finish 34th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 22213 drills the lowest stat, finishes 1st, and beats Siltfen Sandpipers 2-1 after 2-5, 6-5, and 8-6")


func _check_thirty_four_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Marshfen Redshanks",
		"Quaywharf Godwits vs Siltfen Sandpipers",
		"Tidewharf Whimbrels vs Peatfen Phalaropes",
		"Brinewharf Avocets vs Holmfen Dowitchers",
		"Saltwharf Curlews vs Creekwharf Willets",
		"Mudwharf Knots vs Skerrywharf Plovers",
		"Reefwharf Dunlins vs Shoalwharf Turnstones",
		"Barwharf Sanderlings vs Spitwharf Stints",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list seventeen matches")
	var index := 0
	var sixteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 15:
			sixteenth_bottom = bottom
		if i == 16:
			_check(bottom > sixteenth_bottom, "the seventeenth match is not below the sixteenth match")
		index += line.length() + 1


func _test_game_flow_thirty_four() -> void:
	print("TEST thirty-four-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 66", "office does not open on a sixty-six-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("seventeen matches"), "the office does not say there are seventeen matches")
	_check(not str(game.shape_label.text).contains("sixteen matches"), "the office still says sixteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 34"), "the office does not divide the seed by 34")
	_check(not str(game.rule_label.text).contains("by 33"), "the office still divides the seed by 33")
	_check(str(game.rule_label.text).contains("Marshfen Redshanks"), "the office omits Marshfen Redshanks")
	_check(str(game.rule_label.text).contains("3rd through 34th"), "the office still ends the miss at 33rd")
	_check(str(game.rule_label.text).contains("week 66"), "the office final does not follow week 66")
	_check(str(game.help_label.text).contains("seventeen matches"), "the office help does not say seventeen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other sixteen matches"), "the office help does not count the other sixteen matches")
	_check(not str(game.help_label.text).contains("other fifteen matches"), "the office help still counts fifteen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Marshfen Redshanks"), "week 1 does not list Lockfen Snipes against Marshfen Redshanks")
	_check(schedule.contains("Quaywharf Godwits vs Siltfen Sandpipers"), "week 1 does not list Quaywharf Godwits against Siltfen Sandpipers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list seventeen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_FOURTH_CLUB), "the table omits Marshfen Redshanks")
	_check_thirty_four_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 16, "week 1 did not show the other sixteen matches")
	_check(str(game.result_label.text).contains("Marshfen Redshanks"), "week 1 did not show Marshfen Redshanks")
	game.queue_free()
	await process_frame


func _test_thirty_five_club() -> void:
	print("TEST thirty-five clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 35, "club count is not thirty-five")
	_check(Sport.CLUB_NAMES.size() == 35, "club list is not thirty-five clubs")
	_check(str(Sport.CLUB_NAMES[33]) == Sport.THIRTY_FOURTH_CLUB, "Marshfen Redshanks was renamed")
	_check(str(Sport.CLUB_NAMES[34]) == Sport.THIRTY_FIFTH_CLUB, "Mossfen Greenshanks is missing")
	_check(Sport.THIRTY_FIFTH_CLUB == "Mossfen Greenshanks", "the thirty-fifth club drifted")
	_check(Sport.THIRTY_FIFTH_CLUB != Sport.THIRTY_FOURTH_CLUB, "Mossfen Greenshanks reused Marshfen Redshanks")
	for earlier in range(34):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_FIFTH_CLUB, "Mossfen Greenshanks reused an earlier name")
		_check(not earlier_name.contains("Mossfen"), "Mossfen was already a club name")
		_check(not earlier_name.contains("Greenshanks"), "Greenshanks was already a club name")
	_check(Sport.SERIES_WEEKS == 70, "series is not seventy weeks")
	_check(Sport.MATCHES_PER_WEEK == 17, "a week does not hold seventeen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 68, "a club does not play sixty-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("seventeen matches"), "seventeen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("sixteen matches"), "the schedule still says sixteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 35th"), "missing the final does not run through 35th")
	_check(not Sport.FINAL_TEXT.contains("34th"), "missing the final still stops at 34th")
	_check(Sport.FINAL_TEXT.contains("week 70"), "the final does not follow week 70")
	_check(Sport.SEED_RULE.contains("by 35"), "the series seed is not divided by 35")
	_check(not Sport.SEED_RULE.contains("by 34"), "the series seed is still divided by 34")
	_check(Sport.SEED_RULE.contains("remainder 34"), "remainder 34 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Mossfen Greenshanks"), "the seed rule omits Mossfen Greenshanks")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(34) == 34, "seed 34 did not start with Mossfen Greenshanks")
	_check(Sport.seed_start(35) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 34, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(34).begins_with("Mossfen Greenshanks"), "remainder 34 did not start with Mossfen Greenshanks")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-five-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var greenshanks_at: int = Sport.RING.find(34)
	_check(int(Sport.RING[greenshanks_at - 1]) == 33 and int(Sport.RING[greenshanks_at + 1]) == 17, "Mossfen Greenshanks is not between Marshfen Redshanks and Wickfen Dunlins")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11, 34]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 34, "appending Mossfen Greenshanks did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Mossfen Greenshanks to the thirty-four-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 595, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.TWENTY_EIGHTH_CLUB],
	]
	_check(opening.size() == 17, "week 1 does not list seventeen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 36 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 36 did not repeat the Lumen Reedmice bye")
	for slot in 17:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 17, "week %d does not list seventeen matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 34, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(33, 0)) == 2, "Marshfen Redshanks does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 595, "the thirty-five clubs are not a full double round-robin")
	Sport.use_season(34)
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-four-club ring changed"
	)
	_check(Sport.SERIES_WEEKS == 66, "the thirty-four-club season did not stay at sixty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 17, "the thirty-four-club week no longer holds seventeen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-four-club season gained a bye")
	_check(Sport.GAMES_EACH == 66, "the thirty-four-club season no longer plays sixty-six games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-four-club week 1 gained a bye")
	_check(kept.size() == 17, "the thirty-four-club week 1 no longer lists seventeen matches")
	_check(str(kept[0]["home_club"]) == "Lumen Reedmice" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-four-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Marshfen Redshanks", "the thirty-four-club week 1 list changed")
	var dealt_34: Dictionary = Sport.create_clubs(42)
	Sport.use_season(35)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 34:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_34["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][34]) == _stat_bag(dealt["rosters"][0]), "Mossfen Greenshanks were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_35)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 22478 did not finish 1st")
	_check(sweep.reached_final(), "seed 22478 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 15, "Quayfen Knots were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 15, "game 2 did not give Quayfen Knots home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 15:
			left_out += 1
	_check(left_out == 33, "the final did not leave thirty-three clubs out")
	_play_final_game(sweep, 15, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[15]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_35)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 35, "a fixed Lash drill did not finish 35th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 22478 drills the lowest stat, finishes 1st, and beats Quayfen Knots 2-0 after 6-5 and 6-5")


func _check_thirty_five_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Mossfen Greenshanks",
		"Tidewharf Whimbrels vs Marshfen Redshanks",
		"Brinewharf Avocets vs Siltfen Sandpipers",
		"Saltwharf Curlews vs Peatfen Phalaropes",
		"Mudwharf Knots vs Holmfen Dowitchers",
		"Reefwharf Dunlins vs Creekwharf Willets",
		"Barwharf Sanderlings vs Skerrywharf Plovers",
		"Spitwharf Stints vs Shoalwharf Turnstones",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list seventeen matches and the bye")
	var index := 0
	var seventeenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 16:
			seventeenth_bottom = bottom
			_check(not line.contains("bye"), "the seventeenth match was replaced by the bye")
		if i == 17:
			_check(bottom > seventeenth_bottom, "the bye line is not below the seventeenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_thirty_five() -> void:
	print("TEST thirty-five-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 70", "office does not open on a seventy-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("seventeen matches"), "the office does not say there are seventeen matches")
	_check(not str(game.shape_label.text).contains("sixteen matches"), "the office still says sixteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 35"), "the office does not divide the seed by 35")
	_check(not str(game.rule_label.text).contains("by 34"), "the office still divides the seed by 34")
	_check(str(game.rule_label.text).contains("Mossfen Greenshanks"), "the office omits Mossfen Greenshanks")
	_check(str(game.rule_label.text).contains("3rd through 35th"), "the office still ends the miss at 34th")
	_check(str(game.rule_label.text).contains("week 70"), "the office final does not follow week 70")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Seventy weeks means seventy drills"), "the office does not count seventy drills")
	_check(str(game.help_label.text).contains("other seventeen matches"), "the office help does not count the other seventeen matches")
	_check(str(game.help_label.text).contains("other sixteen matches"), "the office help does not count the other sixteen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Mossfen Greenshanks"), "week 1 does not list Quaywharf Godwits against Mossfen Greenshanks")
	_check(schedule.contains("Tidewharf Whimbrels vs Marshfen Redshanks"), "week 1 does not list Tidewharf Whimbrels against Marshfen Redshanks")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list seventeen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_FIFTH_CLUB), "the table omits Mossfen Greenshanks")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_FOURTH_CLUB), "the table omits Marshfen Redshanks")
	_check_thirty_five_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other seventeen matches"), "week 1 does not count the other seventeen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 17, "week 1 did not show the other seventeen matches")
	_check(str(game.result_label.text).contains("Mossfen Greenshanks"), "week 1 did not show Mossfen Greenshanks")
	game.queue_free()
	await process_frame


func _test_thirty_six_club() -> void:
	print("TEST thirty-six clubs and the even ring")
	_check(Sport.CLUB_COUNT == 36, "club count is not thirty-six")
	_check(Sport.CLUB_NAMES.size() == 36, "club list is not thirty-six clubs")
	_check(str(Sport.CLUB_NAMES[34]) == Sport.THIRTY_FIFTH_CLUB, "Mossfen Greenshanks was renamed")
	_check(str(Sport.CLUB_NAMES[35]) == Sport.THIRTY_SIXTH_CLUB, "Bogfen Yellowlegs is missing")
	_check(Sport.THIRTY_SIXTH_CLUB == "Bogfen Yellowlegs", "the thirty-sixth club drifted")
	_check(Sport.THIRTY_SIXTH_CLUB != Sport.THIRTY_FIFTH_CLUB, "Bogfen Yellowlegs reused Mossfen Greenshanks")
	for earlier in range(35):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_SIXTH_CLUB, "Bogfen Yellowlegs reused an earlier name")
		_check(not earlier_name.contains("Bogfen"), "Bogfen was already a club name")
		_check(not earlier_name.contains("Yellowlegs"), "Yellowlegs was already a club name")
	_check(Sport.SERIES_WEEKS == 70, "series is not seventy weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "a week does not hold eighteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 70, "a club does not play seventy games")
	_check(Sport.SCHEDULE_TEXT.contains("eighteen matches"), "eighteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("seventeen matches"), "the schedule still says seventeen matches")
	_check(not Sport.SCHEDULE_TEXT.contains("sixteen matches"), "the schedule still says sixteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 36th"), "missing the final does not run through 36th")
	_check(not Sport.FINAL_TEXT.contains("35th"), "missing the final still stops at 35th")
	_check(Sport.FINAL_TEXT.contains("week 70"), "the final does not follow week 70")
	_check(Sport.SEED_RULE.contains("by 36"), "the series seed is not divided by 36")
	_check(not Sport.SEED_RULE.contains("by 35"), "the series seed is still divided by 35")
	_check(Sport.SEED_RULE.contains("remainder 35"), "remainder 35 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Bogfen Yellowlegs"), "the seed rule omits Bogfen Yellowlegs")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(35) == 35, "seed 35 did not start with Bogfen Yellowlegs")
	_check(Sport.seed_start(36) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 35, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(35).begins_with("Bogfen Yellowlegs"), "remainder 35 did not start with Bogfen Yellowlegs")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-six-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var yellowlegs_at: int = Sport.RING.find(35)
	_check(int(Sport.RING[yellowlegs_at - 1]) == 34 and int(Sport.RING[yellowlegs_at + 1]) == 17, "Bogfen Yellowlegs is not between Mossfen Greenshanks and Wickfen Dunlins")
	var greenshanks_at: int = Sport.RING.find(34)
	_check(int(Sport.RING[greenshanks_at - 1]) == 33 and int(Sport.RING[greenshanks_at + 1]) == 35, "Mossfen Greenshanks left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 35]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 35, "appending Bogfen Yellowlegs did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Bogfen Yellowlegs to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 630, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.TWENTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.TWENTY_EIGHTH_CLUB],
	]
	_check(opening.size() == 18, "week 1 does not list eighteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Bogfen Yellowlegs", "week 1 does not send Lockfen Snipes home to Bogfen Yellowlegs")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Mossfen Greenshanks", "week 1 does not keep Mossfen Greenshanks in the circle")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 36 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 36 still has a bye")
	for slot in 18:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 18, "week %d does not list eighteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 36, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 630, "the thirty-six clubs are not a full double round-robin")
	Sport.use_season(35)
	_check(Sport.CLUB_COUNT == 35, "the thirty-five-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-five-club ring changed"
	)
	_check(not Sport.RING.has(35), "the thirty-five-club ring includes Bogfen Yellowlegs")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Bogfen"), "the thirty-five-club season includes Bogfen Yellowlegs")
		_check(not str(club_name).contains("Yellowlegs"), "the thirty-five-club season includes Yellowlegs")
	_check(Sport.SERIES_WEEKS == 70, "the thirty-five-club season did not stay at seventy weeks")
	_check(Sport.MATCHES_PER_WEEK == 17, "the thirty-five-club week no longer holds seventeen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-five-club season lost its bye")
	_check(Sport.GAMES_EACH == 68, "the thirty-five-club season no longer plays sixty-eight games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-five-club week 1 bye moved")
	_check(kept.size() == 17, "the thirty-five-club week 1 no longer lists seventeen matches")
	_check(str(kept[0]["home_club"]) == "Southspur Glass" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-five-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Mossfen Greenshanks", "the thirty-five-club week 1 Mossfen fixture changed")
	var dealt_35: Dictionary = Sport.create_clubs(42)
	Sport.use_season(36)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 35:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_35["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][35]) == _stat_bag(dealt["rosters"][0]), "Bogfen Yellowlegs were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	var sweep = SeriesScript.new(SWEEP_SEED_36)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 22590")
	_check(sweep.place() == 1, "seed 22590 did not finish 1st")
	_check(sweep.reached_final(), "seed 22590 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 10, "Ashwharf Swifts were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 10, "game 2 did not give Ashwharf Swifts home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 5, 4, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 10:
			left_out += 1
	_check(left_out == 34, "the final did not leave thirty-four clubs out")
	_play_final_game(sweep, 10, "tie", 7, 7, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[10]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_36)
	_play_regular(fixed, false)
	_check(fixed.place() == 36, "a fixed Lash drill did not finish 36th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 22590 drills the lowest stat, finishes 1st, and beats Ashwharf Swifts 2-0 after 5-4, 7-7, and 7-6")


func _check_thirty_six_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Bogfen Yellowlegs",
		"Quaywharf Godwits vs Mossfen Greenshanks",
		"Tidewharf Whimbrels vs Marshfen Redshanks",
		"Brinewharf Avocets vs Siltfen Sandpipers",
		"Saltwharf Curlews vs Peatfen Phalaropes",
		"Mudwharf Knots vs Holmfen Dowitchers",
		"Reefwharf Dunlins vs Creekwharf Willets",
		"Barwharf Sanderlings vs Skerrywharf Plovers",
		"Spitwharf Stints vs Shoalwharf Turnstones",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list eighteen matches")
	var index := 0
	var seventeenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 16:
			seventeenth_bottom = bottom
		if i == 17:
			_check(bottom > seventeenth_bottom, "the eighteenth match is not below the seventeenth match")
		index += line.length() + 1


func _test_game_flow_thirty_six() -> void:
	print("TEST thirty-six-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 70", "office does not open on a seventy-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("eighteen matches"), "the office does not say there are eighteen matches")
	_check(not str(game.shape_label.text).contains("seventeen matches"), "the office still says seventeen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 36"), "the office does not divide the seed by 36")
	_check(not str(game.rule_label.text).contains("by 35"), "the office still divides the seed by 35")
	_check(str(game.rule_label.text).contains("Bogfen Yellowlegs"), "the office omits Bogfen Yellowlegs")
	_check(str(game.rule_label.text).contains("Mossfen Greenshanks"), "the office omits Mossfen Greenshanks")
	_check(str(game.rule_label.text).contains("3rd through 36th"), "the office still ends the miss at 35th")
	_check(str(game.rule_label.text).contains("week 70"), "the office final does not follow week 70")
	_check(str(game.help_label.text).contains("eighteen matches"), "the office help does not say eighteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other seventeen matches"), "the office help does not count the other seventeen matches")
	_check(not str(game.help_label.text).contains("other sixteen matches"), "the office help still counts sixteen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Bogfen Yellowlegs"), "week 1 does not list Lockfen Snipes against Bogfen Yellowlegs")
	_check(schedule.contains("Quaywharf Godwits vs Mossfen Greenshanks"), "week 1 does not list Quaywharf Godwits against Mossfen Greenshanks")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list eighteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SIXTH_CLUB), "the table omits Bogfen Yellowlegs")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_FIFTH_CLUB), "the table omits Mossfen Greenshanks")
	_check_thirty_six_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 17, "week 1 did not show the other seventeen matches")
	_check(str(game.result_label.text).contains("Bogfen Yellowlegs"), "week 1 did not show Bogfen Yellowlegs")
	_check(str(game.result_label.text).contains("Mossfen Greenshanks"), "week 1 did not show Mossfen Greenshanks")
	game.queue_free()
	await process_frame


func _test_thirty_seven_club() -> void:
	print("TEST thirty-seven clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 37, "club count is not thirty-seven")
	_check(Sport.CLUB_NAMES.size() == 37, "club list is not thirty-seven clubs")
	_check(str(Sport.CLUB_NAMES[35]) == Sport.THIRTY_SIXTH_CLUB, "Bogfen Yellowlegs was renamed")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers is missing")
	_check(Sport.THIRTY_SEVENTH_CLUB == "Heathfen Tattlers", "the thirty-seventh club drifted")
	_check(Sport.THIRTY_SEVENTH_CLUB != Sport.THIRTY_SIXTH_CLUB, "Heathfen Tattlers reused Bogfen Yellowlegs")
	for earlier in range(36):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers reused an earlier name")
		_check(not earlier_name.contains("Heathfen"), "Heathfen was already a club name")
		_check(not earlier_name.contains("Tattlers"), "Tattlers was already a club name")
	_check(Sport.SERIES_WEEKS == 74, "series is not seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "a week does not hold eighteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 72, "a club does not play seventy-two games")
	_check(Sport.SCHEDULE_TEXT.contains("eighteen matches"), "eighteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("seventeen matches"), "the schedule still says seventeen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 37th"), "missing the final does not run through 37th")
	_check(not Sport.FINAL_TEXT.contains("36th"), "missing the final still stops at 36th")
	_check(Sport.FINAL_TEXT.contains("week 74"), "the final does not follow week 74")
	_check(Sport.SEED_RULE.contains("by 37"), "the series seed is not divided by 37")
	_check(not Sport.SEED_RULE.contains("by 36"), "the series seed is still divided by 36")
	_check(Sport.SEED_RULE.contains("remainder 36"), "remainder 36 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.SEED_RULE.contains("Bogfen Yellowlegs"), "the seed rule omits Bogfen Yellowlegs")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(36) == 36, "seed 36 did not start with Heathfen Tattlers")
	_check(Sport.seed_start(37) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 36, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(36).begins_with("Heathfen Tattlers"), "remainder 36 did not start with Heathfen Tattlers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-seven-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 17, "Heathfen Tattlers is not between Bogfen Yellowlegs and Wickfen Dunlins")
	var yellowlegs_at: int = Sport.RING.find(35)
	_check(int(Sport.RING[yellowlegs_at - 1]) == 34 and int(Sport.RING[yellowlegs_at + 1]) == 36, "Bogfen Yellowlegs left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11, 36]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 36, "appending Heathfen Tattlers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Heathfen Tattlers to the thirty-six-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 666, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.TWENTY_NINTH_CLUB],
	]
	_check(opening.size() == 18, "week 1 does not list eighteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Heathfen Tattlers", "week 1 does not send Quaywharf Godwits home to Heathfen Tattlers")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Bogfen Yellowlegs", "week 1 does not keep Bogfen Yellowlegs in the circle")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 38 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 38 did not repeat the Lumen Reedmice bye")
	for slot in 18:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 18, "week %d does not list eighteen matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 36, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(35, 0)) == 2, "Bogfen Yellowlegs does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 666, "the thirty-seven clubs are not a full double round-robin")
	Sport.use_season(36)
	_check(Sport.CLUB_COUNT == 36, "the thirty-six-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-six-club ring changed"
	)
	_check(not Sport.RING.has(36), "the thirty-six-club ring includes Heathfen Tattlers")
	_check(not Sport.RING.has(Sport.BYE), "the thirty-six-club ring gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Heathfen"), "the thirty-six-club season includes Heathfen Tattlers")
		_check(not str(club_name).contains("Tattlers"), "the thirty-six-club season includes Tattlers")
	_check(Sport.SERIES_WEEKS == 70, "the thirty-six-club season did not stay at seventy weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-six-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-six-club season gained a bye")
	_check(Sport.GAMES_EACH == 70, "the thirty-six-club season no longer plays seventy games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-six-club week 1 gained a bye")
	_check(kept.size() == 18, "the thirty-six-club week 1 no longer lists eighteen matches")
	_check(str(kept[0]["home_club"]) == "Lumen Reedmice" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-six-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Bogfen Yellowlegs", "the thirty-six-club week 1 Bogfen fixture changed")
	_check(str(kept[10]["home_club"]) == "Quaywharf Godwits" and str(kept[10]["away_club"]) == "Mossfen Greenshanks", "the thirty-six-club week 1 Mossfen fixture changed")
	var dealt_36: Dictionary = Sport.create_clubs(42)
	Sport.use_season(37)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 36:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_36["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][36]) == _stat_bag(dealt["rosters"][0]), "Heathfen Tattlers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_thirty_seven_final()


func _script_thirty_seven_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_37)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 22953 did not finish 1st")
	_check(sweep.reached_final(), "seed 22953 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 9, "Marrowfen Owls were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 9, "game 2 did not give Marrowfen Owls home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 1, 3, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 9:
			left_out += 1
	_check(left_out == 35, "the final did not leave thirty-five clubs out")
	_play_final_game(sweep, 9, "win", 8, 5, true)
	_check(not sweep.is_over(), "a split ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[9]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_37)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 37, "a fixed Lash drill did not finish 37th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 22953 drills the lowest stat, finishes 1st, and beats Marrowfen Owls 2-1 after 1-3, 8-5, and 6-5")


func _check_thirty_seven_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Heathfen Tattlers",
		"Tidewharf Whimbrels vs Bogfen Yellowlegs",
		"Brinewharf Avocets vs Mossfen Greenshanks",
		"Saltwharf Curlews vs Marshfen Redshanks",
		"Mudwharf Knots vs Siltfen Sandpipers",
		"Reefwharf Dunlins vs Peatfen Phalaropes",
		"Barwharf Sanderlings vs Holmfen Dowitchers",
		"Spitwharf Stints vs Creekwharf Willets",
		"Shoalwharf Turnstones vs Skerrywharf Plovers",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list eighteen matches and the bye")
	var index := 0
	var eighteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 17:
			eighteenth_bottom = bottom
			_check(not line.contains("bye"), "the eighteenth match was replaced by the bye")
		if i == 18:
			_check(bottom > eighteenth_bottom, "the bye line is not below the eighteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_thirty_seven() -> void:
	print("TEST thirty-seven-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 74", "office does not open on a seventy-four-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("eighteen matches"), "the office does not say there are eighteen matches")
	_check(not str(game.shape_label.text).contains("seventeen matches"), "the office still says seventeen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 37"), "the office does not divide the seed by 37")
	_check(not str(game.rule_label.text).contains("by 36"), "the office still divides the seed by 36")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("Bogfen Yellowlegs"), "the office omits Bogfen Yellowlegs")
	_check(str(game.rule_label.text).contains("3rd through 37th"), "the office still ends the miss at 36th")
	_check(str(game.rule_label.text).contains("week 74"), "the office final does not follow week 74")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Seventy-four weeks means seventy-four drills"), "the office does not count seventy-four drills")
	_check(str(game.help_label.text).contains("other eighteen matches"), "the office help does not count the other eighteen matches")
	_check(str(game.help_label.text).contains("other seventeen matches"), "the office help does not count the other seventeen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Tidewharf Whimbrels vs Bogfen Yellowlegs"), "week 1 does not list Tidewharf Whimbrels against Bogfen Yellowlegs")
	_check(schedule.contains("Quaywharf Godwits vs Heathfen Tattlers"), "week 1 does not list Quaywharf Godwits against Heathfen Tattlers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list eighteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SIXTH_CLUB), "the table omits Bogfen Yellowlegs")
	_check_thirty_seven_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other eighteen matches"), "week 1 does not count the other eighteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 18, "week 1 did not show the other eighteen matches")
	_check(str(game.result_label.text).contains("Bogfen Yellowlegs"), "week 1 did not show Bogfen Yellowlegs")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_thirty_eight_club() -> void:
	print("TEST thirty-eight clubs and the even ring")
	_check(Sport.CLUB_COUNT == 38, "club count is not thirty-eight")
	_check(Sport.CLUB_NAMES.size() == 38, "club list is not thirty-eight clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[37]) == Sport.THIRTY_EIGHTH_CLUB, "Slackfen Oystercatchers is missing")
	_check(Sport.THIRTY_EIGHTH_CLUB == "Slackfen Oystercatchers", "the thirty-eighth club drifted")
	_check(Sport.THIRTY_EIGHTH_CLUB != Sport.THIRTY_SEVENTH_CLUB, "Slackfen Oystercatchers reused Heathfen Tattlers")
	for earlier in range(37):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_EIGHTH_CLUB, "Slackfen Oystercatchers reused an earlier name")
		_check(not earlier_name.contains("Slackfen"), "Slackfen was already a club name")
		_check(not earlier_name.contains("Oystercatchers"), "Oystercatchers was already a club name")
	_check(Sport.SERIES_WEEKS == 74, "series is not seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "a week does not hold nineteen matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 74, "a club does not play seventy-four games")
	_check(Sport.SCHEDULE_TEXT.contains("nineteen matches"), "nineteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("eighteen matches"), "the schedule still says eighteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 38th"), "missing the final does not run through 38th")
	_check(not Sport.FINAL_TEXT.contains("37th"), "missing the final still stops at 37th")
	_check(Sport.FINAL_TEXT.contains("week 74"), "the final does not follow week 74")
	_check(Sport.SEED_RULE.contains("by 38"), "the series seed is not divided by 38")
	_check(not Sport.SEED_RULE.contains("by 37"), "the series seed is still divided by 37")
	_check(Sport.SEED_RULE.contains("remainder 37"), "remainder 37 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Slackfen Oystercatchers"), "the seed rule omits Slackfen Oystercatchers")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(37) == 37, "seed 37 did not start with Slackfen Oystercatchers")
	_check(Sport.seed_start(38) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 37, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(37).begins_with("Slackfen Oystercatchers"), "remainder 37 did not start with Slackfen Oystercatchers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-eight-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var oystercatchers_at: int = Sport.RING.find(37)
	_check(int(Sport.RING[oystercatchers_at - 1]) == 36 and int(Sport.RING[oystercatchers_at + 1]) == 17, "Slackfen Oystercatchers is not between Heathfen Tattlers and Wickfen Dunlins")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 37]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 37, "appending Slackfen Oystercatchers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Slackfen Oystercatchers to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 703, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTIETH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.TWENTY_NINTH_CLUB],
	]
	_check(opening.size() == 19, "week 1 does not list nineteen matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Slackfen Oystercatchers", "week 1 does not send Lockfen Snipes home to Slackfen Oystercatchers")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 38 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 38 still has a bye")
	for slot in 19:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 19, "week %d does not list nineteen matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 38, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 703, "the thirty-eight clubs are not a full double round-robin")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-seven-club ring changed"
	)
	_check(not Sport.RING.has(37), "the thirty-seven-club ring includes Slackfen Oystercatchers")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-seven-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 72, "the thirty-seven-club season no longer plays seventy-two games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-seven-club week 1 bye moved")
	_check(kept.size() == 18, "the thirty-seven-club week 1 no longer lists eighteen matches")
	_check(str(kept[0]["home_club"]) == "Southspur Glass" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-seven-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Quaywharf Godwits" and str(kept[9]["away_club"]) == "Heathfen Tattlers", "the thirty-seven-club week 1 Heathfen fixture changed")
	_check(str(kept[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept[10]["away_club"]) == "Bogfen Yellowlegs", "the thirty-seven-club week 1 Bogfen fixture changed")
	var dealt_37: Dictionary = Sport.create_clubs(42)
	Sport.use_season(38)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 37:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_37["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][37]) == _stat_bag(dealt["rosters"][0]), "Slackfen Oystercatchers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_thirty_eight_final()


func _script_thirty_eight_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_38)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 23161")
	_check(sweep.place() == 1, "seed 23161 did not finish 1st")
	_check(sweep.reached_final(), "seed 23161 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 6, "Reedfen Larks were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 6, "game 2 did not give Reedfen Larks home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 3, 5, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 6:
			left_out += 1
	_check(left_out == 36, "the final did not leave thirty-six clubs out")
	_play_final_game(sweep, 6, "win", 7, 5, true)
	_check(not sweep.is_over(), "a split ended the series")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[6]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_38)
	_play_regular(fixed, false)
	_check(fixed.place() == 38, "a fixed Lash drill did not finish 38th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 23161 drills the lowest stat, finishes 1st, and beats Reedfen Larks 2-1 after 3-5, 7-5, and 7-5")


func _check_thirty_eight_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Slackfen Oystercatchers",
		"Quaywharf Godwits vs Heathfen Tattlers",
		"Tidewharf Whimbrels vs Bogfen Yellowlegs",
		"Brinewharf Avocets vs Mossfen Greenshanks",
		"Saltwharf Curlews vs Marshfen Redshanks",
		"Mudwharf Knots vs Siltfen Sandpipers",
		"Reefwharf Dunlins vs Peatfen Phalaropes",
		"Barwharf Sanderlings vs Holmfen Dowitchers",
		"Spitwharf Stints vs Creekwharf Willets",
		"Shoalwharf Turnstones vs Skerrywharf Plovers",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list nineteen matches")
	var index := 0
	var eighteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 17:
			eighteenth_bottom = bottom
		if i == 18:
			_check(bottom > eighteenth_bottom, "the nineteenth match is not below the eighteenth match")
		index += line.length() + 1


func _test_game_flow_thirty_eight() -> void:
	print("TEST thirty-eight-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 74", "office does not open on a seventy-four-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("nineteen matches"), "the office does not say there are nineteen matches")
	_check(not str(game.shape_label.text).contains("eighteen matches"), "the office still says eighteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 38"), "the office does not divide the seed by 38")
	_check(not str(game.rule_label.text).contains("by 37"), "the office still divides the seed by 37")
	_check(str(game.rule_label.text).contains("Slackfen Oystercatchers"), "the office omits Slackfen Oystercatchers")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 38th"), "the office still ends the miss at 37th")
	_check(str(game.rule_label.text).contains("week 74"), "the office final does not follow week 74")
	_check(str(game.help_label.text).contains("nineteen matches"), "the office help does not say nineteen matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other eighteen matches"), "the office help does not count the other eighteen matches")
	_check(not str(game.help_label.text).contains("other seventeen matches"), "the office help still counts seventeen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Slackfen Oystercatchers"), "week 1 does not list Lockfen Snipes against Slackfen Oystercatchers")
	_check(schedule.contains("Quaywharf Godwits vs Heathfen Tattlers"), "week 1 does not list Quaywharf Godwits against Heathfen Tattlers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list nineteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_EIGHTH_CLUB), "the table omits Slackfen Oystercatchers")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_thirty_eight_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 18, "week 1 did not show the other eighteen matches")
	_check(str(game.result_label.text).contains("Slackfen Oystercatchers"), "week 1 did not show Slackfen Oystercatchers")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame



func _test_thirty_nine_club() -> void:
	print("TEST thirty-nine clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 39, "club count is not thirty-nine")
	_check(Sport.CLUB_NAMES.size() == 39, "club list is not thirty-nine clubs")
	_check(str(Sport.CLUB_NAMES[37]) == Sport.THIRTY_EIGHTH_CLUB, "Slackfen Oystercatchers was renamed")
	_check(str(Sport.CLUB_NAMES[38]) == Sport.THIRTY_NINTH_CLUB, "Mirefen Lapwings is missing")
	_check(Sport.THIRTY_NINTH_CLUB == "Mirefen Lapwings", "the thirty-ninth club drifted")
	_check(Sport.THIRTY_NINTH_CLUB != Sport.THIRTY_EIGHTH_CLUB, "Mirefen Lapwings reused Slackfen Oystercatchers")
	for earlier in range(38):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.THIRTY_NINTH_CLUB, "Mirefen Lapwings reused an earlier name")
		_check(not earlier_name.contains("Mirefen"), "Mirefen was already a club name")
		_check(not earlier_name.contains("Lapwings"), "Lapwings was already a club name")
	_check(Sport.SERIES_WEEKS == 78, "series is not seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "a week does not hold nineteen matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 76, "a club does not play seventy-six games")
	_check(Sport.SCHEDULE_TEXT.contains("nineteen matches"), "nineteen matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("eighteen matches"), "the schedule still says eighteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 39th"), "missing the final does not run through 39th")
	_check(not Sport.FINAL_TEXT.contains("38th"), "missing the final still stops at 38th")
	_check(Sport.FINAL_TEXT.contains("week 78"), "the final does not follow week 78")
	_check(Sport.SEED_RULE.contains("by 39"), "the series seed is not divided by 39")
	_check(not Sport.SEED_RULE.contains("by 38"), "the series seed is still divided by 38")
	_check(Sport.SEED_RULE.contains("remainder 38"), "remainder 38 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Mirefen Lapwings"), "the seed rule omits Mirefen Lapwings")
	_check(Sport.SEED_RULE.contains("Slackfen Oystercatchers"), "the seed rule omits Slackfen Oystercatchers")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(38) == 38, "seed 38 did not start with Mirefen Lapwings")
	_check(Sport.seed_start(39) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 38, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(38).begins_with("Mirefen Lapwings"), "remainder 38 did not start with Mirefen Lapwings")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-nine-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var lapwings_at: int = Sport.RING.find(38)
	_check(int(Sport.RING[lapwings_at - 1]) == 37 and int(Sport.RING[lapwings_at + 1]) == 17, "Mirefen Lapwings is not between Slackfen Oystercatchers and Wickfen Dunlins")
	var oystercatchers_at: int = Sport.RING.find(37)
	_check(int(Sport.RING[oystercatchers_at - 1]) == 36 and int(Sport.RING[oystercatchers_at + 1]) == 38, "Slackfen Oystercatchers left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11, 38]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 38, "appending Mirefen Lapwings did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Mirefen Lapwings to the thirty-eight-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 741, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTIETH_CLUB],
	]
	_check(opening.size() == 19, "week 1 does not list nineteen matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Mirefen Lapwings", "week 1 does not send Quaywharf Godwits home to Mirefen Lapwings")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Slackfen Oystercatchers", "week 1 does not keep Slackfen Oystercatchers in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 40 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 40 did not repeat the Lumen Reedmice bye")
	for slot in 19:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 19, "week %d does not list nineteen matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 38, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(37, 0)) == 2, "Slackfen Oystercatchers does not miss two weeks")
	_check(int(bye_counts.get(36, 0)) == 2, "Heathfen Tattlers does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 741, "the thirty-nine clubs are not a full double round-robin")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the thirty-eight-club ring changed"
	)
	_check(not Sport.RING.has(38), "the thirty-eight-club ring includes Mirefen Lapwings")
	_check(not Sport.RING.has(Sport.BYE), "the thirty-eight-club ring gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	_check(Sport.GAMES_EACH == 74, "the thirty-eight-club season no longer plays seventy-four games")
	var kept: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-eight-club week 1 gained a bye")
	_check(kept.size() == 19, "the thirty-eight-club week 1 no longer lists nineteen matches")
	_check(str(kept[0]["home_club"]) == "Lumen Reedmice" and str(kept[0]["away_club"]) == "Pellfen Terns", "the thirty-eight-club week 1 opener changed")
	_check(str(kept[9]["home_club"]) == "Lockfen Snipes" and str(kept[9]["away_club"]) == "Slackfen Oystercatchers", "the thirty-eight-club week 1 Slackfen fixture changed")
	_check(str(kept[10]["home_club"]) == "Quaywharf Godwits" and str(kept[10]["away_club"]) == "Heathfen Tattlers", "the thirty-eight-club week 1 Heathfen fixture changed")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-seven-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 72, "the thirty-seven-club season no longer plays seventy-two games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
		_check(not str(club_name).contains("Mirefen"), "the thirty-seven-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-seven-club season includes Lapwings")
	var kept_37: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-seven-club week 1 bye moved")
	_check(kept_37.size() == 18, "the thirty-seven-club week 1 no longer lists eighteen matches")
	_check(str(kept_37[0]["home_club"]) == "Southspur Glass" and str(kept_37[0]["away_club"]) == "Pellfen Terns", "the thirty-seven-club week 1 opener changed")
	_check(str(kept_37[9]["home_club"]) == "Quaywharf Godwits" and str(kept_37[9]["away_club"]) == "Heathfen Tattlers", "the thirty-seven-club week 1 Heathfen fixture changed")
	_check(str(kept_37[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_37[10]["away_club"]) == "Bogfen Yellowlegs", "the thirty-seven-club week 1 Bogfen fixture changed")
	Sport.use_season(38)
	var dealt_38: Dictionary = Sport.create_clubs(42)
	Sport.use_season(39)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 38:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_38["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][38]) == _stat_bag(dealt["rosters"][0]), "Mirefen Lapwings were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_thirty_nine_final()


func _script_thirty_nine_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_39)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 23200 did not finish 1st")
	_check(sweep.reached_final(), "seed 23200 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 21, "Brinewharf Avocets were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 21, "game 2 did not give Brinewharf Avocets home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 21:
			left_out += 1
	_check(left_out == 37, "the final did not leave thirty-seven clubs out")
	_play_final_game(sweep, 21, "win", 6, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[21]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_39)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 39, "a fixed Lash drill did not finish 39th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 23200 drills the lowest stat, finishes 1st, and beats Brinewharf Avocets 2-0 after 7-6 and 6-3")


func _check_thirty_nine_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Mirefen Lapwings",
		"Tidewharf Whimbrels vs Slackfen Oystercatchers",
		"Brinewharf Avocets vs Heathfen Tattlers",
		"Saltwharf Curlews vs Bogfen Yellowlegs",
		"Mudwharf Knots vs Mossfen Greenshanks",
		"Reefwharf Dunlins vs Marshfen Redshanks",
		"Barwharf Sanderlings vs Siltfen Sandpipers",
		"Spitwharf Stints vs Peatfen Phalaropes",
		"Shoalwharf Turnstones vs Holmfen Dowitchers",
		"Skerrywharf Plovers vs Creekwharf Willets",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list nineteen matches and the bye")
	var index := 0
	var nineteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 18:
			nineteenth_bottom = bottom
			_check(not line.contains("bye"), "the nineteenth match was replaced by the bye")
		if i == 19:
			_check(bottom > nineteenth_bottom, "the bye line is not below the nineteenth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_thirty_nine() -> void:
	print("TEST thirty-nine-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 78", "office does not open on a seventy-eight-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("nineteen matches"), "the office does not say there are nineteen matches")
	_check(not str(game.shape_label.text).contains("eighteen matches"), "the office still says eighteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 39"), "the office does not divide the seed by 39")
	_check(not str(game.rule_label.text).contains("by 38"), "the office still divides the seed by 38")
	_check(str(game.rule_label.text).contains("Mirefen Lapwings"), "the office omits Mirefen Lapwings")
	_check(str(game.rule_label.text).contains("Slackfen Oystercatchers"), "the office omits Slackfen Oystercatchers")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 39th"), "the office still ends the miss at 38th")
	_check(str(game.rule_label.text).contains("week 78"), "the office final does not follow week 78")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Seventy-eight weeks means seventy-eight drills"), "the office does not count seventy-eight drills")
	_check(str(game.help_label.text).contains("nineteen matches"), "the office help does not say nineteen matches")
	_check(str(game.help_label.text).contains("other nineteen matches"), "the office help does not count the other nineteen matches")
	_check(str(game.help_label.text).contains("other eighteen matches"), "the office help does not count the other eighteen matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Brinewharf Avocets vs Heathfen Tattlers"), "week 1 does not list Brinewharf Avocets against Heathfen Tattlers")
	_check(schedule.contains("Tidewharf Whimbrels vs Slackfen Oystercatchers"), "week 1 does not list Tidewharf Whimbrels against Slackfen Oystercatchers")
	_check(schedule.contains("Quaywharf Godwits vs Mirefen Lapwings"), "week 1 does not list Quaywharf Godwits against Mirefen Lapwings")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list nineteen matches a week")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_NINTH_CLUB), "the table omits Mirefen Lapwings")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_EIGHTH_CLUB), "the table omits Slackfen Oystercatchers")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_thirty_nine_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other nineteen matches"), "week 1 does not count the other nineteen matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 19, "week 1 did not show the other nineteen matches")
	_check(str(game.result_label.text).contains("Mirefen Lapwings"), "week 1 did not show Mirefen Lapwings")
	_check(str(game.result_label.text).contains("Slackfen Oystercatchers"), "week 1 did not show Slackfen Oystercatchers")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_club() -> void:
	print("TEST forty clubs and the even ring")
	_check(Sport.CLUB_COUNT == 40, "club count is not forty")
	_check(Sport.CLUB_NAMES.size() == 40, "club list is not forty clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[38]) == Sport.THIRTY_NINTH_CLUB, "Mirefen Lapwings was renamed")
	_check(str(Sport.CLUB_NAMES[39]) == Sport.FORTIETH_CLUB, "Sedgefen Dotterels is missing")
	_check(Sport.FORTIETH_CLUB == "Sedgefen Dotterels", "the fortieth club drifted")
	_check(Sport.FORTIETH_CLUB != Sport.THIRTY_NINTH_CLUB, "Sedgefen Dotterels reused Mirefen Lapwings")
	for earlier in range(39):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTIETH_CLUB, "Sedgefen Dotterels reused an earlier name")
		_check(not earlier_name.contains("Sedgefen"), "Sedgefen was already a club name")
		_check(not earlier_name.contains("Dotterels"), "Dotterels was already a club name")
	_check(Sport.SERIES_WEEKS == 78, "series is not seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "a week does not hold twenty matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 78, "a club does not play seventy-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty matches"), "twenty matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("nineteen matches"), "the schedule still says nineteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 40th"), "missing the final does not run through 40th")
	_check(not Sport.FINAL_TEXT.contains("39th"), "missing the final still stops at 39th")
	_check(Sport.FINAL_TEXT.contains("week 78"), "the final does not follow week 78")
	_check(Sport.SEED_RULE.contains("by 40"), "the series seed is not divided by 40")
	_check(not Sport.SEED_RULE.contains("by 39"), "the series seed is still divided by 39")
	_check(Sport.SEED_RULE.contains("remainder 39"), "remainder 39 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Sedgefen Dotterels"), "the seed rule omits Sedgefen Dotterels")
	_check(Sport.SEED_RULE.contains("Mirefen Lapwings"), "the seed rule omits Mirefen Lapwings")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(39) == 39, "seed 39 did not start with Sedgefen Dotterels")
	_check(Sport.seed_start(40) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 39, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(39).begins_with("Sedgefen Dotterels"), "remainder 39 did not start with Sedgefen Dotterels")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var dotterels_at: int = Sport.RING.find(39)
	_check(int(Sport.RING[dotterels_at - 1]) == 38 and int(Sport.RING[dotterels_at + 1]) == 17, "Sedgefen Dotterels is not between Mirefen Lapwings and Wickfen Dunlins")
	var lapwings_at: int = Sport.RING.find(38)
	_check(int(Sport.RING[lapwings_at - 1]) == 37 and int(Sport.RING[lapwings_at + 1]) == 39, "Mirefen Lapwings left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 39]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 39, "appending Sedgefen Dotterels did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Sedgefen Dotterels to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 780, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_FIRST_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTIETH_CLUB],
	]
	_check(opening.size() == 20, "week 1 does not list twenty matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Sedgefen Dotterels", "week 1 does not send Lockfen Snipes home to Sedgefen Dotterels")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Mirefen Lapwings", "week 1 does not keep Mirefen Lapwings in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Slackfen Oystercatchers", "week 1 does not keep Slackfen Oystercatchers in the circle")
	_check(str(opening[12]["home_club"]) == "Brinewharf Avocets" and str(opening[12]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 40 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 40 still has a bye")
	for slot in 20:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 20, "week %d does not list twenty matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 40, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 780, "the forty clubs are not a full double round-robin")
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the thirty-nine-club ring changed"
	)
	_check(not Sport.RING.has(39), "the thirty-nine-club ring includes Sedgefen Dotterels")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sedgefen"), "the thirty-nine-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-nine-club season includes Dotterels")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-nine-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	_check(Sport.GAMES_EACH == 76, "the thirty-nine-club season no longer plays seventy-six games")
	var kept_39: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	_check(kept_39.size() == 19, "the thirty-nine-club week 1 no longer lists nineteen matches")
	_check(str(kept_39[0]["home_club"]) == "Southspur Glass" and str(kept_39[0]["away_club"]) == "Pellfen Terns", "the thirty-nine-club week 1 opener changed")
	_check(str(kept_39[9]["home_club"]) == "Quaywharf Godwits" and str(kept_39[9]["away_club"]) == "Mirefen Lapwings", "the thirty-nine-club week 1 Mirefen fixture changed")
	_check(str(kept_39[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_39[10]["away_club"]) == "Slackfen Oystercatchers", "the thirty-nine-club week 1 Slackfen fixture changed")
	_check(str(kept_39[11]["home_club"]) == "Brinewharf Avocets" and str(kept_39[11]["away_club"]) == "Heathfen Tattlers", "the thirty-nine-club week 1 Heathfen fixture changed")
	var dealt_39: Dictionary = Sport.create_clubs(42)
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	_check(Sport.GAMES_EACH == 74, "the thirty-eight-club season no longer plays seventy-four games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
		_check(not str(club_name).contains("Sedgefen"), "the thirty-eight-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-eight-club season includes Dotterels")
	var kept_38: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-eight-club week 1 gained a bye")
	_check(kept_38.size() == 19, "the thirty-eight-club week 1 no longer lists nineteen matches")
	_check(str(kept_38[0]["home_club"]) == "Lumen Reedmice" and str(kept_38[0]["away_club"]) == "Pellfen Terns", "the thirty-eight-club week 1 opener changed")
	_check(str(kept_38[9]["home_club"]) == "Lockfen Snipes" and str(kept_38[9]["away_club"]) == "Slackfen Oystercatchers", "the thirty-eight-club week 1 Slackfen fixture changed")
	_check(str(kept_38[10]["home_club"]) == "Quaywharf Godwits" and str(kept_38[10]["away_club"]) == "Heathfen Tattlers", "the thirty-eight-club week 1 Heathfen fixture changed")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-seven-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 72, "the thirty-seven-club season no longer plays seventy-two games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
		_check(not str(club_name).contains("Sedgefen"), "the thirty-seven-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-seven-club season includes Dotterels")
	var kept_37: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-seven-club week 1 bye moved")
	_check(kept_37.size() == 18, "the thirty-seven-club week 1 no longer lists eighteen matches")
	_check(str(kept_37[0]["home_club"]) == "Southspur Glass" and str(kept_37[0]["away_club"]) == "Pellfen Terns", "the thirty-seven-club week 1 opener changed")
	_check(str(kept_37[9]["home_club"]) == "Quaywharf Godwits" and str(kept_37[9]["away_club"]) == "Heathfen Tattlers", "the thirty-seven-club week 1 Heathfen fixture changed")
	_check(str(kept_37[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_37[10]["away_club"]) == "Bogfen Yellowlegs", "the thirty-seven-club week 1 Bogfen fixture changed")
	Sport.use_season(40)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 39:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_39["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][39]) == _stat_bag(dealt["rosters"][0]), "Sedgefen Dotterels were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_final()


func _script_forty_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_40)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 23756")
	_check(sweep.place() == 1, "seed 23756 did not finish 1st")
	_check(sweep.reached_final(), "seed 23756 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 36, "Heathfen Tattlers were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 36, "game 2 did not give Heathfen Tattlers home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 36:
			left_out += 1
	_check(left_out == 38, "the final did not leave thirty-eight clubs out")
	_play_final_game(sweep, 36, "win", 8, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[36]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_40)
	_play_regular(fixed, false)
	_check(fixed.place() == 40, "a fixed Lash drill did not finish 40th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 23756 drills the lowest stat, finishes 1st, and beats Heathfen Tattlers 2-0 after 7-6 and 8-4")


func _check_forty_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Sedgefen Dotterels",
		"Quaywharf Godwits vs Mirefen Lapwings",
		"Tidewharf Whimbrels vs Slackfen Oystercatchers",
		"Brinewharf Avocets vs Heathfen Tattlers",
		"Saltwharf Curlews vs Bogfen Yellowlegs",
		"Mudwharf Knots vs Mossfen Greenshanks",
		"Reefwharf Dunlins vs Marshfen Redshanks",
		"Barwharf Sanderlings vs Siltfen Sandpipers",
		"Spitwharf Stints vs Peatfen Phalaropes",
		"Shoalwharf Turnstones vs Holmfen Dowitchers",
		"Skerrywharf Plovers vs Creekwharf Willets",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty matches")
	var index := 0
	var nineteenth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 18:
			nineteenth_bottom = bottom
		if i == 19:
			_check(bottom > nineteenth_bottom, "the twentieth match is not below the nineteenth match")
		index += line.length() + 1


func _test_game_flow_forty() -> void:
	print("TEST forty-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 78", "office does not open on a seventy-eight-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty matches"), "the office does not say there are twenty matches")
	_check(not str(game.shape_label.text).contains("nineteen matches"), "the office still says nineteen matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 40"), "the office does not divide the seed by 40")
	_check(not str(game.rule_label.text).contains("by 39"), "the office still divides the seed by 39")
	_check(str(game.rule_label.text).contains("Sedgefen Dotterels"), "the office omits Sedgefen Dotterels")
	_check(str(game.rule_label.text).contains("Mirefen Lapwings"), "the office omits Mirefen Lapwings")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 40th"), "the office still ends the miss at 39th")
	_check(str(game.rule_label.text).contains("week 78"), "the office final does not follow week 78")
	_check(str(game.help_label.text).contains("twenty matches"), "the office help does not say twenty matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other nineteen matches"), "the office help does not count the other nineteen matches")
	_check(not str(game.help_label.text).contains("other eighteen matches"), "the office help still counts eighteen other matches")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Sedgefen Dotterels"), "week 1 does not list Lockfen Snipes against Sedgefen Dotterels")
	_check(schedule.contains("Quaywharf Godwits vs Mirefen Lapwings"), "week 1 does not list Quaywharf Godwits against Mirefen Lapwings")
	_check(schedule.contains("Tidewharf Whimbrels vs Slackfen Oystercatchers"), "week 1 does not list Tidewharf Whimbrels against Slackfen Oystercatchers")
	_check(schedule.contains("Brinewharf Avocets vs Heathfen Tattlers"), "week 1 does not list Brinewharf Avocets against Heathfen Tattlers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTIETH_CLUB), "the table omits Sedgefen Dotterels")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_NINTH_CLUB), "the table omits Mirefen Lapwings")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 19, "week 1 did not show the other nineteen matches")
	_check(str(game.result_label.text).contains("Sedgefen Dotterels"), "week 1 did not show Sedgefen Dotterels")
	_check(str(game.result_label.text).contains("Mirefen Lapwings"), "week 1 did not show Mirefen Lapwings")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_one_club() -> void:
	print("TEST forty-one clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 41, "club count is not forty-one")
	_check(Sport.CLUB_NAMES.size() == 41, "club list is not forty-one clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[39]) == Sport.FORTIETH_CLUB, "Sedgefen Dotterels was renamed")
	_check(str(Sport.CLUB_NAMES[40]) == Sport.FORTY_FIRST_CLUB, "Dykefen Pratincoles is missing")
	_check(Sport.FORTY_FIRST_CLUB == "Dykefen Pratincoles", "the forty-first club drifted")
	_check(Sport.FORTY_FIRST_CLUB != Sport.FORTIETH_CLUB, "Dykefen Pratincoles reused Sedgefen Dotterels")
	for earlier in range(40):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_FIRST_CLUB, "Dykefen Pratincoles reused an earlier name")
		_check(not earlier_name.contains("Dykefen"), "Dykefen was already a club name")
		_check(not earlier_name.contains("Pratincoles"), "Pratincoles was already a club name")
	_check(Sport.SERIES_WEEKS == 82, "series is not eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "a week does not hold twenty matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 80, "a club does not play eighty games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty matches"), "twenty matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("nineteen matches"), "the schedule still says nineteen matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 41st"), "missing the final does not run through 41st")
	_check(not Sport.FINAL_TEXT.contains("40th"), "missing the final still stops at 40th")
	_check(Sport.FINAL_TEXT.contains("week 82"), "the final does not follow week 82")
	_check(Sport.SEED_RULE.contains("by 41"), "the series seed is not divided by 41")
	_check(not Sport.SEED_RULE.contains("by 40"), "the series seed is still divided by 40")
	_check(Sport.SEED_RULE.contains("remainder 40"), "remainder 40 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Dykefen Pratincoles"), "the seed rule omits Dykefen Pratincoles")
	_check(Sport.SEED_RULE.contains("Sedgefen Dotterels"), "the seed rule omits Sedgefen Dotterels")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(40) == 40, "seed 40 did not start with Dykefen Pratincoles")
	_check(Sport.seed_start(41) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 40, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(40).begins_with("Dykefen Pratincoles"), "remainder 40 did not start with Dykefen Pratincoles")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-one-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var pratincoles_at: int = Sport.RING.find(40)
	_check(int(Sport.RING[pratincoles_at - 1]) == 39 and int(Sport.RING[pratincoles_at + 1]) == 17, "Dykefen Pratincoles is not between Sedgefen Dotterels and Wickfen Dunlins")
	var dotterels_at: int = Sport.RING.find(39)
	_check(int(Sport.RING[dotterels_at - 1]) == 38 and int(Sport.RING[dotterels_at + 1]) == 40, "Sedgefen Dotterels left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11, 40]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 40, "appending Dykefen Pratincoles did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Dykefen Pratincoles to the forty-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 820, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_FIRST_CLUB],
	]
	_check(opening.size() == 20, "week 1 does not list twenty matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Dykefen Pratincoles", "week 1 does not send Quaywharf Godwits home to Dykefen Pratincoles")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Sedgefen Dotterels", "week 1 does not keep Sedgefen Dotterels in the circle")
	_check(str(opening[13]["home_club"]) == "Mudwharf Knots" and str(opening[13]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 42 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 42 did not repeat the Lumen Reedmice bye")
	for slot in 20:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 20, "week %d does not list twenty matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 40, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(40, 0)) == 2, "Dykefen Pratincoles does not miss two weeks")
	_check(int(bye_counts.get(39, 0)) == 2, "Sedgefen Dotterels does not miss two weeks")
	_check(int(bye_counts.get(36, 0)) == 2, "Heathfen Tattlers does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 820, "the forty-one clubs are not a full double round-robin")
	Sport.use_season(40)
	_check(Sport.CLUB_COUNT == 40, "the forty-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-club ring changed"
	)
	_check(not Sport.RING.has(40), "the forty-club ring includes Dykefen Pratincoles")
	_check(not Sport.RING.has(Sport.BYE), "the forty-club ring gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Dykefen"), "the forty-club season includes Dykefen Pratincoles")
		_check(not str(club_name).contains("Pratincoles"), "the forty-club season includes Pratincoles")
	_check(Sport.SERIES_WEEKS == 78, "the forty-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 0, "the forty-club season gained a bye")
	_check(Sport.GAMES_EACH == 78, "the forty-club season no longer plays seventy-eight games")
	var kept_40: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-club week 1 gained a bye")
	_check(kept_40.size() == 20, "the forty-club week 1 no longer lists twenty matches")
	_check(str(kept_40[0]["home_club"]) == "Lumen Reedmice" and str(kept_40[0]["away_club"]) == "Pellfen Terns", "the forty-club week 1 opener changed")
	_check(str(kept_40[9]["home_club"]) == "Lockfen Snipes" and str(kept_40[9]["away_club"]) == "Sedgefen Dotterels", "the forty-club week 1 Sedgefen fixture changed")
	_check(str(kept_40[10]["home_club"]) == "Quaywharf Godwits" and str(kept_40[10]["away_club"]) == "Mirefen Lapwings", "the forty-club week 1 Mirefen fixture changed")
	_check(str(kept_40[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_40[11]["away_club"]) == "Slackfen Oystercatchers", "the forty-club week 1 Slackfen fixture changed")
	_check(str(kept_40[12]["home_club"]) == "Brinewharf Avocets" and str(kept_40[12]["away_club"]) == "Heathfen Tattlers", "the forty-club week 1 Heathfen fixture changed")
	var dealt_40: Dictionary = Sport.create_clubs(42)
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-nine-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	_check(Sport.GAMES_EACH == 76, "the thirty-nine-club season no longer plays seventy-six games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sedgefen"), "the thirty-nine-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-nine-club season includes Dotterels")
		_check(not str(club_name).contains("Dykefen"), "the thirty-nine-club season includes Dykefen Pratincoles")
	var kept_39: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	_check(kept_39.size() == 19, "the thirty-nine-club week 1 no longer lists nineteen matches")
	_check(str(kept_39[0]["home_club"]) == "Southspur Glass" and str(kept_39[0]["away_club"]) == "Pellfen Terns", "the thirty-nine-club week 1 opener changed")
	_check(str(kept_39[9]["home_club"]) == "Quaywharf Godwits" and str(kept_39[9]["away_club"]) == "Mirefen Lapwings", "the thirty-nine-club week 1 Mirefen fixture changed")
	_check(str(kept_39[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_39[10]["away_club"]) == "Slackfen Oystercatchers", "the thirty-nine-club week 1 Slackfen fixture changed")
	_check(str(kept_39[11]["home_club"]) == "Brinewharf Avocets" and str(kept_39[11]["away_club"]) == "Heathfen Tattlers", "the thirty-nine-club week 1 Heathfen fixture changed")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	_check(Sport.GAMES_EACH == 74, "the thirty-eight-club season no longer plays seventy-four games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
	var kept_38: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-eight-club week 1 gained a bye")
	_check(kept_38.size() == 19, "the thirty-eight-club week 1 no longer lists nineteen matches")
	_check(str(kept_38[0]["home_club"]) == "Lumen Reedmice" and str(kept_38[0]["away_club"]) == "Pellfen Terns", "the thirty-eight-club week 1 opener changed")
	_check(str(kept_38[10]["home_club"]) == "Quaywharf Godwits" and str(kept_38[10]["away_club"]) == "Heathfen Tattlers", "the thirty-eight-club week 1 Heathfen fixture changed")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-seven-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 72, "the thirty-seven-club season no longer plays seventy-two games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
	Sport.use_season(41)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 40:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_40["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][40]) == _stat_bag(dealt["rosters"][0]), "Dykefen Pratincoles were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_one_final()


func _script_forty_one_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_41)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 24788 did not finish 1st")
	_check(sweep.reached_final(), "seed 24788 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 20, "Tidewharf Whimbrels were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 20, "game 2 did not give Tidewharf Whimbrels home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 3, 6, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 20:
			left_out += 1
	_check(left_out == 39, "the final did not leave thirty-nine clubs out")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[20]) == 1, "game 1 did not count as one loss")
	_play_final_game(sweep, 20, "win", 7, 6, true)
	_check(not sweep.is_over(), "a 1-1 series did not reach game 3")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[20]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 9, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[20]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_41)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 41, "a fixed Lash drill did not finish 41st")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 24788 drills the lowest stat, finishes 1st, and beats Tidewharf Whimbrels 2-1 after 3-6, 7-6, and 9-3")


func _check_forty_one_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Dykefen Pratincoles",
		"Tidewharf Whimbrels vs Sedgefen Dotterels",
		"Brinewharf Avocets vs Mirefen Lapwings",
		"Saltwharf Curlews vs Slackfen Oystercatchers",
		"Mudwharf Knots vs Heathfen Tattlers",
		"Reefwharf Dunlins vs Bogfen Yellowlegs",
		"Barwharf Sanderlings vs Mossfen Greenshanks",
		"Spitwharf Stints vs Marshfen Redshanks",
		"Shoalwharf Turnstones vs Siltfen Sandpipers",
		"Skerrywharf Plovers vs Peatfen Phalaropes",
		"Creekwharf Willets vs Holmfen Dowitchers",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty matches and the bye")
	var index := 0
	var twentieth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 19:
			twentieth_bottom = bottom
			_check(not line.contains("bye"), "the twentieth match was replaced by the bye")
		if i == 20:
			_check(bottom > twentieth_bottom, "the bye line is not below the twentieth match")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_forty_one() -> void:
	print("TEST forty-one-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 82", "office does not open on an eighty-two-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty matches"), "the office does not say there are twenty matches")
	_check(not str(game.shape_label.text).contains("nineteen matches"), "the office still says nineteen matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 41"), "the office does not divide the seed by 41")
	_check(not str(game.rule_label.text).contains("by 40"), "the office still divides the seed by 40")
	_check(str(game.rule_label.text).contains("Dykefen Pratincoles"), "the office omits Dykefen Pratincoles")
	_check(str(game.rule_label.text).contains("Sedgefen Dotterels"), "the office omits Sedgefen Dotterels")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 41st"), "the office still ends the miss at 40th")
	_check(str(game.rule_label.text).contains("week 82"), "the office final does not follow week 82")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Eighty-two weeks means eighty-two drills"), "the office does not count eighty-two drills")
	_check(str(game.help_label.text).contains("twenty matches"), "the office help does not say twenty matches")
	_check(str(game.help_label.text).contains("other nineteen matches"), "the office help does not count the other nineteen matches")
	_check(str(game.help_label.text).contains("other twenty matches"), "the office help does not count the other twenty matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Dykefen Pratincoles"), "week 1 does not list Quaywharf Godwits against Dykefen Pratincoles")
	_check(schedule.contains("Tidewharf Whimbrels vs Sedgefen Dotterels"), "week 1 does not list Tidewharf Whimbrels against Sedgefen Dotterels")
	_check(schedule.contains("Mudwharf Knots vs Heathfen Tattlers"), "week 1 does not list Mudwharf Knots against Heathfen Tattlers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FIRST_CLUB), "the table omits Dykefen Pratincoles")
	_check(str(game.standings_label.text).contains(Sport.FORTIETH_CLUB), "the table omits Sedgefen Dotterels")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_one_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty matches"), "week 1 does not count the other twenty matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 20, "week 1 did not show the other twenty matches")
	_check(str(game.result_label.text).contains("Dykefen Pratincoles"), "week 1 did not show Dykefen Pratincoles")
	_check(str(game.result_label.text).contains("Sedgefen Dotterels"), "week 1 did not show Sedgefen Dotterels")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_two_club() -> void:
	print("TEST forty-two clubs and the even ring")
	_check(Sport.CLUB_COUNT == 42, "club count is not forty-two")
	_check(Sport.CLUB_NAMES.size() == 42, "club list is not forty-two clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[40]) == Sport.FORTY_FIRST_CLUB, "Dykefen Pratincoles was renamed")
	_check(str(Sport.CLUB_NAMES[41]) == Sport.FORTY_SECOND_CLUB, "Wetfen Surfbirds is missing")
	_check(Sport.FORTY_SECOND_CLUB == "Wetfen Surfbirds", "the forty-second club drifted")
	_check(Sport.FORTY_SECOND_CLUB != Sport.FORTY_FIRST_CLUB, "Wetfen Surfbirds reused Dykefen Pratincoles")
	for earlier in range(41):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_SECOND_CLUB, "Wetfen Surfbirds reused an earlier name")
		_check(not earlier_name.contains("Wetfen"), "Wetfen was already a club name")
		_check(not earlier_name.contains("Surfbirds"), "Surfbirds was already a club name")
	_check(Sport.SERIES_WEEKS == 82, "series is not eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "a week does not hold twenty-one matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 82, "a club does not play eighty-two games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-one matches"), "twenty-one matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty matches"), "the schedule still says twenty matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 42nd"), "missing the final does not run through 42nd")
	_check(not Sport.FINAL_TEXT.contains("41st"), "missing the final still stops at 41st")
	_check(Sport.FINAL_TEXT.contains("week 82"), "the final does not follow week 82")
	_check(Sport.SEED_RULE.contains("by 42"), "the series seed is not divided by 42")
	_check(not Sport.SEED_RULE.contains("by 41"), "the series seed is still divided by 41")
	_check(Sport.SEED_RULE.contains("remainder 41"), "remainder 41 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Wetfen Surfbirds"), "the seed rule omits Wetfen Surfbirds")
	_check(Sport.SEED_RULE.contains("Dykefen Pratincoles"), "the seed rule omits Dykefen Pratincoles")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(41) == 41, "seed 41 did not start with Wetfen Surfbirds")
	_check(Sport.seed_start(42) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 41, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(41).begins_with("Wetfen Surfbirds"), "remainder 41 did not start with Wetfen Surfbirds")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-two-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var surfbirds_at: int = Sport.RING.find(41)
	_check(int(Sport.RING[surfbirds_at - 1]) == 40 and int(Sport.RING[surfbirds_at + 1]) == 17, "Wetfen Surfbirds is not between Dykefen Pratincoles and Wickfen Dunlins")
	var pratincoles_at: int = Sport.RING.find(40)
	_check(int(Sport.RING[pratincoles_at - 1]) == 39 and int(Sport.RING[pratincoles_at + 1]) == 41, "Dykefen Pratincoles left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 41]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 41, "appending Wetfen Surfbirds did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Wetfen Surfbirds to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 861, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_SECOND_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_FIRST_CLUB],
	]
	_check(opening.size() == 21, "week 1 does not list twenty-one matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Wetfen Surfbirds", "week 1 does not send Lockfen Snipes home to Wetfen Surfbirds")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Dykefen Pratincoles", "week 1 does not keep Dykefen Pratincoles in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Sedgefen Dotterels", "week 1 does not keep Sedgefen Dotterels in the circle")
	_check(str(opening[14]["home_club"]) == "Mudwharf Knots" and str(opening[14]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 42 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 42 still has a bye")
	for slot in 21:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 21, "week %d does not list twenty-one matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 42, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 861, "the forty-two clubs are not a full double round-robin")
	Sport.use_season(41)
	_check(Sport.CLUB_COUNT == 41, "the forty-one-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-one-club ring changed"
	)
	_check(not Sport.RING.has(41), "the forty-one-club ring includes Wetfen Surfbirds")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Wetfen"), "the forty-one-club season includes Wetfen Surfbirds")
		_check(not str(club_name).contains("Surfbirds"), "the forty-one-club season includes Surfbirds")
	_check(Sport.SERIES_WEEKS == 82, "the forty-one-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-one-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 2, "the forty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 80, "the forty-one-club season no longer plays eighty games")
	var kept_41: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-one-club week 1 bye moved")
	_check(kept_41.size() == 20, "the forty-one-club week 1 no longer lists twenty matches")
	_check(str(kept_41[0]["home_club"]) == "Southspur Glass" and str(kept_41[0]["away_club"]) == "Pellfen Terns", "the forty-one-club week 1 opener changed")
	_check(str(kept_41[9]["home_club"]) == "Quaywharf Godwits" and str(kept_41[9]["away_club"]) == "Dykefen Pratincoles", "the forty-one-club week 1 Dykefen fixture changed")
	_check(str(kept_41[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_41[10]["away_club"]) == "Sedgefen Dotterels", "the forty-one-club week 1 Sedgefen fixture changed")
	_check(str(kept_41[11]["home_club"]) == "Brinewharf Avocets" and str(kept_41[11]["away_club"]) == "Mirefen Lapwings", "the forty-one-club week 1 Mirefen fixture changed")
	_check(str(kept_41[13]["home_club"]) == "Mudwharf Knots" and str(kept_41[13]["away_club"]) == "Heathfen Tattlers", "the forty-one-club week 1 Heathfen fixture changed")
	var dealt_41: Dictionary = Sport.create_clubs(42)
	Sport.use_season(40)
	_check(Sport.CLUB_COUNT == 40, "the forty-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the forty-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 0, "the forty-club season gained a bye")
	_check(Sport.GAMES_EACH == 78, "the forty-club season no longer plays seventy-eight games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Dykefen"), "the forty-club season includes Dykefen Pratincoles")
		_check(not str(club_name).contains("Pratincoles"), "the forty-club season includes Pratincoles")
		_check(not str(club_name).contains("Wetfen"), "the forty-club season includes Wetfen Surfbirds")
	var kept_40: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-club week 1 gained a bye")
	_check(kept_40.size() == 20, "the forty-club week 1 no longer lists twenty matches")
	_check(str(kept_40[0]["home_club"]) == "Lumen Reedmice" and str(kept_40[0]["away_club"]) == "Pellfen Terns", "the forty-club week 1 opener changed")
	_check(str(kept_40[9]["home_club"]) == "Lockfen Snipes" and str(kept_40[9]["away_club"]) == "Sedgefen Dotterels", "the forty-club week 1 Sedgefen fixture changed")
	_check(str(kept_40[10]["home_club"]) == "Quaywharf Godwits" and str(kept_40[10]["away_club"]) == "Mirefen Lapwings", "the forty-club week 1 Mirefen fixture changed")
	_check(str(kept_40[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_40[11]["away_club"]) == "Slackfen Oystercatchers", "the forty-club week 1 Slackfen fixture changed")
	_check(str(kept_40[12]["home_club"]) == "Brinewharf Avocets" and str(kept_40[12]["away_club"]) == "Heathfen Tattlers", "the forty-club week 1 Heathfen fixture changed")
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-nine-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	_check(Sport.GAMES_EACH == 76, "the thirty-nine-club season no longer plays seventy-six games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sedgefen"), "the thirty-nine-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-nine-club season includes Dotterels")
	var kept_39: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	_check(str(kept_39[9]["home_club"]) == "Quaywharf Godwits" and str(kept_39[9]["away_club"]) == "Mirefen Lapwings", "the thirty-nine-club week 1 Mirefen fixture changed")
	_check(str(kept_39[11]["home_club"]) == "Brinewharf Avocets" and str(kept_39[11]["away_club"]) == "Heathfen Tattlers", "the thirty-nine-club week 1 Heathfen fixture changed")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	_check(Sport.GAMES_EACH == 74, "the thirty-eight-club season no longer plays seventy-four games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
	var kept_38: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-eight-club week 1 gained a bye")
	_check(str(kept_38[10]["home_club"]) == "Quaywharf Godwits" and str(kept_38[10]["away_club"]) == "Heathfen Tattlers", "the thirty-eight-club week 1 Heathfen fixture changed")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 18, "the thirty-seven-club week no longer holds eighteen matches")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 72, "the thirty-seven-club season no longer plays seventy-two games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
	Sport.use_season(42)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 41:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_41["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][41]) == _stat_bag(dealt["rosters"][0]), "Wetfen Surfbirds were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_two_final()


func _script_forty_two_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_42)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 26009")
	_check(sweep.place() == 1, "seed 26009 did not finish 1st")
	_check(sweep.reached_final(), "seed 26009 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 8, "Saltwharf Gulls were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 8, "game 2 did not give Saltwharf Gulls home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(3) == 8, "game 4 did not give Saltwharf Gulls home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "tie", 5, 5, true)
	_check(not sweep.is_over(), "a tie in game 1 ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[8]) == 0, "the tie counted as a win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 8:
			left_out += 1
	_check(left_out == 40, "the final did not leave forty clubs out")
	_play_final_game(sweep, 8, "win", 8, 7, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[8]) == 0, "game 2 did not count as one win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 4, 5, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[8]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 8, "win", 9, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 4, "the series did not stay open through the tie")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[8]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[3]["player_focus"]) == "lash", "game 4 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_42)
	_play_regular(fixed, false)
	_check(fixed.place() == 42, "a fixed Lash drill did not finish 42nd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 26009 drills the lowest stat, finishes 1st, and beats Saltwharf Gulls 2-1 after 5-5, 8-7, 4-5, and 9-6")


func _check_forty_two_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Wetfen Surfbirds",
		"Quaywharf Godwits vs Dykefen Pratincoles",
		"Tidewharf Whimbrels vs Sedgefen Dotterels",
		"Brinewharf Avocets vs Mirefen Lapwings",
		"Saltwharf Curlews vs Slackfen Oystercatchers",
		"Mudwharf Knots vs Heathfen Tattlers",
		"Reefwharf Dunlins vs Bogfen Yellowlegs",
		"Barwharf Sanderlings vs Mossfen Greenshanks",
		"Spitwharf Stints vs Marshfen Redshanks",
		"Shoalwharf Turnstones vs Siltfen Sandpipers",
		"Skerrywharf Plovers vs Peatfen Phalaropes",
		"Creekwharf Willets vs Holmfen Dowitchers",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-one matches")
	var index := 0
	var twentieth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 row %d lists a bye" % (i + 1))
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 19:
			twentieth_bottom = bottom
		if i == 20:
			_check(bottom > twentieth_bottom, "the twenty-first match is not below the twentieth match")
		index += line.length() + 1


func _test_game_flow_forty_two() -> void:
	print("TEST forty-two-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 82", "office does not open on an eighty-two-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-one matches"), "the office does not say there are twenty-one matches")
	_check(not str(game.shape_label.text).contains("twenty matches"), "the office still says twenty matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 42"), "the office does not divide the seed by 42")
	_check(not str(game.rule_label.text).contains("by 41"), "the office still divides the seed by 41")
	_check(str(game.rule_label.text).contains("Wetfen Surfbirds"), "the office omits Wetfen Surfbirds")
	_check(str(game.rule_label.text).contains("Dykefen Pratincoles"), "the office omits Dykefen Pratincoles")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 42nd"), "the office still ends the miss at 41st")
	_check(str(game.rule_label.text).contains("week 82"), "the office final does not follow week 82")
	_check(str(game.help_label.text).contains("twenty-one matches"), "the office help does not say twenty-one matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty matches"), "the office help does not count the other twenty matches")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("other nineteen matches"), "the office help still counts nineteen other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Wetfen Surfbirds"), "week 1 does not list Lockfen Snipes against Wetfen Surfbirds")
	_check(schedule.contains("Quaywharf Godwits vs Dykefen Pratincoles"), "week 1 does not list Quaywharf Godwits against Dykefen Pratincoles")
	_check(schedule.contains("Tidewharf Whimbrels vs Sedgefen Dotterels"), "week 1 does not list Tidewharf Whimbrels against Sedgefen Dotterels")
	_check(schedule.contains("Mudwharf Knots vs Heathfen Tattlers"), "week 1 does not list Mudwharf Knots against Heathfen Tattlers")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-one matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SECOND_CLUB), "the table omits Wetfen Surfbirds")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FIRST_CLUB), "the table omits Dykefen Pratincoles")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_two_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 20, "week 1 did not show the other twenty matches")
	_check(str(game.result_label.text).contains("Wetfen Surfbirds"), "week 1 did not show Wetfen Surfbirds")
	_check(str(game.result_label.text).contains("Dykefen Pratincoles"), "week 1 did not show Dykefen Pratincoles")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame



func _test_forty_three_club() -> void:
	print("TEST forty-three clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 43, "club count is not forty-three")
	_check(Sport.CLUB_NAMES.size() == 43, "club list is not forty-three clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[41]) == Sport.FORTY_SECOND_CLUB, "Wetfen Surfbirds was renamed")
	_check(str(Sport.CLUB_NAMES[42]) == Sport.FORTY_THIRD_CLUB, "Carrfen Seedsnipes is missing")
	_check(Sport.FORTY_THIRD_CLUB == "Carrfen Seedsnipes", "the forty-third club drifted")
	_check(Sport.FORTY_THIRD_CLUB != Sport.FORTY_SECOND_CLUB, "Carrfen Seedsnipes reused Wetfen Surfbirds")
	for earlier in range(42):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_THIRD_CLUB, "Carrfen Seedsnipes reused an earlier name")
		_check(not earlier_name.contains("Carrfen"), "Carrfen was already a club name")
		_check(not earlier_name.contains("Seedsnipes"), "Seedsnipes was already a club name")
	_check(Sport.SERIES_WEEKS == 86, "series is not eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "a week does not hold twenty-one matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 84, "a club does not play eighty-four games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-one matches"), "twenty-one matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty matches"), "the schedule still says twenty matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 43rd"), "missing the final does not run through 43rd")
	_check(not Sport.FINAL_TEXT.contains("42nd"), "missing the final still stops at 42nd")
	_check(Sport.FINAL_TEXT.contains("week 86"), "the final does not follow week 86")
	_check(Sport.SEED_RULE.contains("by 43"), "the series seed is not divided by 43")
	_check(not Sport.SEED_RULE.contains("by 42"), "the series seed is still divided by 42")
	_check(Sport.SEED_RULE.contains("remainder 42"), "remainder 42 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Carrfen Seedsnipes"), "the seed rule omits Carrfen Seedsnipes")
	_check(Sport.SEED_RULE.contains("Wetfen Surfbirds"), "the seed rule omits Wetfen Surfbirds")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(42) == 42, "seed 42 did not start with Carrfen Seedsnipes")
	_check(Sport.seed_start(43) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 42, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(42).begins_with("Carrfen Seedsnipes"), "remainder 42 did not start with Carrfen Seedsnipes")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-three-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var seedsnipes_at: int = Sport.RING.find(42)
	_check(int(Sport.RING[seedsnipes_at - 1]) == 41 and int(Sport.RING[seedsnipes_at + 1]) == 17, "Carrfen Seedsnipes is not between Wetfen Surfbirds and Wickfen Dunlins")
	var surfbirds_at: int = Sport.RING.find(41)
	_check(int(Sport.RING[surfbirds_at - 1]) == 40 and int(Sport.RING[surfbirds_at + 1]) == 42, "Wetfen Surfbirds left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11, 42]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 42, "appending Carrfen Seedsnipes did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Carrfen Seedsnipes to the forty-two-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 903, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_SECOND_CLUB],
	]
	_check(opening.size() == 21, "week 1 does not list twenty-one matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Carrfen Seedsnipes", "week 1 does not send Quaywharf Godwits home to Carrfen Seedsnipes")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Wetfen Surfbirds", "week 1 does not keep Wetfen Surfbirds in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Dykefen Pratincoles", "week 1 does not keep Dykefen Pratincoles in the circle")
	_check(str(opening[15]["home_club"]) == "Barwharf Sanderlings" and str(opening[15]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 44 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 44 did not repeat the Lumen Reedmice bye")
	for slot in 21:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 21, "week %d does not list twenty-one matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 42, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(42, 0)) == 2, "Carrfen Seedsnipes does not miss two weeks")
	_check(int(bye_counts.get(41, 0)) == 2, "Wetfen Surfbirds does not miss two weeks")
	_check(int(bye_counts.get(36, 0)) == 2, "Heathfen Tattlers does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 903, "the forty-three clubs are not a full double round-robin")
	Sport.use_season(42)
	_check(Sport.CLUB_COUNT == 42, "the forty-two-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-two-club ring changed"
	)
	_check(not Sport.RING.has(42), "the forty-two-club ring includes Carrfen Seedsnipes")
	_check(not Sport.RING.has(Sport.BYE), "the forty-two-club ring gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Carrfen"), "the forty-two-club season includes Carrfen Seedsnipes")
		_check(not str(club_name).contains("Seedsnipes"), "the forty-two-club season includes Seedsnipes")
	_check(Sport.SERIES_WEEKS == 82, "the forty-two-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-two-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 0, "the forty-two-club season gained a bye")
	_check(Sport.GAMES_EACH == 82, "the forty-two-club season no longer plays eighty-two games")
	var kept_42: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-two-club week 1 gained a bye")
	_check(kept_42.size() == 21, "the forty-two-club week 1 no longer lists twenty-one matches")
	_check(str(kept_42[0]["home_club"]) == "Lumen Reedmice" and str(kept_42[0]["away_club"]) == "Pellfen Terns", "the forty-two-club week 1 opener changed")
	_check(str(kept_42[9]["home_club"]) == "Lockfen Snipes" and str(kept_42[9]["away_club"]) == "Wetfen Surfbirds", "the forty-two-club week 1 Wetfen fixture changed")
	_check(str(kept_42[10]["home_club"]) == "Quaywharf Godwits" and str(kept_42[10]["away_club"]) == "Dykefen Pratincoles", "the forty-two-club week 1 Dykefen fixture changed")
	_check(str(kept_42[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_42[11]["away_club"]) == "Sedgefen Dotterels", "the forty-two-club week 1 Sedgefen fixture changed")
	_check(str(kept_42[12]["home_club"]) == "Brinewharf Avocets" and str(kept_42[12]["away_club"]) == "Mirefen Lapwings", "the forty-two-club week 1 Mirefen fixture changed")
	_check(str(kept_42[14]["home_club"]) == "Mudwharf Knots" and str(kept_42[14]["away_club"]) == "Heathfen Tattlers", "the forty-two-club week 1 Heathfen fixture changed")
	var dealt_42: Dictionary = Sport.create_clubs(42)
	Sport.use_season(41)
	_check(Sport.CLUB_COUNT == 41, "the forty-one-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 82, "the forty-one-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-one-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 2, "the forty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 80, "the forty-one-club season no longer plays eighty games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Wetfen"), "the forty-one-club season includes Wetfen Surfbirds")
		_check(not str(club_name).contains("Surfbirds"), "the forty-one-club season includes Surfbirds")
		_check(not str(club_name).contains("Carrfen"), "the forty-one-club season includes Carrfen Seedsnipes")
	var kept_41: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-one-club week 1 bye moved")
	_check(kept_41.size() == 20, "the forty-one-club week 1 no longer lists twenty matches")
	_check(str(kept_41[0]["home_club"]) == "Southspur Glass" and str(kept_41[0]["away_club"]) == "Pellfen Terns", "the forty-one-club week 1 opener changed")
	_check(str(kept_41[9]["home_club"]) == "Quaywharf Godwits" and str(kept_41[9]["away_club"]) == "Dykefen Pratincoles", "the forty-one-club week 1 Dykefen fixture changed")
	_check(str(kept_41[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_41[10]["away_club"]) == "Sedgefen Dotterels", "the forty-one-club week 1 Sedgefen fixture changed")
	_check(str(kept_41[11]["home_club"]) == "Brinewharf Avocets" and str(kept_41[11]["away_club"]) == "Mirefen Lapwings", "the forty-one-club week 1 Mirefen fixture changed")
	_check(str(kept_41[13]["home_club"]) == "Mudwharf Knots" and str(kept_41[13]["away_club"]) == "Heathfen Tattlers", "the forty-one-club week 1 Heathfen fixture changed")
	Sport.use_season(40)
	_check(Sport.CLUB_COUNT == 40, "the forty-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the forty-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 0, "the forty-club season gained a bye")
	_check(Sport.GAMES_EACH == 78, "the forty-club season no longer plays seventy-eight games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Dykefen"), "the forty-club season includes Dykefen Pratincoles")
		_check(not str(club_name).contains("Pratincoles"), "the forty-club season includes Pratincoles")
	var kept_40: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-club week 1 gained a bye")
	_check(str(kept_40[0]["home_club"]) == "Lumen Reedmice" and str(kept_40[0]["away_club"]) == "Pellfen Terns", "the forty-club week 1 opener changed")
	_check(str(kept_40[9]["home_club"]) == "Lockfen Snipes" and str(kept_40[9]["away_club"]) == "Sedgefen Dotterels", "the forty-club week 1 Sedgefen fixture changed")
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sedgefen"), "the thirty-nine-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-nine-club season includes Dotterels")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
	var kept_38: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the thirty-eight-club week 1 gained a bye")
	_check(str(kept_38[10]["home_club"]) == "Quaywharf Godwits" and str(kept_38[10]["away_club"]) == "Heathfen Tattlers", "the thirty-eight-club week 1 Heathfen fixture changed")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
	Sport.use_season(43)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 42:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_42["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][42]) == _stat_bag(dealt["rosters"][0]), "Carrfen Seedsnipes were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_three_final()


func _script_forty_three_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_43)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 26503 did not finish 1st")
	_check(sweep.reached_final(), "seed 26503 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 16, "Millfen Ruffs were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 16, "game 2 did not give Millfen Ruffs home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(3) == 16, "game 4 did not give Millfen Ruffs home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 5, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 16:
			left_out += 1
	_check(left_out == 41, "the final did not leave forty-one clubs out")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[16]) == 0, "game 1 did not count as one win")
	_play_final_game(sweep, 16, "loss", 3, 7, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[16]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "tie", 5, 5, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[16]) == 1, "the tie counted as a win")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 16, "win", 6, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 4, "the series did not stay open through the tie")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[16]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[3]["player_focus"]) == "lash", "game 4 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_43)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 43, "a fixed Lash drill did not finish 43rd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 26503 drills the lowest stat, finishes 1st, and beats Millfen Ruffs 2-1 after 6-5, 3-7, 5-5, and 6-4")


func _check_forty_three_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Carrfen Seedsnipes",
		"Tidewharf Whimbrels vs Wetfen Surfbirds",
		"Brinewharf Avocets vs Dykefen Pratincoles",
		"Saltwharf Curlews vs Sedgefen Dotterels",
		"Mudwharf Knots vs Mirefen Lapwings",
		"Reefwharf Dunlins vs Slackfen Oystercatchers",
		"Barwharf Sanderlings vs Heathfen Tattlers",
		"Spitwharf Stints vs Bogfen Yellowlegs",
		"Shoalwharf Turnstones vs Mossfen Greenshanks",
		"Skerrywharf Plovers vs Marshfen Redshanks",
		"Creekwharf Willets vs Siltfen Sandpipers",
		"Holmfen Dowitchers vs Peatfen Phalaropes",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-one matches and a bye")
	var index := 0
	var twenty_first_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i < 21:
			_check(not line.contains("bye"), "the twenty-first match was replaced by the bye")
		if i == 20:
			twenty_first_bottom = bottom
		if i == 21:
			_check(bottom > twenty_first_bottom, "the bye line is not below the twenty-first match")
			_check(not line.contains(" vs "), "the bye line lists a match")
			_check(bottom <= 992.0, "the forty-three-club bye line no longer fits in 992")
		index += line.length() + 1


func _test_game_flow_forty_three() -> void:
	print("TEST forty-three-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 86", "office does not open on an eighty-six-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-one matches"), "the office does not say there are twenty-one matches")
	_check(not str(game.shape_label.text).contains("twenty matches"), "the office still says twenty matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 43"), "the office does not divide the seed by 43")
	_check(not str(game.rule_label.text).contains("by 42"), "the office still divides the seed by 42")
	_check(str(game.rule_label.text).contains("Carrfen Seedsnipes"), "the office omits Carrfen Seedsnipes")
	_check(str(game.rule_label.text).contains("Wetfen Surfbirds"), "the office omits Wetfen Surfbirds")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 43rd"), "the office still ends the miss at 42nd")
	_check(str(game.rule_label.text).contains("week 86"), "the office final does not follow week 86")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Eighty-six weeks means eighty-six drills"), "the office does not count eighty-six drills")
	_check(str(game.help_label.text).contains("twenty-one matches"), "the office help does not say twenty-one matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("other twenty matches"), "the office help does not count the other twenty matches")
	_check(str(game.help_label.text).contains("other twenty-one matches"), "the office help does not count the other twenty-one matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Carrfen Seedsnipes"), "week 1 does not list Quaywharf Godwits against Carrfen Seedsnipes")
	_check(schedule.contains("Tidewharf Whimbrels vs Wetfen Surfbirds"), "week 1 does not list Tidewharf Whimbrels against Wetfen Surfbirds")
	_check(schedule.contains("Brinewharf Avocets vs Dykefen Pratincoles"), "week 1 does not list Brinewharf Avocets against Dykefen Pratincoles")
	_check(schedule.contains("Barwharf Sanderlings vs Heathfen Tattlers"), "week 1 does not list Barwharf Sanderlings against Heathfen Tattlers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-one matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_THIRD_CLUB), "the table omits Carrfen Seedsnipes")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SECOND_CLUB), "the table omits Wetfen Surfbirds")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_three_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-one matches"), "week 1 does not count the other twenty-one matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 21, "week 1 did not show the other twenty-one matches")
	_check(str(game.result_label.text).contains("Carrfen Seedsnipes"), "week 1 did not show Carrfen Seedsnipes")
	_check(str(game.result_label.text).contains("Wetfen Surfbirds"), "week 1 did not show Wetfen Surfbirds")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame



func _test_forty_four_club() -> void:
	print("TEST forty-four clubs and the even ring")
	_check(Sport.CLUB_COUNT == 44, "club count is not forty-four")
	_check(Sport.CLUB_NAMES.size() == 44, "club list is not forty-four clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[42]) == Sport.FORTY_THIRD_CLUB, "Carrfen Seedsnipes was renamed")
	_check(str(Sport.CLUB_NAMES[43]) == Sport.FORTY_FOURTH_CLUB, "Shallowfen Jacanas is missing")
	_check(Sport.FORTY_FOURTH_CLUB == "Shallowfen Jacanas", "the forty-fourth club drifted")
	_check(Sport.FORTY_FOURTH_CLUB != Sport.FORTY_THIRD_CLUB, "Shallowfen Jacanas reused Carrfen Seedsnipes")
	for earlier in range(43):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_FOURTH_CLUB, "Shallowfen Jacanas reused an earlier name")
		_check(not earlier_name.contains("Shallowfen"), "Shallowfen was already a club name")
		_check(not earlier_name.contains("Jacanas"), "Jacanas was already a club name")
	_check(Sport.SERIES_WEEKS == 86, "series is not eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "a week does not hold twenty-two matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 86, "a club does not play eighty-six games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-two matches"), "twenty-two matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-one matches"), "the schedule still says twenty-one matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 44th"), "missing the final does not run through 44th")
	_check(not Sport.FINAL_TEXT.contains("43rd"), "missing the final still stops at 43rd")
	_check(Sport.FINAL_TEXT.contains("week 86"), "the final does not follow week 86")
	_check(Sport.SEED_RULE.contains("by 44"), "the series seed is not divided by 44")
	_check(not Sport.SEED_RULE.contains("by 43"), "the series seed is still divided by 43")
	_check(Sport.SEED_RULE.contains("remainder 43"), "remainder 43 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Shallowfen Jacanas"), "the seed rule omits Shallowfen Jacanas")
	_check(Sport.SEED_RULE.contains("Carrfen Seedsnipes"), "the seed rule omits Carrfen Seedsnipes")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(43) == 43, "seed 43 did not start with Shallowfen Jacanas")
	_check(Sport.seed_start(44) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 43, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(43).begins_with("Shallowfen Jacanas"), "remainder 43 did not start with Shallowfen Jacanas")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-four-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var jacanas_at: int = Sport.RING.find(43)
	_check(int(Sport.RING[jacanas_at - 1]) == 42 and int(Sport.RING[jacanas_at + 1]) == 17, "Shallowfen Jacanas is not between Carrfen Seedsnipes and Wickfen Dunlins")
	var seedsnipes_at: int = Sport.RING.find(42)
	_check(int(Sport.RING[seedsnipes_at - 1]) == 41 and int(Sport.RING[seedsnipes_at + 1]) == 43, "Carrfen Seedsnipes left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 43]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 43, "appending Shallowfen Jacanas did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Shallowfen Jacanas to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 946, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_THIRD_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_SECOND_CLUB],
	]
	_check(opening.size() == 22, "week 1 does not list twenty-two matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Shallowfen Jacanas", "week 1 does not send Lockfen Snipes home to Shallowfen Jacanas")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Carrfen Seedsnipes", "week 1 does not keep Carrfen Seedsnipes in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Wetfen Surfbirds", "week 1 does not keep Wetfen Surfbirds in the circle")
	_check(str(opening[12]["home_club"]) == "Brinewharf Avocets" and str(opening[12]["away_club"]) == "Dykefen Pratincoles", "week 1 does not keep Dykefen Pratincoles in the circle")
	_check(str(opening[16]["home_club"]) == "Barwharf Sanderlings" and str(opening[16]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 44 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 44 still has a bye")
	for slot in 22:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 22, "week %d does not list twenty-two matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 44, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 946, "the forty-four clubs are not a full double round-robin")
	Sport.use_season(43)
	_check(Sport.CLUB_COUNT == 43, "the forty-three-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-three-club ring changed"
	)
	_check(not Sport.RING.has(43), "the forty-three-club ring includes Shallowfen Jacanas")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Shallowfen"), "the forty-three-club season includes Shallowfen Jacanas")
		_check(not str(club_name).contains("Jacanas"), "the forty-three-club season includes Jacanas")
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 84, "the forty-three-club season no longer plays eighty-four games")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(kept_43.size() == 21, "the forty-three-club week 1 no longer lists twenty-one matches")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	_check(str(kept_43[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_43[10]["away_club"]) == "Wetfen Surfbirds", "the forty-three-club week 1 Wetfen fixture changed")
	_check(str(kept_43[11]["home_club"]) == "Brinewharf Avocets" and str(kept_43[11]["away_club"]) == "Dykefen Pratincoles", "the forty-three-club week 1 Dykefen fixture changed")
	_check(str(kept_43[15]["home_club"]) == "Barwharf Sanderlings" and str(kept_43[15]["away_club"]) == "Heathfen Tattlers", "the forty-three-club week 1 Heathfen fixture changed")
	var dealt_43: Dictionary = Sport.create_clubs(42)
	Sport.use_season(42)
	_check(Sport.CLUB_COUNT == 42, "the forty-two-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 82, "the forty-two-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-two-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 0, "the forty-two-club season gained a bye")
	_check(Sport.GAMES_EACH == 82, "the forty-two-club season no longer plays eighty-two games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Carrfen"), "the forty-two-club season includes Carrfen Seedsnipes")
		_check(not str(club_name).contains("Seedsnipes"), "the forty-two-club season includes Seedsnipes")
		_check(not str(club_name).contains("Shallowfen"), "the forty-two-club season includes Shallowfen Jacanas")
	var kept_42: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-two-club week 1 gained a bye")
	_check(kept_42.size() == 21, "the forty-two-club week 1 no longer lists twenty-one matches")
	_check(str(kept_42[0]["home_club"]) == "Lumen Reedmice" and str(kept_42[0]["away_club"]) == "Pellfen Terns", "the forty-two-club week 1 opener changed")
	_check(str(kept_42[9]["home_club"]) == "Lockfen Snipes" and str(kept_42[9]["away_club"]) == "Wetfen Surfbirds", "the forty-two-club week 1 Wetfen fixture changed")
	_check(str(kept_42[10]["home_club"]) == "Quaywharf Godwits" and str(kept_42[10]["away_club"]) == "Dykefen Pratincoles", "the forty-two-club week 1 Dykefen fixture changed")
	_check(str(kept_42[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_42[11]["away_club"]) == "Sedgefen Dotterels", "the forty-two-club week 1 Sedgefen fixture changed")
	_check(str(kept_42[12]["home_club"]) == "Brinewharf Avocets" and str(kept_42[12]["away_club"]) == "Mirefen Lapwings", "the forty-two-club week 1 Mirefen fixture changed")
	_check(str(kept_42[14]["home_club"]) == "Mudwharf Knots" and str(kept_42[14]["away_club"]) == "Heathfen Tattlers", "the forty-two-club week 1 Heathfen fixture changed")
	Sport.use_season(41)
	_check(Sport.CLUB_COUNT == 41, "the forty-one-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 82, "the forty-one-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-one-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 2, "the forty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 80, "the forty-one-club season no longer plays eighty games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Wetfen"), "the forty-one-club season includes Wetfen Surfbirds")
		_check(not str(club_name).contains("Surfbirds"), "the forty-one-club season includes Surfbirds")
	var kept_41: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-one-club week 1 bye moved")
	_check(str(kept_41[0]["home_club"]) == "Southspur Glass" and str(kept_41[0]["away_club"]) == "Pellfen Terns", "the forty-one-club week 1 opener changed")
	Sport.use_season(40)
	_check(Sport.CLUB_COUNT == 40, "the forty-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the forty-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 0, "the forty-club season gained a bye")
	_check(Sport.GAMES_EACH == 78, "the forty-club season no longer plays seventy-eight games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Dykefen"), "the forty-club season includes Dykefen Pratincoles")
		_check(not str(club_name).contains("Pratincoles"), "the forty-club season includes Pratincoles")
	var kept_40: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-club week 1 gained a bye")
	_check(str(kept_40[0]["home_club"]) == "Lumen Reedmice" and str(kept_40[0]["away_club"]) == "Pellfen Terns", "the forty-club week 1 opener changed")
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sedgefen"), "the thirty-nine-club season includes Sedgefen Dotterels")
		_check(not str(club_name).contains("Dotterels"), "the thirty-nine-club season includes Dotterels")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Mirefen"), "the thirty-eight-club season includes Mirefen Lapwings")
		_check(not str(club_name).contains("Lapwings"), "the thirty-eight-club season includes Lapwings")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Slackfen"), "the thirty-seven-club season includes Slackfen Oystercatchers")
		_check(not str(club_name).contains("Oystercatchers"), "the thirty-seven-club season includes Oystercatchers")
	Sport.use_season(44)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 43:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_43["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][43]) == _stat_bag(dealt["rosters"][0]), "Shallowfen Jacanas were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_four_final()


func _script_forty_four_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_44)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 26641")
	_check(sweep.place() == 1, "seed 26641 did not finish 1st")
	_check(sweep.reached_final(), "seed 26641 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 18, "Lockfen Snipes were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 18, "game 2 did not give Lockfen Snipes home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 3, 5, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 18:
			left_out += 1
	_check(left_out == 42, "the final did not leave forty-two clubs out")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[18]) == 1, "game 1 did not count as one loss")
	_play_final_game(sweep, 18, "win", 5, 2, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[18]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[18]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_44)
	_play_regular(fixed, false)
	_check(fixed.place() == 44, "a fixed Lash drill did not finish 44th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 26641 drills the lowest stat, finishes 1st, and beats Lockfen Snipes 2-1 after 3-5, 5-2, and 7-6")


func _check_forty_four_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Shallowfen Jacanas",
		"Quaywharf Godwits vs Carrfen Seedsnipes",
		"Tidewharf Whimbrels vs Wetfen Surfbirds",
		"Brinewharf Avocets vs Dykefen Pratincoles",
		"Saltwharf Curlews vs Sedgefen Dotterels",
		"Mudwharf Knots vs Mirefen Lapwings",
		"Reefwharf Dunlins vs Slackfen Oystercatchers",
		"Barwharf Sanderlings vs Heathfen Tattlers",
		"Spitwharf Stints vs Bogfen Yellowlegs",
		"Shoalwharf Turnstones vs Mossfen Greenshanks",
		"Skerrywharf Plovers vs Marshfen Redshanks",
		"Creekwharf Willets vs Siltfen Sandpipers",
		"Holmfen Dowitchers vs Peatfen Phalaropes",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-two matches")
	var index := 0
	var twenty_first_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 20:
			twenty_first_bottom = bottom
		if i == 21:
			_check(bottom > twenty_first_bottom, "the twenty-second match is not below the twenty-first match")
			_check(is_equal_approx(bottom, 992.0), "the twenty-second match no longer ends at 992")
		index += line.length() + 1


func _test_game_flow_forty_four() -> void:
	print("TEST forty-four-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 86", "office does not open on an eighty-six-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-two matches"), "the office does not say there are twenty-two matches")
	_check(not str(game.shape_label.text).contains("twenty-one matches"), "the office still says twenty-one matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 44"), "the office does not divide the seed by 44")
	_check(not str(game.rule_label.text).contains("by 43"), "the office still divides the seed by 43")
	_check(str(game.rule_label.text).contains("Shallowfen Jacanas"), "the office omits Shallowfen Jacanas")
	_check(str(game.rule_label.text).contains("Carrfen Seedsnipes"), "the office omits Carrfen Seedsnipes")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 44th"), "the office still ends the miss at 43rd")
	_check(str(game.rule_label.text).contains("week 86"), "the office final does not follow week 86")
	_check(str(game.help_label.text).contains("twenty-two matches"), "the office help does not say twenty-two matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-one matches"), "the office help does not count the other twenty-one matches")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("other twenty matches"), "the office help still counts twenty other matches")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Shallowfen Jacanas"), "week 1 does not list Lockfen Snipes against Shallowfen Jacanas")
	_check(schedule.contains("Quaywharf Godwits vs Carrfen Seedsnipes"), "week 1 does not list Quaywharf Godwits against Carrfen Seedsnipes")
	_check(schedule.contains("Tidewharf Whimbrels vs Wetfen Surfbirds"), "week 1 does not list Tidewharf Whimbrels against Wetfen Surfbirds")
	_check(schedule.contains("Barwharf Sanderlings vs Heathfen Tattlers"), "week 1 does not list Barwharf Sanderlings against Heathfen Tattlers")
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-two matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FOURTH_CLUB), "the table omits Shallowfen Jacanas")
	_check(str(game.standings_label.text).contains(Sport.FORTY_THIRD_CLUB), "the table omits Carrfen Seedsnipes")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_four_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 21, "week 1 did not show the other twenty-one matches")
	_check(str(game.result_label.text).contains("Shallowfen Jacanas"), "week 1 did not show Shallowfen Jacanas")
	_check(str(game.result_label.text).contains("Carrfen Seedsnipes"), "week 1 did not show Carrfen Seedsnipes")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame



func _test_forty_five_club() -> void:
	print("TEST forty-five clubs and the odd ring")
	_check(Sport.CLUB_COUNT == 45, "club count is not forty-five")
	_check(Sport.CLUB_NAMES.size() == 45, "club list is not forty-five clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[42]) == Sport.FORTY_THIRD_CLUB, "Carrfen Seedsnipes was renamed")
	_check(str(Sport.CLUB_NAMES[43]) == Sport.FORTY_FOURTH_CLUB, "Shallowfen Jacanas was renamed")
	_check(str(Sport.CLUB_NAMES[44]) == Sport.FORTY_FIFTH_CLUB, "Barkfen Skimmers is missing")
	_check(Sport.FORTY_FIFTH_CLUB == "Barkfen Skimmers", "the forty-fifth club drifted")
	_check(Sport.FORTY_FIFTH_CLUB != Sport.FORTY_FOURTH_CLUB, "Barkfen Skimmers reused Shallowfen Jacanas")
	for earlier in range(44):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_FIFTH_CLUB, "Barkfen Skimmers reused an earlier name")
		_check(not earlier_name.contains("Barkfen"), "Barkfen was already a club name")
		_check(not earlier_name.contains("Skimmers"), "Skimmers was already a club name")
	_check(Sport.SERIES_WEEKS == 90, "series is not ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "a week does not hold twenty-two matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 88, "a club does not play eighty-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-two matches"), "twenty-two matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-one matches"), "the schedule still says twenty-one matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 45th"), "missing the final does not run through 45th")
	_check(not Sport.FINAL_TEXT.contains("44th"), "missing the final still stops at 44th")
	_check(Sport.FINAL_TEXT.contains("week 90"), "the final does not follow week 90")
	_check(Sport.SEED_RULE.contains("by 45"), "the series seed is not divided by 45")
	_check(not Sport.SEED_RULE.contains("by 44"), "the series seed is still divided by 44")
	_check(Sport.SEED_RULE.contains("remainder 44"), "remainder 44 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Barkfen Skimmers"), "the seed rule omits Barkfen Skimmers")
	_check(Sport.SEED_RULE.contains("Shallowfen Jacanas"), "the seed rule omits Shallowfen Jacanas")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(44) == 44, "seed 44 did not start with Barkfen Skimmers")
	_check(Sport.seed_start(45) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 44, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(44).begins_with("Barkfen Skimmers"), "remainder 44 did not start with Barkfen Skimmers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-five-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var skimmers_at: int = Sport.RING.find(44)
	_check(int(Sport.RING[skimmers_at - 1]) == 43 and int(Sport.RING[skimmers_at + 1]) == 17, "Barkfen Skimmers is not between Shallowfen Jacanas and Wickfen Dunlins")
	var jacanas_at: int = Sport.RING.find(43)
	_check(int(Sport.RING[jacanas_at - 1]) == 42 and int(Sport.RING[jacanas_at + 1]) == 44, "Shallowfen Jacanas left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11, 44]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 44, "appending Barkfen Skimmers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Barkfen Skimmers to the forty-four-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 990, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_THIRD_CLUB],
	]
	_check(opening.size() == 22, "week 1 does not list twenty-two matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Barkfen Skimmers", "week 1 does not send Quaywharf Godwits home to Barkfen Skimmers")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Shallowfen Jacanas", "week 1 does not keep Shallowfen Jacanas in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Carrfen Seedsnipes", "week 1 does not keep Carrfen Seedsnipes in the circle")
	_check(str(opening[12]["home_club"]) == "Saltwharf Curlews" and str(opening[12]["away_club"]) == "Wetfen Surfbirds", "week 1 does not keep Wetfen Surfbirds in the circle")
	_check(str(opening[15]["home_club"]) == "Barwharf Sanderlings" and str(opening[15]["away_club"]) == "Mirefen Lapwings", "week 1 does not keep Mirefen Lapwings in the circle")
	_check(str(opening[17]["home_club"]) == "Shoalwharf Turnstones" and str(opening[17]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 46 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 46 did not repeat the Lumen Reedmice bye")
	for slot in 22:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 22, "week %d does not list twenty-two matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 44, "week %d does not sit one club out" % (week_index + 1))
		_check(not seen.has(bye_index), "week %d played the bye" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	_check(int(bye_counts.get(44, 0)) == 2, "Barkfen Skimmers does not miss two weeks")
	_check(int(bye_counts.get(43, 0)) == 2, "Shallowfen Jacanas does not miss two weeks")
	_check(int(bye_counts.get(36, 0)) == 2, "Heathfen Tattlers does not miss two weeks")
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 990, "the forty-five clubs are not a full double round-robin")
	Sport.use_season(44)
	_check(Sport.CLUB_COUNT == 44, "the forty-four-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-four-club ring changed"
	)
	_check(not Sport.RING.has(44), "the forty-four-club ring includes Barkfen Skimmers")
	_check(not Sport.RING.has(Sport.BYE), "the forty-four-club ring gained a bye")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Barkfen"), "the forty-four-club season includes Barkfen Skimmers")
		_check(not str(club_name).contains("Skimmers"), "the forty-four-club season includes Skimmers")
	_check(Sport.SERIES_WEEKS == 86, "the forty-four-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-four-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 0, "the forty-four-club season gained a bye")
	_check(Sport.GAMES_EACH == 86, "the forty-four-club season no longer plays eighty-six games")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-four-club week 1 gained a bye")
	_check(kept_44.size() == 22, "the forty-four-club week 1 no longer lists twenty-two matches")
	_check(str(kept_44[0]["home_club"]) == "Lumen Reedmice" and str(kept_44[0]["away_club"]) == "Pellfen Terns", "the forty-four-club week 1 opener changed")
	_check(str(kept_44[1]["home_club"]) == "Southspur Glass" and str(kept_44[1]["away_club"]) == "Ashwharf Swifts", "the forty-four-club week 1 Southspur fixture changed")
	_check(str(kept_44[9]["home_club"]) == "Lockfen Snipes" and str(kept_44[9]["away_club"]) == "Shallowfen Jacanas", "the forty-four-club week 1 Shallowfen fixture changed")
	_check(str(kept_44[10]["home_club"]) == "Quaywharf Godwits" and str(kept_44[10]["away_club"]) == "Carrfen Seedsnipes", "the forty-four-club week 1 Carrfen fixture changed")
	_check(str(kept_44[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_44[11]["away_club"]) == "Wetfen Surfbirds", "the forty-four-club week 1 Wetfen fixture changed")
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	var dealt_44: Dictionary = Sport.create_clubs(42)
	Sport.use_season(43)
	_check(Sport.CLUB_COUNT == 43, "the forty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 84, "the forty-three-club season no longer plays eighty-four games")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Shallowfen"), "the forty-three-club season includes Shallowfen Jacanas")
		_check(not str(club_name).contains("Jacanas"), "the forty-three-club season includes Jacanas")
		_check(not str(club_name).contains("Barkfen"), "the forty-three-club season includes Barkfen Skimmers")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(kept_43.size() == 21, "the forty-three-club week 1 no longer lists twenty-one matches")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(42)
	_check(Sport.CLUB_COUNT == 42, "the forty-two-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 82, "the forty-two-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-two-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 0, "the forty-two-club season gained a bye")
	_check(Sport.GAMES_EACH == 82, "the forty-two-club season no longer plays eighty-two games")
	var kept_42: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-two-club week 1 gained a bye")
	_check(kept_42.size() == 21, "the forty-two-club week 1 no longer lists twenty-one matches")
	_check(str(kept_42[0]["home_club"]) == "Lumen Reedmice" and str(kept_42[0]["away_club"]) == "Pellfen Terns", "the forty-two-club week 1 opener changed")
	Sport.use_season(41)
	_check(Sport.CLUB_COUNT == 41, "the forty-one-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 82, "the forty-one-club season did not stay at eighty-two weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-one-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 2, "the forty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 80, "the forty-one-club season no longer plays eighty games")
	var kept_41: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-one-club week 1 bye moved")
	_check(str(kept_41[0]["home_club"]) == "Southspur Glass" and str(kept_41[0]["away_club"]) == "Pellfen Terns", "the forty-one-club week 1 opener changed")
	Sport.use_season(40)
	_check(Sport.CLUB_COUNT == 40, "the forty-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the forty-club season did not stay at seventy-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 20, "the forty-club week no longer holds twenty matches")
	_check(Sport.BYES_EACH == 0, "the forty-club season gained a bye")
	_check(Sport.GAMES_EACH == 78, "the forty-club season no longer plays seventy-eight games")
	var kept_40: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-club week 1 gained a bye")
	_check(str(kept_40[0]["home_club"]) == "Lumen Reedmice" and str(kept_40[0]["away_club"]) == "Pellfen Terns", "the forty-club week 1 opener changed")
	Sport.use_season(39)
	_check(Sport.CLUB_COUNT == 39, "the thirty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 78, "the thirty-nine-club season did not stay at seventy-eight weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-nine-club season lost its bye")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the thirty-nine-club week 1 bye moved")
	Sport.use_season(38)
	_check(Sport.CLUB_COUNT == 38, "the thirty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-eight-club season did not stay at seventy-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 19, "the thirty-eight-club week no longer holds nineteen matches")
	_check(Sport.BYES_EACH == 0, "the thirty-eight-club season gained a bye")
	Sport.use_season(37)
	_check(Sport.CLUB_COUNT == 37, "the thirty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 74, "the thirty-seven-club season did not stay at seventy-four weeks")
	_check(Sport.BYES_EACH == 2, "the thirty-seven-club season lost its bye")
	Sport.use_season(45)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 44:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_44["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][44]) == _stat_bag(dealt["rosters"][0]), "Barkfen Skimmers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_five_final()


func _script_forty_five_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_45)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 26879 did not finish 1st")
	_check(sweep.reached_final(), "seed 26879 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 11, "Pellfen Terns were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 11, "game 2 did not give Pellfen Terns home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 would not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 11:
			left_out += 1
	_check(left_out == 43, "the final did not leave forty-three clubs out")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[11]) == 0, "game 1 did not count as one win")
	_play_final_game(sweep, 11, "win", 10, 7, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[11]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_45)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 45, "a fixed Lash drill did not finish 45th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 26879 drills the lowest stat, finishes 1st, and beats Pellfen Terns 2-0 after 3-2 and 10-7")


func _check_forty_five_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Barkfen Skimmers",
		"Tidewharf Whimbrels vs Shallowfen Jacanas",
		"Brinewharf Avocets vs Carrfen Seedsnipes",
		"Saltwharf Curlews vs Wetfen Surfbirds",
		"Mudwharf Knots vs Dykefen Pratincoles",
		"Reefwharf Dunlins vs Sedgefen Dotterels",
		"Barwharf Sanderlings vs Mirefen Lapwings",
		"Spitwharf Stints vs Slackfen Oystercatchers",
		"Shoalwharf Turnstones vs Heathfen Tattlers",
		"Skerrywharf Plovers vs Bogfen Yellowlegs",
		"Creekwharf Willets vs Mossfen Greenshanks",
		"Holmfen Dowitchers vs Marshfen Redshanks",
		"Peatfen Phalaropes vs Siltfen Sandpipers",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-two matches and a bye")
	var index := 0
	var twenty_second_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i < 22:
			_check(not line.contains("bye"), "the twenty-second match was replaced by the bye")
		if i == 21:
			twenty_second_bottom = bottom
			_check(is_equal_approx(bottom, 992.0), "the twenty-second match no longer ends at 992")
		if i == 22:
			_check(bottom > twenty_second_bottom, "the bye line is not below the twenty-second match")
			_check(is_equal_approx(bottom, 1015.0), "the bye line does not end at 1015")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_forty_five() -> void:
	print("TEST forty-five-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 90", "office does not open on a ninety-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-two matches"), "the office does not say there are twenty-two matches")
	_check(not str(game.shape_label.text).contains("twenty-one matches"), "the office still says twenty-one matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 45"), "the office does not divide the seed by 45")
	_check(not str(game.rule_label.text).contains("by 44"), "the office still divides the seed by 44")
	_check(str(game.rule_label.text).contains("Barkfen Skimmers"), "the office omits Barkfen Skimmers")
	_check(str(game.rule_label.text).contains("Shallowfen Jacanas"), "the office omits Shallowfen Jacanas")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 45th"), "the office still ends the miss at 44th")
	_check(str(game.rule_label.text).contains("week 90"), "the office final does not follow week 90")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Ninety weeks means ninety drills"), "the office does not count ninety drills")
	_check(str(game.help_label.text).contains("twenty-two matches"), "the office help does not say twenty-two matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("other twenty-one matches"), "the office help does not count the other twenty-one matches")
	_check(str(game.help_label.text).contains("other twenty-two matches"), "the office help does not count the other twenty-two matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Barkfen Skimmers"), "week 1 does not list Quaywharf Godwits against Barkfen Skimmers")
	_check(schedule.contains("Tidewharf Whimbrels vs Shallowfen Jacanas"), "week 1 does not list Tidewharf Whimbrels against Shallowfen Jacanas")
	_check(schedule.contains("Brinewharf Avocets vs Carrfen Seedsnipes"), "week 1 does not list Brinewharf Avocets against Carrfen Seedsnipes")
	_check(schedule.contains("Shoalwharf Turnstones vs Heathfen Tattlers"), "week 1 does not list Shoalwharf Turnstones against Heathfen Tattlers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-two matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FIFTH_CLUB), "the table omits Barkfen Skimmers")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FOURTH_CLUB), "the table omits Shallowfen Jacanas")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_five_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-two matches"), "week 1 does not count the other twenty-two matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 22, "week 1 did not show the other twenty-two matches")
	_check(str(game.result_label.text).contains("Barkfen Skimmers"), "week 1 did not show Barkfen Skimmers")
	_check(str(game.result_label.text).contains("Shallowfen Jacanas"), "week 1 did not show Shallowfen Jacanas")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame



func _test_forty_six_club() -> void:
	print("TEST forty-six clubs and the even ring")
	_check(Sport.CLUB_COUNT == 46, "club count is not forty-six")
	_check(Sport.CLUB_NAMES.size() == 46, "club list is not forty-six clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[44]) == Sport.FORTY_FIFTH_CLUB, "Barkfen Skimmers was renamed")
	_check(str(Sport.CLUB_NAMES[45]) == Sport.FORTY_SIXTH_CLUB, "Rushfen Noddies is missing")
	_check(Sport.FORTY_SIXTH_CLUB == "Rushfen Noddies", "the forty-sixth club drifted")
	_check(Sport.FORTY_SIXTH_CLUB != Sport.FORTY_FIFTH_CLUB, "Rushfen Noddies reused Barkfen Skimmers")
	for earlier in range(45):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_SIXTH_CLUB, "Rushfen Noddies reused an earlier name")
		_check(not earlier_name.contains("Rushfen"), "Rushfen was already a club name")
		_check(not earlier_name.contains("Noddies"), "Noddies was already a club name")
	_check(Sport.SERIES_WEEKS == 90, "series is not ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "a week does not hold twenty-three matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 90, "a club does not play ninety games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-three matches"), "twenty-three matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-two matches"), "the schedule still says twenty-two matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 46th"), "missing the final does not run through 46th")
	_check(not Sport.FINAL_TEXT.contains("45th"), "missing the final still stops at 45th")
	_check(Sport.FINAL_TEXT.contains("week 90"), "the final does not follow week 90")
	_check(Sport.SEED_RULE.contains("by 46"), "the series seed is not divided by 46")
	_check(not Sport.SEED_RULE.contains("by 45"), "the series seed is still divided by 45")
	_check(Sport.SEED_RULE.contains("remainder 45"), "remainder 45 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Rushfen Noddies"), "the seed rule omits Rushfen Noddies")
	_check(Sport.SEED_RULE.contains("Barkfen Skimmers"), "the seed rule omits Barkfen Skimmers")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(45) == 45, "seed 45 did not start with Rushfen Noddies")
	_check(Sport.seed_start(46) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 45, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(45).begins_with("Rushfen Noddies"), "remainder 45 did not start with Rushfen Noddies")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-six-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var noddies_at: int = Sport.RING.find(45)
	_check(int(Sport.RING[noddies_at - 1]) == 44 and int(Sport.RING[noddies_at + 1]) == 17, "Rushfen Noddies is not between Barkfen Skimmers and Wickfen Dunlins")
	var skimmers_at: int = Sport.RING.find(44)
	_check(int(Sport.RING[skimmers_at - 1]) == 43 and int(Sport.RING[skimmers_at + 1]) == 45, "Barkfen Skimmers left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 45]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 45, "appending Rushfen Noddies did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Rushfen Noddies to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 1035, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_FOURTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_THIRD_CLUB],
	]
	_check(opening.size() == 23, "week 1 does not list twenty-three matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Rushfen Noddies", "week 1 does not send Lockfen Snipes home to Rushfen Noddies")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Barkfen Skimmers", "week 1 does not keep Barkfen Skimmers in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Shallowfen Jacanas", "week 1 does not keep Shallowfen Jacanas in the circle")
	_check(str(opening[18]["home_club"]) == "Shoalwharf Turnstones" and str(opening[18]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(opening[22]["home_club"]) == "Peatfen Phalaropes" and str(opening[22]["away_club"]) == "Siltfen Sandpipers", "week 1 does not end with Peatfen Phalaropes at home to Siltfen Sandpipers")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 46 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 46 still has a bye")
	for slot in 23:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 23, "week %d does not list twenty-three matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 46, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1035, "the forty-six clubs are not a full double round-robin")
	Sport.use_season(45)
	_check(Sport.CLUB_COUNT == 45, "the forty-five-club season picked up a club")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-five-club ring changed"
	)
	_check(not Sport.RING.has(45), "the forty-five-club ring includes Rushfen Noddies")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Rushfen"), "the forty-five-club season includes Rushfen Noddies")
		_check(not str(club_name).contains("Noddies"), "the forty-five-club season includes Noddies")
	_check(Sport.SERIES_WEEKS == 90, "the forty-five-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-five-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 2, "the forty-five-club season lost its bye")
	_check(Sport.GAMES_EACH == 88, "the forty-five-club season no longer plays eighty-eight games")
	var kept_45: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-five-club week 1 bye moved")
	_check(kept_45.size() == 22, "the forty-five-club week 1 no longer lists twenty-two matches")
	_check(str(kept_45[0]["home_club"]) == "Southspur Glass" and str(kept_45[0]["away_club"]) == "Pellfen Terns", "the forty-five-club week 1 opener changed")
	_check(str(kept_45[9]["home_club"]) == "Quaywharf Godwits" and str(kept_45[9]["away_club"]) == "Barkfen Skimmers", "the forty-five-club week 1 Barkfen fixture changed")
	_check(str(kept_45[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_45[10]["away_club"]) == "Shallowfen Jacanas", "the forty-five-club week 1 Shallowfen fixture changed")
	_check(str(kept_45[21]["home_club"]) == "Peatfen Phalaropes" and str(kept_45[21]["away_club"]) == "Siltfen Sandpipers", "the forty-five-club week 1 closer changed")
	var dealt_45: Dictionary = Sport.create_clubs(42)
	Sport.use_season(44)
	_check(Sport.CLUB_COUNT == 44, "the forty-four-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-four-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-four-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 0, "the forty-four-club season gained a bye")
	_check(Sport.GAMES_EACH == 86, "the forty-four-club season no longer plays eighty-six games")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-four-club week 1 gained a bye")
	_check(kept_44.size() == 22, "the forty-four-club week 1 no longer lists twenty-two matches")
	_check(str(kept_44[0]["home_club"]) == "Lumen Reedmice" and str(kept_44[0]["away_club"]) == "Pellfen Terns", "the forty-four-club week 1 opener changed")
	_check(str(kept_44[9]["home_club"]) == "Lockfen Snipes" and str(kept_44[9]["away_club"]) == "Shallowfen Jacanas", "the forty-four-club week 1 Shallowfen fixture changed")
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	Sport.use_season(43)
	_check(Sport.CLUB_COUNT == 43, "the forty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 84, "the forty-three-club season no longer plays eighty-four games")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(kept_43.size() == 21, "the forty-three-club week 1 no longer lists twenty-one matches")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(46)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 45:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_45["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][45]) == _stat_bag(dealt["rosters"][0]), "Rushfen Noddies were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_six_final()


func _script_forty_six_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_46)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 29087")
	_check(sweep.place() == 1, "seed 29087 did not finish 1st")
	_check(sweep.reached_final(), "seed 29087 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 8, "Saltwharf Gulls were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 8, "game 2 did not give Saltwharf Gulls home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(3) == 8, "game 4 did not give Saltwharf Gulls home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 2, 5, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[8]) == 1, "game 1 did not count as one loss")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 8:
			left_out += 1
	_check(left_out == 44, "the final did not leave forty-four clubs out")
	_play_final_game(sweep, 8, "tie", 6, 6, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[8]) == 1, "the tie counted as a win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[8]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 8, "win", 5, 2, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 4, "the series did not stay open through the tie")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[8]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[3]["player_focus"]) == "lash", "game 4 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_46)
	_play_regular(fixed, false)
	_check(fixed.place() == 46, "a fixed Lash drill did not finish 46th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 29087 drills the lowest stat, finishes 1st, and beats Saltwharf Gulls 2-1 after 2-5, 6-6, 7-6, and 5-2")


func _check_forty_six_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Rushfen Noddies",
		"Quaywharf Godwits vs Barkfen Skimmers",
		"Tidewharf Whimbrels vs Shallowfen Jacanas",
		"Brinewharf Avocets vs Carrfen Seedsnipes",
		"Saltwharf Curlews vs Wetfen Surfbirds",
		"Mudwharf Knots vs Dykefen Pratincoles",
		"Reefwharf Dunlins vs Sedgefen Dotterels",
		"Barwharf Sanderlings vs Mirefen Lapwings",
		"Spitwharf Stints vs Slackfen Oystercatchers",
		"Shoalwharf Turnstones vs Heathfen Tattlers",
		"Skerrywharf Plovers vs Bogfen Yellowlegs",
		"Creekwharf Willets vs Mossfen Greenshanks",
		"Holmfen Dowitchers vs Marshfen Redshanks",
		"Peatfen Phalaropes vs Siltfen Sandpipers",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-three matches")
	var index := 0
	var twenty_second_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 21:
			twenty_second_bottom = bottom
			_check(is_equal_approx(bottom, 992.0), "the twenty-second match no longer ends at 992")
		if i == 22:
			_check(bottom > twenty_second_bottom, "the twenty-third match is not below the twenty-second match")
			_check(is_equal_approx(bottom, 1015.0), "the twenty-third match does not end at 1015")
		index += line.length() + 1


func _test_game_flow_forty_six() -> void:
	print("TEST forty-six-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 90", "office does not open on a ninety-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-three matches"), "the office does not say there are twenty-three matches")
	_check(not str(game.shape_label.text).contains("twenty-two matches"), "the office still says twenty-two matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 46"), "the office does not divide the seed by 46")
	_check(not str(game.rule_label.text).contains("by 45"), "the office still divides the seed by 45")
	_check(str(game.rule_label.text).contains("Rushfen Noddies"), "the office omits Rushfen Noddies")
	_check(str(game.rule_label.text).contains("Barkfen Skimmers"), "the office omits Barkfen Skimmers")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 46th"), "the office still ends the miss at 45th")
	_check(not str(game.rule_label.text).contains("45th"), "the office still ends the miss at 45th")
	_check(str(game.rule_label.text).contains("week 90"), "the office final does not follow week 90")
	_check(str(game.help_label.text).contains("twenty-three matches"), "the office help does not say twenty-three matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-two matches"), "the office help does not count the other twenty-two matches")
	_check(str(game.help_label.text).contains("Ninety weeks means ninety drills"), "the office does not count ninety drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lockfen Snipes vs Rushfen Noddies"), "week 1 does not list Lockfen Snipes against Rushfen Noddies")
	_check(schedule.contains("Quaywharf Godwits vs Barkfen Skimmers"), "week 1 does not list Quaywharf Godwits against Barkfen Skimmers")
	_check(schedule.contains("Tidewharf Whimbrels vs Shallowfen Jacanas"), "week 1 does not list Tidewharf Whimbrels against Shallowfen Jacanas")
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Peatfen Phalaropes vs Siltfen Sandpipers"), "week 1 does not list the twenty-third match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-three matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SIXTH_CLUB), "the table omits Rushfen Noddies")
	_check(str(game.standings_label.text).contains(Sport.FORTY_FIFTH_CLUB), "the table omits Barkfen Skimmers")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_six_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 22, "week 1 did not show the other twenty-two matches")
	_check(str(game.result_label.text).contains("Rushfen Noddies"), "week 1 did not show Rushfen Noddies")
	_check(str(game.result_label.text).contains("Barkfen Skimmers"), "week 1 did not show Barkfen Skimmers")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_seven_club() -> void:
	print("TEST forty-seven clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 47, "club count is not forty-seven")
	_check(Sport.CLUB_NAMES.size() == 47, "club list is not forty-seven clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[45]) == Sport.FORTY_SIXTH_CLUB, "Rushfen Noddies was renamed")
	_check(str(Sport.CLUB_NAMES[46]) == Sport.FORTY_SEVENTH_CLUB, "Fleetfen Skuas is missing")
	_check(Sport.FORTY_SEVENTH_CLUB == "Fleetfen Skuas", "the forty-seventh club drifted")
	_check(Sport.FORTY_SEVENTH_CLUB != Sport.FORTY_SIXTH_CLUB, "Fleetfen Skuas reused Rushfen Noddies")
	for earlier in range(46):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_SEVENTH_CLUB, "Fleetfen Skuas reused an earlier name")
		_check(not earlier_name.contains("Fleetfen"), "Fleetfen was already a club name")
		_check(not earlier_name.contains("Skuas"), "Skuas was already a club name")
	_check(Sport.SERIES_WEEKS == 94, "series is not ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "a week does not hold twenty-three matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 92, "a club does not play ninety-two games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-three matches"), "twenty-three matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-two matches"), "the schedule still says twenty-two matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 47th"), "missing the final does not run through 47th")
	_check(not Sport.FINAL_TEXT.contains("46th"), "missing the final still stops at 46th")
	_check(Sport.FINAL_TEXT.contains("week 94"), "the final does not follow week 94")
	_check(not Sport.FINAL_TEXT.contains("week 90"), "the final still follows week 90")
	_check(Sport.SEED_RULE.contains("by 47"), "the series seed is not divided by 47")
	_check(not Sport.SEED_RULE.contains("by 46"), "the series seed is still divided by 46")
	_check(Sport.SEED_RULE.contains("remainder 46"), "remainder 46 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Fleetfen Skuas"), "the seed rule omits Fleetfen Skuas")
	_check(Sport.SEED_RULE.contains("Rushfen Noddies"), "the seed rule omits Rushfen Noddies")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(46) == 46, "seed 46 did not start with Fleetfen Skuas")
	_check(Sport.seed_start(47) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 46, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(46).begins_with("Fleetfen Skuas"), "remainder 46 did not start with Fleetfen Skuas")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-seven-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var skuas_at: int = Sport.RING.find(46)
	_check(int(Sport.RING[skuas_at - 1]) == 45 and int(Sport.RING[skuas_at + 1]) == 17, "Fleetfen Skuas is not between Rushfen Noddies and Wickfen Dunlins")
	var noddies_at: int = Sport.RING.find(45)
	_check(int(Sport.RING[noddies_at - 1]) == 44 and int(Sport.RING[noddies_at + 1]) == 46, "Rushfen Noddies left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 17, 15, 13, 6, 7, 8, 9, 10, 11, 46]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 46, "appending Fleetfen Skuas did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Fleetfen Skuas to the forty-six-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var spun_playing: Array = []
	for pair in Sport.outside_in(spun):
		if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
			continue
		spun_playing.append(pair)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], spun_playing[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 1081, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_FOURTH_CLUB],
	]
	_check(opening.size() == 23, "week 1 does not list twenty-three matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "Lumen Reedmice do not have the week 1 bye")
	_check(str(opening[0].get("bye_club", "")) == Sport.PLAYER_CLUB, "week 1 does not name the Lumen Reedmice bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Fleetfen Skuas", "week 1 does not send Quaywharf Godwits home to Fleetfen Skuas")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Rushfen Noddies", "week 1 does not send Tidewharf Whimbrels home to Rushfen Noddies")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Barkfen Skimmers", "week 1 does not keep Barkfen Skimmers in the circle")
	_check(str(opening[19]["home_club"]) == "Creekwharf Willets" and str(opening[19]["away_club"]) == "Heathfen Tattlers", "week 1 does not keep Heathfen Tattlers in the circle")
	_check(str(opening[21]["home_club"]) == "Peatfen Phalaropes" and str(opening[21]["away_club"]) == "Mossfen Greenshanks", "week 1 twenty-second match drifted")
	_check(str(opening[22]["home_club"]) == "Siltfen Sandpipers" and str(opening[22]["away_club"]) == "Marshfen Redshanks", "week 1 twenty-third match drifted")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) != Sport.PLAYER_INDEX, "Lumen Reedmice also sat out week 2")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 48 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 48 did not repeat the Lumen Reedmice bye")
	for slot in 23:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 23, "week %d does not list twenty-three matches" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0 and not seen.has(bye_index), "week %d did not sit one club" % (week_index + 1))
		_check(seen.size() == 46, "week %d does not play every other club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1081, "the forty-seven clubs are not a full double round-robin")
	Sport.use_season(46)
	_check(Sport.CLUB_COUNT == 46, "the forty-six-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 90, "the forty-six-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "the forty-six-club week no longer holds twenty-three matches")
	_check(Sport.BYES_EACH == 0, "the forty-six-club season gained a bye")
	_check(Sport.GAMES_EACH == 90, "the forty-six-club season no longer plays ninety games")
	_check(Sport.week_bye(0) == -1, "the forty-six-club week 1 gained a bye")
	var kept_46: Array = Sport.week_fixtures(0)
	_check(kept_46.size() == 23, "the forty-six-club week 1 no longer lists twenty-three matches")
	_check(str(kept_46[0]["home_club"]) == "Lumen Reedmice" and str(kept_46[0]["away_club"]) == "Pellfen Terns", "the forty-six-club week 1 opener changed")
	_check(str(kept_46[9]["home_club"]) == "Lockfen Snipes" and str(kept_46[9]["away_club"]) == "Rushfen Noddies", "the forty-six-club week 1 Rushfen fixture changed")
	_check(str(kept_46[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_46[21]["away_club"]) == "Marshfen Redshanks", "the forty-six-club twenty-second match changed")
	_check(str(kept_46[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_46[22]["away_club"]) == "Siltfen Sandpipers", "the forty-six-club twenty-third match changed")
	_check(not Sport.RING.has(46), "the forty-six-club ring includes Fleetfen Skuas")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Fleetfen"), "the forty-six-club season includes Fleetfen Skuas")
		_check(not str(club_name).contains("Skuas"), "the forty-six-club season includes Skuas")
	var dealt_46: Dictionary = Sport.create_clubs(42)
	Sport.use_season(45)
	_check(Sport.CLUB_COUNT == 45, "the forty-five-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 90, "the forty-five-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-five-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 2, "the forty-five-club season lost its bye")
	_check(Sport.GAMES_EACH == 88, "the forty-five-club season no longer plays eighty-eight games")
	var kept_45: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-five-club week 1 bye moved")
	_check(kept_45.size() == 22, "the forty-five-club week 1 no longer lists twenty-two matches")
	_check(str(kept_45[0]["home_club"]) == "Southspur Glass" and str(kept_45[0]["away_club"]) == "Pellfen Terns", "the forty-five-club week 1 opener changed")
	_check(str(kept_45[9]["home_club"]) == "Quaywharf Godwits" and str(kept_45[9]["away_club"]) == "Barkfen Skimmers", "the forty-five-club week 1 Barkfen fixture changed")
	_check(str(kept_45[21]["home_club"]) == "Peatfen Phalaropes" and str(kept_45[21]["away_club"]) == "Siltfen Sandpipers", "the forty-five-club week 1 closer changed")
	Sport.use_season(44)
	_check(Sport.CLUB_COUNT == 44, "the forty-four-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-four-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-four-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 0, "the forty-four-club season gained a bye")
	_check(Sport.GAMES_EACH == 86, "the forty-four-club season no longer plays eighty-six games")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-four-club week 1 gained a bye")
	_check(kept_44.size() == 22, "the forty-four-club week 1 no longer lists twenty-two matches")
	_check(str(kept_44[0]["home_club"]) == "Lumen Reedmice" and str(kept_44[0]["away_club"]) == "Pellfen Terns", "the forty-four-club week 1 opener changed")
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	Sport.use_season(43)
	_check(Sport.CLUB_COUNT == 43, "the forty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 84, "the forty-three-club season no longer plays eighty-four games")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(kept_43.size() == 21, "the forty-three-club week 1 no longer lists twenty-one matches")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(47)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 46:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_46["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_seven_final()


func _script_forty_seven_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_47)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 29894 did not finish 1st")
	_check(sweep.reached_final(), "seed 29894 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 40, "Dykefen Pratincoles were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 40, "game 2 did not give Dykefen Pratincoles home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 1, 8, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[40]) == 1, "game 1 did not count as one loss")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 40:
			left_out += 1
	_check(left_out == 45, "the final did not leave forty-five clubs out")
	_play_final_game(sweep, 40, "win", 8, 5, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[40]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 6, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[40]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_47)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 47, "a fixed Lash drill did not finish 47th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 29894 drills the lowest stat, finishes 1st, and beats Dykefen Pratincoles 2-1 after 1-8, 8-5, and 7-6")


func _check_forty_seven_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Fleetfen Skuas",
		"Tidewharf Whimbrels vs Rushfen Noddies",
		"Brinewharf Avocets vs Barkfen Skimmers",
		"Saltwharf Curlews vs Shallowfen Jacanas",
		"Mudwharf Knots vs Carrfen Seedsnipes",
		"Reefwharf Dunlins vs Wetfen Surfbirds",
		"Barwharf Sanderlings vs Dykefen Pratincoles",
		"Spitwharf Stints vs Sedgefen Dotterels",
		"Shoalwharf Turnstones vs Mirefen Lapwings",
		"Skerrywharf Plovers vs Slackfen Oystercatchers",
		"Creekwharf Willets vs Heathfen Tattlers",
		"Holmfen Dowitchers vs Bogfen Yellowlegs",
		"Peatfen Phalaropes vs Mossfen Greenshanks",
		"Siltfen Sandpipers vs Marshfen Redshanks",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-three matches and a bye")
	var index := 0
	var twenty_second_bottom := 0.0
	var twenty_third_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i < 23:
			_check(not line.contains("bye"), "a week 1 match was replaced by the bye")
		if i == 21:
			twenty_second_bottom = bottom
			_check(is_equal_approx(bottom, 1015.0), "the twenty-second match does not end at 1015")
		if i == 22:
			twenty_third_bottom = bottom
			_check(bottom > twenty_second_bottom, "the twenty-third match is not below the twenty-second match")
			_check(is_equal_approx(bottom, 1038.0), "the twenty-third match does not end at 1038")
		if i == 23:
			_check(bottom > twenty_third_bottom, "the bye line is not below the twenty-third match")
			_check(is_equal_approx(bottom, 1061.0), "the bye line does not end at 1061")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_forty_seven() -> void:
	print("TEST forty-seven-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 94", "office does not open on a ninety-four-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-three matches"), "the office does not say there are twenty-three matches")
	_check(not str(game.shape_label.text).contains("twenty-two matches"), "the office still says twenty-two matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 47"), "the office does not divide the seed by 47")
	_check(not str(game.rule_label.text).contains("by 46"), "the office still divides the seed by 46")
	_check(str(game.rule_label.text).contains("Fleetfen Skuas"), "the office omits Fleetfen Skuas")
	_check(str(game.rule_label.text).contains("Rushfen Noddies"), "the office omits Rushfen Noddies")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 47th"), "the office still ends the miss at 46th")
	_check(not str(game.rule_label.text).contains("46th"), "the office still ends the miss at 46th")
	_check(str(game.rule_label.text).contains("week 94"), "the office final does not follow week 94")
	_check(not str(game.rule_label.text).contains("week 90"), "the office final still follows week 90")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Ninety-four weeks means ninety-four drills"), "the office does not count ninety-four drills")
	_check(str(game.help_label.text).contains("twenty-three matches"), "the office help does not say twenty-three matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("other twenty-two matches"), "the office help does not count the other twenty-two matches")
	_check(str(game.help_label.text).contains("other twenty-three matches"), "the office help does not count the other twenty-three matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Quaywharf Godwits vs Fleetfen Skuas"), "week 1 does not list Quaywharf Godwits against Fleetfen Skuas")
	_check(schedule.contains("Tidewharf Whimbrels vs Rushfen Noddies"), "week 1 does not list Tidewharf Whimbrels against Rushfen Noddies")
	_check(schedule.contains("Brinewharf Avocets vs Barkfen Skimmers"), "week 1 does not list Brinewharf Avocets against Barkfen Skimmers")
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Peatfen Phalaropes vs Mossfen Greenshanks"), "week 1 does not list the twenty-second match")
	_check(schedule.contains("Siltfen Sandpipers vs Marshfen Redshanks"), "week 1 does not list the twenty-third match")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-three matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SEVENTH_CLUB), "the table omits Fleetfen Skuas")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SIXTH_CLUB), "the table omits Rushfen Noddies")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_seven_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-three matches"), "week 1 does not count the other twenty-three matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 23, "week 1 did not show the other twenty-three matches")
	_check(str(game.result_label.text).contains("Fleetfen Skuas"), "week 1 did not show Fleetfen Skuas")
	_check(str(game.result_label.text).contains("Rushfen Noddies"), "week 1 did not show Rushfen Noddies")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_eight_club() -> void:
	print("TEST forty-eight clubs and the even ring")
	_check(Sport.CLUB_COUNT == 48, "club count is not forty-eight")
	_check(Sport.CLUB_NAMES.size() == 48, "club list is not forty-eight clubs")
	_check(str(Sport.CLUB_NAMES[36]) == Sport.THIRTY_SEVENTH_CLUB, "Heathfen Tattlers was renamed")
	_check(str(Sport.CLUB_NAMES[46]) == Sport.FORTY_SEVENTH_CLUB, "Fleetfen Skuas was renamed")
	_check(str(Sport.CLUB_NAMES[47]) == Sport.FORTY_EIGHTH_CLUB, "Sloughfen Jaegers is missing")
	_check(Sport.FORTY_EIGHTH_CLUB == "Sloughfen Jaegers", "the forty-eighth club drifted")
	_check(Sport.FORTY_EIGHTH_CLUB != Sport.FORTY_SEVENTH_CLUB, "Sloughfen Jaegers reused Fleetfen Skuas")
	for earlier in range(47):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_EIGHTH_CLUB, "Sloughfen Jaegers reused an earlier name")
		_check(not earlier_name.contains("Sloughfen"), "Sloughfen was already a club name")
		_check(not earlier_name.contains("Jaegers"), "Jaegers was already a club name")
	_check(Sport.SERIES_WEEKS == 94, "series is not ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 24, "a week does not hold twenty-four matches")
	_check(Sport.BYES_EACH == 0, "a club still has a bye")
	_check(Sport.GAMES_EACH == 94, "a club does not play ninety-four games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-four matches"), "twenty-four matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-three matches"), "the schedule still says twenty-three matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 48th"), "missing the final does not run through 48th")
	_check(not Sport.FINAL_TEXT.contains("47th"), "missing the final still stops at 47th")
	_check(Sport.FINAL_TEXT.contains("week 94"), "the final does not follow week 94")
	_check(not Sport.FINAL_TEXT.contains("week 90"), "the final still follows week 90")
	_check(Sport.SEED_RULE.contains("by 48"), "the series seed is not divided by 48")
	_check(not Sport.SEED_RULE.contains("by 47"), "the series seed is still divided by 47")
	_check(Sport.SEED_RULE.contains("remainder 47"), "remainder 47 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Sloughfen Jaegers"), "the seed rule omits Sloughfen Jaegers")
	_check(Sport.SEED_RULE.contains("Fleetfen Skuas"), "the seed rule omits Fleetfen Skuas")
	_check(Sport.SEED_RULE.contains("Heathfen Tattlers"), "the seed rule omits Heathfen Tattlers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(47) == 47, "seed 47 did not start with Sloughfen Jaegers")
	_check(Sport.seed_start(48) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 47, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(47).begins_with("Sloughfen Jaegers"), "remainder 47 did not start with Sloughfen Jaegers")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the forty-eight-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var jaegers_at: int = Sport.RING.find(47)
	_check(int(Sport.RING[jaegers_at - 1]) == 46 and int(Sport.RING[jaegers_at + 1]) == 17, "Sloughfen Jaegers is not between Fleetfen Skuas and Wickfen Dunlins")
	var skuas_at: int = Sport.RING.find(46)
	_check(int(Sport.RING[skuas_at - 1]) == 45 and int(Sport.RING[skuas_at + 1]) == 47, "Fleetfen Skuas left the circle")
	var tattlers_at: int = Sport.RING.find(36)
	_check(int(Sport.RING[tattlers_at - 1]) == 35 and int(Sport.RING[tattlers_at + 1]) == 37, "Heathfen Tattlers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 47]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 47, "appending Sloughfen Jaegers did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Sloughfen Jaegers to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 1128, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_FIFTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_FOURTH_CLUB],
	]
	_check(opening.size() == 24, "week 1 does not list twenty-four matches")
	_check(Sport.week_bye(0) == -1, "week 1 still has a bye")
	_check(not opening[0].has("bye") and not opening[0].has("bye_club"), "week 1 still stores a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Sloughfen Jaegers", "week 1 does not send Lockfen Snipes home to Sloughfen Jaegers")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Fleetfen Skuas", "week 1 does not keep Fleetfen Skuas in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Rushfen Noddies", "week 1 does not keep Rushfen Noddies in the circle")
	_check(str(opening[21]["home_club"]) == "Holmfen Dowitchers" and str(opening[21]["away_club"]) == "Bogfen Yellowlegs", "week 1 twenty-second match drifted")
	_check(str(opening[22]["home_club"]) == "Peatfen Phalaropes" and str(opening[22]["away_club"]) == "Mossfen Greenshanks", "week 1 twenty-third match drifted")
	_check(str(opening[23]["home_club"]) == "Siltfen Sandpipers" and str(opening[23]["away_club"]) == "Marshfen Redshanks", "week 1 twenty-fourth match drifted")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 48 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 48 still has a bye")
	for slot in 24:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 24, "week %d does not list twenty-four matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not card.has("bye"), "week %d stores a bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 48, "week %d does not play every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1128, "the forty-eight clubs are not a full double round-robin")
	Sport.use_season(47)
	_check(Sport.CLUB_COUNT == 47, "the forty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 94, "the forty-seven-club season did not stay at ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "the forty-seven-club week no longer holds twenty-three matches")
	_check(Sport.BYES_EACH == 2, "the forty-seven-club season lost its bye")
	_check(Sport.GAMES_EACH == 92, "the forty-seven-club season no longer plays ninety-two games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-seven-club week 1 bye moved")
	var kept_47: Array = Sport.week_fixtures(0)
	_check(kept_47.size() == 23, "the forty-seven-club week 1 no longer lists twenty-three matches")
	_check(str(kept_47[0]["home_club"]) == "Southspur Glass" and str(kept_47[0]["away_club"]) == "Pellfen Terns", "the forty-seven-club week 1 opener changed")
	_check(str(kept_47[9]["home_club"]) == "Quaywharf Godwits" and str(kept_47[9]["away_club"]) == "Fleetfen Skuas", "the forty-seven-club week 1 Fleetfen fixture changed")
	_check(str(kept_47[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_47[10]["away_club"]) == "Rushfen Noddies", "the forty-seven-club week 1 Rushfen fixture changed")
	_check(str(kept_47[21]["home_club"]) == "Peatfen Phalaropes" and str(kept_47[21]["away_club"]) == "Mossfen Greenshanks", "the forty-seven-club twenty-second match changed")
	_check(str(kept_47[22]["home_club"]) == "Siltfen Sandpipers" and str(kept_47[22]["away_club"]) == "Marshfen Redshanks", "the forty-seven-club twenty-third match changed")
	_check(not Sport.RING.has(47), "the forty-seven-club ring includes Sloughfen Jaegers")
	for club_name in Sport.CLUB_NAMES:
		_check(not str(club_name).contains("Sloughfen"), "the forty-seven-club season includes Sloughfen Jaegers")
		_check(not str(club_name).contains("Jaegers"), "the forty-seven-club season includes Jaegers")
	var dealt_47: Dictionary = Sport.create_clubs(42)
	Sport.use_season(46)
	_check(Sport.CLUB_COUNT == 46, "the forty-six-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 90, "the forty-six-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "the forty-six-club week no longer holds twenty-three matches")
	_check(Sport.BYES_EACH == 0, "the forty-six-club season gained a bye")
	_check(Sport.GAMES_EACH == 90, "the forty-six-club season no longer plays ninety games")
	_check(Sport.week_bye(0) == -1, "the forty-six-club week 1 gained a bye")
	var kept_46: Array = Sport.week_fixtures(0)
	_check(kept_46.size() == 23, "the forty-six-club week 1 no longer lists twenty-three matches")
	_check(str(kept_46[0]["home_club"]) == "Lumen Reedmice" and str(kept_46[0]["away_club"]) == "Pellfen Terns", "the forty-six-club week 1 opener changed")
	_check(str(kept_46[9]["home_club"]) == "Lockfen Snipes" and str(kept_46[9]["away_club"]) == "Rushfen Noddies", "the forty-six-club week 1 Rushfen fixture changed")
	_check(str(kept_46[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_46[22]["away_club"]) == "Siltfen Sandpipers", "the forty-six-club twenty-third match changed")
	Sport.use_season(45)
	_check(Sport.CLUB_COUNT == 45, "the forty-five-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 90, "the forty-five-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-five-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 2, "the forty-five-club season lost its bye")
	var kept_45: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-five-club week 1 bye moved")
	_check(str(kept_45[0]["home_club"]) == "Southspur Glass" and str(kept_45[0]["away_club"]) == "Pellfen Terns", "the forty-five-club week 1 opener changed")
	Sport.use_season(44)
	_check(Sport.CLUB_COUNT == 44, "the forty-four-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-four-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-four-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 0, "the forty-four-club season gained a bye")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == -1, "the forty-four-club week 1 gained a bye")
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	Sport.use_season(43)
	_check(Sport.CLUB_COUNT == 43, "the forty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(48)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 47:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_47["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_eight_final()


func _script_forty_eight_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_48)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 30558")
	_check(sweep.place() == 1, "seed 30558 did not finish 1st")
	_check(sweep.reached_final(), "seed 30558 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 21, "Brinewharf Avocets were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 21, "game 2 did not give Brinewharf Avocets home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(3) == 21, "game 4 did not give Brinewharf Avocets home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 6, 4, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[21]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 21:
			left_out += 1
	_check(left_out == 46, "the final did not leave forty-six clubs out")
	_play_final_game(sweep, 21, "tie", 2, 2, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[21]) == 0, "the tie counted as a win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "tie", 5, 5, true)
	_check(not sweep.is_over(), "a 1-0 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[21]) == 0, "the series was not 1-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 21, "win", 8, 7, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 4, "the series did not stay open through the ties")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[21]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[3]["player_focus"]) == "lash", "game 4 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_48)
	_play_regular(fixed, false)
	_check(fixed.place() == 48, "a fixed Lash drill did not finish 48th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 30558 drills the lowest stat, finishes 1st, and beats Brinewharf Avocets 2-0 after 6-4, 2-2, 5-5, and 8-7")


func _check_forty_eight_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Sloughfen Jaegers",
		"Quaywharf Godwits vs Fleetfen Skuas",
		"Tidewharf Whimbrels vs Rushfen Noddies",
		"Brinewharf Avocets vs Barkfen Skimmers",
		"Saltwharf Curlews vs Shallowfen Jacanas",
		"Mudwharf Knots vs Carrfen Seedsnipes",
		"Reefwharf Dunlins vs Wetfen Surfbirds",
		"Barwharf Sanderlings vs Dykefen Pratincoles",
		"Spitwharf Stints vs Sedgefen Dotterels",
		"Shoalwharf Turnstones vs Mirefen Lapwings",
		"Skerrywharf Plovers vs Slackfen Oystercatchers",
		"Creekwharf Willets vs Heathfen Tattlers",
		"Holmfen Dowitchers vs Bogfen Yellowlegs",
		"Peatfen Phalaropes vs Mossfen Greenshanks",
		"Siltfen Sandpipers vs Marshfen Redshanks",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-four matches")
	var index := 0
	var twenty_second_bottom := 0.0
	var twenty_third_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 21:
			twenty_second_bottom = bottom
			_check(is_equal_approx(bottom, 1015.0), "the twenty-second match does not end at 1015")
		if i == 22:
			twenty_third_bottom = bottom
			_check(bottom > twenty_second_bottom, "the twenty-third match is not below the twenty-second match")
			_check(is_equal_approx(bottom, 1038.0), "the twenty-third match does not end at 1038")
		if i == 23:
			_check(bottom > twenty_third_bottom, "the twenty-fourth match is not below the twenty-third match")
			_check(is_equal_approx(bottom, 1061.0), "the twenty-fourth match does not end at 1061")
		index += line.length() + 1


func _test_game_flow_forty_eight() -> void:
	print("TEST forty-eight-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 94", "office does not open on a ninety-four-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-four matches"), "the office does not say there are twenty-four matches")
	_check(not str(game.shape_label.text).contains("twenty-three matches"), "the office still says twenty-three matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(str(game.rule_label.text).contains("by 48"), "the office does not divide the seed by 48")
	_check(not str(game.rule_label.text).contains("by 47"), "the office still divides the seed by 47")
	_check(str(game.rule_label.text).contains("Sloughfen Jaegers"), "the office omits Sloughfen Jaegers")
	_check(str(game.rule_label.text).contains("Fleetfen Skuas"), "the office omits Fleetfen Skuas")
	_check(str(game.rule_label.text).contains("Heathfen Tattlers"), "the office omits Heathfen Tattlers")
	_check(str(game.rule_label.text).contains("3rd through 48th"), "the office still ends the miss at 47th")
	_check(not str(game.rule_label.text).contains("47th"), "the office still ends the miss at 47th")
	_check(str(game.rule_label.text).contains("week 94"), "the office final does not follow week 94")
	_check(str(game.help_label.text).contains("twenty-four matches"), "the office help does not say twenty-four matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-three matches"), "the office help does not count the other twenty-three matches")
	_check(str(game.help_label.text).contains("Ninety-four weeks means ninety-four drills"), "the office does not count ninety-four drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Lockfen Snipes vs Sloughfen Jaegers"), "week 1 does not list Lockfen Snipes against Sloughfen Jaegers")
	_check(schedule.contains("Quaywharf Godwits vs Fleetfen Skuas"), "week 1 does not list Quaywharf Godwits against Fleetfen Skuas")
	_check(schedule.contains("Tidewharf Whimbrels vs Rushfen Noddies"), "week 1 does not list Tidewharf Whimbrels against Rushfen Noddies")
	_check(schedule.contains("Holmfen Dowitchers vs Bogfen Yellowlegs"), "week 1 does not list the twenty-second match")
	_check(schedule.contains("Peatfen Phalaropes vs Mossfen Greenshanks"), "week 1 does not list the twenty-third match")
	_check(schedule.contains("Siltfen Sandpipers vs Marshfen Redshanks"), "week 1 does not list the twenty-fourth match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-four matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_EIGHTH_CLUB), "the table omits Sloughfen Jaegers")
	_check(str(game.standings_label.text).contains(Sport.FORTY_SEVENTH_CLUB), "the table omits Fleetfen Skuas")
	_check(str(game.standings_label.text).contains(Sport.THIRTY_SEVENTH_CLUB), "the table omits Heathfen Tattlers")
	_check_forty_eight_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 23, "week 1 did not show the other twenty-three matches")
	_check(str(game.result_label.text).contains("Sloughfen Jaegers"), "week 1 did not show Sloughfen Jaegers")
	_check(str(game.result_label.text).contains("Fleetfen Skuas"), "week 1 did not show Fleetfen Skuas")
	_check(str(game.result_label.text).contains("Heathfen Tattlers"), "week 1 did not show Heathfen Tattlers")
	game.queue_free()
	await process_frame


func _test_forty_nine_club() -> void:
	print("TEST forty-nine clubs and the odd ring")
	_check(Sport.CLUB_COUNT == 49, "club count is not forty-nine")
	_check(Sport.CLUB_NAMES.size() == 49, "club list is not forty-nine clubs")
	_check(str(Sport.CLUB_NAMES[47]) == Sport.FORTY_EIGHTH_CLUB, "Sloughfen Jaegers was renamed")
	_check(str(Sport.CLUB_NAMES[48]) == Sport.FORTY_NINTH_CLUB, "Swalefen Auks is missing")
	_check(Sport.FORTY_NINTH_CLUB == "Swalefen Auks", "the forty-ninth club drifted")
	_check(Sport.FORTY_NINTH_CLUB != Sport.FORTY_EIGHTH_CLUB, "Swalefen Auks reused Sloughfen Jaegers")
	for earlier in range(48):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FORTY_NINTH_CLUB, "Swalefen Auks reused an earlier name")
		_check(not earlier_name.contains("Swalefen"), "Swale was already a club name")
		_check(not earlier_name.contains("Auks"), "Auks was already a club name")
	_check(Sport.SERIES_WEEKS == 98, "series is not ninety-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 24, "a week does not hold twenty-four matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 96, "a club does not play ninety-six games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-four matches"), "twenty-four matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-three matches"), "the schedule still says twenty-three matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 49th"), "missing the final does not run through 49th")
	_check(not Sport.FINAL_TEXT.contains("48th"), "missing the final still stops at 48th")
	_check(Sport.FINAL_TEXT.contains("week 98"), "the final does not follow week 98")
	_check(not Sport.FINAL_TEXT.contains("week 94"), "the final still follows week 94")
	_check(Sport.SEED_RULE.contains("by 49"), "the series seed is not divided by 49")
	_check(not Sport.SEED_RULE.contains("by 48"), "the series seed is still divided by 48")
	_check(Sport.SEED_RULE.contains("remainder 48"), "remainder 48 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Swalefen Auks"), "the seed rule omits Swalefen Auks")
	_check(Sport.SEED_RULE.contains("Sloughfen Jaegers"), "the seed rule omits Sloughfen Jaegers")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(48) == 48, "seed 48 did not start with Swalefen Auks")
	_check(Sport.seed_start(49) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 48, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(48).begins_with("Swalefen Auks"), "remainder 48 did not start with Swalefen Auks")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the forty-nine-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var auks_at: int = Sport.RING.find(48)
	_check(int(Sport.RING[auks_at - 1]) == 47 and int(Sport.RING[auks_at + 1]) == 17, "Swalefen Auks is not between Sloughfen Jaegers and Wickfen Dunlins")
	var jaegers_at: int = Sport.RING.find(47)
	_check(int(Sport.RING[jaegers_at - 1]) == 46 and int(Sport.RING[jaegers_at + 1]) == 48, "Sloughfen Jaegers left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 17, 15, 13, 6, 7, 8, 9, 10, 11, 48]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 48, "appending Swalefen Auks did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Swalefen Auks to the even ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the bye, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			if int(pair[0]) == Sport.BYE or int(pair[1]) == Sport.BYE:
				continue
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 1176, "rotating every seat, including the bye, was a full round-robin")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
	]
	_check(opening.size() == 24, "week 1 does not list twenty-four matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "week 1 bye is not Lumen Reedmice")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Swalefen Auks", "week 1 does not send Quaywharf Godwits home to Swalefen Auks")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Sloughfen Jaegers", "week 1 does not keep Sloughfen Jaegers in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Fleetfen Skuas", "week 1 does not keep Fleetfen Skuas in the circle")
	_check(str(opening[21]["home_club"]) == "Peatfen Phalaropes" and str(opening[21]["away_club"]) == "Heathfen Tattlers", "week 1 twenty-second match drifted")
	_check(str(opening[22]["home_club"]) == "Siltfen Sandpipers" and str(opening[22]["away_club"]) == "Bogfen Yellowlegs", "week 1 twenty-third match drifted")
	_check(str(opening[23]["home_club"]) == "Marshfen Redshanks" and str(opening[23]["away_club"]) == "Mossfen Greenshanks", "week 1 twenty-fourth match drifted")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Pellwick Cinders home to Lumen Reedmice")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 50 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 50 bye moved")
	for slot in 24:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 24, "week %d does not list twenty-four matches" % (week_index + 1))
		var bye := Sport.week_bye(week_index)
		_check(bye >= 0 and bye < Sport.CLUB_COUNT, "week %d has no bye" % (week_index + 1))
		var seen := {}
		seen[bye] = true
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(home != bye and away != bye, "week %d plays the bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 49, "week %d does not seat every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1176, "the forty-nine clubs are not a full double round-robin")
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48, "the forty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 94, "the forty-eight-club season did not stay at ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 24, "the forty-eight-club week no longer holds twenty-four matches")
	_check(Sport.BYES_EACH == 0, "the forty-eight-club season gained a bye")
	_check(Sport.GAMES_EACH == 94, "the forty-eight-club season no longer plays ninety-four games")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	var kept_48: Array = Sport.week_fixtures(0)
	_check(kept_48.size() == 24, "the forty-eight-club week 1 no longer lists twenty-four matches")
	_check(str(kept_48[0]["home_club"]) == "Lumen Reedmice" and str(kept_48[0]["away_club"]) == "Pellfen Terns", "the forty-eight-club week 1 opener changed")
	_check(str(kept_48[9]["home_club"]) == "Lockfen Snipes" and str(kept_48[9]["away_club"]) == "Sloughfen Jaegers", "the forty-eight-club week 1 Sloughfen fixture changed")
	_check(str(kept_48[10]["home_club"]) == "Quaywharf Godwits" and str(kept_48[10]["away_club"]) == "Fleetfen Skuas", "the forty-eight-club week 1 Fleetfen fixture changed")
	_check(str(kept_48[11]["home_club"]) == "Tidewharf Whimbrels" and str(kept_48[11]["away_club"]) == "Rushfen Noddies", "the forty-eight-club week 1 Rushfen fixture changed")
	_check(str(kept_48[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_48[21]["away_club"]) == "Bogfen Yellowlegs", "the forty-eight-club twenty-second match changed")
	_check(str(kept_48[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_48[22]["away_club"]) == "Mossfen Greenshanks", "the forty-eight-club twenty-third match changed")
	_check(str(kept_48[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_48[23]["away_club"]) == "Marshfen Redshanks", "the forty-eight-club twenty-fourth match changed")
	_check(not Sport.RING.has(48), "the forty-eight-club ring includes Swalefen Auks")
	var dealt_48: Dictionary = Sport.create_clubs(42)
	Sport.use_season(47)
	_check(Sport.CLUB_COUNT == 47, "the forty-seven-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 94, "the forty-seven-club season did not stay at ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "the forty-seven-club week no longer holds twenty-three matches")
	_check(Sport.BYES_EACH == 2, "the forty-seven-club season lost its bye")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-seven-club week 1 bye moved")
	var kept_47: Array = Sport.week_fixtures(0)
	_check(str(kept_47[0]["home_club"]) == "Southspur Glass" and str(kept_47[0]["away_club"]) == "Pellfen Terns", "the forty-seven-club week 1 opener changed")
	_check(str(kept_47[9]["home_club"]) == "Quaywharf Godwits" and str(kept_47[9]["away_club"]) == "Fleetfen Skuas", "the forty-seven-club week 1 Fleetfen fixture changed")
	_check(str(kept_47[21]["home_club"]) == "Peatfen Phalaropes" and str(kept_47[21]["away_club"]) == "Mossfen Greenshanks", "the forty-seven-club twenty-second match changed")
	_check(str(kept_47[22]["home_club"]) == "Siltfen Sandpipers" and str(kept_47[22]["away_club"]) == "Marshfen Redshanks", "the forty-seven-club twenty-third match changed")
	Sport.use_season(46)
	_check(Sport.SERIES_WEEKS == 90, "the forty-six-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 23, "the forty-six-club week no longer holds twenty-three matches")
	_check(Sport.BYES_EACH == 0, "the forty-six-club season gained a bye")
	_check(Sport.week_bye(0) == -1, "the forty-six-club week 1 gained a bye")
	var kept_46: Array = Sport.week_fixtures(0)
	_check(str(kept_46[9]["home_club"]) == "Lockfen Snipes" and str(kept_46[9]["away_club"]) == "Rushfen Noddies", "the forty-six-club week 1 Rushfen fixture changed")
	_check(str(kept_46[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_46[22]["away_club"]) == "Siltfen Sandpipers", "the forty-six-club twenty-third match changed")
	Sport.use_season(45)
	_check(Sport.SERIES_WEEKS == 90, "the forty-five-club season did not stay at ninety weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-five-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 2, "the forty-five-club season lost its bye")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-five-club week 1 bye moved")
	Sport.use_season(44)
	_check(Sport.SERIES_WEEKS == 86, "the forty-four-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 22, "the forty-four-club week no longer holds twenty-two matches")
	_check(Sport.BYES_EACH == 0, "the forty-four-club season gained a bye")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	Sport.use_season(43)
	_check(Sport.SERIES_WEEKS == 86, "the forty-three-club season did not stay at eighty-six weeks")
	_check(Sport.MATCHES_PER_WEEK == 21, "the forty-three-club week no longer holds twenty-one matches")
	_check(Sport.BYES_EACH == 2, "the forty-three-club season lost its bye")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(49)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 48:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_48["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_forty_nine_final()


func _script_forty_nine_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_49)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 31533 did not finish 1st")
	_check(sweep.reached_final(), "seed 31533 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 29, "Creekwharf Willets were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 29, "game 2 did not give Creekwharf Willets home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 4, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[29]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 29:
			left_out += 1
	_check(left_out == 47, "the final did not leave forty-seven clubs out")
	_play_final_game(sweep, 29, "tie", 3, 3, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[29]) == 0, "the tie counted as a win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 5, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not stay open through the tie")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[29]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_49)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 49, "a fixed Lash drill did not finish 49th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 31533 drills the lowest stat, finishes 1st, and beats Creekwharf Willets 2-0 after 8-4, 3-3, and 5-4")


func _check_forty_nine_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Swalefen Auks",
		"Tidewharf Whimbrels vs Sloughfen Jaegers",
		"Brinewharf Avocets vs Fleetfen Skuas",
		"Saltwharf Curlews vs Rushfen Noddies",
		"Mudwharf Knots vs Barkfen Skimmers",
		"Reefwharf Dunlins vs Shallowfen Jacanas",
		"Barwharf Sanderlings vs Carrfen Seedsnipes",
		"Spitwharf Stints vs Wetfen Surfbirds",
		"Shoalwharf Turnstones vs Dykefen Pratincoles",
		"Skerrywharf Plovers vs Sedgefen Dotterels",
		"Creekwharf Willets vs Mirefen Lapwings",
		"Holmfen Dowitchers vs Slackfen Oystercatchers",
		"Peatfen Phalaropes vs Heathfen Tattlers",
		"Siltfen Sandpipers vs Bogfen Yellowlegs",
		"Marshfen Redshanks vs Mossfen Greenshanks",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-four matches and a bye")
	var index := 0
	var twenty_second_bottom := 0.0
	var twenty_third_bottom := 0.0
	var twenty_fourth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i < 24:
			_check(not line.contains("bye"), "a week 1 match was replaced by the bye")
		if i == 21:
			twenty_second_bottom = bottom
			_check(is_equal_approx(bottom, 1015.0), "the twenty-second match does not end at 1015")
		if i == 22:
			twenty_third_bottom = bottom
			_check(bottom > twenty_second_bottom, "the twenty-third match is not below the twenty-second match")
			_check(is_equal_approx(bottom, 1038.0), "the twenty-third match does not end at 1038")
		if i == 23:
			twenty_fourth_bottom = bottom
			_check(bottom > twenty_third_bottom, "the twenty-fourth match is not below the twenty-third match")
			_check(is_equal_approx(bottom, 1061.0), "the twenty-fourth match does not end at 1061")
		if i == 24:
			_check(bottom > twenty_fourth_bottom, "the bye line is not below the twenty-fourth match")
			_check(is_equal_approx(bottom, 1084.0), "the bye line does not end at 1084")
			_check(not line.contains(" vs "), "the bye line lists a match")
		index += line.length() + 1


func _test_game_flow_forty_nine() -> void:
	print("TEST forty-nine-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 98", "office does not open on a ninety-eight-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-four matches"), "the office does not say there are twenty-four matches")
	_check(not str(game.shape_label.text).contains("twenty-three matches"), "the office still says twenty-three matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(str(game.rule_label.text).contains("by 49"), "the office does not divide the seed by 49")
	_check(not str(game.rule_label.text).contains("by 48"), "the office still divides the seed by 48")
	_check(str(game.rule_label.text).contains("Swalefen Auks"), "the office omits Swalefen Auks")
	_check(str(game.rule_label.text).contains("Sloughfen Jaegers"), "the office omits Sloughfen Jaegers")
	_check(str(game.rule_label.text).contains("3rd through 49th"), "the office still ends the miss at 48th")
	_check(not str(game.rule_label.text).contains("48th"), "the office still ends the miss at 48th")
	_check(str(game.rule_label.text).contains("week 98"), "the office final does not follow week 98")
	_check(not str(game.rule_label.text).contains("week 94"), "the office final still follows week 94")
	_check(str(game.help_label.text).contains("no match to watch"), "the office does not say a bye has no match to watch")
	_check(str(game.help_label.text).contains("Ninety-eight weeks means ninety-eight drills"), "the office does not count ninety-eight drills")
	_check(str(game.help_label.text).contains("twenty-four matches"), "the office help does not say twenty-four matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("other twenty-three matches"), "the office help does not count the other twenty-three matches")
	_check(str(game.help_label.text).contains("other twenty-four matches"), "the office help does not count the other twenty-four matches")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Quaywharf Godwits vs Swalefen Auks"), "week 1 does not list Quaywharf Godwits against Swalefen Auks")
	_check(schedule.contains("Tidewharf Whimbrels vs Sloughfen Jaegers"), "week 1 does not list Tidewharf Whimbrels against Sloughfen Jaegers")
	_check(schedule.contains("Brinewharf Avocets vs Fleetfen Skuas"), "week 1 does not list Brinewharf Avocets against Fleetfen Skuas")
	_check(schedule.contains("Peatfen Phalaropes vs Heathfen Tattlers"), "week 1 does not list the twenty-second match")
	_check(schedule.contains("Siltfen Sandpipers vs Bogfen Yellowlegs"), "week 1 does not list the twenty-third match")
	_check(schedule.contains("Marshfen Redshanks vs Mossfen Greenshanks"), "week 1 does not list the twenty-fourth match")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-four matches a week")
	_check(str(game.standings_label.text).contains(Sport.FORTY_NINTH_CLUB), "the table omits Swalefen Auks")
	_check(str(game.standings_label.text).contains(Sport.FORTY_EIGHTH_CLUB), "the table omits Sloughfen Jaegers")
	_check_forty_nine_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-four matches"), "week 1 does not count the other twenty-four matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 24, "week 1 did not show the other twenty-four matches")
	_check(str(game.result_label.text).contains("Swalefen Auks"), "week 1 did not show Swalefen Auks")
	_check(str(game.result_label.text).contains("Sloughfen Jaegers"), "week 1 did not show Sloughfen Jaegers")
	game.queue_free()
	await process_frame


func _test_fifty_club() -> void:
	print("TEST fifty clubs and the even ring")
	_check(Sport.CLUB_COUNT == 50, "club count is not fifty")
	_check(Sport.CLUB_NAMES.size() == 50, "club list is not fifty clubs")
	_check(str(Sport.CLUB_NAMES[48]) == Sport.FORTY_NINTH_CLUB, "Swalefen Auks was renamed")
	_check(str(Sport.CLUB_NAMES[49]) == Sport.FIFTIETH_CLUB, "Gorsefen Murres is missing")
	_check(Sport.FIFTIETH_CLUB == "Gorsefen Murres", "the fiftieth club drifted")
	_check(Sport.FIFTIETH_CLUB != Sport.FORTY_NINTH_CLUB, "Gorsefen Murres reused Swalefen Auks")
	for earlier in range(49):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTIETH_CLUB, "Gorsefen Murres reused an earlier name")
		_check(not earlier_name.contains("Gorsefen"), "Gorse was already a club name")
		_check(not earlier_name.contains("Murres"), "Murres was already a club name")
	_check(Sport.SERIES_WEEKS == 98, "series is not ninety-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 25, "a week does not hold twenty-five matches")
	_check(Sport.BYES_EACH == 0, "a club gained a bye")
	_check(Sport.GAMES_EACH == 98, "a club does not play ninety-eight games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-five matches"), "twenty-five matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-four matches"), "the schedule still says twenty-four matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 50th"), "missing the final does not run through 50th")
	_check(not Sport.FINAL_TEXT.contains("49th"), "missing the final still stops at 49th")
	_check(Sport.FINAL_TEXT.contains("week 98"), "the final does not follow week 98")
	_check(Sport.SEED_RULE.contains("by 50"), "the series seed is not divided by 50")
	_check(not Sport.SEED_RULE.contains("by 49"), "the series seed is still divided by 49")
	_check(Sport.SEED_RULE.contains("remainder 49"), "remainder 49 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Gorsefen Murres"), "the seed rule omits Gorsefen Murres")
	_check(Sport.SEED_RULE.contains("Swalefen Auks"), "the seed rule omits Swalefen Auks")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(49) == 49, "seed 49 did not start with Gorsefen Murres")
	_check(Sport.seed_start(50) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 49, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(49).begins_with("Gorsefen Murres"), "remainder 49 did not start with Gorsefen Murres")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the fifty-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var murres_at: int = Sport.RING.find(49)
	_check(int(Sport.RING[murres_at - 1]) == 48 and int(Sport.RING[murres_at + 1]) == 17, "Gorsefen Murres is not between Swalefen Auks and Wickfen Dunlins")
	var auks_at: int = Sport.RING.find(48)
	_check(int(Sport.RING[auks_at - 1]) == 47 and int(Sport.RING[auks_at + 1]) == 49, "Swalefen Auks left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 49]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 49, "appending Gorsefen Murres did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Gorsefen Murres to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var full_counts := {}
	var probe: Array = Sport.RING.duplicate()
	var half := int(Sport.SERIES_WEEKS / 2)
	for _turn in half:
		for pair in Sport.outside_in(probe):
			var key := "%d-%d" % [mini(int(pair[0]), int(pair[1])), maxi(int(pair[0]), int(pair[1]))]
			full_counts[key] = int(full_counts.get(key, 0)) + 1
		var first_seat = probe[0]
		probe.remove_at(0)
		probe.append(first_seat)
	_check(full_counts.size() != 1225, "rotating every seat, including the last, was a full round-robin")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_SIXTH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_FIFTH_CLUB],
	]
	_check(opening.size() == 25, "week 1 does not list twenty-five matches")
	_check(Sport.week_bye(0) == -1, "week 1 has a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Gorsefen Murres", "week 1 does not send Lockfen Snipes home to Gorsefen Murres")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Swalefen Auks", "week 1 does not keep Swalefen Auks in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Sloughfen Jaegers", "week 1 does not keep Sloughfen Jaegers in the circle")
	_check(str(opening[21]["home_club"]) == "Holmfen Dowitchers" and str(opening[21]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-second match drifted")
	_check(str(opening[22]["home_club"]) == "Peatfen Phalaropes" and str(opening[22]["away_club"]) == "Heathfen Tattlers", "week 1 twenty-third match drifted")
	_check(str(opening[23]["home_club"]) == "Siltfen Sandpipers" and str(opening[23]["away_club"]) == "Bogfen Yellowlegs", "week 1 twenty-fourth match drifted")
	_check(str(opening[24]["home_club"]) == "Marshfen Redshanks" and str(opening[24]["away_club"]) == "Mossfen Greenshanks", "week 1 twenty-fifth match drifted")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 50 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 50 gained a bye")
	for slot in 25:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 25, "week %d does not list twenty-five matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 50, "week %d does not seat every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1225, "the fifty clubs are not a full double round-robin")
	Sport.use_season(49)
	_check(Sport.CLUB_COUNT == 49, "the forty-nine-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 98, "the forty-nine-club season did not stay at ninety-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 24, "the forty-nine-club week no longer holds twenty-four matches")
	_check(Sport.BYES_EACH == 2, "the forty-nine-club season lost its bye")
	_check(Sport.GAMES_EACH == 96, "the forty-nine-club season no longer plays ninety-six games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-nine-club week 1 bye moved")
	var kept_49: Array = Sport.week_fixtures(0)
	_check(kept_49.size() == 24, "the forty-nine-club week 1 no longer lists twenty-four matches")
	_check(str(kept_49[0]["home_club"]) == "Southspur Glass" and str(kept_49[0]["away_club"]) == "Pellfen Terns", "the forty-nine-club week 1 opener changed")
	_check(str(kept_49[9]["home_club"]) == "Quaywharf Godwits" and str(kept_49[9]["away_club"]) == "Swalefen Auks", "the forty-nine-club week 1 Swalefen fixture changed")
	_check(str(kept_49[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_49[10]["away_club"]) == "Sloughfen Jaegers", "the forty-nine-club week 1 Sloughfen fixture changed")
	_check(str(kept_49[21]["home_club"]) == "Peatfen Phalaropes" and str(kept_49[21]["away_club"]) == "Heathfen Tattlers", "the forty-nine-club twenty-second match changed")
	_check(str(kept_49[22]["home_club"]) == "Siltfen Sandpipers" and str(kept_49[22]["away_club"]) == "Bogfen Yellowlegs", "the forty-nine-club twenty-third match changed")
	_check(str(kept_49[23]["home_club"]) == "Marshfen Redshanks" and str(kept_49[23]["away_club"]) == "Mossfen Greenshanks", "the forty-nine-club twenty-fourth match changed")
	_check(not Sport.RING.has(49), "the forty-nine-club ring includes Gorsefen Murres")
	var dealt_49: Dictionary = Sport.create_clubs(42)
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48, "the forty-eight-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 94, "the forty-eight-club season did not stay at ninety-four weeks")
	_check(Sport.MATCHES_PER_WEEK == 24, "the forty-eight-club week no longer holds twenty-four matches")
	_check(Sport.BYES_EACH == 0, "the forty-eight-club season gained a bye")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	var kept_48: Array = Sport.week_fixtures(0)
	_check(str(kept_48[0]["home_club"]) == "Lumen Reedmice" and str(kept_48[0]["away_club"]) == "Pellfen Terns", "the forty-eight-club week 1 opener changed")
	_check(str(kept_48[9]["home_club"]) == "Lockfen Snipes" and str(kept_48[9]["away_club"]) == "Sloughfen Jaegers", "the forty-eight-club week 1 Sloughfen fixture changed")
	_check(str(kept_48[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_48[21]["away_club"]) == "Bogfen Yellowlegs", "the forty-eight-club twenty-second match changed")
	_check(str(kept_48[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_48[22]["away_club"]) == "Mossfen Greenshanks", "the forty-eight-club twenty-third match changed")
	_check(str(kept_48[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_48[23]["away_club"]) == "Marshfen Redshanks", "the forty-eight-club twenty-fourth match changed")
	Sport.use_season(47)
	_check(Sport.SERIES_WEEKS == 94 and Sport.MATCHES_PER_WEEK == 23 and Sport.BYES_EACH == 2, "the forty-seven-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-seven-club week 1 bye moved")
	var kept_47: Array = Sport.week_fixtures(0)
	_check(str(kept_47[0]["home_club"]) == "Southspur Glass" and str(kept_47[0]["away_club"]) == "Pellfen Terns", "the forty-seven-club week 1 opener changed")
	_check(str(kept_47[22]["home_club"]) == "Siltfen Sandpipers" and str(kept_47[22]["away_club"]) == "Marshfen Redshanks", "the forty-seven-club twenty-third match changed")
	Sport.use_season(46)
	_check(Sport.SERIES_WEEKS == 90 and Sport.MATCHES_PER_WEEK == 23 and Sport.BYES_EACH == 0, "the forty-six-club season drifted")
	_check(Sport.week_bye(0) == -1, "the forty-six-club week 1 gained a bye")
	var kept_46: Array = Sport.week_fixtures(0)
	_check(str(kept_46[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_46[22]["away_club"]) == "Siltfen Sandpipers", "the forty-six-club twenty-third match changed")
	Sport.use_season(45)
	_check(Sport.SERIES_WEEKS == 90 and Sport.MATCHES_PER_WEEK == 22 and Sport.BYES_EACH == 2, "the forty-five-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-five-club week 1 bye moved")
	Sport.use_season(44)
	_check(Sport.SERIES_WEEKS == 86 and Sport.MATCHES_PER_WEEK == 22 and Sport.BYES_EACH == 0, "the forty-four-club season drifted")
	var kept_44: Array = Sport.week_fixtures(0)
	_check(str(kept_44[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_44[21]["away_club"]) == "Peatfen Phalaropes", "the forty-four-club week 1 closer changed")
	Sport.use_season(43)
	_check(Sport.SERIES_WEEKS == 86 and Sport.MATCHES_PER_WEEK == 21 and Sport.BYES_EACH == 2, "the forty-three-club season drifted")
	var kept_43: Array = Sport.week_fixtures(0)
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-three-club week 1 bye moved")
	_check(str(kept_43[0]["home_club"]) == "Southspur Glass" and str(kept_43[0]["away_club"]) == "Pellfen Terns", "the forty-three-club week 1 opener changed")
	_check(str(kept_43[9]["home_club"]) == "Quaywharf Godwits" and str(kept_43[9]["away_club"]) == "Carrfen Seedsnipes", "the forty-three-club week 1 Carrfen fixture changed")
	Sport.use_season(50)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 49:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_49["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][49]) == _stat_bag(dealt["rosters"][0]), "Gorsefen Murres were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_final()


func _script_fifty_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_50)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 33539")
	_check(sweep.place() == 1, "seed 33539 did not finish 1st")
	_check(sweep.reached_final(), "seed 33539 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 14, "Brinefen Curlews were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 14, "game 2 did not give Brinefen Curlews home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 6, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[14]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 14:
			left_out += 1
	_check(left_out == 48, "the final did not leave forty-eight clubs out")
	_play_final_game(sweep, 14, "tie", 4, 4, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[14]) == 0, "the tie counted as a win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[14]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_50)
	_play_regular(fixed, false)
	_check(fixed.place() == 50, "a fixed Lash drill did not finish 50th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 33539 drills the lowest stat, finishes 1st, and beats Brinefen Curlews 2-0 after 8-6, 4-4, and 7-3")


func _check_fifty_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Gorsefen Murres",
		"Quaywharf Godwits vs Swalefen Auks",
		"Tidewharf Whimbrels vs Sloughfen Jaegers",
		"Brinewharf Avocets vs Fleetfen Skuas",
		"Saltwharf Curlews vs Rushfen Noddies",
		"Mudwharf Knots vs Barkfen Skimmers",
		"Reefwharf Dunlins vs Shallowfen Jacanas",
		"Barwharf Sanderlings vs Carrfen Seedsnipes",
		"Spitwharf Stints vs Wetfen Surfbirds",
		"Shoalwharf Turnstones vs Dykefen Pratincoles",
		"Skerrywharf Plovers vs Sedgefen Dotterels",
		"Creekwharf Willets vs Mirefen Lapwings",
		"Holmfen Dowitchers vs Slackfen Oystercatchers",
		"Peatfen Phalaropes vs Heathfen Tattlers",
		"Siltfen Sandpipers vs Bogfen Yellowlegs",
		"Marshfen Redshanks vs Mossfen Greenshanks",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-five matches")
	_check(not str(lines[25]).contains("bye"), "week 1 gained a bye line")
	var index := 0
	var twenty_third_bottom := 0.0
	var twenty_fourth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_first: Rect2 = label.get_global_transform() * first
		var global_last: Rect2 = label.get_global_transform() * last
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 21:
			_check(is_equal_approx(bottom, 1015.0), "the twenty-second match does not end at 1015")
		if i == 22:
			twenty_third_bottom = bottom
			_check(is_equal_approx(bottom, 1038.0), "the twenty-third match does not end at 1038")
		if i == 23:
			twenty_fourth_bottom = bottom
			_check(bottom > twenty_third_bottom, "the twenty-fourth match is not below the twenty-third match")
			_check(is_equal_approx(bottom, 1061.0), "the twenty-fourth match does not end at 1061")
		if i == 24:
			_check(bottom > twenty_fourth_bottom, "the twenty-fifth match is not below the twenty-fourth match")
			_check(is_equal_approx(bottom, 1084.0), "the twenty-fifth match does not end at 1084")
		index += line.length() + 1


func _test_game_flow_fifty() -> void:
	print("TEST fifty-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 98", "office does not open on a ninety-eight-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-five matches"), "the office does not say there are twenty-five matches")
	_check(not str(game.shape_label.text).contains("twenty-four matches"), "the office still says twenty-four matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(not str(game.shape_label.text).contains("two byes"), "the office still says two byes")
	_check(str(game.rule_label.text).contains("by 50"), "the office does not divide the seed by 50")
	_check(not str(game.rule_label.text).contains("by 49"), "the office still divides the seed by 49")
	_check(str(game.rule_label.text).contains("Gorsefen Murres"), "the office omits Gorsefen Murres")
	_check(str(game.rule_label.text).contains("Swalefen Auks"), "the office omits Swalefen Auks")
	_check(str(game.rule_label.text).contains("3rd through 50th"), "the office still ends the miss at 49th")
	_check(not str(game.rule_label.text).contains("49th"), "the office still ends the miss at 49th")
	_check(str(game.rule_label.text).contains("week 98"), "the office final does not follow week 98")
	_check(str(game.help_label.text).contains("twenty-five matches"), "the office help does not say twenty-five matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-four matches"), "the office help does not count the other twenty-four matches")
	_check(str(game.help_label.text).contains("Ninety-eight weeks means ninety-eight drills"), "the office does not count ninety-eight drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("no match to watch"), "the office help still says there is no match to watch")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Lockfen Snipes vs Gorsefen Murres"), "week 1 does not list Lockfen Snipes against Gorsefen Murres")
	_check(schedule.contains("Quaywharf Godwits vs Swalefen Auks"), "week 1 does not list Quaywharf Godwits against Swalefen Auks")
	_check(schedule.contains("Tidewharf Whimbrels vs Sloughfen Jaegers"), "week 1 does not list Tidewharf Whimbrels against Sloughfen Jaegers")
	_check(schedule.contains("Peatfen Phalaropes vs Heathfen Tattlers"), "week 1 does not list the twenty-third match")
	_check(schedule.contains("Siltfen Sandpipers vs Bogfen Yellowlegs"), "week 1 does not list the twenty-fourth match")
	_check(schedule.contains("Marshfen Redshanks vs Mossfen Greenshanks"), "week 1 does not list the twenty-fifth match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-five matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTIETH_CLUB), "the table omits Gorsefen Murres")
	_check(str(game.standings_label.text).contains(Sport.FORTY_NINTH_CLUB), "the table omits Swalefen Auks")
	_check_fifty_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 24, "week 1 did not show the other twenty-four matches")
	_check(str(game.result_label.text).contains("Gorsefen Murres"), "week 1 did not show Gorsefen Murres")
	_check(str(game.result_label.text).contains("Swalefen Auks"), "week 1 did not show Swalefen Auks")
	game.queue_free()
	await process_frame


func _test_fifty_one_club() -> void:
	print("TEST fifty-one clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 51, "club count is not fifty-one")
	_check(Sport.CLUB_NAMES.size() == 51, "club list is not fifty-one clubs")
	_check(str(Sport.CLUB_NAMES[49]) == Sport.FIFTIETH_CLUB, "Gorsefen Murres was renamed")
	_check(str(Sport.CLUB_NAMES[50]) == Sport.FIFTY_FIRST_CLUB, "Rifefen Guillemots is missing")
	_check(Sport.FIFTY_FIRST_CLUB == "Rifefen Guillemots", "the fifty-first club drifted")
	_check(Sport.FIFTY_FIRST_CLUB != Sport.FIFTIETH_CLUB, "Rifefen Guillemots reused Gorsefen Murres")
	for earlier in range(50):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_FIRST_CLUB, "Rifefen Guillemots reused an earlier name")
		_check(not earlier_name.contains("Rifefen"), "Rife was already a club name")
		_check(not earlier_name.contains("Guillemots"), "Guillemots was already a club name")
	_check(Sport.SERIES_WEEKS == 102, "series is not one hundred two weeks")
	_check(Sport.MATCHES_PER_WEEK == 25, "a week does not hold twenty-five matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 100, "a club does not play one hundred games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-five matches"), "twenty-five matches a week is not described")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "one bye is not described")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-four matches"), "the schedule still says twenty-four matches")
	_check(Sport.FINAL_TEXT.contains("3rd through 51st"), "missing the final does not run through 51st")
	_check(not Sport.FINAL_TEXT.contains("50th"), "missing the final still stops at 50th")
	_check(Sport.FINAL_TEXT.contains("week 102"), "the final does not follow week 102")
	_check(Sport.SEED_RULE.contains("by 51"), "the series seed is not divided by 51")
	_check(not Sport.SEED_RULE.contains("by 50"), "the series seed is still divided by 50")
	_check(Sport.SEED_RULE.contains("remainder 50"), "remainder 50 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Rifefen Guillemots"), "the seed rule omits Rifefen Guillemots")
	_check(Sport.SEED_RULE.contains("Gorsefen Murres"), "the seed rule omits Gorsefen Murres")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(50) == 50, "seed 50 did not start with Rifefen Guillemots")
	_check(Sport.seed_start(51) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 50, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(50).begins_with("Rifefen Guillemots"), "remainder 50 did not start with Rifefen Guillemots")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the fifty-one-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var guillemots_at: int = Sport.RING.find(50)
	_check(int(Sport.RING[guillemots_at - 1]) == 49 and int(Sport.RING[guillemots_at + 1]) == 17, "Rifefen Guillemots is not between Gorsefen Murres and Wickfen Dunlins")
	var murres_at: int = Sport.RING.find(49)
	_check(int(Sport.RING[murres_at - 1]) == 48 and int(Sport.RING[murres_at + 1]) == 50, "Gorsefen Murres left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 17, 15, 13, 6, 7, 8, 9, 10, 11, 50]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 50, "appending Rifefen Guillemots did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Rifefen Guillemots to the fifty-club ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the bye, was used for week 2")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
	]
	_check(opening.size() == 25, "week 1 does not list twenty-five matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "week 1 bye is not Lumen Reedmice")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Rifefen Guillemots", "week 1 does not send Quaywharf Godwits home to Rifefen Guillemots")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Gorsefen Murres", "week 1 does not keep Gorsefen Murres in the circle")
	_check(str(opening[24]["home_club"]) == "Mossfen Greenshanks" and str(opening[24]["away_club"]) == "Bogfen Yellowlegs", "week 1 twenty-fifth match drifted")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) == 1, "week 2 bye is not Southspur Glass")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 52 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 52 did not repeat the Lumen Reedmice bye")
	for slot in 25:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	var bye_counts := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 25, "week %d does not list twenty-five matches" % (week_index + 1))
		var bye_index := Sport.week_bye(week_index)
		_check(bye_index >= 0, "week %d has no bye" % (week_index + 1))
		bye_counts[bye_index] = int(bye_counts.get(bye_index, 0)) + 1
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away and home != bye_index and away != bye_index, "week %d plays the bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 50, "week %d does not sit exactly one club" % (week_index + 1))
	for club_index in Sport.CLUB_COUNT:
		_check(int(bye_counts.get(club_index, 0)) == 2, "club %d does not have two byes" % club_index)
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1275, "the fifty-one clubs are not a full double round-robin")
	Sport.use_season(50)
	_check(Sport.CLUB_COUNT == 50, "the fifty-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 98, "the fifty-club season did not stay at ninety-eight weeks")
	_check(Sport.MATCHES_PER_WEEK == 25, "the fifty-club week no longer holds twenty-five matches")
	_check(Sport.BYES_EACH == 0, "the fifty-club season gained a bye")
	_check(Sport.GAMES_EACH == 98, "the fifty-club season no longer plays ninety-eight games")
	_check(Sport.week_bye(0) == -1, "the fifty-club week 1 gained a bye")
	var kept_50: Array = Sport.week_fixtures(0)
	_check(kept_50.size() == 25, "the fifty-club week 1 no longer lists twenty-five matches")
	_check(str(kept_50[0]["home_club"]) == "Lumen Reedmice" and str(kept_50[0]["away_club"]) == "Pellfen Terns", "the fifty-club week 1 opener changed")
	_check(str(kept_50[9]["home_club"]) == "Lockfen Snipes" and str(kept_50[9]["away_club"]) == "Gorsefen Murres", "the fifty-club week 1 Gorsefen fixture changed")
	_check(str(kept_50[10]["home_club"]) == "Quaywharf Godwits" and str(kept_50[10]["away_club"]) == "Swalefen Auks", "the fifty-club week 1 Swalefen fixture changed")
	_check(str(kept_50[21]["home_club"]) == "Holmfen Dowitchers" and str(kept_50[21]["away_club"]) == "Slackfen Oystercatchers", "the fifty-club twenty-second match changed")
	_check(str(kept_50[22]["home_club"]) == "Peatfen Phalaropes" and str(kept_50[22]["away_club"]) == "Heathfen Tattlers", "the fifty-club twenty-third match changed")
	_check(str(kept_50[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_50[23]["away_club"]) == "Bogfen Yellowlegs", "the fifty-club twenty-fourth match changed")
	_check(str(kept_50[24]["home_club"]) == "Marshfen Redshanks" and str(kept_50[24]["away_club"]) == "Mossfen Greenshanks", "the fifty-club twenty-fifth match changed")
	_check(not Sport.RING.has(50), "the fifty-club ring includes Rifefen Guillemots")
	var dealt_50: Dictionary = Sport.create_clubs(42)
	Sport.use_season(49)
	_check(Sport.CLUB_COUNT == 49 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 2, "the forty-nine-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-nine-club week 1 bye moved")
	var kept_49: Array = Sport.week_fixtures(0)
	_check(str(kept_49[0]["home_club"]) == "Southspur Glass" and str(kept_49[0]["away_club"]) == "Pellfen Terns", "the forty-nine-club week 1 opener changed")
	_check(str(kept_49[9]["home_club"]) == "Quaywharf Godwits" and str(kept_49[9]["away_club"]) == "Swalefen Auks", "the forty-nine-club week 1 Swalefen fixture changed")
	_check(str(kept_49[23]["home_club"]) == "Marshfen Redshanks" and str(kept_49[23]["away_club"]) == "Mossfen Greenshanks", "the forty-nine-club twenty-fourth match changed")
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48 and Sport.SERIES_WEEKS == 94 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 0, "the forty-eight-club season drifted")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	var kept_48: Array = Sport.week_fixtures(0)
	_check(str(kept_48[0]["home_club"]) == "Lumen Reedmice" and str(kept_48[0]["away_club"]) == "Pellfen Terns", "the forty-eight-club week 1 opener changed")
	_check(str(kept_48[9]["home_club"]) == "Lockfen Snipes" and str(kept_48[9]["away_club"]) == "Sloughfen Jaegers", "the forty-eight-club week 1 Sloughfen fixture changed")
	_check(str(kept_48[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_48[23]["away_club"]) == "Marshfen Redshanks", "the forty-eight-club twenty-fourth match changed")
	Sport.use_season(51)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 50:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_50["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][49]) == _stat_bag(dealt["rosters"][0]), "Gorsefen Murres were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][50]) == _stat_bag(dealt["rosters"][0]), "Rifefen Guillemots were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_one_final()


func _script_fifty_one_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_51)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 34561 did not finish 1st")
	_check(sweep.reached_final(), "seed 34561 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 17, "Wickfen Dunlins were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 17, "game 2 did not give Wickfen Dunlins home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 3, 6, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[17]) == 1, "game 1 did not count as one loss")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 17:
			left_out += 1
	_check(left_out == 49, "the final did not leave forty-nine clubs out")
	_play_final_game(sweep, 17, "win", 10, 6, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[17]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[17]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_51)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 51, "a fixed Lash drill did not finish 51st")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 34561 drills the lowest stat, finishes 1st, and beats Wickfen Dunlins 2-1 after 3-6, 10-6, and 7-5")


func _check_fifty_one_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Rifefen Guillemots",
		"Tidewharf Whimbrels vs Gorsefen Murres",
		"Brinewharf Avocets vs Swalefen Auks",
		"Saltwharf Curlews vs Sloughfen Jaegers",
		"Mudwharf Knots vs Fleetfen Skuas",
		"Reefwharf Dunlins vs Rushfen Noddies",
		"Barwharf Sanderlings vs Barkfen Skimmers",
		"Spitwharf Stints vs Shallowfen Jacanas",
		"Shoalwharf Turnstones vs Carrfen Seedsnipes",
		"Skerrywharf Plovers vs Wetfen Surfbirds",
		"Creekwharf Willets vs Dykefen Pratincoles",
		"Holmfen Dowitchers vs Sedgefen Dotterels",
		"Peatfen Phalaropes vs Mirefen Lapwings",
		"Siltfen Sandpipers vs Slackfen Oystercatchers",
		"Marshfen Redshanks vs Heathfen Tattlers",
		"Mossfen Greenshanks vs Bogfen Yellowlegs",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-five matches and a bye")
	_check(str(lines[26]).contains("Week 2"), "week 2 does not follow the bye line")
	var index := 0
	var twenty_fourth_bottom := 0.0
	var twenty_fifth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 21:
			_check(is_equal_approx(bottom, 1015.0), "the twenty-second match does not end at 1015")
		if i == 22:
			_check(is_equal_approx(bottom, 1038.0), "the twenty-third match does not end at 1038")
		if i == 23:
			twenty_fourth_bottom = bottom
			_check(is_equal_approx(bottom, 1061.0), "the twenty-fourth match does not end at 1061")
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(bottom > twenty_fourth_bottom, "the twenty-fifth match is not below the twenty-fourth match")
			_check(is_equal_approx(bottom, 1084.0), "the twenty-fifth match does not end at 1084")
		if i == 25:
			_check(line.contains("bye"), "the bye line is missing")
			_check(bottom > twenty_fifth_bottom, "the bye line is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1107.0), "the bye line does not end at 1107")
		index += line.length() + 1


func _test_game_flow_fifty_one() -> void:
	print("TEST fifty-one-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 102", "office does not open on a one-hundred-two-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-five matches"), "the office does not say there are twenty-five matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("twenty-four matches"), "the office still says twenty-four matches")
	_check(str(game.rule_label.text).contains("by 51"), "the office does not divide the seed by 51")
	_check(not str(game.rule_label.text).contains("by 50"), "the office still divides the seed by 50")
	_check(str(game.rule_label.text).contains("Rifefen Guillemots"), "the office omits Rifefen Guillemots")
	_check(str(game.rule_label.text).contains("Gorsefen Murres"), "the office omits Gorsefen Murres")
	_check(str(game.rule_label.text).contains("3rd through 51st"), "the office still ends the miss at 50th")
	_check(not str(game.rule_label.text).contains("50th"), "the office still ends the miss at 50th")
	_check(str(game.rule_label.text).contains("week 102"), "the office final does not follow week 102")
	_check(str(game.help_label.text).contains("twenty-five matches"), "the office help does not say twenty-five matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("no match to watch"), "the office help does not say there is no match to watch")
	_check(str(game.help_label.text).contains("other twenty-four matches"), "the office help does not count the other twenty-four matches")
	_check(str(game.help_label.text).contains("other twenty-five matches"), "the office help does not count the other twenty-five matches")
	_check(str(game.help_label.text).contains("One hundred two weeks means one hundred two drills"), "the office does not count one hundred two drills")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Quaywharf Godwits vs Rifefen Guillemots"), "week 1 does not list Quaywharf Godwits against Rifefen Guillemots")
	_check(schedule.contains("Tidewharf Whimbrels vs Gorsefen Murres"), "week 1 does not list Tidewharf Whimbrels against Gorsefen Murres")
	_check(schedule.contains("Mossfen Greenshanks vs Bogfen Yellowlegs"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-five matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FIRST_CLUB), "the table omits Rifefen Guillemots")
	_check(str(game.standings_label.text).contains(Sport.FIFTIETH_CLUB), "the table omits Gorsefen Murres")
	_check_fifty_one_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-five matches"), "week 1 does not count the other twenty-five matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 25, "week 1 did not show the other twenty-five matches")
	_check(str(game.result_label.text).contains("Rifefen Guillemots"), "week 1 did not show Rifefen Guillemots")
	_check(str(game.result_label.text).contains("Gorsefen Murres"), "week 1 did not show Gorsefen Murres")
	game.queue_free()
	await process_frame


func _test_fifty_two_club() -> void:
	print("TEST fifty-two clubs and the even ring")
	_check(Sport.CLUB_COUNT == 52, "club count is not fifty-two")
	_check(Sport.CLUB_NAMES.size() == 52, "club list is not fifty-two clubs")
	_check(str(Sport.CLUB_NAMES[50]) == Sport.FIFTY_FIRST_CLUB, "Rifefen Guillemots was renamed")
	_check(str(Sport.CLUB_NAMES[51]) == Sport.FIFTY_SECOND_CLUB, "Firthfen Puffins is missing")
	_check(Sport.FIFTY_SECOND_CLUB == "Firthfen Puffins", "the fifty-second club drifted")
	_check(Sport.FIFTY_SECOND_CLUB != Sport.FIFTY_FIRST_CLUB, "Firthfen Puffins reused Rifefen Guillemots")
	for earlier in range(51):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_SECOND_CLUB, "Firthfen Puffins reused an earlier name")
		_check(not earlier_name.contains("Firthfen"), "Firth was already a club name")
		_check(not earlier_name.contains("Puffins"), "Puffins was already a club name")
	_check(Sport.SERIES_WEEKS == 102, "series is not one hundred two weeks")
	_check(Sport.MATCHES_PER_WEEK == 26, "a week does not hold twenty-six matches")
	_check(Sport.BYES_EACH == 0, "a club gained a bye")
	_check(Sport.GAMES_EACH == 102, "a club does not play one hundred two games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-six matches"), "twenty-six matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-five matches"), "the schedule still says twenty-five matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 52nd"), "missing the final does not run through 52nd")
	_check(not Sport.FINAL_TEXT.contains("51st"), "missing the final still stops at 51st")
	_check(Sport.FINAL_TEXT.contains("week 102"), "the final does not follow week 102")
	_check(Sport.SEED_RULE.contains("by 52"), "the series seed is not divided by 52")
	_check(not Sport.SEED_RULE.contains("by 51"), "the series seed is still divided by 51")
	_check(Sport.SEED_RULE.contains("remainder 51"), "remainder 51 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Firthfen Puffins"), "the seed rule omits Firthfen Puffins")
	_check(Sport.SEED_RULE.contains("Rifefen Guillemots"), "the seed rule omits Rifefen Guillemots")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(51) == 51, "seed 51 did not start with Firthfen Puffins")
	_check(Sport.seed_start(52) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 51, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(51).begins_with("Firthfen Puffins"), "remainder 51 did not start with Firthfen Puffins")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the fifty-two-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var puffins_at: int = Sport.RING.find(51)
	_check(int(Sport.RING[puffins_at - 1]) == 50 and int(Sport.RING[puffins_at + 1]) == 17, "Firthfen Puffins is not between Rifefen Guillemots and Wickfen Dunlins")
	var guillemots_at: int = Sport.RING.find(50)
	_check(int(Sport.RING[guillemots_at - 1]) == 49 and int(Sport.RING[guillemots_at + 1]) == 51, "Rifefen Guillemots left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 51]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 51, "appending Firthfen Puffins did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Firthfen Puffins to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FIFTY_SECOND_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.THIRTY_SIXTH_CLUB],
	]
	_check(opening.size() == 26, "week 1 does not list twenty-six matches")
	_check(Sport.week_bye(0) == -1, "week 1 has a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Firthfen Puffins", "week 1 does not send Lockfen Snipes home to Firthfen Puffins")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Rifefen Guillemots", "week 1 does not keep Rifefen Guillemots in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Gorsefen Murres", "week 1 does not keep Gorsefen Murres in the circle")
	_check(str(opening[21]["home_club"]) == "Holmfen Dowitchers" and str(opening[21]["away_club"]) == "Sedgefen Dotterels", "week 1 twenty-second match drifted")
	_check(str(opening[22]["home_club"]) == "Peatfen Phalaropes" and str(opening[22]["away_club"]) == "Mirefen Lapwings", "week 1 twenty-third match drifted")
	_check(str(opening[23]["home_club"]) == "Siltfen Sandpipers" and str(opening[23]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-fourth match drifted")
	_check(str(opening[24]["home_club"]) == "Marshfen Redshanks" and str(opening[24]["away_club"]) == "Heathfen Tattlers", "week 1 twenty-fifth match drifted")
	_check(str(opening[25]["home_club"]) == "Mossfen Greenshanks" and str(opening[25]["away_club"]) == "Bogfen Yellowlegs", "week 1 twenty-sixth match drifted")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	_check(Sport.week_bye(1) == -1, "week 2 gained a bye")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 52 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 52 gained a bye")
	for slot in 26:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 26, "week %d does not list twenty-six matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 52, "week %d does not seat every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1326, "the fifty-two clubs are not a full double round-robin")
	Sport.use_season(51)
	_check(Sport.CLUB_COUNT == 51, "the fifty-one-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 102, "the fifty-one-club season did not stay at one hundred two weeks")
	_check(Sport.MATCHES_PER_WEEK == 25, "the fifty-one-club week no longer holds twenty-five matches")
	_check(Sport.BYES_EACH == 2, "the fifty-one-club season lost its bye")
	_check(Sport.GAMES_EACH == 100, "the fifty-one-club season no longer plays one hundred games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-one-club week 1 bye moved")
	var kept_51: Array = Sport.week_fixtures(0)
	_check(kept_51.size() == 25, "the fifty-one-club week 1 no longer lists twenty-five matches")
	_check(str(kept_51[0]["home_club"]) == "Southspur Glass" and str(kept_51[0]["away_club"]) == "Pellfen Terns", "the fifty-one-club week 1 opener changed")
	_check(str(kept_51[9]["home_club"]) == "Quaywharf Godwits" and str(kept_51[9]["away_club"]) == "Rifefen Guillemots", "the fifty-one-club week 1 Rifefen fixture changed")
	_check(str(kept_51[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_51[10]["away_club"]) == "Gorsefen Murres", "the fifty-one-club week 1 Gorsefen fixture changed")
	_check(str(kept_51[24]["home_club"]) == "Mossfen Greenshanks" and str(kept_51[24]["away_club"]) == "Bogfen Yellowlegs", "the fifty-one-club twenty-fifth match changed")
	_check(not Sport.RING.has(51), "the fifty-one-club ring includes Firthfen Puffins")
	var dealt_51: Dictionary = Sport.create_clubs(42)
	Sport.use_season(50)
	_check(Sport.CLUB_COUNT == 50 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 0, "the fifty-club season drifted")
	_check(Sport.GAMES_EACH == 98, "the fifty-club season no longer plays ninety-eight games")
	_check(Sport.week_bye(0) == -1, "the fifty-club week 1 gained a bye")
	var kept_50: Array = Sport.week_fixtures(0)
	_check(str(kept_50[0]["home_club"]) == "Lumen Reedmice" and str(kept_50[0]["away_club"]) == "Pellfen Terns", "the fifty-club week 1 opener changed")
	_check(str(kept_50[9]["home_club"]) == "Lockfen Snipes" and str(kept_50[9]["away_club"]) == "Gorsefen Murres", "the fifty-club week 1 Gorsefen fixture changed")
	_check(str(kept_50[24]["home_club"]) == "Marshfen Redshanks" and str(kept_50[24]["away_club"]) == "Mossfen Greenshanks", "the fifty-club twenty-fifth match changed")
	Sport.use_season(49)
	_check(Sport.CLUB_COUNT == 49 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 2, "the forty-nine-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-nine-club week 1 bye moved")
	var kept_49: Array = Sport.week_fixtures(0)
	_check(str(kept_49[0]["home_club"]) == "Southspur Glass" and str(kept_49[0]["away_club"]) == "Pellfen Terns", "the forty-nine-club week 1 opener changed")
	_check(str(kept_49[23]["home_club"]) == "Marshfen Redshanks" and str(kept_49[23]["away_club"]) == "Mossfen Greenshanks", "the forty-nine-club twenty-fourth match changed")
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48 and Sport.SERIES_WEEKS == 94 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 0, "the forty-eight-club season drifted")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	var kept_48: Array = Sport.week_fixtures(0)
	_check(str(kept_48[0]["home_club"]) == "Lumen Reedmice" and str(kept_48[0]["away_club"]) == "Pellfen Terns", "the forty-eight-club week 1 opener changed")
	_check(str(kept_48[9]["home_club"]) == "Lockfen Snipes" and str(kept_48[9]["away_club"]) == "Sloughfen Jaegers", "the forty-eight-club week 1 Sloughfen fixture changed")
	_check(str(kept_48[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_48[23]["away_club"]) == "Marshfen Redshanks", "the forty-eight-club twenty-fourth match changed")
	Sport.use_season(52)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 51:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_51["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][49]) == _stat_bag(dealt["rosters"][0]), "Gorsefen Murres were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][50]) == _stat_bag(dealt["rosters"][0]), "Rifefen Guillemots were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][51]) == _stat_bag(dealt["rosters"][0]), "Firthfen Puffins were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_two_final()


func _script_fifty_two_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_52)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 36327")
	_check(sweep.place() == 1, "seed 36327 did not finish 1st")
	_check(sweep.reached_final(), "seed 36327 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 39, "Sedgefen Dotterels were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 39, "game 2 did not give Sedgefen Dotterels home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 3, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[39]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 39:
			left_out += 1
	_check(left_out == 50, "the final did not leave fifty clubs out")
	_play_final_game(sweep, 39, "win", 8, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[39]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_52)
	_play_regular(fixed, false)
	_check(fixed.place() == 52, "a fixed Lash drill did not finish 52nd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 36327 drills the lowest stat, finishes 1st, and beats Sedgefen Dotterels 2-0 after 8-3 and 8-5")


func _check_fifty_two_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Firthfen Puffins",
		"Quaywharf Godwits vs Rifefen Guillemots",
		"Tidewharf Whimbrels vs Gorsefen Murres",
		"Brinewharf Avocets vs Swalefen Auks",
		"Saltwharf Curlews vs Sloughfen Jaegers",
		"Mudwharf Knots vs Fleetfen Skuas",
		"Reefwharf Dunlins vs Rushfen Noddies",
		"Barwharf Sanderlings vs Barkfen Skimmers",
		"Spitwharf Stints vs Shallowfen Jacanas",
		"Shoalwharf Turnstones vs Carrfen Seedsnipes",
		"Skerrywharf Plovers vs Wetfen Surfbirds",
		"Creekwharf Willets vs Dykefen Pratincoles",
		"Holmfen Dowitchers vs Sedgefen Dotterels",
		"Peatfen Phalaropes vs Mirefen Lapwings",
		"Siltfen Sandpipers vs Slackfen Oystercatchers",
		"Marshfen Redshanks vs Heathfen Tattlers",
		"Mossfen Greenshanks vs Bogfen Yellowlegs",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-six matches")
	_check(str(lines[26]).contains("Week 2"), "week 2 does not follow the twenty-sixth match")
	_check(not str(lines[26]).contains("bye"), "week 1 gained a bye line")
	var index := 0
	var twenty_fifth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 21:
			_check(is_equal_approx(bottom, 1038.0), "the twenty-second match does not end at 1038")
		if i == 22:
			_check(is_equal_approx(bottom, 1061.0), "the twenty-third match does not end at 1061")
		if i == 23:
			_check(is_equal_approx(bottom, 1084.0), "the twenty-fourth match does not end at 1084")
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(is_equal_approx(bottom, 1107.0), "the twenty-fifth match does not end at 1107")
		if i == 25:
			_check(bottom > twenty_fifth_bottom, "the twenty-sixth match is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1130.0), "the twenty-sixth match does not end at 1130")
		index += line.length() + 1


func _test_game_flow_fifty_two() -> void:
	print("TEST fifty-two-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 102", "office does not open on a one-hundred-two-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-six matches"), "the office does not say there are twenty-six matches")
	_check(not str(game.shape_label.text).contains("twenty-five matches"), "the office still says twenty-five matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(not str(game.shape_label.text).contains("two byes"), "the office still says two byes")
	_check(str(game.rule_label.text).contains("by 52"), "the office does not divide the seed by 52")
	_check(not str(game.rule_label.text).contains("by 51"), "the office still divides the seed by 51")
	_check(str(game.rule_label.text).contains("Firthfen Puffins"), "the office omits Firthfen Puffins")
	_check(str(game.rule_label.text).contains("Rifefen Guillemots"), "the office omits Rifefen Guillemots")
	_check(str(game.rule_label.text).contains("3rd through 52nd"), "the office still ends the miss at 51st")
	_check(not str(game.rule_label.text).contains("51st"), "the office still ends the miss at 51st")
	_check(str(game.rule_label.text).contains("week 102"), "the office final does not follow week 102")
	_check(str(game.help_label.text).contains("twenty-six matches"), "the office help does not say twenty-six matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-five matches"), "the office help does not count the other twenty-five matches")
	_check(str(game.help_label.text).contains("One hundred two weeks means one hundred two drills"), "the office does not count one hundred two drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("no match to watch"), "the office help still says there is no match to watch")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Lockfen Snipes vs Firthfen Puffins"), "week 1 does not list Lockfen Snipes against Firthfen Puffins")
	_check(schedule.contains("Quaywharf Godwits vs Rifefen Guillemots"), "week 1 does not list Quaywharf Godwits against Rifefen Guillemots")
	_check(schedule.contains("Tidewharf Whimbrels vs Gorsefen Murres"), "week 1 does not list Tidewharf Whimbrels against Gorsefen Murres")
	_check(schedule.contains("Marshfen Redshanks vs Heathfen Tattlers"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Mossfen Greenshanks vs Bogfen Yellowlegs"), "week 1 does not list the twenty-sixth match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-six matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_SECOND_CLUB), "the table omits Firthfen Puffins")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FIRST_CLUB), "the table omits Rifefen Guillemots")
	_check_fifty_two_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 25, "week 1 did not show the other twenty-five matches")
	_check(str(game.result_label.text).contains("Firthfen Puffins"), "week 1 did not show Firthfen Puffins")
	_check(str(game.result_label.text).contains("Rifefen Guillemots"), "week 1 did not show Rifefen Guillemots")
	game.queue_free()
	await process_frame


func _test_fifty_three_club() -> void:
	print("TEST fifty-three clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 53, "club count is not fifty-three")
	_check(Sport.CLUB_NAMES.size() == 53, "club list is not fifty-three clubs")
	_check(str(Sport.CLUB_NAMES[51]) == Sport.FIFTY_SECOND_CLUB, "Firthfen Puffins was renamed")
	_check(str(Sport.CLUB_NAMES[52]) == Sport.FIFTY_THIRD_CLUB, "Voefen Razorbills is missing")
	_check(Sport.FIFTY_THIRD_CLUB == "Voefen Razorbills", "the fifty-third club drifted")
	_check(Sport.FIFTY_THIRD_CLUB != Sport.FIFTY_SECOND_CLUB, "Voefen Razorbills reused Firthfen Puffins")
	for earlier in range(52):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_THIRD_CLUB, "Voefen Razorbills reused an earlier name")
		_check(not earlier_name.contains("Voefen"), "Voe was already a club name")
		_check(not earlier_name.contains("Razorbills"), "Razorbills was already a club name")
	_check(Sport.SERIES_WEEKS == 106, "series is not one hundred six weeks")
	_check(Sport.MATCHES_PER_WEEK == 26, "a week does not hold twenty-six matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 104, "a club does not play one hundred four games")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-six matches"), "twenty-six matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-five matches"), "the schedule still says twenty-five matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 53rd"), "missing the final does not run through 53rd")
	_check(not Sport.FINAL_TEXT.contains("52nd"), "missing the final still stops at 52nd")
	_check(Sport.FINAL_TEXT.contains("week 106"), "the final does not follow week 106")
	_check(Sport.SEED_RULE.contains("by 53"), "the series seed is not divided by 53")
	_check(not Sport.SEED_RULE.contains("by 52"), "the series seed is still divided by 52")
	_check(Sport.SEED_RULE.contains("remainder 52"), "remainder 52 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Voefen Razorbills"), "the seed rule omits Voefen Razorbills")
	_check(Sport.SEED_RULE.contains("Firthfen Puffins"), "the seed rule omits Firthfen Puffins")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(52) == 52, "seed 52 did not start with Voefen Razorbills")
	_check(Sport.seed_start(53) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 52, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(52).begins_with("Voefen Razorbills"), "remainder 52 did not start with Voefen Razorbills")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the fifty-three-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var razorbills_at: int = Sport.RING.find(52)
	_check(int(Sport.RING[razorbills_at - 1]) == 51 and int(Sport.RING[razorbills_at + 1]) == 17, "Voefen Razorbills is not between Firthfen Puffins and Wickfen Dunlins")
	var puffins_at: int = Sport.RING.find(51)
	_check(int(Sport.RING[puffins_at - 1]) == 50 and int(Sport.RING[puffins_at + 1]) == 52, "Firthfen Puffins left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 17, 15, 13, 6, 7, 8, 9, 10, 11, 52]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 52, "appending Voefen Razorbills did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Voefen Razorbills to the even ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the bye, was used for week 2")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_SIXTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
	]
	_check(opening.size() == 26, "week 1 does not list twenty-six matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "week 1 bye is not Lumen Reedmice")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Voefen Razorbills", "week 1 does not send Quaywharf Godwits home to Voefen Razorbills")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Firthfen Puffins", "week 1 does not keep Firthfen Puffins in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Rifefen Guillemots", "week 1 does not keep Rifefen Guillemots in the circle")
	_check(str(opening[24]["home_club"]) == "Mossfen Greenshanks" and str(opening[24]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-fifth match drifted")
	_check(str(opening[25]["home_club"]) == "Bogfen Yellowlegs" and str(opening[25]["away_club"]) == "Heathfen Tattlers", "week 1 twenty-sixth match drifted")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Pellwick Cinders home to Lumen Reedmice")
	_check(Sport.week_bye(1) == 1, "week 2 bye is not Southspur Glass")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 54 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 54 bye is not Lumen Reedmice")
	for slot in 26:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 26, "week %d does not list twenty-six matches" % (week_index + 1))
		var bye := Sport.week_bye(week_index)
		_check(bye >= 0 and bye < Sport.CLUB_COUNT, "week %d has no bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(home != bye and away != bye, "week %d plays the bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 52, "week %d does not seat every club except the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1378, "the fifty-three clubs are not a full double round-robin")
	Sport.use_season(52)
	_check(Sport.CLUB_COUNT == 52, "the fifty-two-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 102, "the fifty-two-club season did not stay at one hundred two weeks")
	_check(Sport.MATCHES_PER_WEEK == 26, "the fifty-two-club week no longer holds twenty-six matches")
	_check(Sport.BYES_EACH == 0, "the fifty-two-club season gained a bye")
	_check(Sport.GAMES_EACH == 102, "the fifty-two-club season no longer plays one hundred two games")
	_check(Sport.week_bye(0) == -1, "the fifty-two-club week 1 gained a bye")
	var kept_52: Array = Sport.week_fixtures(0)
	_check(kept_52.size() == 26, "the fifty-two-club week 1 no longer lists twenty-six matches")
	_check(str(kept_52[0]["home_club"]) == "Lumen Reedmice" and str(kept_52[0]["away_club"]) == "Pellfen Terns", "the fifty-two-club week 1 opener changed")
	_check(str(kept_52[9]["home_club"]) == "Lockfen Snipes" and str(kept_52[9]["away_club"]) == "Firthfen Puffins", "the fifty-two-club week 1 Firthfen fixture changed")
	_check(str(kept_52[10]["home_club"]) == "Quaywharf Godwits" and str(kept_52[10]["away_club"]) == "Rifefen Guillemots", "the fifty-two-club week 1 Rifefen fixture changed")
	_check(str(kept_52[25]["home_club"]) == "Mossfen Greenshanks" and str(kept_52[25]["away_club"]) == "Bogfen Yellowlegs", "the fifty-two-club twenty-sixth match changed")
	_check(not Sport.RING.has(52), "the fifty-two-club ring includes Voefen Razorbills")
	var dealt_52: Dictionary = Sport.create_clubs(42)
	Sport.use_season(51)
	_check(Sport.CLUB_COUNT == 51 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 2, "the fifty-one-club season drifted")
	_check(Sport.GAMES_EACH == 100, "the fifty-one-club season no longer plays one hundred games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-one-club week 1 bye moved")
	var kept_51: Array = Sport.week_fixtures(0)
	_check(str(kept_51[0]["home_club"]) == "Southspur Glass" and str(kept_51[0]["away_club"]) == "Pellfen Terns", "the fifty-one-club week 1 opener changed")
	_check(str(kept_51[9]["home_club"]) == "Quaywharf Godwits" and str(kept_51[9]["away_club"]) == "Rifefen Guillemots", "the fifty-one-club week 1 Rifefen fixture changed")
	_check(str(kept_51[24]["home_club"]) == "Mossfen Greenshanks" and str(kept_51[24]["away_club"]) == "Bogfen Yellowlegs", "the fifty-one-club twenty-fifth match changed")
	Sport.use_season(50)
	_check(Sport.CLUB_COUNT == 50 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 0, "the fifty-club season drifted")
	_check(Sport.week_bye(0) == -1, "the fifty-club week 1 gained a bye")
	var kept_50: Array = Sport.week_fixtures(0)
	_check(str(kept_50[0]["home_club"]) == "Lumen Reedmice" and str(kept_50[0]["away_club"]) == "Pellfen Terns", "the fifty-club week 1 opener changed")
	_check(str(kept_50[24]["home_club"]) == "Marshfen Redshanks" and str(kept_50[24]["away_club"]) == "Mossfen Greenshanks", "the fifty-club twenty-fifth match changed")
	Sport.use_season(49)
	_check(Sport.CLUB_COUNT == 49 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 2, "the forty-nine-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-nine-club week 1 bye moved")
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48 and Sport.SERIES_WEEKS == 94 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 0, "the forty-eight-club season drifted")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	var kept_48: Array = Sport.week_fixtures(0)
	_check(str(kept_48[0]["home_club"]) == "Lumen Reedmice" and str(kept_48[0]["away_club"]) == "Pellfen Terns", "the forty-eight-club week 1 opener changed")
	_check(str(kept_48[9]["home_club"]) == "Lockfen Snipes" and str(kept_48[9]["away_club"]) == "Sloughfen Jaegers", "the forty-eight-club week 1 Sloughfen fixture changed")
	_check(str(kept_48[23]["home_club"]) == "Siltfen Sandpipers" and str(kept_48[23]["away_club"]) == "Marshfen Redshanks", "the forty-eight-club twenty-fourth match changed")
	Sport.use_season(53)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 52:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_52["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][49]) == _stat_bag(dealt["rosters"][0]), "Gorsefen Murres were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][50]) == _stat_bag(dealt["rosters"][0]), "Rifefen Guillemots were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][51]) == _stat_bag(dealt["rosters"][0]), "Firthfen Puffins were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][52]) == _stat_bag(dealt["rosters"][0]), "Voefen Razorbills were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_three_final()


func _script_fifty_three_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_53)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 36691 did not finish 1st")
	_check(sweep.reached_final(), "seed 36691 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 18, "Lockfen Snipes were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 18, "game 2 did not give Lockfen Snipes home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(3) == 18, "game 4 did not give Lockfen Snipes home")
	_check(sweep.final_home_index(4) == Sport.PLAYER_INDEX, "game 5 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "loss", 3, 7, true)
	_check(not sweep.is_over(), "one loss ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[18]) == 1, "game 1 did not count as one loss")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 18:
			left_out += 1
	_check(left_out == 51, "the final did not leave fifty-one clubs out")
	_play_final_game(sweep, 18, "tie", 1, 1, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[18]) == 1, "the tie counted as a win")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "tie", 4, 4, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 0 and int(sweep.series_win_counts()[18]) == 1, "the series was not 0-1")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	_play_final_game(sweep, 18, "win", 7, 4, true)
	_check(not sweep.is_over(), "a 1-1 series ended before two wins")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[18]) == 1, "the series was not 1-1")
	_check(str(sweep.final_games[3]["player_focus"]) == "lash", "game 4 did not drill the lowest stat")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 5, "the series did not end in five games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[18]) == 1, "the series did not end 2-1")
	_check(str(sweep.final_games[4]["player_focus"]) == "lash", "game 5 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_53)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 53, "a fixed Lash drill did not finish 53rd")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 36691 drills the lowest stat, finishes 1st, and beats Lockfen Snipes 2-1 after 3-7, 1-1, 4-4, 7-4, and 3-2")


func _check_fifty_three_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Voefen Razorbills",
		"Tidewharf Whimbrels vs Firthfen Puffins",
		"Brinewharf Avocets vs Rifefen Guillemots",
		"Saltwharf Curlews vs Gorsefen Murres",
		"Mudwharf Knots vs Swalefen Auks",
		"Reefwharf Dunlins vs Sloughfen Jaegers",
		"Barwharf Sanderlings vs Fleetfen Skuas",
		"Spitwharf Stints vs Rushfen Noddies",
		"Shoalwharf Turnstones vs Barkfen Skimmers",
		"Skerrywharf Plovers vs Shallowfen Jacanas",
		"Creekwharf Willets vs Carrfen Seedsnipes",
		"Holmfen Dowitchers vs Wetfen Surfbirds",
		"Peatfen Phalaropes vs Dykefen Pratincoles",
		"Siltfen Sandpipers vs Sedgefen Dotterels",
		"Marshfen Redshanks vs Mirefen Lapwings",
		"Mossfen Greenshanks vs Slackfen Oystercatchers",
		"Bogfen Yellowlegs vs Heathfen Tattlers",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-six matches and a bye")
	_check(str(lines[27]).contains("Week 2"), "week 2 does not follow the bye line")
	var index := 0
	var twenty_fifth_bottom := 0.0
	var twenty_sixth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 23:
			_check(is_equal_approx(bottom, 1084.0), "the twenty-fourth match does not end at 1084")
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(is_equal_approx(bottom, 1107.0), "the twenty-fifth match does not end at 1107")
		if i == 25:
			twenty_sixth_bottom = bottom
			_check(bottom > twenty_fifth_bottom, "the twenty-sixth match is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1130.0), "the twenty-sixth match does not end at 1130")
			_check(not line.contains("bye"), "the twenty-sixth match is a bye line")
		if i == 26:
			_check(line.contains("bye"), "the bye line is missing")
			_check(bottom > twenty_sixth_bottom, "the bye line is not below the twenty-sixth match")
			_check(is_equal_approx(bottom, 1153.0), "the bye line does not end at 1153")
		index += line.length() + 1


func _test_game_flow_fifty_three() -> void:
	print("TEST fifty-three-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 106", "office does not open on a one-hundred-six-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-six matches"), "the office does not say there are twenty-six matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(not str(game.shape_label.text).contains("twenty-five matches"), "the office still says twenty-five matches")
	_check(str(game.rule_label.text).contains("by 53"), "the office does not divide the seed by 53")
	_check(not str(game.rule_label.text).contains("by 52"), "the office still divides the seed by 52")
	_check(str(game.rule_label.text).contains("Voefen Razorbills"), "the office omits Voefen Razorbills")
	_check(str(game.rule_label.text).contains("Firthfen Puffins"), "the office omits Firthfen Puffins")
	_check(str(game.rule_label.text).contains("3rd through 53rd"), "the office still ends the miss at 52nd")
	_check(not str(game.rule_label.text).contains("52nd"), "the office still ends the miss at 52nd")
	_check(str(game.rule_label.text).contains("week 106"), "the office final does not follow week 106")
	_check(str(game.help_label.text).contains("twenty-six matches"), "the office help does not say twenty-six matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("no match to watch"), "the office help does not say there is no match to watch")
	_check(str(game.help_label.text).contains("other twenty-five matches"), "the office help does not count the other twenty-five matches")
	_check(str(game.help_label.text).contains("other twenty-six matches"), "the office help does not count the other twenty-six matches")
	_check(str(game.help_label.text).contains("One hundred six weeks means one hundred six drills"), "the office does not count one hundred six drills")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Quaywharf Godwits vs Voefen Razorbills"), "week 1 does not list Quaywharf Godwits against Voefen Razorbills")
	_check(schedule.contains("Tidewharf Whimbrels vs Firthfen Puffins"), "week 1 does not list Tidewharf Whimbrels against Firthfen Puffins")
	_check(schedule.contains("Mossfen Greenshanks vs Slackfen Oystercatchers"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Bogfen Yellowlegs vs Heathfen Tattlers"), "week 1 does not list the twenty-sixth match")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-six matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_THIRD_CLUB), "the table omits Voefen Razorbills")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_SECOND_CLUB), "the table omits Firthfen Puffins")
	_check_fifty_three_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-six matches"), "week 1 does not count the other twenty-six matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 26, "week 1 did not show the other twenty-six matches")
	_check(str(game.result_label.text).contains("Voefen Razorbills"), "week 1 did not show Voefen Razorbills")
	_check(str(game.result_label.text).contains("Firthfen Puffins"), "week 1 did not show Firthfen Puffins")
	game.queue_free()
	await process_frame


func _test_fifty_four_club() -> void:
	print("TEST fifty-four clubs and the even ring")
	_check(Sport.CLUB_COUNT == 54, "club count is not fifty-four")
	_check(Sport.CLUB_NAMES.size() == 54, "club list is not fifty-four clubs")
	_check(str(Sport.CLUB_NAMES[52]) == Sport.FIFTY_THIRD_CLUB, "Voefen Razorbills was renamed")
	_check(str(Sport.CLUB_NAMES[53]) == Sport.FIFTY_FOURTH_CLUB, "Sykefen Shearwaters is missing")
	_check(Sport.FIFTY_FOURTH_CLUB == "Sykefen Shearwaters", "the fifty-fourth club drifted")
	_check(Sport.FIFTY_FOURTH_CLUB != Sport.FIFTY_THIRD_CLUB, "Sykefen Shearwaters reused Voefen Razorbills")
	for earlier in range(53):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_FOURTH_CLUB, "Sykefen Shearwaters reused an earlier name")
		_check(not earlier_name.contains("Sykefen"), "Syke was already a club name")
		_check(not earlier_name.contains("Shearwaters"), "Shearwaters was already a club name")
	_check(Sport.SERIES_WEEKS == 106, "series is not one hundred six weeks")
	_check(Sport.MATCHES_PER_WEEK == 27, "a week does not hold twenty-seven matches")
	_check(Sport.BYES_EACH == 0, "a club gained a bye")
	_check(Sport.GAMES_EACH == 106, "a club does not play one hundred six games")
	_check(Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK == 2862, "one hundred six weeks of twenty-seven matches is not 2862")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-seven matches"), "twenty-seven matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-six matches"), "the schedule still says twenty-six matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 54th"), "missing the final does not run through 54th")
	_check(not Sport.FINAL_TEXT.contains("53rd"), "missing the final still stops at 53rd")
	_check(Sport.FINAL_TEXT.contains("week 106"), "the final does not follow week 106")
	_check(Sport.SEED_RULE.contains("by 54"), "the series seed is not divided by 54")
	_check(not Sport.SEED_RULE.contains("by 53"), "the series seed is still divided by 53")
	_check(Sport.SEED_RULE.contains("remainder 53"), "remainder 53 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Sykefen Shearwaters"), "the seed rule omits Sykefen Shearwaters")
	_check(Sport.SEED_RULE.contains("Voefen Razorbills"), "the seed rule omits Voefen Razorbills")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(53) == 53, "seed 53 did not start with Sykefen Shearwaters")
	_check(Sport.seed_start(54) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 53, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(53).begins_with("Sykefen Shearwaters"), "remainder 53 did not start with Sykefen Shearwaters")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the fifty-four-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var shearwaters_at: int = Sport.RING.find(53)
	_check(int(Sport.RING[shearwaters_at - 1]) == 52 and int(Sport.RING[shearwaters_at + 1]) == 17, "Sykefen Shearwaters is not between Voefen Razorbills and Wickfen Dunlins")
	var razorbills_at: int = Sport.RING.find(52)
	_check(int(Sport.RING[razorbills_at - 1]) == 51 and int(Sport.RING[razorbills_at + 1]) == 53, "Voefen Razorbills left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE, 53]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 53, "appending Sykefen Shearwaters did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Sykefen Shearwaters to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FIFTY_FOURTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_THIRD_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTY_SECOND_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
		[Sport.THIRTY_SIXTH_CLUB, Sport.THIRTY_SEVENTH_CLUB],
	]
	_check(opening.size() == 27, "week 1 does not list twenty-seven matches")
	_check(Sport.week_bye(0) == -1, "week 1 has a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Sykefen Shearwaters", "week 1 does not send Lockfen Snipes home to Sykefen Shearwaters")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Voefen Razorbills", "week 1 does not keep Voefen Razorbills in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Firthfen Puffins", "week 1 does not keep Firthfen Puffins in the circle")
	_check(str(opening[24]["home_club"]) == "Marshfen Redshanks" and str(opening[24]["away_club"]) == "Mirefen Lapwings", "week 1 twenty-fifth match drifted")
	_check(str(opening[25]["home_club"]) == "Mossfen Greenshanks" and str(opening[25]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-sixth match drifted")
	_check(str(opening[26]["home_club"]) == "Bogfen Yellowlegs" and str(opening[26]["away_club"]) == "Heathfen Tattlers", "week 1 twenty-seventh match drifted")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	_check(str(second[1]["home_club"]) == Sport.THIRD_CLUB and str(second[1]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) == -1, "week 2 gained a bye")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 54 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 54 gained a bye")
	for slot in 27:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 27, "week %d does not list twenty-seven matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 54, "week %d does not seat every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1431, "the fifty-four clubs are not a full double round-robin")
	Sport.use_season(53)
	_check(Sport.CLUB_COUNT == 53, "the fifty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 106, "the fifty-three-club season did not stay at one hundred six weeks")
	_check(Sport.MATCHES_PER_WEEK == 26, "the fifty-three-club week no longer holds twenty-six matches")
	_check(Sport.BYES_EACH == 2, "the fifty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 104, "the fifty-three-club season no longer plays one hundred four games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-three-club week 1 bye moved")
	var kept_53: Array = Sport.week_fixtures(0)
	_check(kept_53.size() == 26, "the fifty-three-club week 1 no longer lists twenty-six matches")
	_check(str(kept_53[0]["home_club"]) == "Southspur Glass" and str(kept_53[0]["away_club"]) == "Pellfen Terns", "the fifty-three-club week 1 opener changed")
	_check(str(kept_53[9]["home_club"]) == "Quaywharf Godwits" and str(kept_53[9]["away_club"]) == "Voefen Razorbills", "the fifty-three-club week 1 Voefen fixture changed")
	_check(str(kept_53[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_53[10]["away_club"]) == "Firthfen Puffins", "the fifty-three-club week 1 Firthfen fixture changed")
	_check(str(kept_53[25]["home_club"]) == "Bogfen Yellowlegs" and str(kept_53[25]["away_club"]) == "Heathfen Tattlers", "the fifty-three-club twenty-sixth match changed")
	_check(not Sport.RING.has(53), "the fifty-three-club ring includes Sykefen Shearwaters")
	_check(Sport.SEED_RULE.contains("by 53"), "the fifty-three-club seed is not divided by 53")
	var dealt_53: Dictionary = Sport.create_clubs(42)
	Sport.use_season(52)
	_check(Sport.CLUB_COUNT == 52 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 26 and Sport.BYES_EACH == 0, "the fifty-two-club season drifted")
	_check(Sport.GAMES_EACH == 102, "the fifty-two-club season no longer plays one hundred two games")
	_check(Sport.week_bye(0) == -1, "the fifty-two-club week 1 gained a bye")
	var kept_52: Array = Sport.week_fixtures(0)
	_check(str(kept_52[0]["home_club"]) == "Lumen Reedmice" and str(kept_52[0]["away_club"]) == "Pellfen Terns", "the fifty-two-club week 1 opener changed")
	_check(str(kept_52[9]["home_club"]) == "Lockfen Snipes" and str(kept_52[9]["away_club"]) == "Firthfen Puffins", "the fifty-two-club week 1 Firthfen fixture changed")
	_check(str(kept_52[25]["home_club"]) == "Mossfen Greenshanks" and str(kept_52[25]["away_club"]) == "Bogfen Yellowlegs", "the fifty-two-club twenty-sixth match changed")
	Sport.use_season(51)
	_check(Sport.CLUB_COUNT == 51 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 2, "the fifty-one-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-one-club week 1 bye moved")
	Sport.use_season(50)
	_check(Sport.CLUB_COUNT == 50 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 0, "the fifty-club season drifted")
	_check(Sport.week_bye(0) == -1, "the fifty-club week 1 gained a bye")
	Sport.use_season(49)
	_check(Sport.CLUB_COUNT == 49 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 2, "the forty-nine-club season drifted")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the forty-nine-club week 1 bye moved")
	Sport.use_season(48)
	_check(Sport.CLUB_COUNT == 48 and Sport.SERIES_WEEKS == 94 and Sport.MATCHES_PER_WEEK == 24 and Sport.BYES_EACH == 0, "the forty-eight-club season drifted")
	_check(Sport.week_bye(0) == -1, "the forty-eight-club week 1 gained a bye")
	Sport.use_season(54)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 53:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_53["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][46]) == _stat_bag(dealt["rosters"][0]), "Fleetfen Skuas were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][47]) == _stat_bag(dealt["rosters"][0]), "Sloughfen Jaegers were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][48]) == _stat_bag(dealt["rosters"][0]), "Swalefen Auks were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][49]) == _stat_bag(dealt["rosters"][0]), "Gorsefen Murres were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][50]) == _stat_bag(dealt["rosters"][0]), "Rifefen Guillemots were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][51]) == _stat_bag(dealt["rosters"][0]), "Firthfen Puffins were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][52]) == _stat_bag(dealt["rosters"][0]), "Voefen Razorbills were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][53]) == _stat_bag(dealt["rosters"][0]), "Sykefen Shearwaters were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_four_final()


func _script_fifty_four_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_54)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 38001")
	_check(sweep.place() == 1, "seed 38001 did not finish 1st")
	_check(sweep.reached_final(), "seed 38001 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 35, "Bogfen Yellowlegs were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 35, "game 2 did not give Bogfen Yellowlegs home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 8, 1, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[35]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 35:
			left_out += 1
	_check(left_out == 52, "the final did not leave fifty-two clubs out")
	_play_final_game(sweep, 35, "win", 6, 3, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[35]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_54)
	_play_regular(fixed, false)
	_check(fixed.place() == 54, "a fixed Lash drill did not finish 54th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 38001 drills the lowest stat, finishes 1st, and beats Bogfen Yellowlegs 2-0 after 8-1 and 6-3")


func _check_fifty_four_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Sykefen Shearwaters",
		"Quaywharf Godwits vs Voefen Razorbills",
		"Tidewharf Whimbrels vs Firthfen Puffins",
		"Brinewharf Avocets vs Rifefen Guillemots",
		"Saltwharf Curlews vs Gorsefen Murres",
		"Mudwharf Knots vs Swalefen Auks",
		"Reefwharf Dunlins vs Sloughfen Jaegers",
		"Barwharf Sanderlings vs Fleetfen Skuas",
		"Spitwharf Stints vs Rushfen Noddies",
		"Shoalwharf Turnstones vs Barkfen Skimmers",
		"Skerrywharf Plovers vs Shallowfen Jacanas",
		"Creekwharf Willets vs Carrfen Seedsnipes",
		"Holmfen Dowitchers vs Wetfen Surfbirds",
		"Peatfen Phalaropes vs Dykefen Pratincoles",
		"Siltfen Sandpipers vs Sedgefen Dotterels",
		"Marshfen Redshanks vs Mirefen Lapwings",
		"Mossfen Greenshanks vs Slackfen Oystercatchers",
		"Bogfen Yellowlegs vs Heathfen Tattlers",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-seven matches")
	_check(str(lines[27]).contains("Week 2"), "week 2 does not follow the twenty-seventh match")
	_check(not str(lines[27]).contains("bye"), "week 1 gained a bye line")
	var index := 0
	var twenty_fifth_bottom := 0.0
	var twenty_sixth_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(is_equal_approx(bottom, 1107.0), "the twenty-fifth match does not end at 1107")
		if i == 25:
			twenty_sixth_bottom = bottom
			_check(bottom > twenty_fifth_bottom, "the twenty-sixth match is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1130.0), "the twenty-sixth match does not end at 1130")
		if i == 26:
			_check(bottom > twenty_sixth_bottom, "the twenty-seventh match is not below the twenty-sixth match")
			_check(is_equal_approx(bottom, 1153.0), "the twenty-seventh match does not end at 1153")
			_check(not line.contains("bye"), "the twenty-seventh match is a bye line")
		index += line.length() + 1


func _test_game_flow_fifty_four() -> void:
	print("TEST fifty-four-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 106", "office does not open on a one-hundred-six-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-seven matches"), "the office does not say there are twenty-seven matches")
	_check(not str(game.shape_label.text).contains("twenty-six matches"), "the office still says twenty-six matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(not str(game.shape_label.text).contains("two byes"), "the office still says two byes")
	_check(str(game.rule_label.text).contains("by 54"), "the office does not divide the seed by 54")
	_check(not str(game.rule_label.text).contains("by 53"), "the office still divides the seed by 53")
	_check(str(game.rule_label.text).contains("Sykefen Shearwaters"), "the office omits Sykefen Shearwaters")
	_check(str(game.rule_label.text).contains("Voefen Razorbills"), "the office omits Voefen Razorbills")
	_check(str(game.rule_label.text).contains("3rd through 54th"), "the office still ends the miss at 53rd")
	_check(not str(game.rule_label.text).contains("53rd"), "the office still ends the miss at 53rd")
	_check(str(game.rule_label.text).contains("week 106"), "the office final does not follow week 106")
	_check(str(game.help_label.text).contains("twenty-seven matches"), "the office help does not say twenty-seven matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-six matches"), "the office help does not count the other twenty-six matches")
	_check(str(game.help_label.text).contains("One hundred six weeks means one hundred six drills"), "the office does not count one hundred six drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("no match to watch"), "the office help still says there is no match to watch")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Lockfen Snipes vs Sykefen Shearwaters"), "week 1 does not list Lockfen Snipes against Sykefen Shearwaters")
	_check(schedule.contains("Quaywharf Godwits vs Voefen Razorbills"), "week 1 does not list Quaywharf Godwits against Voefen Razorbills")
	_check(schedule.contains("Tidewharf Whimbrels vs Firthfen Puffins"), "week 1 does not list Tidewharf Whimbrels against Firthfen Puffins")
	_check(schedule.contains("Marshfen Redshanks vs Mirefen Lapwings"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Mossfen Greenshanks vs Slackfen Oystercatchers"), "week 1 does not list the twenty-sixth match")
	_check(schedule.contains("Bogfen Yellowlegs vs Heathfen Tattlers"), "week 1 does not list the twenty-seventh match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-seven matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FOURTH_CLUB), "the table omits Sykefen Shearwaters")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_THIRD_CLUB), "the table omits Voefen Razorbills")
	_check_fifty_four_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 26, "week 1 did not show the other twenty-six matches")
	_check(str(game.result_label.text).contains("Sykefen Shearwaters"), "week 1 did not show Sykefen Shearwaters")
	_check(str(game.result_label.text).contains("Voefen Razorbills"), "week 1 did not show Voefen Razorbills")
	game.queue_free()
	await process_frame


func _test_fifty_five_club() -> void:
	print("TEST fifty-five clubs and the bye ring")
	_check(Sport.CLUB_COUNT == 55, "club count is not fifty-five")
	_check(Sport.CLUB_NAMES.size() == 55, "club list is not fifty-five clubs")
	_check(str(Sport.CLUB_NAMES[53]) == Sport.FIFTY_FOURTH_CLUB, "Sykefen Shearwaters was renamed")
	_check(str(Sport.CLUB_NAMES[54]) == Sport.FIFTY_FIFTH_CLUB, "Sikefen Petrels is missing")
	_check(Sport.FIFTY_FIFTH_CLUB == "Sikefen Petrels", "the fifty-fifth club drifted")
	_check(Sport.FIFTY_FIFTH_CLUB != Sport.FIFTY_FOURTH_CLUB, "Sikefen Petrels reused Sykefen Shearwaters")
	_check(Sport.FIFTY_FIFTH_CLUB != Sport.FIFTY_THIRD_CLUB, "Sikefen Petrels reused Voefen Razorbills")
	for earlier in range(54):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_FIFTH_CLUB, "Sikefen Petrels reused an earlier name")
		_check(not earlier_name.contains("Sikefen"), "Sike was already a club name")
		_check(not earlier_name.contains("Petrels"), "Petrels was already a club name")
	_check(Sport.SERIES_WEEKS == 110, "series is not one hundred ten weeks")
	_check(Sport.MATCHES_PER_WEEK == 27, "a week does not hold twenty-seven matches")
	_check(Sport.BYES_EACH == 2, "a club does not have two byes")
	_check(Sport.GAMES_EACH == 108, "a club does not play one hundred eight games")
	_check(Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK == 2970, "one hundred ten weeks of twenty-seven matches is not 2970")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-seven matches"), "twenty-seven matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-six matches"), "the schedule still says twenty-six matches")
	_check(Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule does not say there is one bye")
	_check(Sport.SCHEDULE_TEXT.contains("two byes"), "two byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule still says there is no bye")
	_check(not Sport.SCHEDULE_TEXT.contains("zero byes"), "the schedule still says zero byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 55th"), "missing the final does not run through 55th")
	_check(not Sport.FINAL_TEXT.contains("54th"), "missing the final still stops at 54th")
	_check(Sport.FINAL_TEXT.contains("week 110"), "the final does not follow week 110")
	_check(Sport.SEED_RULE.contains("by 55"), "the series seed is not divided by 55")
	_check(not Sport.SEED_RULE.contains("by 54"), "the series seed is still divided by 54")
	_check(Sport.SEED_RULE.contains("remainder 54"), "remainder 54 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Sikefen Petrels"), "the seed rule omits Sikefen Petrels")
	_check(Sport.SEED_RULE.contains("Sykefen Shearwaters"), "the seed rule omits Sykefen Shearwaters")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(54) == 54, "seed 54 did not start with Sikefen Petrels")
	_check(Sport.seed_start(55) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 54, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(54).begins_with("Sikefen Petrels"), "remainder 54 did not start with Sikefen Petrels")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 17, 15, 13, 6, 7, 8, 9, 10, 11, Sport.BYE]),
		"the fifty-five-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == Sport.BYE, "the bye is not the last seat")
	var petrels_at: int = Sport.RING.find(54)
	_check(int(Sport.RING[petrels_at - 1]) == 53 and int(Sport.RING[petrels_at + 1]) == 17, "Sikefen Petrels is not between Sykefen Shearwaters and Wickfen Dunlins")
	var shearwaters_at: int = Sport.RING.find(53)
	_check(int(Sport.RING[shearwaters_at - 1]) == 52 and int(Sport.RING[shearwaters_at + 1]) == 54, "Sykefen Shearwaters left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == Sport.BYE, "the bye did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 17, 15, 13, 6, 7, 8, 9, 10, 11, 54]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 54, "appending Sikefen Petrels did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Sikefen Petrels to the even ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the bye, was used for week 2")
	var expected: Array = [
		[Sport.OPPONENT_CLUB, Sport.TWELFTH_CLUB],
		[Sport.THIRD_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.TENTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.NINTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FIFTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FIFTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_SIXTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_SEVENTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
	]
	_check(opening.size() == 27, "week 1 does not list twenty-seven matches")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "week 1 bye is not Lumen Reedmice")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Southspur Glass" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Southspur Glass home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Quaywharf Godwits" and str(opening[9]["away_club"]) == "Sikefen Petrels", "week 1 does not send Quaywharf Godwits home to Sikefen Petrels")
	_check(str(opening[10]["home_club"]) == "Tidewharf Whimbrels" and str(opening[10]["away_club"]) == "Sykefen Shearwaters", "week 1 does not keep Sykefen Shearwaters in the circle")
	_check(str(opening[11]["home_club"]) == "Brinewharf Avocets" and str(opening[11]["away_club"]) == "Voefen Razorbills", "week 1 does not keep Voefen Razorbills in the circle")
	_check(str(opening[24]["home_club"]) == "Mossfen Greenshanks" and str(opening[24]["away_club"]) == "Sedgefen Dotterels", "week 1 twenty-fifth match drifted")
	_check(str(opening[25]["home_club"]) == "Bogfen Yellowlegs" and str(opening[25]["away_club"]) == "Mirefen Lapwings", "week 1 twenty-sixth match drifted")
	_check(str(opening[26]["home_club"]) == "Heathfen Tattlers" and str(opening[26]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-seventh match drifted")
	_check(str(second[0]["home_club"]) == Sport.THIRD_CLUB and str(second[0]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Pellwick Cinders home to Lumen Reedmice")
	_check(Sport.week_bye(1) == 1, "week 2 bye is not Southspur Glass")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.OPPONENT_CLUB, "week 56 did not reverse the opening match")
	_check(Sport.week_bye(half) == Sport.PLAYER_INDEX, "week 56 bye is not Lumen Reedmice")
	for slot in 27:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 27, "week %d does not list twenty-seven matches" % (week_index + 1))
		var bye := Sport.week_bye(week_index)
		_check(bye >= 0 and bye < Sport.CLUB_COUNT, "week %d has no bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(home != bye and away != bye, "week %d plays the bye" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 54, "week %d does not seat every club except the bye" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1485, "the fifty-five clubs are not a full double round-robin")
	Sport.use_season(54)
	_check(Sport.CLUB_COUNT == 54, "the fifty-four-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 106, "the fifty-four-club season did not stay at one hundred six weeks")
	_check(Sport.MATCHES_PER_WEEK == 27, "the fifty-four-club week no longer holds twenty-seven matches")
	_check(Sport.BYES_EACH == 0, "the fifty-four-club season gained a bye")
	_check(Sport.GAMES_EACH == 106, "the fifty-four-club season no longer plays one hundred six games")
	_check(Sport.week_bye(0) == -1, "the fifty-four-club week 1 gained a bye")
	var kept_54: Array = Sport.week_fixtures(0)
	_check(kept_54.size() == 27, "the fifty-four-club week 1 no longer lists twenty-seven matches")
	_check(str(kept_54[0]["home_club"]) == "Lumen Reedmice" and str(kept_54[0]["away_club"]) == "Pellfen Terns", "the fifty-four-club week 1 opener changed")
	_check(str(kept_54[9]["home_club"]) == "Lockfen Snipes" and str(kept_54[9]["away_club"]) == "Sykefen Shearwaters", "the fifty-four-club week 1 Sykefen fixture changed")
	_check(str(kept_54[10]["home_club"]) == "Quaywharf Godwits" and str(kept_54[10]["away_club"]) == "Voefen Razorbills", "the fifty-four-club week 1 Voefen fixture changed")
	_check(str(kept_54[26]["home_club"]) == "Bogfen Yellowlegs" and str(kept_54[26]["away_club"]) == "Heathfen Tattlers", "the fifty-four-club twenty-seventh match changed")
	_check(not Sport.RING.has(54), "the fifty-four-club ring includes Sikefen Petrels")
	_check(Sport.SEED_RULE.contains("by 54"), "the fifty-four-club seed is not divided by 54")
	var dealt_54: Dictionary = Sport.create_clubs(42)
	Sport.use_season(53)
	_check(Sport.CLUB_COUNT == 53, "the fifty-three-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 106, "the fifty-three-club season did not stay at one hundred six weeks")
	_check(Sport.MATCHES_PER_WEEK == 26, "the fifty-three-club week no longer holds twenty-six matches")
	_check(Sport.BYES_EACH == 2, "the fifty-three-club season lost its bye")
	_check(Sport.GAMES_EACH == 104, "the fifty-three-club season no longer plays one hundred four games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-three-club week 1 bye moved")
	_check(Sport.SEED_RULE.contains("by 53"), "the fifty-three-club seed is not divided by 53")
	_check(not Sport.RING.has(53), "the fifty-three-club ring includes Sykefen Shearwaters")
	Sport.use_season(52)
	_check(Sport.CLUB_COUNT == 52 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 26 and Sport.BYES_EACH == 0, "the fifty-two-club season drifted")
	Sport.use_season(51)
	_check(Sport.CLUB_COUNT == 51 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 2, "the fifty-one-club season drifted")
	Sport.use_season(50)
	_check(Sport.CLUB_COUNT == 50 and Sport.SERIES_WEEKS == 98 and Sport.MATCHES_PER_WEEK == 25 and Sport.BYES_EACH == 0, "the fifty-club season drifted")
	Sport.use_season(55)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 54:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_54["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][53]) == _stat_bag(dealt["rosters"][0]), "Sykefen Shearwaters were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][54]) == _stat_bag(dealt["rosters"][0]), "Sikefen Petrels were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_five_final()


func _script_fifty_five_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_55)
	_finish_odd_league(sweep, true)
	_check(sweep.place() == 1, "seed 39628 did not finish 1st")
	_check(sweep.reached_final(), "seed 39628 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 36, "Heathfen Tattlers were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 36, "game 2 did not give Heathfen Tattlers home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 2, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[36]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 36:
			left_out += 1
	_check(left_out == 53, "the final did not leave fifty-three clubs out")
	_play_final_game(sweep, 36, "win", 7, 5, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 2, "the series did not end in two games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[36]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[1]["player_focus"]) == "lash", "game 2 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_55)
	_finish_odd_league(fixed, false)
	_check(fixed.place() == 55, "a fixed Lash drill did not finish 55th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 39628 drills the lowest stat, finishes 1st, and beats Heathfen Tattlers 2-0 after 3-2 and 7-5")


func _check_fifty_five_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Southspur Glass vs Pellfen Terns",
		"Pellwick Cinders vs Ashwharf Swifts",
		"Marrowgate Herons vs Marrowfen Owls",
		"Saltmere Kites vs Saltwharf Gulls",
		"Ashfen Moths vs Cinderwharf Pikes",
		"Southfen Coots vs Reedfen Larks",
		"Brinefen Curlews vs Tidefen Grebes",
		"Millfen Ruffs vs Quayfen Knots",
		"Lockfen Snipes vs Wickfen Dunlins",
		"Quaywharf Godwits vs Sikefen Petrels",
		"Tidewharf Whimbrels vs Sykefen Shearwaters",
		"Brinewharf Avocets vs Voefen Razorbills",
		"Saltwharf Curlews vs Firthfen Puffins",
		"Mudwharf Knots vs Rifefen Guillemots",
		"Reefwharf Dunlins vs Gorsefen Murres",
		"Barwharf Sanderlings vs Swalefen Auks",
		"Spitwharf Stints vs Sloughfen Jaegers",
		"Shoalwharf Turnstones vs Fleetfen Skuas",
		"Skerrywharf Plovers vs Rushfen Noddies",
		"Creekwharf Willets vs Barkfen Skimmers",
		"Holmfen Dowitchers vs Shallowfen Jacanas",
		"Peatfen Phalaropes vs Carrfen Seedsnipes",
		"Siltfen Sandpipers vs Wetfen Surfbirds",
		"Marshfen Redshanks vs Dykefen Pratincoles",
		"Mossfen Greenshanks vs Sedgefen Dotterels",
		"Bogfen Yellowlegs vs Mirefen Lapwings",
		"Heathfen Tattlers vs Slackfen Oystercatchers",
		"Lumen Reedmice bye",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-seven matches and a bye")
	_check(str(lines[28]).contains("Week 2"), "week 2 does not follow the bye line")
	var index := 0
	var twenty_fifth_bottom := 0.0
	var twenty_sixth_bottom := 0.0
	var twenty_seventh_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(is_equal_approx(bottom, 1128.0), "the twenty-fifth match does not end at 1128")
		if i == 25:
			twenty_sixth_bottom = bottom
			_check(bottom > twenty_fifth_bottom, "the twenty-sixth match is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1151.0), "the twenty-sixth match does not end at 1151")
			_check(not line.contains("bye"), "the twenty-sixth match is a bye line")
		if i == 26:
			twenty_seventh_bottom = bottom
			_check(bottom > twenty_sixth_bottom, "the twenty-seventh match is not below the twenty-sixth match")
			_check(is_equal_approx(bottom, 1174.0), "the twenty-seventh match does not end at 1174")
			_check(not line.contains("bye"), "the twenty-seventh match is a bye line")
		if i == 27:
			_check(line.contains("bye"), "the bye line is missing")
			_check(bottom > twenty_seventh_bottom, "the bye line is not below the twenty-seventh match")
			_check(is_equal_approx(bottom, 1197.0), "the bye line does not end at 1197")
		index += line.length() + 1


func _test_game_flow_fifty_five() -> void:
	print("TEST fifty-five-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 110", "office does not open on a one-hundred-ten-week series")
	_check(str(game.fixture_title.text) == "Bye week", "week 1 title is not a bye")
	_check(str(game.shape_label.text).contains("twenty-seven matches"), "the office does not say there are twenty-seven matches")
	_check(str(game.shape_label.text).contains("one bye"), "the office does not say there is one bye")
	_check(str(game.shape_label.text).contains("two byes"), "the office does not say every club has two byes")
	_check(not str(game.shape_label.text).contains("no bye"), "the office still says there is no bye")
	_check(not str(game.shape_label.text).contains("zero byes"), "the office still says zero byes")
	_check(not str(game.shape_label.text).contains("twenty-six matches"), "the office still says twenty-six matches")
	_check(str(game.rule_label.text).contains("by 55"), "the office does not divide the seed by 55")
	_check(not str(game.rule_label.text).contains("by 54"), "the office still divides the seed by 54")
	_check(str(game.rule_label.text).contains("Sikefen Petrels"), "the office omits Sikefen Petrels")
	_check(str(game.rule_label.text).contains("Sykefen Shearwaters"), "the office omits Sykefen Shearwaters")
	_check(str(game.rule_label.text).contains("3rd through 55th"), "the office still ends the miss at 54th")
	_check(not str(game.rule_label.text).contains("54th"), "the office still ends the miss at 54th")
	_check(str(game.rule_label.text).contains("week 110"), "the office final does not follow week 110")
	_check(str(game.help_label.text).contains("twenty-seven matches"), "the office help does not say twenty-seven matches")
	_check(str(game.help_label.text).contains("one bye"), "the office help does not say there is one bye")
	_check(str(game.help_label.text).contains("no match to watch"), "the office help does not say there is no match to watch")
	_check(str(game.help_label.text).contains("other twenty-six matches"), "the office help does not count the other twenty-six matches")
	_check(str(game.help_label.text).contains("other twenty-seven matches"), "the office help does not count the other twenty-seven matches")
	_check(str(game.help_label.text).contains("One hundred ten weeks means one hundred ten drills"), "the office does not count one hundred ten drills")
	_check(not str(game.help_label.text).contains("no bye"), "the office help still says there is no bye")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Southspur Glass vs Pellfen Terns"), "week 1 does not list Southspur Glass against Pellfen Terns")
	_check(schedule.contains("Quaywharf Godwits vs Sikefen Petrels"), "week 1 does not list Quaywharf Godwits against Sikefen Petrels")
	_check(schedule.contains("Tidewharf Whimbrels vs Sykefen Shearwaters"), "week 1 does not list Tidewharf Whimbrels against Sykefen Shearwaters")
	_check(schedule.contains("Mossfen Greenshanks vs Sedgefen Dotterels"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Bogfen Yellowlegs vs Mirefen Lapwings"), "week 1 does not list the twenty-sixth match")
	_check(schedule.contains("Heathfen Tattlers vs Slackfen Oystercatchers"), "week 1 does not list the twenty-seventh match")
	_check(schedule.contains("Lumen Reedmice bye"), "week 1 does not list the Lumen Reedmice bye")
	_check(_count_outcome_token(schedule, "Lumen Reedmice bye") == 2, "Lumen Reedmice do not have two bye lines")
	_check(_count_outcome_token(schedule, " bye") == Sport.SERIES_WEEKS, "the schedule does not list one bye a week")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-seven matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FIFTH_CLUB), "the table omits Sikefen Petrels")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FOURTH_CLUB), "the table omits Sykefen Shearwaters")
	_check_fifty_five_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.is_empty(), "week 1 watched a plate appearance")
	_check(str(game.result_label.text).begins_with("Bye."), "week 1 result is not a bye")
	_check(str(game.result_label.text).contains("no match to watch"), "week 1 does not say there is no match to watch")
	_check(str(game.result_label.text).contains("other twenty-seven matches"), "week 1 does not count the other twenty-seven matches")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 27, "week 1 did not show the other twenty-seven matches")
	_check(str(game.result_label.text).contains("Sikefen Petrels"), "week 1 did not show Sikefen Petrels")
	_check(str(game.result_label.text).contains("Sykefen Shearwaters"), "week 1 did not show Sykefen Shearwaters")
	game.queue_free()
	await process_frame


func _test_fifty_six_club() -> void:
	print("TEST fifty-six clubs and the even ring")
	_check(Sport.CLUB_COUNT == 56, "club count is not fifty-six")
	_check(Sport.CLUB_NAMES.size() == 56, "club list is not fifty-six clubs")
	_check(str(Sport.CLUB_NAMES[54]) == Sport.FIFTY_FIFTH_CLUB, "Sikefen Petrels was renamed")
	_check(str(Sport.CLUB_NAMES[55]) == Sport.FIFTY_SIXTH_CLUB, "Sitchfen Fulmars is missing")
	_check(Sport.FIFTY_SIXTH_CLUB == "Sitchfen Fulmars", "the fifty-sixth club drifted")
	_check(Sport.FIFTY_SIXTH_CLUB != Sport.FIFTY_FIFTH_CLUB, "Sitchfen Fulmars reused Sikefen Petrels")
	_check(Sport.FIFTY_SIXTH_CLUB != Sport.FIFTY_FOURTH_CLUB, "Sitchfen Fulmars reused Sykefen Shearwaters")
	for earlier in range(55):
		var earlier_name := str(Sport.CLUB_NAMES[earlier])
		_check(earlier_name != Sport.FIFTY_SIXTH_CLUB, "Sitchfen Fulmars reused an earlier name")
		_check(not earlier_name.contains("Sitchfen"), "Sitch was already a club name")
		_check(not earlier_name.contains("Fulmars"), "Fulmars was already a club name")
	_check(Sport.SERIES_WEEKS == 110, "series is not one hundred ten weeks")
	_check(Sport.MATCHES_PER_WEEK == 28, "a week does not hold twenty-eight matches")
	_check(Sport.BYES_EACH == 0, "a club gained a bye")
	_check(Sport.GAMES_EACH == 110, "a club does not play one hundred ten games")
	_check(Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK == 3080, "one hundred ten weeks of twenty-eight matches is not 3080")
	_check(Sport.SCHEDULE_TEXT.contains("twenty-eight matches"), "twenty-eight matches a week is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("twenty-seven matches"), "the schedule still says twenty-seven matches")
	_check(Sport.SCHEDULE_TEXT.contains("no bye"), "the schedule does not say there is no bye")
	_check(Sport.SCHEDULE_TEXT.contains("zero byes"), "zero byes is not described")
	_check(not Sport.SCHEDULE_TEXT.contains("one bye"), "the schedule still says there is one bye")
	_check(not Sport.SCHEDULE_TEXT.contains("two byes"), "the schedule still says two byes")
	_check(Sport.FINAL_TEXT.contains("3rd through 56th"), "missing the final does not run through 56th")
	_check(not Sport.FINAL_TEXT.contains("55th"), "missing the final still stops at 55th")
	_check(Sport.FINAL_TEXT.contains("week 110"), "the final does not follow week 110")
	_check(Sport.SEED_RULE.contains("by 56"), "the series seed is not divided by 56")
	_check(not Sport.SEED_RULE.contains("by 55"), "the series seed is still divided by 55")
	_check(Sport.SEED_RULE.contains("remainder 55"), "remainder 55 is missing from the seed rule")
	_check(Sport.SEED_RULE.contains("Sitchfen Fulmars"), "the seed rule omits Sitchfen Fulmars")
	_check(Sport.SEED_RULE.contains("Sikefen Petrels"), "the seed rule omits Sikefen Petrels")
	_check(Sport.seed_start(0) == 0, "seed 0 did not start with Lumen Reedmice")
	_check(Sport.seed_start(55) == 55, "seed 55 did not start with Sitchfen Fulmars")
	_check(Sport.seed_start(56) == 0, "seed remainder drifted")
	_check(Sport.seed_start(-1) == 55, "a negative series seed broke the remainder")
	_check(Sport.seed_order_names(55).begins_with("Sitchfen Fulmars"), "remainder 55 did not start with Sitchfen Fulmars")
	_check(
		_same_indexes(Sport.RING, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 17, 15, 13, 6, 7, 8, 9, 10, 11]),
		"the fifty-six-club ring drifted"
	)
	_check(int(Sport.RING[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice left the first seat")
	_check(int(Sport.RING[Sport.RING.size() - 1]) == 11, "Pellfen Terns are not the last seat")
	_check(not Sport.RING.has(Sport.BYE), "the even ring still has a bye")
	var fulmars_at: int = Sport.RING.find(55)
	_check(int(Sport.RING[fulmars_at - 1]) == 54 and int(Sport.RING[fulmars_at + 1]) == 17, "Sitchfen Fulmars is not between Sikefen Petrels and Wickfen Dunlins")
	var petrels_at: int = Sport.RING.find(54)
	_check(int(Sport.RING[petrels_at - 1]) == 53 and int(Sport.RING[petrels_at + 1]) == 55, "Sikefen Petrels left the circle")
	var held: Array = Sport.RING.duplicate()
	Sport.rotate_ring(held)
	_check(int(held[held.size() - 1]) == 11, "the last seat did not stay put")
	_check(int(held[0]) == 1, "the other seats did not rotate one place left")
	_check(int(held[held.size() - 2]) == 0, "the first seat was left out of the rotation")
	var appended: Array = Sport.APPENDED_RING.duplicate()
	_check(
		_same_indexes(appended, [0, 1, 2, 3, 4, 5, 12, 14, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 17, 15, 13, 6, 7, 8, 9, 10, 11, 55]),
		"the appended ring drifted"
	)
	var appended_pairs: Array = Sport.outside_in(appended)
	_check(int(appended_pairs[0][0]) == 0 and int(appended_pairs[0][1]) == 55, "appending Sitchfen Fulmars did not send Lumen Reedmice home to them")
	var opening: Array = Sport.week_fixtures(0)
	_check(not _same_pair(opening[0], appended_pairs[0]), "appending Sitchfen Fulmars to the bye ring was used for week 1")
	var spun: Array = Sport.RING.duplicate()
	var spun_first = spun[0]
	spun.remove_at(0)
	spun.append(spun_first)
	var second: Array = Sport.week_fixtures(1)
	_check(not _same_pair(second[0], Sport.outside_in(spun)[0]), "rotating every seat, including the last, was used for week 2")
	var expected: Array = [
		[Sport.PLAYER_CLUB, Sport.TWELFTH_CLUB],
		[Sport.OPPONENT_CLUB, Sport.ELEVENTH_CLUB],
		[Sport.THIRD_CLUB, Sport.TENTH_CLUB],
		[Sport.FOURTH_CLUB, Sport.NINTH_CLUB],
		[Sport.FIFTH_CLUB, Sport.EIGHTH_CLUB],
		[Sport.SIXTH_CLUB, Sport.SEVENTH_CLUB],
		[Sport.THIRTEENTH_CLUB, Sport.FOURTEENTH_CLUB],
		[Sport.FIFTEENTH_CLUB, Sport.SIXTEENTH_CLUB],
		[Sport.SEVENTEENTH_CLUB, Sport.EIGHTEENTH_CLUB],
		[Sport.NINETEENTH_CLUB, Sport.FIFTY_SIXTH_CLUB],
		[Sport.TWENTIETH_CLUB, Sport.FIFTY_FIFTH_CLUB],
		[Sport.TWENTY_FIRST_CLUB, Sport.FIFTY_FOURTH_CLUB],
		[Sport.TWENTY_SECOND_CLUB, Sport.FIFTY_THIRD_CLUB],
		[Sport.TWENTY_THIRD_CLUB, Sport.FIFTY_SECOND_CLUB],
		[Sport.TWENTY_FOURTH_CLUB, Sport.FIFTY_FIRST_CLUB],
		[Sport.TWENTY_FIFTH_CLUB, Sport.FIFTIETH_CLUB],
		[Sport.TWENTY_SIXTH_CLUB, Sport.FORTY_NINTH_CLUB],
		[Sport.TWENTY_SEVENTH_CLUB, Sport.FORTY_EIGHTH_CLUB],
		[Sport.TWENTY_EIGHTH_CLUB, Sport.FORTY_SEVENTH_CLUB],
		[Sport.TWENTY_NINTH_CLUB, Sport.FORTY_SIXTH_CLUB],
		[Sport.THIRTIETH_CLUB, Sport.FORTY_FIFTH_CLUB],
		[Sport.THIRTY_FIRST_CLUB, Sport.FORTY_FOURTH_CLUB],
		[Sport.THIRTY_SECOND_CLUB, Sport.FORTY_THIRD_CLUB],
		[Sport.THIRTY_THIRD_CLUB, Sport.FORTY_SECOND_CLUB],
		[Sport.THIRTY_FOURTH_CLUB, Sport.FORTY_FIRST_CLUB],
		[Sport.THIRTY_FIFTH_CLUB, Sport.FORTIETH_CLUB],
		[Sport.THIRTY_SIXTH_CLUB, Sport.THIRTY_NINTH_CLUB],
		[Sport.THIRTY_SEVENTH_CLUB, Sport.THIRTY_EIGHTH_CLUB],
	]
	_check(opening.size() == 28, "week 1 does not list twenty-eight matches")
	_check(Sport.week_bye(0) == -1, "week 1 has a bye")
	for slot in expected.size():
		var pair: Array = expected[slot]
		_check(str(opening[slot]["home_club"]) == str(pair[0]) and str(opening[slot]["away_club"]) == str(pair[1]), "week 1 match %d drifted" % (slot + 1))
	_check(str(opening[0]["home_club"]) == "Lumen Reedmice" and str(opening[0]["away_club"]) == "Pellfen Terns", "week 1 does not send Lumen Reedmice home to Pellfen Terns")
	_check(str(opening[9]["home_club"]) == "Lockfen Snipes" and str(opening[9]["away_club"]) == "Sitchfen Fulmars", "week 1 does not send Lockfen Snipes home to Sitchfen Fulmars")
	_check(str(opening[10]["home_club"]) == "Quaywharf Godwits" and str(opening[10]["away_club"]) == "Sikefen Petrels", "week 1 does not keep Sikefen Petrels in the circle")
	_check(str(opening[11]["home_club"]) == "Tidewharf Whimbrels" and str(opening[11]["away_club"]) == "Sykefen Shearwaters", "week 1 does not keep Sykefen Shearwaters in the circle")
	_check(str(opening[24]["home_club"]) == "Marshfen Redshanks" and str(opening[24]["away_club"]) == "Dykefen Pratincoles", "week 1 twenty-fifth match drifted")
	_check(str(opening[25]["home_club"]) == "Mossfen Greenshanks" and str(opening[25]["away_club"]) == "Sedgefen Dotterels", "week 1 twenty-sixth match drifted")
	_check(str(opening[26]["home_club"]) == "Bogfen Yellowlegs" and str(opening[26]["away_club"]) == "Mirefen Lapwings", "week 1 twenty-seventh match drifted")
	_check(str(opening[27]["home_club"]) == "Heathfen Tattlers" and str(opening[27]["away_club"]) == "Slackfen Oystercatchers", "week 1 twenty-eighth match drifted")
	_check(str(second[0]["home_club"]) == Sport.OPPONENT_CLUB and str(second[0]["away_club"]) == Sport.TWELFTH_CLUB, "week 2 does not send Southspur Glass home to Pellfen Terns")
	_check(str(second[1]["home_club"]) == Sport.THIRD_CLUB and str(second[1]["away_club"]) == Sport.PLAYER_CLUB, "week 2 does not send Lumen Reedmice away to Pellwick Cinders")
	_check(Sport.week_bye(1) == -1, "week 2 gained a bye")
	var half := int(Sport.SERIES_WEEKS / 2)
	var late: Array = Sport.week_fixtures(half)
	_check(str(late[0]["home_club"]) == Sport.TWELFTH_CLUB and str(late[0]["away_club"]) == Sport.PLAYER_CLUB, "week 56 did not reverse the opening match")
	_check(Sport.week_bye(half) == -1, "week 56 gained a bye")
	for slot in 28:
		_check(int(late[slot]["home"]) == int(opening[slot]["away"]), "second half did not reverse home")
		_check(int(late[slot]["away"]) == int(opening[slot]["home"]), "second half did not reverse away")
	var pair_counts := {}
	var directed := {}
	for week_index in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(week_index)
		_check(cards.size() == 28, "week %d does not list twenty-eight matches" % (week_index + 1))
		_check(Sport.week_bye(week_index) == -1, "week %d has a bye" % (week_index + 1))
		var seen := {}
		for card in cards:
			var home := int(card["home"])
			var away := int(card["away"])
			_check(home != away, "week %d lists a club against itself" % (week_index + 1))
			_check(not seen.has(home) and not seen.has(away), "week %d plays a club twice" % (week_index + 1))
			seen[home] = true
			seen[away] = true
			var arrow := "%d>%d" % [home, away]
			_check(not directed.has(arrow), "home and away repeated for %s" % arrow)
			directed[arrow] = true
			var pair_name := _pair_key(card)
			pair_counts[pair_name] = int(pair_counts.get(pair_name, 0)) + 1
		_check(seen.size() == 56, "week %d does not seat every club" % (week_index + 1))
	var pair_total := 0
	for a in Sport.CLUB_COUNT:
		for b in range(a + 1, Sport.CLUB_COUNT):
			var pair_name := "%d-%d" % [a, b]
			_check(int(pair_counts.get(pair_name, 0)) == 2, "pair %s is not played home and away" % pair_name)
			pair_total += 1
	_check(pair_total == 1540, "the fifty-six clubs are not a full double round-robin")
	Sport.use_season(55)
	_check(Sport.CLUB_COUNT == 55, "the fifty-five-club season picked up a club")
	_check(Sport.SERIES_WEEKS == 110, "the fifty-five-club season did not stay at one hundred ten weeks")
	_check(Sport.MATCHES_PER_WEEK == 27, "the fifty-five-club week no longer holds twenty-seven matches")
	_check(Sport.BYES_EACH == 2, "the fifty-five-club season lost its bye")
	_check(Sport.GAMES_EACH == 108, "the fifty-five-club season no longer plays one hundred eight games")
	_check(Sport.week_bye(0) == Sport.PLAYER_INDEX, "the fifty-five-club week 1 bye moved")
	var kept_55: Array = Sport.week_fixtures(0)
	_check(kept_55.size() == 27, "the fifty-five-club week 1 no longer lists twenty-seven matches")
	_check(str(kept_55[0]["home_club"]) == "Southspur Glass" and str(kept_55[0]["away_club"]) == "Pellfen Terns", "the fifty-five-club week 1 opener changed")
	_check(str(kept_55[9]["home_club"]) == "Quaywharf Godwits" and str(kept_55[9]["away_club"]) == "Sikefen Petrels", "the fifty-five-club week 1 Sikefen fixture changed")
	_check(str(kept_55[10]["home_club"]) == "Tidewharf Whimbrels" and str(kept_55[10]["away_club"]) == "Sykefen Shearwaters", "the fifty-five-club week 1 Sykefen fixture changed")
	_check(str(kept_55[26]["home_club"]) == "Heathfen Tattlers" and str(kept_55[26]["away_club"]) == "Slackfen Oystercatchers", "the fifty-five-club twenty-seventh match changed")
	_check(not Sport.RING.has(55), "the fifty-five-club ring includes Sitchfen Fulmars")
	_check(Sport.SEED_RULE.contains("by 55"), "the fifty-five-club seed is not divided by 55")
	var dealt_55: Dictionary = Sport.create_clubs(42)
	Sport.use_season(54)
	_check(Sport.CLUB_COUNT == 54 and Sport.SERIES_WEEKS == 106 and Sport.MATCHES_PER_WEEK == 27 and Sport.BYES_EACH == 0, "the fifty-four-club season drifted")
	_check(Sport.GAMES_EACH == 106, "the fifty-four-club season no longer plays one hundred six games")
	_check(Sport.week_bye(0) == -1, "the fifty-four-club week 1 gained a bye")
	var kept_54: Array = Sport.week_fixtures(0)
	_check(str(kept_54[0]["home_club"]) == "Lumen Reedmice" and str(kept_54[0]["away_club"]) == "Pellfen Terns", "the fifty-four-club week 1 opener changed")
	_check(str(kept_54[9]["home_club"]) == "Lockfen Snipes" and str(kept_54[9]["away_club"]) == "Sykefen Shearwaters", "the fifty-four-club week 1 Sykefen fixture changed")
	_check(str(kept_54[26]["home_club"]) == "Bogfen Yellowlegs" and str(kept_54[26]["away_club"]) == "Heathfen Tattlers", "the fifty-four-club twenty-seventh match changed")
	_check(not Sport.RING.has(54), "the fifty-four-club ring includes Sikefen Petrels")
	Sport.use_season(53)
	_check(Sport.CLUB_COUNT == 53 and Sport.SERIES_WEEKS == 106 and Sport.MATCHES_PER_WEEK == 26 and Sport.BYES_EACH == 2, "the fifty-three-club season drifted")
	Sport.use_season(52)
	_check(Sport.CLUB_COUNT == 52 and Sport.SERIES_WEEKS == 102 and Sport.MATCHES_PER_WEEK == 26 and Sport.BYES_EACH == 0, "the fifty-two-club season drifted")
	Sport.use_season(56)
	var dealt: Dictionary = Sport.create_clubs(42)
	for club_index in 55:
		_check(
			_stat_order(dealt["rosters"][club_index]) == _stat_order(dealt_55["rosters"][club_index]),
			"club %d did not keep its stat lines" % club_index
		)
	_check(_stat_bag(dealt["rosters"][54]) == _stat_bag(dealt["rosters"][0]), "Sikefen Petrels were not dealt the same stat lines")
	_check(_stat_bag(dealt["rosters"][55]) == _stat_bag(dealt["rosters"][0]), "Sitchfen Fulmars were not dealt the same stat lines")
	_check(
		_stat_order(dealt["rosters"][0]) == "15-11-11-15-12-15,9-15-9-13-9-14,9-9-9-10-12-11,15-9-11-11-9-10,9-13-13-10-10-15,14-9-10-14-13-15",
		"Lumen Reedmice did not keep their stat lines"
	)
	_script_fifty_six_final()


func _script_fifty_six_final() -> void:
	var sweep = SeriesScript.new(SWEEP_SEED_56)
	_play_regular(sweep, true)
	_assert_schedule(sweep, "seed 41678")
	_check(sweep.place() == 1, "seed 41678 did not finish 1st")
	_check(sweep.reached_final(), "seed 41678 missed the final")
	_check(int(sweep.finalist_indices()[0]) == Sport.PLAYER_INDEX, "Lumen Reedmice did not lead the league")
	_check(int(sweep.finalist_indices()[1]) == 21, "Brinewharf Avocets were not the opponent")
	_check(sweep.final_home_index(0) == Sport.PLAYER_INDEX, "game 1 did not give Lumen Reedmice home")
	_check(sweep.final_home_index(1) == 21, "game 2 did not give Brinewharf Avocets home")
	_check(sweep.final_home_index(2) == Sport.PLAYER_INDEX, "game 3 did not give Lumen Reedmice home")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 3, 1, true)
	_check(not sweep.is_over(), "one win ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[21]) == 0, "game 1 did not count as one win")
	_check(str(sweep.final_games[0]["player_focus"]) == "lash", "game 1 did not drill the lowest stat")
	var drill_notes: Array = sweep.final_games[0]["training_notes"]
	_check(drill_notes.size() == Sport.CLUB_COUNT, "game 1 did not drill every club")
	var left_out := 0
	for club_index in Sport.CLUB_COUNT:
		_check((drill_notes[club_index] as Array).size() == Sport.ROSTER_SIZE, "game 1 skipped a player")
		if club_index != Sport.PLAYER_INDEX and club_index != 21:
			left_out += 1
	_check(left_out == 54, "the final did not leave fifty-four clubs out")
	_play_final_game(sweep, 21, "tie", 6, 6, true)
	_check(not sweep.is_over(), "a tie ended the series")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 1 and int(sweep.series_win_counts()[21]) == 0, "the tie counted as a win")
	_play_final_game(sweep, Sport.PLAYER_INDEX, "win", 7, 4, true)
	_check(sweep.is_over(), "two wins did not end the series")
	_check(sweep.goal_met(), "winning the series missed the goal")
	_check(sweep.final_games.size() == 3, "the series did not end in three games")
	_check(sweep.series_winner_index() == Sport.PLAYER_INDEX, "the series winner was not Lumen Reedmice")
	_check(int(sweep.series_win_counts()[Sport.PLAYER_INDEX]) == 2 and int(sweep.series_win_counts()[21]) == 0, "the series did not end 2-0")
	_check(str(sweep.final_games[2]["player_focus"]) == "lash", "game 3 did not drill the lowest stat")
	var fixed = SeriesScript.new(SWEEP_SEED_56)
	_play_regular(fixed, false)
	_check(fixed.place() == 56, "a fixed Lash drill did not finish 56th")
	_check(not fixed.reached_final(), "a fixed Lash drill reached the final")
	_check(fixed.is_over() and not fixed.goal_met(), "a fixed Lash drill won the series")
	print("Scripted final: seed 41678 drills the lowest stat, finishes 1st, and beats Brinewharf Avocets 2-0 after 3-1, 6-6, and 7-4")


func _check_fifty_six_rows(game) -> void:
	var label: Label = game.schedule_label
	_check(not label.clip_text, "the schedule clips a match")
	var window_width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var window_height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	_check(window_width == 1280 and window_height == 1197, "the window is not 1280 by 1197")
	var expected: Array = [
		"Lumen Reedmice vs Pellfen Terns",
		"Southspur Glass vs Ashwharf Swifts",
		"Pellwick Cinders vs Marrowfen Owls",
		"Marrowgate Herons vs Saltwharf Gulls",
		"Saltmere Kites vs Cinderwharf Pikes",
		"Ashfen Moths vs Reedfen Larks",
		"Southfen Coots vs Tidefen Grebes",
		"Brinefen Curlews vs Quayfen Knots",
		"Millfen Ruffs vs Wickfen Dunlins",
		"Lockfen Snipes vs Sitchfen Fulmars",
		"Quaywharf Godwits vs Sikefen Petrels",
		"Tidewharf Whimbrels vs Sykefen Shearwaters",
		"Brinewharf Avocets vs Voefen Razorbills",
		"Saltwharf Curlews vs Firthfen Puffins",
		"Mudwharf Knots vs Rifefen Guillemots",
		"Reefwharf Dunlins vs Gorsefen Murres",
		"Barwharf Sanderlings vs Swalefen Auks",
		"Spitwharf Stints vs Sloughfen Jaegers",
		"Shoalwharf Turnstones vs Fleetfen Skuas",
		"Skerrywharf Plovers vs Rushfen Noddies",
		"Creekwharf Willets vs Barkfen Skimmers",
		"Holmfen Dowitchers vs Shallowfen Jacanas",
		"Peatfen Phalaropes vs Carrfen Seedsnipes",
		"Siltfen Sandpipers vs Wetfen Surfbirds",
		"Marshfen Redshanks vs Dykefen Pratincoles",
		"Mossfen Greenshanks vs Sedgefen Dotterels",
		"Bogfen Yellowlegs vs Mirefen Lapwings",
		"Heathfen Tattlers vs Slackfen Oystercatchers",
	]
	var lines := str(label.text).split("\n")
	_check(lines.size() > expected.size(), "week 1 does not list twenty-eight matches")
	_check(str(lines[28]).contains("Week 2"), "week 2 does not follow the twenty-eighth match")
	_check(not str(lines[28]).contains("bye"), "week 1 gained a bye line")
	var index := 0
	var twenty_fifth_bottom := 0.0
	var twenty_sixth_bottom := 0.0
	var twenty_seventh_bottom := 0.0
	for i in expected.size():
		var line := str(lines[i])
		var last: Rect2 = label.get_character_bounds(index + line.length() - 1)
		var first: Rect2 = label.get_character_bounds(index)
		_check(first.size.y > 0.0 and last.size.y > 0.0, "week 1 row %d has no glyphs" % (i + 1))
		_check(is_equal_approx(first.position.y, last.position.y), "week 1 row %d wrapped off the schedule" % (i + 1))
		_check(last.position.x + last.size.x <= label.size.x + 1.0, "week 1 row %d is clipped by the schedule" % (i + 1))
		_check(line.ends_with(str(expected[i])), "week 1 row %d is not %s" % [i + 1, str(expected[i])])
		_check(not line.contains("bye"), "week 1 still lists a bye")
		var global_last: Rect2 = label.get_global_transform() * last
		var global_first: Rect2 = label.get_global_transform() * first
		var bottom := global_last.position.y + global_last.size.y
		var right := global_last.position.x + global_last.size.x
		_check(bottom <= float(window_height) and global_last.position.y >= 0.0, "week 1 row %d ends at %s and does not fit the %d window" % [i + 1, bottom, window_height])
		_check(right <= float(window_width) and global_last.position.x >= 0.0, "week 1 row %d runs off the window" % (i + 1))
		var row := Rect2(global_first.position, Vector2(global_last.end.x - global_first.position.x, bottom - global_first.position.y))
		_check(not _eighth_overlaps_control(game, row), "week 1 row %d overlaps a control" % (i + 1))
		if i == 24:
			twenty_fifth_bottom = bottom
			_check(is_equal_approx(bottom, 1107.0), "the twenty-fifth match does not end at 1107")
		if i == 25:
			twenty_sixth_bottom = bottom
			_check(bottom > twenty_fifth_bottom, "the twenty-sixth match is not below the twenty-fifth match")
			_check(is_equal_approx(bottom, 1130.0), "the twenty-sixth match does not end at 1130")
		if i == 26:
			twenty_seventh_bottom = bottom
			_check(bottom > twenty_sixth_bottom, "the twenty-seventh match is not below the twenty-sixth match")
			_check(is_equal_approx(bottom, 1153.0), "the twenty-seventh match does not end at 1153")
		if i == 27:
			_check(bottom > twenty_seventh_bottom, "the twenty-eighth match is not below the twenty-seventh match")
			_check(is_equal_approx(bottom, 1176.0), "the twenty-eighth match does not end at 1176")
			_check(not line.contains("bye"), "the twenty-eighth match is a bye line")
		index += line.length() + 1


func _test_game_flow_fifty_six() -> void:
	print("TEST fifty-six-club office")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(str(game.week_label.text) == "Week 1 of 110", "office does not open on a one-hundred-ten-week series")
	_check(str(game.fixture_title.text) == Sport.TWELFTH_CLUB, "week 1 opponent was not Pellfen Terns")
	_check(str(game.record_label.text).contains("You bat second."), "week 1 did not give Lumen Reedmice home")
	_check(str(game.shape_label.text).contains("twenty-eight matches"), "the office does not say there are twenty-eight matches")
	_check(not str(game.shape_label.text).contains("twenty-seven matches"), "the office still says twenty-seven matches")
	_check(str(game.shape_label.text).contains("no bye"), "the office does not say there is no bye")
	_check(str(game.shape_label.text).contains("zero byes"), "the office does not say every club has zero byes")
	_check(not str(game.shape_label.text).contains("one bye"), "the office still says there is one bye")
	_check(not str(game.shape_label.text).contains("two byes"), "the office still says two byes")
	_check(str(game.rule_label.text).contains("by 56"), "the office does not divide the seed by 56")
	_check(not str(game.rule_label.text).contains("by 55"), "the office still divides the seed by 55")
	_check(str(game.rule_label.text).contains("Sitchfen Fulmars"), "the office omits Sitchfen Fulmars")
	_check(str(game.rule_label.text).contains("Sikefen Petrels"), "the office omits Sikefen Petrels")
	_check(str(game.rule_label.text).contains("3rd through 56th"), "the office still ends the miss at 55th")
	_check(not str(game.rule_label.text).contains("55th"), "the office still ends the miss at 55th")
	_check(str(game.rule_label.text).contains("week 110"), "the office final does not follow week 110")
	_check(str(game.help_label.text).contains("twenty-eight matches"), "the office help does not say twenty-eight matches")
	_check(str(game.help_label.text).contains("no bye"), "the office help does not say there is no bye")
	_check(str(game.help_label.text).contains("other twenty-seven matches"), "the office help does not count the other twenty-seven matches")
	_check(str(game.help_label.text).contains("One hundred ten weeks means one hundred ten drills"), "the office does not count one hundred ten drills")
	_check(not str(game.help_label.text).contains("one bye"), "the office help still says there is one bye")
	_check(not str(game.help_label.text).contains("no match to watch"), "the office help still says there is no match to watch")
	var schedule := str(game.schedule_label.text)
	_check(schedule.contains("Lumen Reedmice vs Pellfen Terns"), "week 1 does not list Lumen Reedmice against Pellfen Terns")
	_check(schedule.contains("Lockfen Snipes vs Sitchfen Fulmars"), "week 1 does not list Lockfen Snipes against Sitchfen Fulmars")
	_check(schedule.contains("Quaywharf Godwits vs Sikefen Petrels"), "week 1 does not list Quaywharf Godwits against Sikefen Petrels")
	_check(schedule.contains("Tidewharf Whimbrels vs Sykefen Shearwaters"), "week 1 does not list Tidewharf Whimbrels against Sykefen Shearwaters")
	_check(schedule.contains("Marshfen Redshanks vs Dykefen Pratincoles"), "week 1 does not list the twenty-fifth match")
	_check(schedule.contains("Mossfen Greenshanks vs Sedgefen Dotterels"), "week 1 does not list the twenty-sixth match")
	_check(schedule.contains("Bogfen Yellowlegs vs Mirefen Lapwings"), "week 1 does not list the twenty-seventh match")
	_check(schedule.contains("Heathfen Tattlers vs Slackfen Oystercatchers"), "week 1 does not list the twenty-eighth match")
	_check(_count_outcome_token(schedule, " bye") == 0, "the schedule still lists a bye")
	_check(_count_outcome_token(schedule, " vs ") == Sport.SERIES_WEEKS * Sport.MATCHES_PER_WEEK, "the schedule does not list twenty-eight matches a week")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_SIXTH_CLUB), "the table omits Sitchfen Fulmars")
	_check(str(game.standings_label.text).contains(Sport.FIFTY_FIFTH_CLUB), "the table omits Sikefen Petrels")
	_check_fifty_six_rows(game)
	game.skip_button.pressed.emit()
	_check(game.phase == "result", "week 1 skip did not reach the result")
	_check(game.watch_log.size() == Sport.PAS_PER_MATCH, "week 1 did not watch the match")
	_check(not str(game.result_label.text).begins_with("Bye."), "week 1 result is a bye")
	_check(_count_outcome_token(str(game.result_label.text), "Other match:") == 27, "week 1 did not show the other twenty-seven matches")
	_check(str(game.result_label.text).contains("Sitchfen Fulmars"), "week 1 did not show Sitchfen Fulmars")
	_check(str(game.result_label.text).contains("Sikefen Petrels"), "week 1 did not show Sikefen Petrels")
	game.queue_free()
	await process_frame
