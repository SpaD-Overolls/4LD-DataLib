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
	array_push(Mods, data);

	auto_register_listeners(data);

	currently_registering = data.Key;
}

function create_mod_singletons()
{
	var keys = struct_keys(Mod);
	for (var k = 0; k < array_length(keys); k++)
	{
		var entry = struct_get_with_fallback(Mod, keys[k], {})
		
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
	data = internal_register_early(data, "Character");
	
	if (!struct_exists(data, "Type"))
		data.Type = "Other";
	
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
	
	internal_register(data);
}

function register_animatronic(data)
{
	data.Type = "Animatronic";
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

function register_minigame(data)
{
	data = internal_register_early(data, "Minigame", "mg");
	
	if (!struct_exists(data, "DefaultHiScore"))
		data.DefaultHiScore = -1;
	
	if (!struct_exists(data, "Object"))
		data.Object = oMinigameParent;
	
	internal_register(data);
}

function register_preset_category(data)
{
	data = internal_register_early(data, "PresetCategory", "psc")

	if (!struct_exists(data, "Presets")) // array of refs to the challenges included in the category
		data.Presets = []
	
	internal_register(data)
}

function register_preset(data)
{
	data = internal_register_early(data, "Preset", "ps")

	if (!struct_exists(data, "UnlockCondition")) // can be assigned to a function that locks the challenge behind a certain condition
		data.UnlockCondition = true;

	if (!struct_exists(data, "Roster"))
		data.Roster = {};
	
	// roster to display when the challenge is selected in the custom night menu
	// usually the same as the base roster, but a challenge that adds an animatronic partway through the night might want to change this
	if (!struct_exists(data, "DisplayRoster"))
		data.DisplayRoster = data.Roster;

	if (!struct_exists(data, "Category"))
	{
		// set category to a default DL Custom Presets category, creating it if it doesn't already exist
		var fallback_category = global.data("psc_DL_custom_presets")
		if (is_undefined(fallback_category))
		{
			register_preset_category({ Name : "Custom Presets", Mod : "DL" })
			fallback_category = global.data("psc_DL_custom_presets")
		}
		data.Category = fallback_category
	}
	else
	{
		data.Category = global.data(data.Category)
	}

	var category_data = data.Category
	if (!array_contains(category_data.Presets, data))
		array_push(category_data.Presets, data)

	/* 
	//putting an example of an event here cause idk where else to put it
	Events : [
		{
			Time : 1, // Notes what hour to do the event where 0 is equal to 12am. also accepts the string "Step", which runs the event every step. if not defined, but Condition is, the event will run once when the condition is fufilled
			TimeType : "Interval", // if this is set to "Interval", the event will instead run every Time frames
			Condition : function() { // if this function is defined, the event will only run if it returns true
				return global.Tokens >= 50;
			},
			Notification: "Event is happening!", // a message that pops up every time the event runs, in the same way as a beartrap message or lockdown protocol
			SetAi : { // a struct set up the same
				c_MOD_jake_jr : 20,
				c_FB3_freddy : 1
			},
			Function : function() { // a custom function to do whatever else you might wanna do
				global.Tokens += 5;
				audio_play_sound(sfxBitCollect, 1, false);
			}
		}
	]
	*/
	
	internal_register(data)
}

function register_upgrade(data)
{
	data = internal_register_early(data, "Upgrade", "ug")

	if (!struct_exists(data, "Sprite"))
		data.Sprite = sShopItemSalvageIcons;

	if (!struct_exists(data, "ImageIndex"))
		data.ImageIndex = 0;

	if (!struct_exists(data, "InPool"))
		data.InPool = true;

	if (!struct_exists(data, "StepUp"))
		data.StepUp = [];
	else if (!is_array(data.StepUp))
		data.StepUp = [data.StepUp];

	for (var i = 0; i < array_length(data.StepUp); i++)
	{
		var step = global.data(data.StepUp[i], "Upgrade")
		if (is_undefined(step))
			continue;

		if (array_contains(step.StepDown, data.Key) || array_contains(step.StepDown, data.ID))
			continue;
		
		array_push(step.StepDown, data.Key)
	}

	if (!struct_exists(data, "StepDown"))
		data.StepDown = [];
	else if (!is_array(data.StepDown))
		data.StepDown = [data.StepDown];

	for (var i = 0; i < array_length(data.StepDown); i++)
	{
		var step = global.data(data.StepDown[i], "Upgrade")
		if (is_undefined(step))
			continue;

		if (array_contains(step.StepUp, data.Key) || array_contains(step.StepUp, data.ID))
			continue;
		
		array_push(step.StepUp, data.Key)
	}

	if (!struct_exists(data, "Price"))
		data.Price = 1;

	internal_register(data)
}

// mirror for music
function register_song(data)
{
    register_music(data);
}

function register_music(data)
{
    if (!struct_exists(data, "File"))
    {
        // TODO: add error logging
        exit;
    }
    
    data.Key = audio_get_name(data.File);
    
    data = internal_register_early(data, "Music", "mus");
    
    if (!struct_exists(data, "Loop"))
    {
        if (struct_exists(data, "LoopStart") || struct_exists(data, "LoopEnd"))
            data.Loop = true;
        else
            data.Loop = false;
    }
    
    if (struct_exists(data, "CN") && !in_group("CustomNightMusic"))
        array_push(data.Groups, "CustomNightMusic")
    
    if (string_starts_with(data.Name, "Shop:") && !has_tag(data, "ShopTheme"))
        array_push(data.Tags, "ShopTheme");
    
    if (string_starts_with(data.Name, "Salvage Location") && !has_tag(data, "SalvageLocationTheme"))
        array_push(data.Tags, "SalvageLocationTheme");
    
    internal_register(data);
}

// used to automatically tie unlock condition of something else to character unlocks
UnlockConditionRequiredCharacter = function()
{
    return is_unlocked(value_or_method(self.RequiredCharacter));
}

// used to automatically tie unlock condition to challenge completion
UnlockConditionRequiredChallenge = function()
{
    var target_chal = "";
    var target_completion = 1;
    
    if (struct_exists(self, "RequiredChallenge"))
    {
        target_chal = value_or_method(self.RequiredChallenge);
    }
    else if (struct_exists(self, "RequiredChallengeNDC"))
    {
        target_chal = value_or_method(self.RequiredChallengeNDC);
        target_completion = 2;
    }
    else if (struct_exists(self, "RequiredChallengeNPU"))
    {
        target_chal = value_or_method(self.RequiredChallengeNPU);
        target_completion = 3;
    }
    else
    {
        return false;
    }
    
    if (!struct_exists(DataLib.Data, target_chal))
        return false;
    else
        return (stat_get(target_chal, "CompletedChallenges") >= target_completion);
}

UnlockConditionRequiredTrophy = function()
{
    // TODO: TROPHY STUFF
    return global.UnlockedTrophies[self.RequiredTrophy];
}

// Handles key processing and class-level registration
function internal_register_early(data, class, prefix = "")
{
	// figuring out prefix and mod
	if (string_length(prefix) == 0)
		prefix = string_char_at(class, 1);
	
	prefix = string_lower(prefix);
	var target_mod = currently_registering;
	
	if (struct_exists(data, "Mod"))
		target_mod = data.Mod;
	
	var target_mod_struct = struct_get(Mod, target_mod);
	
	// setting up pools
	if (!struct_exists(target_mod_struct, string_upper(prefix)))
		struct_set(target_mod_struct, string_upper(prefix), []);
	
	if (!struct_exists(target_mod_struct, class))
		struct_set(target_mod_struct, class, {});
	
	// update the prefix map if its a new class
	if (!struct_exists(ClassPrefixMap, class))
	{
		struct_set(ClassPrefixMap, class, string_upper(prefix));
		struct_set(ClassPrefixMap, string_upper(prefix), class);
	}
	
	// figuring out the key
	if (!struct_exists(data, "Key"))
	{		
		if (struct_exists(data, "Name"))
		{
			data.Key = prefix + "_" + target_mod + "_" + name_into_key(data.Name);
		}
		else
		{
			var num = array_length(struct_get(target_mod_struct, string_upper(prefix)));
			data.Key = prefix + "_" + target_mod + "_unknown_" + string(num);
		}
	}
	
    // music is an edgecase bcos it uses filename
	if (!string_starts_with(data.Key, prefix + "_") && prefix != "mus")
		data.Key = prefix + "_" + target_mod + "_" + data.Key;
	
	// retrieve class struct
	var dl_struct = variable_instance_get(self, class);

	// initialize it if it doesn't exist yet
	if (is_undefined(dl_struct))
	{
		dl_struct = {};
		variable_instance_set(self, class, dl_struct);
	}

	// create the processed entry if it doesn't exist
	if (!struct_exists(dl_struct, data.Key))
	{
		struct_set(dl_struct, data.Key, data);
		
		// and push it to the class array...
		var dl_array = variable_instance_get(self, string_upper(prefix));
		if (is_undefined(dl_array))
		{
			dl_array = [];
			variable_instance_set(self, string_upper(prefix), dl_array);
		}
		array_push(dl_array, data);
	}
	else // Update the already existing entry if it does exist
	{
		var keys = struct_keys(data);
		var entry = struct_get(dl_struct, data.Key);
		
		for (var i = 0; i < array_length(keys); i++)
			struct_set(entry, keys[i], struct_get(data, keys[i]));
		
		if (!array_contains(["FB3", "4LD"], currently_registering))
			entry.Mod = currently_registering;
		
		data = entry;
	}
	
	if (!struct_exists(data, "ID"))
		data.ID = array_length(variable_instance_get(self, string_upper(prefix))) - 1;
	
	struct_set(struct_get(target_mod_struct, class), data.Key, data);
	array_push(struct_get(target_mod_struct, string_upper(prefix)), data);
	
	if (!struct_exists(data, "Groups"))
		data.Groups = [];
	
	if (!struct_exists(data, "Tags"))
		data.Tags = [];
	
	if (!struct_exists(data, "Stats"))
		data.Stats = {};

	if (!struct_exists(data, "Hooks"))
		data.Hooks = {};

	if (!struct_exists(data, "SignalListeners"))
		data.SignalListeners = {};
	
	data.Class = class;
	return data;
}

function internal_register(data)
{	
	if (struct_exists(data, "Groups"))
	{
		for (var i = 0; i < array_length(data.Groups); i++)
			register_to_group(data, data.Groups[i]);
	}
	else
		data.Groups = [];
	
	// add to the global lookup table
	struct_set(Data, data.Key, data);
	
	if (struct_exists(data, "Mod"))
		struct_set(struct_get(Mod, data.Mod).Data, data.Key, data);

	auto_register_listeners(data)
    
    // automatic unlock conditions
    if (!struct_exists(data, "UnlockCondition"))
    {
        if (struct_exists(data, "RequiredCharacter"))
        {
            data.UnlockCondition = method(data, UnlockConditionRequiredCharacter);
        }
        else if (struct_exists(data, "RequiredChallenge") || struct_exists(data, "RequiredChallengeNDC") || struct_exists(data, "RequiredChallengeNPU"))
        {
            data.UnlockCondition = method(data, UnlockConditionRequiredChallenge);
        }
        else if (struct_exists(data, "RequiredTrophy"))
        {
            data.UnlockCondition = method(data, UnlockConditionRequiredTrophy);
        }
    }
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
	key = string_replace_all(key, "_&_", "_"); //vlad n clara
	key = sanitize_key(key);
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
		
		create_animatronic_object(entry.ID);
	}
}

function create_animatronic_object(data)
{
    data = global.data(data);
    
    var obj = get_animatronic_object(data.AnimID);
    
    // this means "no actual object" in vanilla
    if (obj == oShaderTest)
        exit;
    
    instance_create_depth(0, 0, 0, obj, { ID: data.AnimID });
}

function save_permanent_data_modded()
{
	if (!Ready)
		exit;
	
	var _SaveStuff;
	
	if (file_exists("DataLib_records" + global.CurrentVersion + ".wario"))
	{
		// load in the current save as a base to retain data from mods that dont currently exist; then overwrite it with new data
		var _loadbuffer = buffer_load("DataLib_records" + global.CurrentVersion + ".wario");
		var _loadstring = buffer_read(_loadbuffer, buffer_string);
		buffer_delete(_loadbuffer);
		_SaveStuff = json_parse(_loadstring);
	}
	else 
	{
		_SaveStuff = {
			Unlocked: [],
			Stats: {},
			PermData: {}
		};
	}
	
	var all_keys = struct_keys(Data);
	
	for (var k = 0; k < array_length(all_keys); k++)
	{
		var key = all_keys[k];
		var entry = struct_get(Data, key, {});
		
		if (struct_exists(entry, "Tags") && array_contains(entry.Tags, "DontSave"))
			continue;
		
		if (is_unlocked(entry) && !array_contains(_SaveStuff.Unlocked, key))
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
		
		var unlock = struct_get_with_fallback(_LoadData, "Unlocked", []);
		for (var i = 0; i < array_length(unlock); i++)
		{
			if (struct_exists(DataLib.Data, unlock[i]))
			{
				var entry = struct_get_with_fallback(DataLib.Data, unlock[i], {});
				entry.Unlocked = true;
			}
		}
		
		var stats = struct_get_with_fallback(_LoadData, "Stats", {});
		var stat_types = struct_keys(stats);
		
		for (var s = 0; s < array_length(stat_types); s++)
		{
			var stat_substruct = struct_get(stats, stat_types[s]);
			var stat_keys = struct_keys(stat_substruct);
			for (var i = 0; i < array_length(stat_keys); i++)
			{
				var key = stat_keys[i];
				var entry = struct_get(Data, key);
				if (is_undefined(entry))
					continue;
				if (!struct_exists(entry, "Stats"))
					entry.Stats = {};
				
				struct_set(entry.Stats, stat_types[s], struct_get(stat_substruct, key));
			}
		}
		
		var permdata = struct_get_with_fallback(_LoadData, "PermData", {});
		var permdata_keys = struct_keys(permdata);
		
		for (var p = 0; p < array_length(permdata_keys); p++)
		{
			if (struct_exists(Data, permdata_keys[p]))
			{
				var entry = struct_get(Data, permdata_keys[p]);
				if (is_undefined(entry))
					continue;
				entry.PermData = struct_get_with_fallback(permdata, entry.Key, {});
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

global.DataLib_EndHook = false;

function ListenerList() constructor
{
	DataEntries = []
	Objects = []
}

function Listener(owner, _method) constructor
{
	Owner = owner;
	Method = method(owner, _method);
}

function listener_owner_is_obj(ownerType = undefined)
{
	var ret = DataLib.Ready;
	if (is_string(ownerType))
	{
		if (ownerType == "Object")
			ret = true;
		else
			ret = false;
	}
	return ret;
}

function set_listener(owner, listenerName, _method, listenerType, ownerType = undefined)
{
	var is_obj = DataLib.Ready;
	if (is_string(ownerType))
	{
		if (ownerType == "Object")
			ret = true;
		else
			ret = false;
	}

	if (!is_obj)
		owner = global.data(owner, ownerType)

	var listener_type_struct = variable_instance_get(id, listenerType)

	// initialize the listener list if it doesnt exist yet
	if (!struct_exists(listener_type_struct, listenerName))
		struct_set(listener_type_struct, listenerName, new ListenerList())

	var listener_struct = new Listener(owner, _method)
	var listeners_list = struct_get(listener_type_struct, listenerName)

	if (is_obj)
	{
		array_push(listeners_list.Objects, listener_struct)
		with (owner)
		{
			if (!variable_instance_exists(id, listenerType))
				variable_instance_set(id, listenerType, {});
			struct_set(variable_instance_get(id, listenerType), listenerName, listener_struct);
		}
	}
	else
	{
		array_push(listeners_list.DataEntries, listener_struct)
		if (!struct_exists(owner, listenerType))
			struct_set(owner, listenerType, {})
		struct_set(struct_get(owner, listenerType), listenerName, listener_struct);
	}
}

function register_hook(owner, hookName, _method, ownerType = undefined)
{
	set_listener(owner, hookName, _method, "Hooks", ownerType)
}

function register_signal_listener(owner, signalName, _method, ownerType = undefined)
{
	set_listener(owner, signalName, _method, "SignalListeners", ownerType)
}

function auto_register_listeners(data)
{
	if (struct_exists(data, "Hooks"))
	{
		var hook_names = struct_keys(data.Hooks)
		for (var i = 0; i < array_length(hook_names); i++)
		{
			var this_hook = struct_get(data.Hooks, hook_names[i])
			register_hook(data, hook_names[i], is_method(this_hook) ? this_hook : this_hook.Method)
		}
	}

	if (struct_exists(data, "SignalListeners"))
	{
		var signal_names = struct_keys(data.SignalListeners)
		for (var i = 0; i < array_length(signal_names); i++)
		{
			var this_listener = struct_get(data.SignalListeners, signal_names[i])
			register_signal_listener(data, signal_names[i], is_method(this_listener) ? this_listener : this_listener.Method)
		}
	}
}