/// IMPORT

// custom commands

CommandIndex.help = {
	syntax: "[CommandName]...",
	description: "Provides information about commands. Lists all available commands if ran without arguments.",
	func: function(SplitLine)
	{
		var print_command = function(command)
		{
			if (!struct_exists(oCheatPrompter.CommandIndex, command))
			{
				global.output(string("ERR: Command \"{0}\" does not exist.", string_lower(command)), c_red);
			}
			else
			{
				var command_entry = struct_get(oCheatPrompter.CommandIndex, command);
				
				var command_example = string_lower(command);
				if (variable_struct_exists(command_entry, "syntax"))
					command_example += " " + command_entry.syntax;
					
				global.output(command_example, c_aqua, 1);
				
				if (variable_struct_exists(command_entry, "description"))
					global.output(command_entry.description, c_teal, 1);
				else
					global.output("(No description provided)", c_teal, 1);
				
				global.output("", c_white, 1);
			}
		}
		
		if (array_length(SplitLine) == 1)
		{
			global.output("", c_white, 1);
			var keys = variable_struct_get_names(oCheatPrompter.CommandIndex)
			
			for (var k = 0; k < array_length(keys); k++)
			{
				var command_entry = variable_struct_get(oCheatPrompter.CommandIndex, keys[k]);
				
				if (variable_struct_exists(command_entry, "usable"))
				{
					if (value_or_method(command_entry.usable) != true)
						continue;
				}
				
				print_command(keys[k]);
			}
		}
		else
		{
			global.output("", c_white, 1);
			for (var i = 1; i < array_length(SplitLine); i++)
			{
				print_command(SplitLine[i]);
			}
		}
	}
}

CommandIndex.view_stats = {
	description: "Shows DataLib entry stats.",
	syntax: "[ID or key]...",
	func: function(SplitLine)
	{
		var targets = [];
		
		var convert_sticker = function(value)
		{
			switch(value)
			{
				case -1:  return "None";       break;
				case 0:   return "Easy";       break;
				case 1:   return "Normal";     break;
				case 2:   return "Hard";       break;
				case 3:   return "Lunatic";    break;
				case 4:   return "Nightmare";  break;
				default:  return "Unknown";    break;
			}
		}
		
		if (array_length(SplitLine) > 1)
			array_copy(targets, 0, SplitLine, 1, array_length(SplitLine) - 1);
		else
			targets = struct_keys(DataLib.Data);
		
		for (var i = 0; i < array_length(targets); i++)
		{
			global.output("", c_white, 1);
			if (!struct_exists(DataLib.Data, targets[i]))
				global.output(string("ERR: There is no DataLib entry with the key \"{0}\"!", targets[i]), c_red, 1);
			else
			{
				var entry = global.data(targets[i]);
				var display_name = "";
				
				if (struct_exists(entry, "Name"))
					display_name = string("{0} ({1})", entry.Name, entry.Key);
				else
					display_name = entry.Key;
				
				if (struct_exists(entry, "AnimID"))
					display_name += string(" [{0}]", entry.AnimID);
				
				if (!struct_exists(entry, "Stats") || array_length(struct_keys(entry.Stats)) == 0)
				{
					global.output(string("DataLib entry < {0} > has no stats...", display_name), c_gray, 1);
				}
				else
				{
					global.output(string("Stats of < {0} >", display_name), c_aqua);
					
					var to_print = "";
					var stats = struct_keys(entry.Stats);
					
					for (var ii = 0; ii < array_length(stats); ii++)
					{
						var stat_to_print = stat_get(entry, stats[ii]);
						if (stats[ii] == "EndlessStickers")
							stat_to_print = convert_sticker(stat_to_print);
						
						if (ii != 0)
							to_print += "\n";
						
						to_print += string("    {0}: {1}", stats[ii], stat_to_print);
						if (array_contains(["DeathRecord", "SalvageRecord", "EndlessStickers"], stats[ii]))
						{
							var vanilla_value = 0;
							var globvar_name = stats[ii];
							var effective_id = struct_get_with_fallback(entry, "AnimID", 999);
							var globvar = variable_global_get(stats[ii]);
							
							if (globvar_name == "EndlessStickers")
							{
								if (struct_get_with_fallback(entry, "GuardID", 999) < 30)
								{
									globvar_name = "EndlessGuardStickers";
									effective_id = entry.GuardID;
									vanilla_value = global.EndlessGuardStickers[entry.GuardID];
								}
								else
								{
									vanilla_value = globvar[effective_id]
								}
								
								vanilla_value = convert_sticker(vanilla_value);
							}
							else
							{
								if (effective_id < array_length(globvar))
									vanilla_value = globvar[effective_id];
							}
							
							globvar = variable_global_get(globvar_name);
							if (effective_id < array_length(globvar))
								to_print += string(" ({0} on Vanilla Save)", vanilla_value);
						}
					}
					
					global.output(to_print, c_white);
				}
			}
		}
	}
};

CommandIndex.tokens = {
	description: "Gives you the specified amount of tokens.",
	syntax: "<TokenAmount>",
	usable: function(SplitLine)
	{
		if (room != Office)
			return "This command can't be used outside of the office";
		
		return true;
	},
	parser: function(SplitLine)
	{
		if (array_length(SplitLine) != 2)
			return "This command requires 1 argument";
		
		if (is_string(string_extract_int(SplitLine[1])))
			return string("\"{0}\" is not a number", SplitLine[1]);
		
		return true;
	},
	func: function(SplitLine)
	{
		global.Tokens += string_extract_int(SplitLine[1]);
		return ["Added " + SplitLine[1] + " tokens!" ,c_lime];
	}
};

CommandIndex.swap_salvage = {
	description: "Swaps the nearest animatronic to the specified one.",
	syntax: "<key>",
	usable: function(SplitLine)
	{
		if (!in_salvage_location())
			return "This command can't be used outside of a salvage location.";
		return true;
	},
	parser: function(SplitLine) 
	{
		if (array_length(SplitLine) != 2)
			return "This command requires 1 argument outside of the office";
		
		return true;
	},
	func: function(SplitLine)
	{
		array_push(DataLib.ConsoleCommandQueue, [function(key) {
			var nearest_dist = infinity;
			var nearest_inst = noone;
			
			with (oInteraction_Animatronic)
			{
				var dist = point_distance(x, y, oCamera3DMaze_Cursor.x, oCamera3DMaze_Cursor.y);
				
				if (Text == "Salvage" && dist < nearest_dist) 
				{
					nearest_dist = dist;
					nearest_inst = id;
				}
			}
			
			if (nearest_inst != noone)
			{
				with (nearest_inst)
				{
					if (CustomSprite != -1)
						sprite_delete(CustomSprite);
					
					CustomSprite = -1;
					StandaloneSprite = -1;
					
					ImageApplied = false;
					
					AnimatronicID = global.data(key).ID;
					Height = DepthOffset + get_animatronic_height(AnimatronicID);
				}
			}
			
		}, [SplitLine[1]]])
		return [global.data(SplitLine[1]).Name + " will replace the nearest animatronic!" ,c_lime];
	}
};

CommandIndex.spawn_salvage = {
	description: "Spawns the specified animatronic.",
	syntax: "<key>",
	usable: function(SplitLine)
	{
		if (!in_salvage_location())
			return "This command can't be used outside of a salvage location.";
		return true;
	},
	parser: function(SplitLine) 
	{
		if (array_length(SplitLine) != 2)
			return "This command requires 1 argument outside of the office";
		
		return true;
	},
	func: function(SplitLine)
	{
		array_push(DataLib.ConsoleCommandQueue, [function(key) {
			
			with (instance_create_depth(oCamera3DMaze_Cursor.x, oCamera3DMaze_Cursor.y, 0, oInteraction_Animatronic))
            {
                Text = "Salvage";
                AnimatronicID = global.data(key).ID;
				Height = DepthOffset + get_animatronic_height(AnimatronicID);
            }
			
		}, [SplitLine[1]]])
		return [global.data(SplitLine[1]).Name + " will be spawned!" ,c_lime];
	}
};