/// FUNCTIONS

function get_date_from_debut_name(name)
{
	switch (name)
	{
		case "The Desolate Room": return 2007;
		case "DOOFAS": return 1994;
		case "There Is No Pause Button!!": return 2013; // this SHOULD be around 2014.0318 but vanilla has it wrong according to the sources i can find
		case "Chipper & Sons Lumber Co.": return 2013.1215;
		case "Five Nights at Freddy's": return 2014.0808;
		case "Five Nights at Freddy's 2": return 2014.1110;
		case "Five Nights at Freddy's 3": return 2015.0302;
		case "Five Nights at Freddy's 4": return 2015.0723;
		case "Five Nights at Freddy's 4 - Halloween Edition": return 2015.1031;
		case "Five Nights at Candy's": return 2015.0718;
		case "Five Nights at Freddy's: The Silver Eyes": return 2015.1217;
		case "FNAF World: Halloween Edition": return 2015.1028;
		case "The Joy of Creation: Classic": return 2015.1130;
		case "FNAF World": return 2016.0121;
		case "FNAF World - Update 2": return 2016.0516;
		case "Five Nights at Freddy's: Sister Location": return 2016.1007;
		case "Five Nights at Freddy's: Sister Location - Custom Night": return 2016.1201;
		case "Popgoes": return 2016.0626; // technically popgoes arcade came out first but whatever
		case "Freddy Fazbear's Pizzeria Simulator": return 2017.1204;
		case "Five Nights at Freddy's: The Twisted Ones": return 2017.0627;
		case "Five Nights at Freddy's: Help Wanted": return 2019.0528;
		case "Five Nights at Freddy's: Help Wanted - Curse of Dreadbear": return 2019.1023;
		case "Freddy in Space 2": return 2019.1203;
		case "Five Nights at Freddy's AR: Special Delivery": return 2019.1125;
		case "Five Nights at Frickbear's": return 2019; // 2020.0218 HOW DO YOU GET THIS ONE WRONG
		case "The Walten Files - Company Introductory Tape": return 2020.0426;
		case "Five Nights at Freddy's: Security Breach": return 2021.1216;
		case "Five Nights at Freddy's: Security Breach - RUIN": return 2023.0725;
		case "Five Nights at Freddy's Interactive Novel #3: Escape the Pizzaplex": return 2025.0401;
		case "Five Nights at Freddy's: Tales from the Pizzaplex #1: Lally's Game": return 2022.0719;
		case "POPGOES Arcade: POPGOES and The Machinist": return 2022.0701;
		case "Five Nights at Frickbear's 2": return 2022.0222;
		case "Five Nights at Freddy's (Film)": return 2023.1026;
		case "Five Nights at Freddy's: Help Wanted 2": return 2023.1214;
		case "Five Nights at Freddy's: Secret of the Mimic": return 2025.0613;
		case "Five Nights at Frickbear's 3": return 2026.0313;
		case "Five Nights at Freddy's Interactive Novel #0: VIP": return 2024.0803;
		case "Five Nights at Freddy's: Tales from the Pizzaplex 4: Submechanophobia": return 2022.1227;
		case "Playtime With Percy": return 2023.0804;
		case "Freddy or Not": return infinity;
	}
	if (string_starts_with(name, "Fazbear Frights #1:"))
		return 2019.1226;
	if (string_starts_with(name, "Fazbear Frights #8"))
		return 2021.0504;
	if (string_starts_with(name, "Fazbear Frights #12"))
		return 2022.0419;

	return undefined;
}

function get_species_lists()
{
    var ret = {
        MetaOrder : [
            "Bear", "Rabbit", "Chicken", "Bird", "Fox", "Wolf", "Dog", "Beaver", "Hippo", "Pig", "Elephant", "Tiger", "Cat", "Weasel", "Mole", "Alligator",
            "Crocodile", "Dinosaur", "Reptile", "Frog", "Amphibian", "Shark", "Fish", "Robot", "Object", "Endoskeleton", "BB", "Marionette", "Clown",
            "Humanoid", "CelestialBody", "MusicMan", "Alien", "HigherBeing", "Other", "Human"
        ],
        Bear : [
            "c_FB3_freddy", "c_FB3_withered_freddy", "c_FB3_toy_freddy", "c_FB3_nightmare_freddy", "c_4LD_rockstar_freddy", "c_4LD_glamrock_freddy", "c_4LD_ignited_freddy",
            "c_FB3_funtime_freddy", "c_4LD_yenndo", "c_FB3_helpy", "c_FB3_molten_freddy", "c_FB3_dreadbear", "c_4LD_freddy_frostbear", "c_FB3_golden_freddy",
            "c_FB3_nightmare_fredbear", "c_FB3_psychic_friend_fredbear", "c_FB3_psycho_foe_fredbear", "c_FB3_shadow_freddy", "c_FB3_nightmare", "c_FB3_lefty", "c_4LD_carnie",
            "c_4LD_nedd_bear", "c_4LD_archie"
        ],
        Rabbit : [
            "c_FB3_bonnie", "c_FB3_withered_bonnie", "c_FB3_toy_bonnie", "c_FB3_nightmare_bonnie", "c_4LD_jackobonnie", "c_4LD_rockstar_bonnie", "c_FB3_springtrap",
            "c_FB3_plushtrap", "c_4LD_scraptrap", "c_FB3_malhare", "c_4LD_springbonnie", "c_FB3_salvage", "c_4LD_mxes", "c_FB3_rwqfsfasxc", "c_4LD_bonnet", "c_FB3_vanny", "c_4LD_bon"
        ],
        Chicken : [
            "c_FB3_chica", "c_FB3_withered_chica", "c_FB3_toy_chica", "c_FB3_nightmare_chica", "c_4LD_jackochica", "c_4LD_rockstar_chica", "c_FB3_funtime_chica",
            "c_4LD_glamrock_chica", "c_4LD_ralph", "c_4LD_tipsy_bird"
        ],
        Bird : [ "c_FB3_rodney" ],
        Fox : [
            "c_FB3_foxy", "c_FB3_withered_foxy", "c_FB3_nightmare_foxy", "c_4LD_rockstar_foxy", "c_4LD_grimm_foxy", "c_4LD_foxyexe", "c_FB3_mangle", "c_4LD_nightmare_mangle",
            "c_FB3_funtime_foxy", "c_FB3_lolbit"
        ],
        Wolf : [ "c_FB3_twisted_wolf", "c_4LD_roxanne_wolf" ],
        Dog : [ "c_4LD_captain_cobalt", "c_FB3_sparky", "c_4LD_sally_poodle" ],
        Beaver : [ "c_FB3_chipper", "c_4LD_el_chip" ],
        Hippo : [ "c_FB3_mr_hippo" ],
        Pig : [ "c_4LD_pigpatch", "c_4LD_very_informative_pig" ],
        Elephant : [ "c_4LD_orville" ],
        Tiger : [ "c_4LD_white_tiger" ],
        Cat : [ "c_FB3_candy" ],
        Weasel : [ "c_FB3_popgoes" ],
        Mole : [ "c_4LD_morse_the_mole" ],
        Alligator : [ "c_4LD_montgomery_gator" ],
        Crocodile : [ "c_4LD_old_man_consequences" ],
        Dinosaur : [ "c_4LD_doofas" ],
        Reptile : [],
        Frog : [ "c_4LD_happy_frog" ],
        Amphibian : [],
        Shark : [ "c_FB3_felix" ],
        Fish : [],
        Robot : [ "c_4LD_security", "c_FB3_upgrade_cadet", "c_FB3_lolzhax", "c_4LD_strings" ],
        Object : [ "c_4LD_trash_gang", "c_4LD_mr_hugs", "c_FB3_coffee", "c_FB3_phone_guys", "c_FB3_the_fan", "c_4LD_chicas_magic_rainbow" ],
        Endoskeleton : [ "c_FB3_endoskeleton", "c_4LD_endoplush", "c_4LD_the_mimic", "c_FB3_mendo", "c_FB3_endo_chaser" ],
        BB : [ "c_FB3_bb", "c_FB3_jj", "c_FB3_nightmare_bb", "c_4LD_deedee", "c_4LD_browboy" ],
        Marionette : [ "c_FB3_marionette", "c_FB3_nightmarionne" ],
        Clown : [ "c_FB3_circus_baby", "c_FB3_scrap_baby", "c_4LD_eleanor", "c_4LD_jackie", "c_4LD_ennard" ],
        Humanoid : [ "c_FB3_ballora", "c_4LD_electrobab", "c_4LD_nurse_dollie", "c_4LD_the_reagent", "c_4LD_blank" ],
        CelestialBody : [ "c_4LD_sun_moon", "c_4LD_sleepy_moon" ],
        MusicMan : [ "c_FB3_music_man", "c_4LD_dj_music_man", "c_4LD_big_top" ],
        Alien : [ "c_4LD_the_bobbiedots" ],
        HigherBeing : [ "c_FB3_animdude", "c_4LD_the_angel" ],
        Other : [ "c_FB3_the_phantoms", "c_4LD_vlad_clara", "c_4LD_phony_boss" ],
        Human : [
            "c_4LD_fazent_representative", "c_FB3_the_missing_children", "c_FB3_charlie_emily", "c_FB3_jeremy_fitzgerald", "c_FB3_mike_schmidt", "c_FB3_vanessa_shelley",
            "c_FB3_fritz_smith", "c_FB3_michael_afton", "c_4LD_vannabelle_dewlap", "c_4LD_clark_fixy", "c_4LD_fredsweeper_frank", "c_FB3_the_boss", "c_4LD_billy_mcdudesman",
            "c_4LD_henry_emily", "c_4LD_william_afton", "c_4LD_edwin_murray", "c_4LD_fiona_murray", "c_4LD_elizabeth_afton", "c_4LD_cassie", "c_4LD_hudson_foster", "c_4LD_mary_schmidt"
        ],
        Unknown : []
    }

    for (var mod_i = 0; mod_i < array_length(DataLib.Mods); mod_i++)
    {
        var _mod = DataLib.Mods[mod_i]
        if (array_contains(["FB3", "4LD"], _mod.Key) || !struct_exists(_mod, "C"))
            continue;
        
        for (var char_i = 0; char_i < array_length(_mod.C); char_i++)
        {
            var _char = _mod.C[char_i]
            if (is_undefined(_char))
                continue;

            if (struct_exists(_char, "Species"))
            {
                var effective_species = string_letters(_char.Species)
                if (!array_contains(ret.MetaOrder, effective_species))
                {
                    if (effective_species != "Unknown")
                        array_push(ret.MetaOrder, effective_species)
                    struct_set(ret, effective_species, [ _char.Key ])
                }
                else
                    array_push(struct_get(ret, effective_species), _char.Key)
            }
            else
                array_push(ret.Unknown, _char.Key)
        }
    }
    array_push(ret.MetaOrder, "Unknown")

    var context = { Lists : ret }
    run_hook("SpeciesLists", context)

    return ret
}

function debut_is_official_game(debut)
{
	if (is_struct(debut))
		debut = debut.Name;
	
	var official_games = [
		"Five Nights at Freddy's",
		"Five Nights at Freddy's 2",
		"Five Nights at Freddy's 3",
		"Five Nights at Freddy's 4",
		"Five Nights at Freddy's 4 - Halloween Edition",
		"FNAF World: Halloween Edition",
		"FNAF World",
		"FNAF World - Update 2",
		"Five Nights at Freddy's: Sister Location",
		"Five Nights at Freddy's: Sister Location - Custom Night",
		"Freddy Fazbear's Pizzeria Simulator",
		"Five Nights at Freddy's: Help Wanted",
		"Five Nights at Freddy's: Help Wanted - Curse of Dreadbear",
		"Freddy in Space 2",
		"Five Nights at Freddy's AR: Special Delivery",
		"Five Nights at Freddy's: Security Breach",
		"Five Nights at Freddy's: Security Breach - RUIN",
		"Five Nights at Freddy's: Help Wanted 2",
		"Five Nights at Freddy's: Secret of the Mimic"
	]

	return array_contains(official_games, debut)
}

function debut_is_official_book(debut)
{
	if (is_struct(debut))
		debut = debut.Name;

	var official_books = [
		"Five Nights at Freddy's: The Silver Eyes",
		"Five Nights at Freddy's: The Twisted Ones",
		"Five Nights at Freddy's Interactive Novel #3: Escape the Pizzaplex",
		"Five Nights at Freddy's: Tales from the Pizzaplex #1: Lally's Game",
		"Five Nights at Freddy's Interactive Novel #0: VIP",
		"Five Nights at Freddy's: Tales from the Pizzaplex 4: Submechanophobia",
		"Fazbear Frights #1: Into the Pit",
		"Fazbear Frights #1: Into the Pit - To Be Beautiful",
		"Fazbear Frights #8: Gumdrop Angel - What We Found",
		"Fazbear Frights #12: Felix the Shark - Felix the Shark"
	]

	return array_contains(official_books, debut)
}

function debut_is_scott_game(debut)
{
	if (is_struct(debut))
		debut = debut.Name;

	var games = [
		"The Desolate Room",
		"DOOFAS",
		"There Is No Pause Button!!",
		"Chipper & Sons Lumber Co."
	]

	return array_contains(games, debut)
}

function debut_is_fanverse(debut)
{
	if (is_struct(debut))
		debut = debut.Name;

	var fanverse = [
		"Five Nights at Candy's",
		"The Joy of Creation: Classic",
		"Popgoes",
		"POPGOES Arcade: POPGOES and The Machinist",
		"Freddy or Not"
	]

	return array_contains(fanverse, debut)
}

function test_debut_tags(current, next, tag)
{
	var current_tag = has_tag(current, tag)
	var next_tag = has_tag(next, tag)

	if (current_tag ^^ next_tag)
	{
		if (current_tag)
			return -1
		return 1
	}
	return 0
}

function sort_by_defined_array(current, next, sort_order_array)
{
    for (var i = 0; i < array_length(sort_order_array); i++)
    {
        if (current.Key == sort_order_array[i])
            return -1;
        if (next.Key == sort_order_array[i])
            return 1;
    }
    return 0;
}

function sort_xor_test(current, next, eval, invert = false, if_both = undefined)
{
    var current_test = eval(current)
    var next_test = eval(next)
    var ret = invert ? 1 : -1
    if (current_test ^^ next_test)
    {
        if (current_test)
            return ret
        return -ret
    }
    if (current_test && !is_undefined(if_both))
        return if_both(current, next)
    return 0
}

function game_specific_sort(current, next, game, sort_type)
{
    // probably a good idea to put modded characters after vanilla characters
    var tests = [[current, next, function(n) { return n.Mod == "FB3" || n.Mod == "4LD" }]]

    switch (game)
    {
        case "Five Nights at Freddy's":
            array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_the_missing_children" }])
            if (sort_type == "By Debut Date")
            {
                array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_mike_schmidt" }])
                array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_the_fan" }])
                array_push(tests, [next, current, function(n) { return n.Key == "c_4LD_ralph" }])
                array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_phone_guys" }])
            }
            else
                array_push(tests, [next, current, function(n) { return n.Type == "Other" }])
            break;
        case "Five Nights at Freddy's 2":
            var withered_test = function(n) { return string_starts_with(n.Key, "c_FB3_withered") }
            var toy_test = function(n) { return string_starts_with(n.Key, "c_FB3_toy") || n.Key == "c_FB3_mangle" }
            var test_order;

            if (sort_type == "By Debut Date")
                test_order = [toy_test, withered_test]
            else
                test_order = [withered_test, toy_test]
            
            array_push(tests, [current, next, test_order[0]])
            if (sort_type == "By Debut Date")
                array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_bb" }])
            array_push(tests, [current, next, test_order[1]])
            array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_marionette" }])
            if (sort_type == "By Debut Date")
                array_push(tests, [next, current, function(n) { return n.Key == "c_4LD_william_afton" }])
            array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_charlie_emily" }])
            break;
        case "Five Nights at Freddy's 4":
            array_push(tests, [current, next, function(n) { return array_contains(["c_FB3_nightmare_freddy", "c_FB3_nightmare_bonnie", "c_FB3_nightmare_chica", "c_FB3_nightmare_foxy"], n.Key) }])
            break;
        case "Five Nights at Freddy's 4 - Halloween Edition":
            array_push(tests, [current, next, function(n) { return n.Mod == "4LD" }])
            break;
        case "Five Nights at Frickbear's":
            if (sort_type != "Default")
                array_push(tests, [current, next, function(n) { return n.Key == "c_4LD_billy_mcdudesman" }])
        case "Five Nights at Freddy's: Security Breach":
            if (sort_type == "By Debut Date")
                array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_vanny" }])
            else if (sort_type == "By Game")
                array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_vanny" }])
            break;
        case "Five Nights at Frickbear's 3":
            if (sort_type == "By Debut Date")
                array_push(tests, [next, current, function(n) { return n.Key == "c_4LD_vannabelle_dewlap" }])
            break;
    }

    for (var i = 0; i < array_length(tests); i++)
    {
        var test = sort_xor_test(tests[i][0], tests[i][1], tests[i][2])
        if (test != 0)
            return test;
    }

    switch (game)
    {
        case "Five Nights at Freddy's 3":
        case "Five Nights at Freddy's AR: Special Delivery":
        case "Five Nights at Freddy's: Security Breach - RUIN":
            if (sort_type == "By Debut Date")
                return sign(next.ID - current.ID);
            break;
        case "FNAF World":
            if (sort_type != "Default")
            {
                // drives me up a wall that i have to do it like this
                var order = ["c_FB3_lolbit", "c_FB3_mendo", "c_4LD_endoplush", "c_4LD_old_man_consequences", "c_4LD_the_angel"];
                var insert_remaining;
                switch (sort_type)
                {
                    case "By Game": insert_remaining = [0, -1]; break;
                    case "By Debut Date": insert_remaining = [2, 4]; break;
                }
                array_insert(order, insert_remaining[0], "c_4LD_deedee")
                array_insert(order, insert_remaining[1], "c_4LD_browboy")
                return sort_by_defined_array(current, next, order)
            }
        case "FNAF World - Update 2":
            return sign(next.ID - current.ID);
            break;
        case "Five Nights at Freddy's: Sister Location":
            // idk why yenndo gets put at the end but he does
            if (current.Key == "c_4LD_yenndo")
                return 1;
            if (next.Key == "c_4LD_yenndo")
                return -1;
            break;
        case "Freddy Fazbear's Pizzeria Simulator": // i think we're gonna have to hardcode this guy, steven
            var order = [
                "c_FB3_helpy", "c_FB3_molten_freddy", "c_4LD_scraptrap", "c_FB3_scrap_baby", "c_FB3_lefty", "c_4LD_trash_gang", "c_4LD_mr_hugs",
                "c_4LD_happy_frog", "c_FB3_mr_hippo", "c_4LD_pigpatch", "c_4LD_nedd_bear", "c_4LD_orville", "c_FB3_music_man",
                "c_4LD_el_chip", "c_FB3_funtime_chica", "c_FB3_upgrade_cadet", "c_FB3_henry_emily"
            ]
            array_insert(order, sort_type == "By Debut Date" ? 12 : 7, "c_4LD_rockstar_freddy", "c_4LD_rockstar_bonnie", "c_4LD_rockstar_chica", "c_4LD_rockstar_foxy")
            return sort_by_defined_array(current, next, order)
            break;
        case "Five Nights at Freddy's: Secret of the Mimic":
            if (sort_type != "Default")
            {
                if (current.Key == "c_4LD_nurse_dollie" && next.ID >= DataLib.Data.c_4LD_white_tiger.ID)
                    return -1
                if (next.Key == "c_4LD_nurse_dollie" && current.ID >= DataLib.Data.c_4LD_white_tiger.ID)
                    return 1
            }
            break;
    }
    return 0;
}

function default_sort(current, next) {
	// always put fan and angel at the end
	if (current.Key == "c_4LD_the_angel")
		return 1
	if (next.Key == "c_4LD_the_angel")
		return -1
	if (current.Key == "c_FB3_the_fan")
		return 1
	if (next.Key == "c_FB3_the_fan")
		return -1

    var test;
	
    var orig_guards = ["c_FB3_jeremy_fitzgerald", "c_FB3_fritz_smith", "c_FB3_mike_schmidt", "c_FB3_vanessa_shelley"]
	// sort by character type
	if (current.Type != next.Type)
	{
		// animatronic threats go first
		if (current.Type == "Animatronic")
			return -1
		if (next.Type == "Animatronic")
			return 1
		
		// bosses
		if (current.Type == "Boss")
			return -1
		if (next.Type == "Boss")
			return 1
		
		// jumpscarers
		if (current.Type == "Jumpscarer")
			return -1
		if (next.Type == "Jumpscarer")
			return 1

        // shops
		if (current.Type == "Shop")
			return -1
		if (next.Type == "Shop")
			return 1

		// npcs are next, except vanny for some reason
		if (current.Type == "Other")
        {
            if (current.Key == "c_FB3_vanny" && array_contains(orig_guards, next.Key))
                return 1
            return -1
        }
		if (next.Type == "Other")
        {
            if (next.Key == "c_FB3_vanny" && array_contains(orig_guards, current.Key))
                return -1
            return 1
        }

		if (current.Type == "Guard")
			return -1
		if (next.Type == "Guard")
			return 1
	}

    var tests = []

	if (current.Type == "Animatronic")
	{
		var debut_tags = ["FromOfficialGame", "FromOfficialBook", "FromOfficialMovie", "FromScottGames", "FanverseAffiliated"]
		for (var i = 0; i < array_length(debut_tags); i++)
		{
			var result = test_debut_tags(current, next, debut_tags[i])
			if (result != 0)
				return result;
		}
	}

    if (current.Type == "Guard")
        array_push(tests, [current, next, function(n) { return array_contains(["c_FB3_jeremy_fitzgerald", "c_FB3_fritz_smith", "c_FB3_mike_schmidt", "c_FB3_vanessa_shelley"], n.Key)}])

    // give some animatronics "effective debuts" to sort them properly
    var effective_debuts = [current.Debut, next.Debut]
    var n = [current, next]
    for (var i = 0; i <= 1; i++)
    {
        if (effective_debuts[i].Name == "FNAF World: Halloween Edition")
            effective_debuts[i] = { Name : "FNAF World: Halloween Edition", Year : 2015.1101 }
        else if (effective_debuts[i].Name == "Freddy in Space 2")
            effective_debuts[i] = { Name : "Freddy in Space 2", Year : 2019.1124 }
        else if (n[i].Key == "c_4LD_the_mimic")
            effective_debuts[i] = { Name : "Five Nights at Freddy's: Secret of the Mimic", Year : 2025.0613 }
        else if (n[i].Key == "c_4LD_ralph")
            effective_debuts[i] = { Name : "Five Nights at Freddy's Interactive Novel #1: The Week Before", Year : 2024.0806 } // 2024.0903 date should be this but for some reason ralph goes before spring bonnie
        else if (n[i].Key == "c_4LD_springbonnie")
            effective_debuts[i] = { Name : "Five Nights at Freddy's: Into the Pit", Year : 2024.0807 }
    }

    switch (current.Type)
    {
        case "Animatronic":
            var date_dif = sign(effective_debuts[0].Year - effective_debuts[1].Year)
            if (date_dif != 0)
                return date_dif

            if (effective_debuts[0].Name < effective_debuts[1].Name)
                return -1
            if (effective_debuts[0].Name > effective_debuts[1].Name)
                return 1

            var game_spec = game_specific_sort(current, next, effective_debuts[0].Name, "Default")
            if (game_spec != 0)
                return game_spec
            break;
        case "Boss":
            array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_salvage" }])
            array_push(tests, [current, next, function(n) { return string_starts_with(n.Key, "c_FB3_nightmare") }])
            break;
        case "Jumpscarer":
            array_push(tests, [next, current, function(n) { return n.Key == "c_FB3_endo_chaser" }])
            break;
        case "Shop":
            array_push(tests, [current, next, function(n) { return n.Mod == "FB3" }, function(n, m) {return sign(n.ID - m.ID)}])
            array_push(tests, [effective_debuts[0], effective_debuts[1], function(n) { return n.Name == "Freddy Fazbear's Pizzeria Simulator" }, function(n, m) {return sign(n.Year - m.Year)}])
            break;
        case "Other":
            array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_phone_guys" }])
            break;
        case "Guard":
            array_push(tests, [current, next, function(n) { return n.Key == "c_4LD_vannabelle_dewlap" }])
            array_push(tests, [current, next, function(n) { return n.Key == "c_FB3_michael_afton" }])
            array_push(tests, [effective_debuts[0], effective_debuts[1], function(n) {return string_starts_with(n.Name, "Five Nights at Frickbear's")}, function(n, m) {return sign(n.Year - m.Year)}])
            break;
    }

    for (var i = 0; i < array_length(tests); i++)
    {   
        if (array_length(tests[i]) < 4)
            array_push(tests[i], undefined)
        var test = sort_xor_test(tests[i][0], tests[i][1], tests[i][2], false, tests[i][3])
        if (test != 0)
            return test;
    }

    switch (current.Type)
    {
        case "Shop":
            var order = [
                "c_4LD_nurse_dollie", "c_4LD_tipsy_bird", "c_4LD_browboy", "c_4LD_the_bobbiedots", "c_4LD_morse_the_mole", "c_4LD_the_bobbiedots",
                "c_4LD_carnie", "c_4LD_fazent_representative", "c_4LD_eleanor"
            ]
            test = sort_by_defined_array(current, next, order)
            if (test != 0)
                return test
            break;
        case "Guard":
            if (current.Key == "c_4LD_hudson_foster" && next.ID >= DataLib.Data.c_4LD_elizabeth_afton.ID)
                return -1
            if (next.Key == "c_4LD_hudson_foster" && current.ID >= DataLib.Data.c_4LD_elizabeth_afton.ID)
                return 1
            break;
    }

	return sign(current.ID - next.ID)
}

function by_game_sort(current, next) {
    // give some animatronics "effective debuts" to sort them properly
    var effective_debuts = [current.Debut, next.Debut]
    var n = [current, next]
    var murrays = ["c_4LD_the_mimic", "c_4LD_edwin_murray", "c_4LD_fiona_murray"]
    for (var i = 0; i <= 1; i++)
    {
        if (array_contains(murrays, n[i].Key))
            effective_debuts[i] = { Name : "Five Nights at Freddy's: Secret of the Mimic", Year : 2025.0613 }
        else if (effective_debuts[i].Name == "FNAF World: Halloween Edition")
            effective_debuts[i] = { Name : "FNAF World: Halloween Edition", Year : 2015.1101 }
        else if (n[i].Key == "c_4LD_henry_emily")
            effective_debuts[i] = { Name : "Freddy Fazbear's Pizzeria Simulator", Year: 2017.1204 }
    }

    var tests = []
    
    array_push(tests, [current, next, 
        function(n) {return has_tag(n, "FromOfficialGame") || n.Key == "c_4LD_ralph"},
        function(n, m) {return sort_xor_test(n, m, function(c) { return array_contains(["Five Nights at Freddy's AR: Special Delivery", "Freddy in Space 2"], c.Debut.Name) }, true)}
    ])
    
    array_push(tests, [current, next, function(n) {return has_tag(n, "FromOfficialBook") && n.Key != "c_4LD_ralph"}])
    array_push(tests, [current, next, function(n) {return has_tag(n, "FromScottGames")}])
    array_push(tests, [current, next, function(n) {return has_tag(n, "FanverseAffiliated")}])
    array_push(tests, [current, next, function(n) {return has_tag(n, "FromOfficialMovie")}])
    array_push(tests, [next, current, function(n) {return string_starts_with(n.Debut.Name, "Five Nights at Frickbear's")}, function(n, c) {
        if (c.Debut.Name == n.Debut.Name && c.Type != n.Type)
        {
            if (c.Type == "Shop")
                return -1
            if (n.Type == "Shop")
                return 1
            
            if (c.Type == "Guard")
                return -1
            if (n.Type == "Guard")
                return 1
            
            if (c.Type == "Boss")
                return -1
            if (n.Type == "Boss")
                return 1

            if (c.Type == "Animatronic")
                return -1
            if (n.Type == "Animatronic")
                return 1
        }
        return 0
    }])

    for (var i = 0; i < array_length(tests); i++)
    {   
        if (array_length(tests[i]) < 4)
            array_push(tests[i], undefined)
        var test = sort_xor_test(tests[i][0], tests[i][1], tests[i][2], false, tests[i][3])
        if (test != 0)
            return test;
    }

    var date_dif = sign(effective_debuts[0].Year - effective_debuts[1].Year)
    if (date_dif != 0)
        return date_dif

    if (effective_debuts[0].Name < effective_debuts[1].Name)
        return -1
    if (effective_debuts[0].Name > effective_debuts[1].Name)
        return 1

    
    var game_spec = game_specific_sort(current, next, effective_debuts[0].Name, "By Game")

    if (game_spec != 0)
        return game_spec
    
    return sign(current.ID - next.ID)
}

function by_location_sort(current, next)
{
    // i dont think theres any other way rn than to just list each location's stuff
    var locations = [
        ["c_FB3_freddy", "c_FB3_bonnie", "c_FB3_chica", "c_FB3_foxy", "c_FB3_marionette", "c_FB3_bb"],
        ["c_FB3_withered_freddy", "c_FB3_withered_bonnie", "c_FB3_withered_chica", "c_FB3_withered_foxy", "c_FB3_golden_freddy", "c_FB3_endoskeleton", "c_FB3_springtrap"],
        ["c_FB3_toy_freddy", "c_FB3_toy_bonnie", "c_FB3_toy_chica", "c_FB3_mangle", "c_FB3_rwqfsfasxc", "c_FB3_jj", "c_FB3_lefty"],
        ["c_FB3_shadow_freddy", "c_FB3_the_phantoms", "c_FB3_helpy", "c_FB3_mr_hippo", "c_FB3_music_man", "c_FB3_scrap_baby", "c_FB3_malhare"],
        ["c_FB3_plushtrap", "c_FB3_nightmare_fredbear", "c_FB3_dreadbear", "c_FB3_twisted_wolf", "c_FB3_nightmare_bb", "c_FB3_nightmarionne", "c_FB3_molten_freddy"],
        ["c_FB3_circus_baby", "c_FB3_ballora", "c_FB3_funtime_freddy", "c_FB3_funtime_foxy", "c_FB3_lolbit", "c_FB3_lolzhax"],
        ["c_FB3_coffee", "c_FB3_chipper", "c_FB3_animdude", "c_FB3_candy", "c_FB3_popgoes", "c_FB3_sparky", "c_FB3_rodney"]
    ]
    var evils = ["c_FB3_springtrap", "c_FB3_lefty", "c_FB3_scrap_baby", "c_FB3_molten_freddy"]

    var current_test, next_test;
    for (var loc_i = 0; loc_i < array_length(locations); loc_i++)
    {
        current_test = array_contains(locations[loc_i], current.Key)
        next_test = array_contains(locations[loc_i], next.Key)

        if (current_test ^^ next_test)
        {
            if (current_test)
                return -1;
            return 1
        }
        else if (current_test)
        {
            if (array_contains(evils, current.Key))
                return 1
            if (array_contains(evils, next.Key))
                return -1

            if (loc_i == 1)
            {
                var ends = ["c_FB3_golden_freddy", "c_FB3_endoskeleton"]
                current_test = array_contains(ends, current.Key)
                next_test = array_contains(ends, next.Key)

                if (current_test ^^ next_test)
                {
                    if (current_test)
                        return 1;
                    return -1
                }
            }
        }
    }

    current_test = current.Type == "Animatronic"
    next_test = next.Type == "Animatronic"
    if (current_test ^^ next_test)
    {
        if (current_test)
            return -1;
        return 1
    }

    return sign(current.ID - next.ID)
}

function by_date_sort(current, next)
{
    var effective_debuts = [current.Debut, next.Debut]
    var n = [current, next]
    for (var i = 0; i <= 1; i++)
    {
        if (n[i].Key == "c_FB3_endoskeleton")
            effective_debuts[i] = { Name : "Five Nights at Freddy's 2", Year: 2014.1110 }
        /*
        // this would replicate the vanilla bug where phony isnt sorted
        else if (n[i].Key == "c_4LD_phony_boss")
            effective_debuts[i] = { Name : "Five Nights at Frickbear's 3", Year: infinity }
        */
    }

    var date_dif = sign(effective_debuts[0].Year - effective_debuts[1].Year)
    if (date_dif != 0)
        return date_dif

    if (effective_debuts[0].Name < effective_debuts[1].Name)
        return -1
    if (effective_debuts[0].Name > effective_debuts[1].Name)
        return 1

    var game_spec = game_specific_sort(current, next, effective_debuts[0].Name, "By Debut Date")

    if (game_spec != 0)
        return game_spec
    
    return sign(current.ID - next.ID)
}

function by_species_sort(current, next)
{
    var current_species = struct_exists(current, "Species") ? current.Species : "Unknown";
    var next_species = struct_exists(next, "Species") ? next.Species : "Unknown";

    if (current_species == next_species)
    {
        var order = struct_get(DataLib.Species, current_species)
        return sort_by_defined_array(current, next, order)
    }
    else
    {
        var marionette_index = array_get_index(DataLib.Species.MetaOrder, "Marionette")
        for (var i = 0; i < array_length(DataLib.Species.MetaOrder); i++)
        {
            if (current.Key == "c_FB3_the_phantoms" && i > marionette_index)
                return -1;
            if (next.Key == "c_FB3_the_phantoms" && i > marionette_index)
                return 1;

            if (current_species == DataLib.Species.MetaOrder[i])
                return -1;
            if (next_species == DataLib.Species.MetaOrder[i])
                return 1;
        }
    }

    return sign(current.ID - next.ID)
}

function by_color_sort(current, next)
{
    var color_order = [ "Red", "Brown", "Orange", "Yellow", "Green", "Blue", "Purple", "Pink", "White", "Silver", "Black" ]
    var test;

    for (var i = 0; i < array_length(current.Colors) && i < array_length(next.Colors); i++)
    {
        var current_col = current.Colors[i]
        var next_col = next.Colors[i]

        test = sort_xor_test(current_col, next_col, function(n) { return n == "Unknown" }, true)
        if (test != 0)
            return test

        var current_col_ind = array_get_index(color_order, current_col)
        var next_col_ind = array_get_index(color_order, next_col)

        test = sort_xor_test(current_col_ind, next_col_ind, function(n) { return n == -1 }, true)
        if (test != 0)
            return test

        test = sign(current_col_ind - next_col_ind)
        if (test != 0)
            return test
    }

    test = sign(array_length(current.Colors) - array_length(next.Colors))
    if (test != 0)
        return test

    return sign(current.ID - next.ID)
}