/// IMPORT

// This file defines all the vanilla commands.

CommandIndex.devmode = {
	description: "Enables Developer mode.",
	func: function()
	{
		global.DevMode = !global.DevMode;
		return[(global.DevMode) ? "Developer mode enabled.\nCommand Prompt is now available from menus." : "Developer mode disabled.", c_lime];
	}
}

CommandIndex.unlock = {
	description: "Unlocks things.",
	syntax: "<UnlockTarget>",
	parser: function(SplitLine) {
		if (array_length(SplitLine) != 2)
			return "This command requires exactly 1 argument";
		
		return true;
	},
	func: function(SplitLine) {
		switch (string_lower(SplitLine[1]))
		{
			default:
				// todo: make this not case sensitive
				if (struct_exists(DataLib.Data, SplitLine[1]))
				{
					var entry = global.data(SplitLine[1]);
					entry.Unlocked = true;
					
					return [string("\"{0}\" unlocked!", struct_get_with_fallback(entry, "Name", SplitLine[1])), c_lime];
				}
				
				return [string("ERR: \"{0}\" is not a valid unlock target.", SplitLine[1]), c_red];
				break;
			
			case "lunaticmode":
				unlock_character("c_FB3_vanessa_shelley");
				return ["You can now play on Lunatic difficulty!", c_lime];
				break;
			
			case "shuffler":
				unlock_character("c_FB3_psycho_foe_fredbear");
				return ["Shuffler mode unlocked!", c_lime];
				break;
			// todo: unhardcode all this
			case "animatronics":
				for (var i = 0; i <= 90; i++)
					global.UnlockedAnimatronics[i] = true;
				
				return [string("Unlocked all 91 animatronics!"), c_lime];
				break;
			
			case "pages":
				for (var i = 0; i < array_length(global.UnlockedAnimatronics); i++)
					global.UnlockedAnimatronics[i] = true;
				
				return [string("All gallery pages unlocked!"), c_lime];
				break;
			
			case "guards":
				for (var i = 0; i < array_length(global.UnlockedGuards); i++)
					global.UnlockedGuards[i] = true;
				
				return [string("All guards unlocked!"), c_lime];
				break;
			
			case "extras":
				unlock_character("c_FB3_phone_guys");
				return ["You can now access the Extras menu!", c_lime];
				break;
			
			case "ultimateroute":
				add_flag("FredbearCloser_Slacker");
				add_flag("FredbearCloser_Good");
				add_flag("FredbearCloser_Evil");
				add_flag("FredbearCloser_Money");
				
				unlock_character("c_FB3_phone_guys");
				unlock_character("c_FB3_the_boss");
				unlock_character("c_FB3_vanny");
				unlock_character("c_FB3_michael_afton");
				
				// i cant be bothered to write out another enum rn
				global.UnlockedTrophies[15] = true;
				global.UnlockedTrophies[31] = true;
				global.UnlockedTrophies[30] = true;
				global.UnlockedTrophies[29] = true;
				output("Received credit for all other endings!", c_lime);
				break;
			
			case "minigames":
				global.UnlockedMinigames = array_create(array_length(global.UnlockedMinigames), true);
				return ["You can now access all minigames!", c_lime];
				break;

			case "trophies":
				global.UnlockedTrophies = array_create(array_length(global.UnlockedTrophies), true);
				return ["Got credit for all trophies!", c_lime];
				break;
		}
	}
}

CommandIndex.room = {
	description: "Goes to the specified room.",
	syntax: "<Room>",
	parser: function(SplitLine) {
	
		if (array_length(SplitLine) != 2)
			return "This command requires exactly 1 argument";
		
		var Room = asset_get_index(SplitLine[1]);
            
		if (Room == -1)
			return string("Room \"{0}\" does not exist", SplitLine[1]);
		else if (asset_get_type(SplitLine[1]) != asset_room)
			return string("\"{0}\" is not a room", SplitLine[1]);
		
		return true;
	},
	func: function(SplitLine)
	{
		var Room = asset_get_index(SplitLine[1]);
            
		if (Room != -1)
			room_goto(Room);
		
		return [string("Going to room \"{0}\"...", SplitLine[1]), c_lime]
	}
}

CommandIndex.cutscene = {
	description: "Plays the specified cutscene.",
	syntax: "<CutsceneName> <Night> [Talbert]",
	parser: function(SplitLine)
	{
		if (array_length(SplitLine) < 3)
			return "This command requires at least 2 arguments";
		
		if (array_length(SplitLine) > 4)
			return "This command can't have more than 3 arguments";
		
		if (!array_contains(["good", "evil", "ultimate", "failed"], string_lower(SplitLine[1])))
			return string("\"{0}\" is not a valid cutscene", SplitLine[1]);
		
		if (string_is_numeric(SplitLine[2]))
		{
			var night = string_extract_int(SplitLine[2]);
			if (night > 6)
				return string("Night {0} doesn't exist", night);
			else if (night == 1)
				return "Night 1 doesn't have a cutscene";
			else if (night < 1)
				return "Night can't be a negative number";
		}
		else
		{
			return "Night has to be numeric";
		}
		
		
		return true;
	},
	func: function(SplitLine)
	{
		var Cutscene = string_lower(SplitLine[1]);
		var Night = SplitLine[2];
		global.Night = string_extract_int(Night);
		global.Upgrades = [];
		global.SalvagedMasks = [false, false, false, false];
		global.SalvagedScraps = [false, false, false, false];
		
		if (Cutscene == "ultimate" || Cutscene == "good")
			global.SalvagedMasks = [true, true, true, true];
		
		if (Cutscene == "ultimate" || Cutscene == "evil")
			global.SalvagedScraps = [true, true, true, true];
		
		if (Cutscene == "failed")
		{
			global.SalvagedMasks = [global.Night > 2, global.Night > 3, global.Night > 4, global.Night > 5];
			global.SalvagedScraps = [global.Night > 2, global.Night > 3, global.Night > 4, global.Night > 5];
		}
		
		var talbert = false
		if (array_length(SplitLine) > 3)
		{
			if (array_contains(["talbert", "true"], string_lower(SplitLine[3])))
			{
				global.Upgrades = [41];
				talbert = true
			}
		}
		
		room_goto(MidnightCutscnes);
		return [string("Playing cutscene \"{0}\" for night {1}{2}...", string_lower(SplitLine[1]), SplitLine[2], (talbert) ? " (with Talbert's Files)" : ""), c_lime];
	}
}

CommandIndex.boss = {
	description: "Starts Night 6 with the specified boss.",
	syntax: "<BossName>",
	parser: function(SplitLine)
	{
		if (array_length(SplitLine) != 2)
			return "This command requires exactly 1 argument";
		
		if (!array_contains(["salvage", "nightmare"], string_lower(SplitLine[1])))
			return string("Boss \"{0}\" does not exist", SplitLine[1]);
		
		return true;
	},
	func: function(SplitLine)
	{
		global.Night = 6;
		var boss_name = "Salvage";
		
		if (string_lower(SplitLine[1]) == "salvage")
		{
			global.Route = 3;
		}
		else if (string_lower(SplitLine[1]) == "nightmare")
		{
			global.Route = 2;
			boss_name = "Nightmare"
		}
		
		global.Difficulty = 0;
		global.AllTimeSalvages = [
			global.data("c_FB3_springtrap").AnimID, 
			global.data("c_FB3_lefty").AnimID, 
			global.data("c_FB3_scrap_baby").AnimID, 
			global.data("c_FB3_molten_freddy").AnimID, 
			global.data("c_FB3_freddy").AnimID, 
			global.data("c_FB3_bonnie").AnimID, 
			global.data("c_FB3_chica").AnimID, 
			global.data("c_FB3_foxy").AnimID, 
			global.data("c_FB3_marionette").AnimID, 
			global.data("c_FB3_withered_foxy").AnimID,
			global.data("c_FB3_bb").AnimID,
			global.data("c_FB3_toy_bonnie").AnimID,
			global.data("c_FB3_helpy").AnimID,
			global.data("c_FB3_dreadbear").AnimID];
		
		room_goto(NightOpening);
		return [string("Starting Night 6 with {0} as the boss...", boss_name), c_lime];
	}
}

CommandIndex.tipsy = {
	description: "Plays a meeting between two guards at Tipsy's bar.",
	syntax: "<GuardID> <GuardID>",
	usable: function() { return room == CheatRoom ? true : "This command has to be ran in the Cheat Room. Press C+D+F12 to go there" },
	parser: function(SplitLine)
	{
		if (room != CheatRoom)
			return "This command has to be ran in the Cheat Room. Press C+D+F12 to go there"
		
		if (array_length(SplitLine) != 3)
			return "This command requires exactly 2 arguments";
		
		for (i = 1; i < 3; i++)
		{
			if (string_is_numeric(SplitLine[i]))
			{
				var guard_id = string_extract_int(SplitLine[i]);
				if (guard_id >= global.GuardAmount)
					return string("Tried to use GuardID {0} when the highest GuardID is {1}", guard_id, global.GuardAmount - 1);
				else if (guard_id < 0)
					return "GuardID can't be a negative number";
			}
			else //TODO: Try to parse guard names?
			{
				return "GuardIDs have to be numeric";
			}
		}
		
		return true;
	},
	func: function(SplitLine)
	{
		var Buyer = string_extract_int(SplitLine[1]);
		var Recipient = string_extract_int(SplitLine[2]);
		
		with (instance_create_depth(0, 0, oCheatPrompter.depth - 1, oTipsyBird_Window))
		{
			SelectedSeat = 1;
			global.Guard = Buyer;
			Patrons = [Recipient, Recipient, Recipient];
		}
		
		with (instance_create_depth(0, 0, oCheatPrompter.depth - 2, oTextBox))
			game_text("Bar_Pick1");
		
		return [string("Making {0} buy a drink for {1}...", global.GuardNames[Buyer], global.GuardNames[Recipient]), c_lime];
	}
}