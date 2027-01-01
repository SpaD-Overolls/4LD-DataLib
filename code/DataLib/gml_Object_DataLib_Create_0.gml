/// IMPORT
Version = 1;

persistent = 1;
alarm[0] = 1;

Data = {}; // EVERYTHING is stored here

ClassPrefixMap = {};
ConsoleCommandQueue = []; // used for delaying console commands if they require the game to be unpaused

Character = {};
VanillaCharacters = array_length(global.Descriptions);

Animatronic = {};
Shop =  {};
Guard = {};
Boss =  {};
Jumpscarer = {};
Other = {};

currently_registering = "FB3"; // not "var" because need to set/read via function
Ready = false;

Mod = {};
Mods = [];

event_user(0); // this is where all the functions are

// these are all references
Groups = {
	Animatronic: Animatronic,
	Shop:  Shop,
	Guard: Guard,
	Jumpscarer: Jumpscarer,
	Boss:  Boss,
	Other: Other
}

Arrays = {
	Shop:  array_create(30, undefined),
	Guard: array_create(30, undefined)
};

Hooks = {}
SignalListeners = {}

Species = get_species_lists()

ID = array_create(VanillaCharacters, undefined);

register_mod({ Key: "ADDON", Name: "Addons", Tile: sTile_Grike });
register_mod({ Key: "DL" , Name: "DataLib",  Tile: sTile_DataLib });
register_mod({ Key: "4LD", Name: "Four Layers Down", Tile: sTile_Ennard });
register_mod({ Key: "FB3", Name: "Five Nights at Frickbear's 3", Tile: sTile_Freddy, SignalListeners : {
	BeforeNightEndTransition : function(context) {
		global.output("mod signal")
	}
}});

// cache vanilla end of night killers and sp characters
var eonk = end_of_night_killers();
var has_sp = [6, 14, 17, 19, 31, 37, 39, 42, 41, 40, 52, 80, 81, 51, 59];

// register vanilla things
for (var i = 0; i < VanillaCharacters; i++)
{
	if (i >= array_length(global.Descriptions))
		break;
	
	if (global.Descriptions[i][0] == "UNKNOWN")
	{
		array_push(C, undefined);
		continue;
	}
	
	var data = get_animatronic_data(i);
	
	data.Name = global.Descriptions[i][0];
	data.Description = global.Descriptions[i][1];
	
	data.AnimID = i;
	
	data.Groups = [];
	if (array_contains(eonk, i))
		array_push(data.Groups, "EndOfNightKillers");
	
	data.Tags = [];
	if (array_contains(has_sp, i))
		array_push(data.Tags, "HasSP")
	
	if (i < array_length(global.UnlockedAnimatronics))
		data.Unlocked = global.UnlockedAnimatronics[i];
	
	data.Colors = get_animatronic_colors(i);
	data.Gender = get_animatronic_gender(i);
	data.Debut = get_animatronic_debut(i);
	data.Debut.Year = get_date_from_debut_name(data.Debut.Name)
	data.VA = get_animatronic_va(i);
	data.AnimatronicSet = get_animatronic_set(i);
	data.Scream = get_animatronic_scream(i, 0);
	
	data.Voicelines = voiceline_database(i);
	data.JumpscareCount = get_jumpscares_per_char(i);
	
	var tips = get_tips(i, -99);
	if (is_array(tips))
		data.Tips = tips;
	
	data.Type = "Other";
	
	if (i < 100)
	{
		data.Type = "Animatronic";
	}
	else if (i >= 120 && i <= 127)
	{
		data.Type = "Boss";
	}
	else if (i >= 159 && i <= 179)
	{
		data.Type = "Guard";
		data.GuardID = i - 159;
	}
	else if (i == 129 || i == 130)
	{
		data.Type = "Shop"
	}
	else if (i >= 131 && i <= 143)
	{
		data.Type = "Shop";
		data.Mod = "4LD";
		
		// THE IDS DONT LINE UP NICELY
		// I HATE IT HERE
		var shop_to_id = [131, 132, 133, 134, 142, 135, 139, 140, 138, 137, 136, 143, 141];
		
		var shop_sprite = [
			sShopkeep_RockstarFreddy,
			sShopkeep_RockstarBonnie,
			sShopkeep_RockstarChica,
			sShopkeep_RockstarFoxy,
			sShopkeep_Dollie,
			sShopkeep_Browboy,
			sShopkeep_Bobbiedots,
			sShopkeep_Carnie,
			sShopkeep_Eleanor,
			sShopkeep_Morse,
			sShopkeep_FazEntRep,
			sShopkeep_TipsyBird,
			sShopkeep_ElChip];
		var shop_palette = [];
		// copied from screendrawer_shop. im not paid enough to rearrange them
		shop_palette[0] = [16777215, 7756799, 12325290, 0];
		shop_palette[1] = [16777215, 16759614, 11737697, 0];
		shop_palette[2] = [16777215, 3918847, 3755990, 0];
		shop_palette[3] = [16777215, 8954879, 3159736, 0];
		shop_palette[5] = [16777215, 15579577, 7352655, 0];
		shop_palette[4] = [16777215, 14596152, 11427840, 0];
		shop_palette[6] = [16777215, 15579577, 14050148, 0];
		shop_palette[7] = [16777215, 9415591, 4282958, 0];
		shop_palette[9] = [16777215, 3578623, 18651, 0];
		shop_palette[10] = [16777215, 11250603, 4473924, 0];
		shop_palette[11] = [16777215, 9758975, 3159736, 0];
		shop_palette[8] = [16777215, 16745179, 11737697, 0];
		shop_palette[12] = [16777215, 1800426, 7352655, 0];
		
		data.ShopID = array_get_index(shop_to_id, i);
		data.ShopSprite = shop_sprite[data.ShopID];
		data.ShopPalette = shop_palette[data.ShopID];
	}
	else if (array_contains([118,119,154], i))
	{
		data.Type = "Jumpscarer";
	}
	
	// FB3/4LD split
	if ((i > 46 && i < 100) || array_contains([127, 201], i) || (i > 163 && i < 180))
		data.Mod = "4LD";
	
	if (i == 167) // The Boss
		data.Mod = "FB3";
	
	// stats have to be resolved after type because a guardID is needed
	data.Stats = {};
	var stats_to_port = ["DeathRecord", "SalvageRecord", "EndlessStickers", "EndlessGuardStickers"];
	for (var s = 0; s < array_length(stats_to_port); s++)
	{
		if (data.Name == "UNKNOWN")
			continue;
		
		var effective_id = i;
		var stat_name = stats_to_port[s];
		
		if (stats_to_port[s] == "EndlessGuardStickers")
		{
			stat_name = "EndlessStickers";
			if (struct_exists(data, "GuardID"))
				effective_id = data.GuardID;
			else
				continue;
		}
		else if (stat_name == "EndlessStickers" && struct_get_with_fallback(data, "GuardID", 999) < 30)
		{
			continue;
		}
		
		if (!variable_global_exists(stats_to_port[s]))
			continue;
		
		var globvar = variable_global_get(stats_to_port[s]);
		if (effective_id >= array_length(globvar))
			continue;
		
		struct_set(data.Stats, stat_name, globvar[effective_id]);
	}
	
	// in vanilla, all animatronics support skins
	if (data.Type == "Animatronic")
		array_push(data.Tags, "SupportsSkins");

	// data for default sorting
	if (debut_is_official_game(data.Debut))
	{
		if (data.Name == "Ralph") //the mimic and ralph are special ig
			array_push(data.Tags, "FromOfficialBook")
		else
			array_push(data.Tags, "FromOfficialGame")
	}
	else if (debut_is_official_book(data.Debut))
	{
		if (array_contains(["The Mimic", "Edwin Murray", "Fiona Murray", "Henry Emily"], data.Name))
			array_push(data.Tags, "FromOfficialGame")
		else
			array_push(data.Tags, "FromOfficialBook")
	}
	else if (data.Debut.Name == "Five Nights at Freddy's (Film)")
		array_push(data.Tags, "FromOfficialMovie")
	else if (debut_is_scott_game(data.Debut))
		array_push(data.Tags, "FromScottGames")
	else if (debut_is_fanverse(data.Debut))
		array_push(data.Tags, "FanverseAffiliated")
	
	register_character(data);

	for (var spec_i = 0; spec_i < array_length(Species.MetaOrder); spec_i++)
	{
		var spec_array = struct_get(Species, Species.MetaOrder[spec_i])
		if (array_contains(spec_array, data.Key))
		{
			data.Species = Species.MetaOrder[spec_i]
			break;
		}
	}
}

array_push(ID[14].Tags, "NonlethalWithLethalJumpscare");

// array-based screams
ID[27].Scream = [sfxJumpscareNormal, sfxJumpscareHigh];
ID[73].Scream = [sfxJumpscareOrville, sfxJumpscareSalvage];

// salvage's voicelines
ID[120].VoicelinesOnBoot = ID[120].Voicelines;
ID[120].Voicelines = function()
{
	var ReturnVal = DataLib.ID[120].VoicelinesOnBoot;
	
	if (global.ClearedEndings[3][3] > 0 && !array_contains(ReturnVal.Misc, voc_Salvage_Open3_Fritz))
	{
		array_insert(ReturnVal.Misc, 4, voc_Salvage_Open2_Fritz);
		array_insert(ReturnVal.Misc, 5, voc_Salvage_Open3_Fritz);
	}
	
	return ReturnVal;
};

// salvage's killable
ID[120].Killable = function(isUltraDeathcoin = false, forDeathcoinMenu = false)
{
	return forDeathcoinMenu && instance_exists(oSalvage)
};

// salvage's active
ID[120].IsActive = function()
{
    return instance_exists(oSalvage);
};

// the fan and the angle
array_push(Data.c_FB3_the_fan.Tags, "HideFromExtrasUntilUnlocked");
array_push(Data.c_4LD_the_angel.Tags, "HideFromExtrasUntilUnlocked");



// MINIGAMES

VanillaMinigameCount = array_length(global.HiScores);

for (var i = 0; i < VanillaMinigameCount; i++)
{
	var data = get_minigame_data(i);
	
	data.ID = i;
	
	if (i <= 10) // 10 == Scott's Slots
		data.Mod = "FB3";
	
	data.Unlocked = global.UnlockedMinigames[i];
	data.Groups = ["ShopMinigame"];
	data.Tags = [];
	
	if (timer_based_minigame(i))
		array_push(data.Tags, "TimerBased");
	
	var shop_data = get_shop_minigames(i);
	
	data.Price = shop_data.Price;
	data.Cartridge = shop_data.Name;
	
	data.DefaultHiScore = global.HiScores[i];
	
	register_minigame(data);
}



// CUSTOM NIGHT PRESETS

var chal_menu = instance_create_depth(0, 0, 16001, oCustomNight_ChallengeMenu) //create a dummy instance of the custom night menu to get data from

// preset categories
for (var category_i = 0; category_i < array_length(chal_menu.CategoryNames); category_i++)
{
	var category_data = { 
		Name : chal_menu.CategoryNames[category_i],
		ID : category_i,
		Mod : "4LD"
	}

	if (category_data.Name == "Standard Presets" || category_data.Name == "Special Presets")
		category_data.Tags = ["ShowsCompletionCount", "CountsTowardCompletion"]


	register_preset_category(category_data);

	// register presets from that category
	for (var preset_i = 0; preset_i < array_length(chal_menu.Challenges[category_i]); preset_i++)
	{
		var base_preset_data = chal_menu.Challenges[category_i][preset_i]
		var preset_data = {
			Name : base_preset_data.Name,
			Desc : base_preset_data.Desc,
			Duration : base_preset_data.Duration,
			Category : category_data,
			Mod : "4LD"
		}

		if (struct_exists(base_preset_data, "Upgrades"))
			preset_data.Upgrades = base_preset_data.Upgrades
		
		if (struct_exists(base_preset_data, "DisabledTools"))
			preset_data.DisabledTools = base_preset_data.DisabledTools

		if (struct_exists(base_preset_data, "Cheats"))
			preset_data.Cheats = base_preset_data.Cheats

		if (struct_exists(base_preset_data, "GuardAbility"))
			preset_data.GuardAbility = base_preset_data.GuardAbility

		// i dont think theres a cleaner way of doing this
		switch (preset_data.Name)
		{
			case "Gaming Hard":
				preset_data.UnlockCondition = function() { return global.UnlockedTrophies[21] }
			case "Era of '87":
			case "Rabbit Season":
			case "Window Watchers":
			case "Ladies' Night":
			case "Old Friends":
			case "New Friends":
			case "Even a Bear!":
			case "The Second Coming":
			case "Blind Mode":
			case "Deafening":
			case "Watchful Eye":
			case "Paddleball Panic":
			case "The General's Challenge":
			case "Chipper's Revenge":
			case "Minute 2 Win It":
			case "The LolzHax Shuffle":
			case "Demo Demons":
			case "Full Game Fiends":
			case "A Bit of Everything":
			case "The Frickbear Forty":
			case "Infernal 47":
				preset_data.Mod = "FB3"
				break;
			case "Archie Armageddon":
				preset_data.UnlockCondition = function() { return global.UnlockedTrophies[33] }
				break;
			case "Archie Armageddon 2":
				preset_data.UnlockCondition = function() { return global.UnlockedTrophies[40] }
				break;
		}

		//put the roster of characters into a struct of key : ai pairs
		preset_data.Roster = {}
		for (var ai = 1; ai <= 80; ai++) {
			var array_name = "Lvl" + (ai == 21 ? "SP" : string(ai)) + "s"
			if (struct_exists(base_preset_data, array_name))
			{
				var level_array = struct_get(base_preset_data, array_name)
				for (var animatronic_i = 0; animatronic_i < array_length(level_array); animatronic_i++)
				{
					var animatronic_key = ID[level_array[animatronic_i]].Key
					struct_set(preset_data.Roster, animatronic_key, ai)
				}
			}
		}

		register_preset(preset_data)

		struct_set(preset_data.Stats, "CompletedChallenges", global.ClearedChallenges[preset_data.ID])
	}
}

instance_destroy(chal_menu)

while (array_length(PS) < array_length(global.ClearedChallenges))
{
	array_push(PS, undefined)
}

// UPGRADES

var vanilla_upgrades = get_upgrades()

for (var i = 0; i < array_length(vanilla_upgrades); i++)
{
	var data = vanilla_upgrades[i];
	if (i <= 41)
		data.Mod = "FB3"
	else
		data.Mod = "4LD"
	data.ID = i;
	data.Key = name_into_key(data.Name);
	if (string_ends_with(data.Name, "++"))
		data.Key += "_plus_plus"
	else if (string_ends_with(data.Name, "+"))
		data.Key += "_plus"
	else if (data.Name == "")
		data.Key = "unused_drawing_upgrade"

	data.ImageIndex = i;

	// kind of annoying but we need to rewrite any modifiable descriptions as functions
	switch (i)
	{
		case 2: 
			data.Desc = method(data, function() {return $"You have unlimited power for the first {speedup_seconds_string(60, false, false, true)} of the night. Replaces Overcharge."}); break;
		case 8:
		case 9:
		case 10:
			data.Desc = method(data, function() {
				var num = ["one", "two", "three"];
				return $"All {(global.Night == "Endless") ? "rounds" : "salvage locations"} will have {num[self.ID - 8]} additional animatronic{self.ID == 8 ? "" : "s"} to pick from.";
			})
			break;
		case 13:
		case 14:
			data.Desc = method(data, function() {
				var signif = self.ID == 13 ? "" : "significantly "
				return guard_ability(18) ? "Looking out the window cools you down " + signif + "faster." : "The fan cools down the office " + signif + "faster.";
			})
			break;
		case 15:
		case 16:
			data.Desc = method(data, function() {return $"Animatronics will not activate until {speedup_seconds_string(self.ID == 15 ? 15 : 30)} into the night."}); break;
		case 17:
			data.Desc = method(data, function() {return $"Start the night at {get_starting_AM()}:{speedup_seconds(30, true)} AM. Replaces Head Start."}); break;
		case 20:
		case 21:
		case 22:
			data.Desc = method(data, function() {
				var investment = [5, 15, 30]
				return $"Start each night with {speedup_tokens(investment[self.ID - 20])} tokens.";
			})
			break;
		case 24:
		case 25:
			data.Desc = method(data, function() {return $"You can go up to {speedup_tokens(self.ID == 24 ? 15 : 30)} tokens into debt, but will be jumpscared if you end the night with a negative token balance."}); break;
		case 27:
		case 28:
		case 29:
			data.Name = method(data, function() { return get_shop_minigames(global.ShuffleData.Minigames[self.ID - 19]).Name })
			data.Desc = method(data, function() { return get_shop_minigames(global.ShuffleData.Minigames[self.ID - 19]).Desc })
			break;
		case 30:
			data.Desc = method(data, function() {return $"Initial rerolls at {(global.Night == "Endless") ? "Rockstar Freddy" : "Upgrade Cadet"}'s shop are free."}); break;
		case 31:
			data.Desc = method(data, function() {return $"{(global.Night == "Endless") ? "Rockstar Freddy" : "Upgrade Cadet"}'s entire inventory is available, but you can no longer reroll. Replaces Fuzzy Dice."}); break;
		case 57:
		case 58:
		case 59:
			data.Desc = method(data, function() {
				var seconds = [15, 30, 60]
				return $"Both doorways are blocked off during the last {speedup_seconds_string(seconds[self.ID - 57])} of the night.";
			})
			break;
	}

	stat_set(data, "TimesBought", global.UpgradeRecord[i])
	register_upgrade(data)
}


/// MUSIC

define_music_loops();
var music_player = instance_create_depth(0, 0, 16001, oExtras_MusicPlayer) //create a dummy instance of the music player to get data from
var music_list = music_player.MusicList;
var _4ld_songs = ["sfxFoxyEXECountdown", "mus_CMRChallenge", "mus_Carnie", "mus_AngelsSanctum", "mus_Angel", "mus_ModMenu", "mus_MyWay"];

// this has to start at 1 bcos music player's first entry is empty
for (var i = 1; i < array_length(music_list); i++)
{
    var data = music_list[i];
    data.Key = audio_get_name(data.File);
    data.Groups = [];
    data.Tags = [];
    
    data.LoopStart = audio_sound_get_loop_start(data.File);
    data.LoopEnd = audio_sound_get_loop_end(data.File);
    
    data.Mod = "FB3";
    
    if (string_starts_with(data.Key, "musNight"))
    {
        var str_num = string_digits(string_char_at(data.Key, string_length(data.Key)));
        if (string_length(str_num) > 0)
        {
            if (string_contains(data.Key, "Custom"))
            {
                data.CN = "Custom " + chr(ord("A") + real(str_num) - 1);
                array_push(data.Tags, "CustomNightTheme");
            }
            else
            {
                data.CN = "Night " + str_num;
                array_push(data.Tags, "NightTheme");
            }
        }
    }
    
    if (string_starts_with(data.Key, "musMinigame"))
        array_push(data.Tags, "SalvageLocationTheme");
    
    if (array_contains(_4ld_songs, data.Key) || string_contains(data.Key, "4LD") || string_contains(data.Key, "Endless") || string_contains(data.Key, "Shop"))
    {
        data.Mod = "4LD";
    }
    
    switch(data.Key)
    {   
        case "musTitleScreen":
        case "musGuardOpening":
            array_push(data.Tags, "FB3OpeningTheme");
            break;
            
        case "sfxWarioLose":
            array_push(data.Tags, "GameOverTheme");
            break;
        
        case "sfxWarioWinDeluxe":
        case "sfxWarioWin":
            array_push(data.Tags, "VictoryTheme");
            break;
        
        case "sfxWarioWinUltimate":
            array_push(data.Tags, "VictoryTheme");
        case "musNight6":
        case "musMinigameE":
            data.RequiredCharacter = "c_FB3_the_boss"; 
            break;
        
        case "musMidnight_TheBoss":
            array_push(data.Tags, "StoryTheme");
            break;
        
        case "musMidnight_Michael":
            data.RequiredCharacter = "c_FB3_michael_afton";
            array_push(data.Tags, "StoryTheme");
            break;
        
        case "musMidnight_Vanny":
            data.RequiredCharacter = "c_FB3_vanny";
            array_push(data.Tags, "StoryTheme");
            break;
        
        case "musMidnight_MissingChild":
        case "mus_MCICutscene":
            array_push(data.Tags, "StoryTheme");
        case "mus_Cassidy":
            data.RequiredCharacter = "c_FB3_the_missing_children"; 
            if (data.Key == "mus_Cassidy")
                array_push(data.Tags, "BossTheme");
            break;
        
        case "mus_CandyCadetStory":
            data.RequiredCharacter = "c_FB3_upgrade_cadet";
        case "sfxAntonballIntermission":
            array_push(data.Tags, "SalvageLocationTheme");
            break;
        
        case "musMusicMan":
            data.RequiredCharacter = "c_FB3_music_man"; 
            array_push(data.Tags, "AnimatronicTheme");
            break;
        
        case "mus_LolzHax":
            data.RequiredCharacter = "c_FB3_lolzhax"; 
            array_push(data.Tags, "AnimatronicTheme");
            break;
        
        case "mus_Animdude":
            data.RequiredCharacter = "c_FB3_animdude"; 
            array_push(data.Tags, "AnimatronicTheme");
            break;
        
        case "sfxFoxyEXECountdown":
            data.RequiredCharacter = "c_4LD_foxyexe"; 
            array_push(data.Tags, "AnimatronicTheme");
            break;
        
        case "mus_BossNightmare_Main":
            data.CN = "Nightmare";
        case "mus_BossNightmare_Cutscene":
        case "mus_BossNightmare_Opening":
        case "mus_BossNightmare_MainAlt":
        case "mus_BossNightmare_FinalAlt":
        case "mus_BossNightmare_Final":
        case "mus_BossNightmare_Ending":
            array_push(data.Tags, "BossTheme");
            data.RequiredCharacter = "c_FB3_nightmare";
            break;
        
        case "mus_BossSalvage":
            data.CN = "Salvage";
        case "mus_BossSalvage_Opening":
            data.RequiredCharacter = "c_FB3_salvage";
            array_push(data.Tags, "BossTheme");
            break;
        
        case "mus_BossFredbear":
            data.CN = "Fredbear";
        case "musFredbearIntro":
            data.RequiredCharacter = "c_FB3_psycho_foe_fredbear";
            array_push(data.Tags, "BossTheme");
            break;
        
        case "musCredits":
            array_push(data.Tags, "FB3CreditsTheme");
            break;
        
        case "mus_CMRChallenge":
            data.RequiredChallenge = "ps_4LD_embodiment_of_scarlet_rainbow";
        case "musCustomNight":
            array_push(data.Tags, "CustomNightTheme");
            break;
        
        case "musExtras":
            array_push(data.Tags, "ExtrasTheme");
            break;
        
        case "mus_4LDOpening":
        case  "mus_4LDTitle":
        case "mus_EndlessSelectNEW":
        case "mus_EndlessSelect":
        case "musEndlessWin":
            array_push(data.Tags, "Main4LDTheme");
        case "mus_AngelsSanctum":
            data.RequiredTrophy = 47; // TODO: Trophy stuff
            
            if (data.Key == "mus_AngelsSanctum")
                array_push(data.Tags, "Late4LDTheme");
            
            break;
        
        case "musShop_Basic":
            data.RequiredCharacter = "c_4LD_rockstar_freddy";
            break;
        
        case "musShop_Cool":
            data.RequiredCharacter = "c_4LD_rockstar_bonnie";
            break;
        
        case "musShop_Chill":
            data.RequiredCharacter = "c_4LD_rockstar_chica";
            break;
        
        case "musShop_Seedy":
            data.RequiredCharacter = "c_4LD_browboy";
            break;
        
        case "musNightEleanor":
            data.CN = "Eleanor";
            array_push(data.Tags, "Late4LDTheme");
        case "musShop_Creepy":
            data.RequiredCharacter = "c_4LD_eleanor";
            break;
        
        case "mus_Carnie":
            data.RequiredCharacter = "c_4LD_carnie";
            break;
        
        case "mus_BossPhony":
            data.RequiredCharacter = "c_4LD_phony_boss";
            data.CN = "Phony Boss";
            array_push(data.Tags, "BossTheme");
            array_push(data.Tags, "Late4LDTheme");
            break;
        
        case "mus_Angel":
        case "mus_Credits4LD":
            data.RequiredCharacter = "c_4LD_the_angel";
            array_push(data.Tags, "Late4LDTheme");
            break;
        
        case "mus_ModMenu":
            array_push(data.Tags, "ModTheme");
            break;
        
        case "mus_MyWay":
            array_push(data.Tags, "DontSave"); // to prevent devmode from permanently saving it
            array_push(data.Tags, "RewardTheme");
            data.UnlockCondition = function()
            {
                return (global.UnlockedTrophies[42] || global.DevMode);
            }
            break;
    }
    
    register_music(data);
    
}

instance_destroy(music_player);

// reverse mod list 
Mods = array_reverse(Mods);
// all mod injections go here