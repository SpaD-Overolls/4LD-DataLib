/// IMPORT

function register_mod(data)
{
	data.Key = string_upper(data.Key);
	
	if (!struct_exists(data, "Name"))
		data.Name = data.Key;
	
	data.Data = {};
	data.C = [];
	
	if (!struct_exists(data, "Object"))
		data.Object = asset_get_index(data.Key);
	
	struct_set(Mod, data.Key, data);
	currently_registering = data.Key;
}

function create_mod_singletons()
{
	var keys = struct_keys(Mod);
	for (var k = 0; k < array_length(keys); k++)
	{
		var entry = struct_get(Mod, keys[k], {})
		
		if (object_exists(entry.Object))
		{
			var obj = instance_create_depth(0, 0, 0, entry.Object);
			obj.Entry = entry;
			obj.Key = keys[k];
		}
	}
}

function register_character(data)
{
	if (!struct_exists(data, "Key"))
	{
		var target_mod = currently_registering;
		if (struct_exists(data, "Mod"))
			target_mod = data.Mod;
		
		if (struct_exists(data, "Name"))
			data.Key = "c_" + target_mod + "_" + name_into_key(data.Name);
		else
			data.Key = "c_" + target_mod + "_unknown_character_" + string(array_length(struct_get(Mod, target_mod).C));
	}
	
	if (!struct_exists(data, "Type"))
		data.Type = "Other";
	
	if (!string_starts_with(data.Key, "c_"))
		data.Key = "c_" + target_mod + data.Key;
	
	// create the entry if doesnt exist
	if (!struct_exists(Character, data.Key))
	{
		struct_set(Character, data.Key, data);
	}
	else // update the entry if it does
	{
		var keys = struct_keys(data);
		var entry = struct_get(Character, data.Key);
		for (var i = 0; i < array_length(keys); i++)
			struct_set(entry, keys[i], struct_get(data, keys[i]));
		
		if (!array_contains(["FB3","4LD"], currently_registering))
			entry.Mod = currently_registering;
		data = entry;
	}
	
	if (!struct_exists(data, "AnimID"))
		data.AnimID = array_length(ID);
	
	ID[data.AnimID] = data;
	
	// Misc stuff
	if (!struct_exists(data, "Tags"))
		data.Tags = [];
	
	if (!struct_exists(data, "Stats"))
		data.Stats = {};
	
	if (!struct_exists(data, "Name"))
		data.Name = string_upper(data.Key);
	
	if (!struct_exists(data, "Description"))
		data.Description = "";
	
	// forward skin-like attribute to description
	if (struct_exists(data, "Mechanic"))
		data.Description = data.Mechanic;
	
	if (!struct_exists(data, "Colors"))
		data.Colors = ["Unknown"];
	
	if (!struct_exists(data, "Gender"))
		data.Gender = "Male"; // kinda unwoke but thats the vanilla logic
	
	if (!struct_exists(data, "Debut"))
		data.Debut = { Name: "", Year: -1 };
	else if (is_array(data.Debut))
		data.Debut = { Name: data.Debut[0], Year: data.Debut[1] };
		
	if (!struct_exists(data, "ExtrasDesc"))
        data.ExtrasDesc = ["This character doesn't have a description.", "This character doesn't have devnotes."];
    else if (is_string(data.ExtrasDesc))
        data.ExtrasDesc = [data.ExtrasDesc, "This character doesn't have devnotes."];
    else if (!is_array(data.ExtrasDesc))
        data.ExtrasDesc = ["This character doesn't have a description.", "This character doesn't have devnotes."];
    
    if (!struct_exists(data, "ExtrasRender"))
        data.ExtrasRender = sNOTHING;
	
	if (!struct_exists(data, "VA"))
		data.VA = "";
	
	if (!struct_exists(data, "AnimatronicSet"))
		data.AnimatronicSet = "None";
	
	if (!struct_exists(data, "Mod"))
		data.Mod = currently_registering;
	
	// Handle character group stuff
	if (!struct_exists(Groups, data.Type))
		data.Type = "Other";
	
	register_to_group(data, data.Type);
	
	if (struct_exists(data, "Groups"))
	{
		for (var i = 0; i < array_length(data.Groups); i++)
			register_to_group(data, data.Groups[i]);
	}
	else
		data.Groups = [];
	
	if (!array_contains(data.Groups, data.Type))
		array_push(data.Groups, data.Type);
	
	array_push(struct_get(Mod, data.Mod).C, data.AnimID);
	internal_register(data);
}

function register_animatronic(data)
{
	data.Type = "Animatronic";
	if (!struct_exists(data, "SalvageValue"))
		data.SalvageValue = 0;
	if (!struct_exists(data, "InPool4LD"))
		data.InPool4LD = true;
	register_character(data);
}

function register_guard(data)
{
	data.Type = "Guard";
	register_character(data);
}

function register_boss(data)
{
	data.Type = "Boss";
	register_character(data);
}

function register_shop(data)
{
	data.Type = "Shop";
	register_character(data);
}

function internal_register(data)
{
	// add to the global lookup table
	struct_set(Data, data.Key, data);
	
	if (struct_exists(data, "Mod"))
		struct_set(struct_get(Mod, data.Mod).Data, data.Key, data);
}

function register_to_group(data, group)
{
	if (!struct_exists(Groups, group))
		struct_set(Groups, group, {});
	
	var group_struct = struct_get(Groups, group);
	struct_set(group_struct, data.Key, data);
	
	// Group arrays - these are used for 
	if (!struct_exists(Arrays, group))
		struct_set(Arrays, group, []);
	
	var group_array = struct_get(Arrays, group);
	var group_id_str = string("{0}ID", group);
	
	// for undefined group IDs, append them to the array
	if (!struct_exists(data, group_id_str))
	{
		struct_set(data, group_id_str, array_length(group_array));
		array_push(group_array, data);
	}
	else //for hard-coded IDs, just set them
	{
		group_array[struct_get(data, group_id_str)] = data;
	}
}

function name_into_key(name)
{
	var key = string_lower(name);
	key = string_replace_all(key, " ", "_");
	key = string_replace_all(key, ".", "");
	key = string_replace_all(key, "_&_", "_"); //vlad n clara
	return key;
}


function reset_descriptions()
{
	var total = array_length(ID);
	global.Descriptions = [];
	
	repeat(total)
		global.Descriptions[array_length(global.Descriptions)] = ["UNKNOWN", ""];
	
	for (var i = 0; i < total; i++)
	{
		if (ID[i] == undefined)
			continue;
		
		global.Descriptions[i][0] = ID[i].Name;
		global.Descriptions[i][1] = ID[i].Description;
	}
}


function setUpOfficeAnimatronics()
{
	var keys = struct_keys(Animatronic);
	for (var i = 0; i < array_length(keys); i++)
	{
		var entry = struct_get(Animatronic, keys[i]);
		
		if (!struct_exists(entry, "Object"))
			continue;
		
		// this means "no actual object" in vanilla
		if (entry.Object == oShaderTest)
			continue;
		
		var obj = get_animatronic_object(entry.AnimID);
		
		// i really wanted to not do this
		// but i cant. sad
		if (instance_exists(obj))
			continue;
		
		with (instance_create_depth(0, 0, 0, obj))
			ID = entry.AnimID;
	}
}

function save_permanent_data_modded()
{
	if (!Ready)
		exit;
	
	var _SaveStuff = {
		Unlocked: [],
		Stats: {},
		PermData: {}
	};
	
	var all_keys = struct_keys(Data);
	
	for (var k = 0; k < array_length(all_keys); k++)
	{
		var key = all_keys[k];
		var entry = struct_get(Data, key, {});
		
		if (struct_exists(entry, "Tags") && array_contains(entry.Tags, "DontSave"))
			continue;
		
		if (is_unlocked(entry))
			array_push(_SaveStuff.Unlocked, key);
		
		if (struct_exists(entry, "Stats"))
		{
			var stats_to_save = struct_keys(entry.Stats)
			for (var s = 0; s < array_length(stats_to_save); s++)
			{
				var stat_name = stats_to_save[s];
				var stat_val = struct_get(entry.Stats, stat_name);
				
				// skip default values
				if (stat_name == "EndlessStickers" && stat_val == -1)
					continue;
				
				if (string_pos("Record", stat_name) > 0 && stat_val == 0)
					continue;
				
				if (!struct_exists(_SaveStuff.Stats, stat_name))
					struct_set(_SaveStuff.Stats, stat_name, {});
				
				var stat_struct = struct_get(_SaveStuff.Stats, stat_name);
				struct_set(stat_struct, key, stat_val);
			}
		}
		
		if (struct_exists(entry, "PermData"))
			struct_set(_SaveStuff.PermData, key, entry.PermData);
	}
	
	var _string = json_stringify(_SaveStuff);
	var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
	buffer_write(_buffer, buffer_string, _string);
	buffer_save(_buffer, "DataLib_records" + global.CurrentVersion + ".wario");
	buffer_delete(_buffer);
}

function load_permanent_data_modded()
{
	if (!Ready)
		exit;
	
	if (!file_exists("DataLib_records" + global.CurrentVersion + ".wario"))
		exit;
	
	try
	{
		var _buffer = buffer_load("DataLib_records" + global.CurrentVersion + ".wario");
		var _string = buffer_read(_buffer, buffer_string);
		buffer_delete(_buffer);
		var _LoadData = json_parse(_string);
		
		var unlock = struct_get(_LoadData, "Unlocked", []);
		for (var i = 0; i < array_length(unlock); i++)
		{
			if (struct_exists(DataLib.Data, unlock[i]))
			{
				var entry = struct_get(DataLib.Data, unlock[i], {});
				entry.Unlocked = true;
			} //TODO: add storage for entries that no longer exist to prevent progress reset?
		}
		
		var stats = struct_get(_LoadData, "Stats", {});
		var stat_types = struct_keys(stats);
		
		for (var s = 0; s < array_length(stat_types); s++)
		{
			var stat_substruct = struct_get(stats, stat_types[s]);
			var stat_keys = struct_keys(stat_substruct);
			for (var i = 0; i < array_length(stat_keys); i++)
			{
				var key = stat_keys[i];
				var entry = struct_get(Data, key, {});
				if (!struct_exists(entry, "Stats"))
					entry.Stats = {};
				
				struct_set(entry.Stats, stat_types[s], struct_get(stat_substruct, key));
			}
		}
		
		var permdata = struct_get(_LoadData, "PermData", {});
		var permdata_keys = struct_keys(permdata);
		
		for (var p = 0; p < array_length(permdata_keys); p++)
		{
			if (struct_exists(Data, permdata_keys[p]))
			{
				var entry = struct_get(Data, permdata_keys[p], {});
				entry.PermData = struct_get(permdata, entry.Key, {});
			} 
		}
	}
	catch (_exception)
	{
		show_message("ERR: Your DataLib save appears to be corrupted.");
	}
}


// there are probably better ways to do this
function save_run_data()
{
	global.DataLibRunData = {};
	
	var keys = struct_keys(Data);
	for (var k = 0; k < array_length(keys); k++)
	{
		var key = keys[k];
		var entry = struct_get(Data, key);
		
		if (struct_exists(entry, "RunData"))
			struct_set(global.DataLibRunData, key, entry.RunData);
	}
	
	return global.DataLibRunData;
}

function load_run_data()
{
	if (!is_struct(global.DataLibRunData))
		exit;
	
	var keys = struct_keys(global.DataLibRunData);
	
	for (var k = 0; k < array_length(keys); k++)
	{
		var key = keys[k];
		var entry = struct_get(Data, key);
		if (struct_exists(Data, key))
		{
			struct_set(entry, "RunData", struct_get(global.DataLibRunData, key))
		}
	}
}

function flush_run_data(flush_chache = true)
{
	if (flush_chache)
		global.DataLibRunData = {};
	
	var keys = struct_keys(Data);
	for (var k = 0; k < array_length(keys); k++)
	{
		var key = keys[k];
		var entry = struct_get(Data, key);
		
		if (struct_exists(entry, "RunData"))
			variable_struct_remove(entry, "RunData");
	}
}