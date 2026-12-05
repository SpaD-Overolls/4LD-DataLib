/// FUNCTIONS

function struct_exists(struct, key)
{
	return variable_struct_exists(struct, key);
}

function struct_set(struct, key, value)
{
	return variable_struct_set(struct, key, value);
}

function struct_keys(struct)
{
	return variable_struct_get_names(struct);
}

function struct_get(struct, key, fallback = undefined)
{
	if (!struct_exists(struct, key))
		return fallback;
	
	return variable_struct_get(struct, key);
}

function value_or_method(value)
{
	if (is_method(value))
		return value();
	else
		return value;
}

function reset_ai_levels()
{
	if (instance_exists(DataLib))
		global.AILevels = array_create(array_length(DataLib.ID),0);
	else
		global.AILevels = array_create(200 ,0);
}

function stat_add(data, stat, value = 1, class = "Character")
{
	data = global.data(data);
	
	if (!struct_exists(data, "Stats"))
		struct_set(data, "Stats", {});
	
	if (!struct_exists(data.Stats, stat))
		struct_set(data.Stats, stat, 0);
	
	struct_set(data.Stats, stat, struct_get(data.Stats, stat) + value);
}

function stat_set(data, stat, value = 1, class = "Character")
{
	data = global.data(data, class);
	
	if (!struct_exists(data, "Stats"))
		struct_set(data, "Stats", {});
	
	if (!struct_exists(data.Stats, stat))
		struct_set(data.Stats, stat, value);
	
	struct_set(data.Stats, stat, value);
}

function stat_get(data, stat, class = "Character", fallback = 0)
{
	data = global.data(data, class);
	
	if (!struct_exists(data, "Stats"))
		return fallback;
	
	if (!struct_exists(data.Stats, stat))
		return fallback;
	
	return struct_get(data.Stats, stat);
}

function sticker_get(data, prefix = false, global_lookup = true)
{
	if (prefix && !is_string(prefix))
		prefix = "Guard";
	
	var stat_name = string("Endless{0}Stickers", prefix);
	
	var target_type = global_lookup ? "Character" : prefix;
	if (!target_type)
		target_type = "Character";
		
	data = global.data(data, target_type);
	
	return stat_get(data, stat_name, target_type, -1);
}

function sticker_set(data, value = -1, prefix = false, global_lookup = true)
{
	if (prefix && !is_string(prefix))
		prefix = "Guard";
	
	var stat_name = string("Endless{0}Stickers", prefix);
	
	var target_type = global_lookup ? "Character" : prefix;
	if (!target_type)
		target_type = "Character";
		
	data = global.data(data, target_type);
	
	return stat_set(data, stat_name, value, target_type, -1);
}

function in_group(data, group, class = "Character")
{
	data = global.data(data, class);
	
	if (!is_struct(data))
        return false;
	
	if (!struct_exists(data, "Groups"))
		return false;
	
	return array_contains(data.Groups, group);
}

function is_unlocked(data, class = "Character")
{	
	data = global.data(data, class);
	
	if (!struct_exists(data, "Unlocked"))
		return false;
	else
		return value_or_method(data.Unlocked);
}

function unlock_character(data, class = "Character")
{
	data = global.data(data, class);
	
	// unlock methods take priority
	if (struct_exists(data, "Unlocked") && is_method(data.Unlocked))
	{
		var unlocked = value_or_method(data.Unlocked);
		if (unlocked)
			data.Unlocked = unlocked;
	}
	else
	{
		if (data.AnimID < 300)
			global.UnlockedAnimatronics[data.AnimID] = true;
		
		data.Unlocked = true;
	}
}