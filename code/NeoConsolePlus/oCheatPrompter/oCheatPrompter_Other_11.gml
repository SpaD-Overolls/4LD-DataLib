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