/// FUNCTIONS

function struct_exists(struct, key)
{
	return variable_struct_exists(struct, key);
}

function struct_keys(struct)
{
	return variable_struct_get_names(struct);
}

function struct_get_with_fallback(struct, key, fallback = undefined)
{
	var ret = struct_get(struct, key)
	return is_undefined(ret) ? fallback : ret
}

function value_or_method(value)
{
	if (is_method(value))
	{
		var args = [];
		
		for (var i = 1; i < argument_count; i++)
			array_push(args, argument[i]);
		
		return method_call(value, args);
	}
	else
		return value;
}

// I KEEP TYPING THIS INSTEAD SO IM MAKING A MIRROR
function method_or_value(value)
{
    var args = [];
		
    for (var i = 0; i < argument_count; i++)
        array_push(args, argument[i]);
    
    return script_execute_ext(value_or_method, args);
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
	data = global.data(data, class);
	if (!is_struct(data))
		exit;
	
	if (!struct_exists(data, "Stats"))
		struct_set(data, "Stats", {});
	
	if (!struct_exists(data.Stats, stat))
		struct_set(data.Stats, stat, 0);
	
	// why are you 0 ??? your default is 1 ???
	if (value == 0)
		value = 1;
	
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
	if (!is_struct(data))
		return fallback;
	
	if (!struct_exists(data, "Stats"))
		return fallback;
	
	if (!struct_exists(data.Stats, stat))
		return fallback;
	
	return struct_get(data.Stats, stat);
}

function sticker_get(data, class = "Character")
{
	data = global.data(data, class);
	if (!is_struct(data))
		return -1;
	
	return stat_get(data, "EndlessStickers", class, -1);
}

function sticker_set(data, value, class = "Character")
{
	data = global.data(data, class);
	if (!is_struct(data))
		exit;
	
	stat_set(data, "EndlessStickers", value, class);
	
	// tell vanilla about the new stickers if relevant
	if (struct_get_with_fallback(data, "GuardID", 999) < 30)
		global.EndlessGuardStickers[data.GuardID] = value;
	else
	{
		var anim_id = struct_get_with_fallback(data, "AnimID", 999)
		if (anim_id < array_length(global.EndlessStickers))
			global.EndlessStickers[data.AnimID] = value;
	}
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

function has_tag(data, tag, class = "Character")
{
	data = global.data(data, class);
	if (!is_struct(data))
		return false;
	
	if (!struct_exists(data, "Tags"))
		return false;
	
	return array_contains(data.Tags, tag);
}

function is_unlocked(data, class = "Character")
{	
	data = global.data(data, class);
	
	if (is_undefined(data))
		return false;
	
	if (struct_exists(data, "UnlockCondition"))
		return (value_or_method(data.UnlockCondition));
	
	return struct_get_with_fallback(data, "Unlocked", false);
}

function unlock(data, class = "Character")
{
	data = global.data(data, class);
	
	if (value_or_method(struct_get_with_fallback(data, "UnlockCondition", true)))
		data.Unlocked = true;
}

function unlock_character(data, class = "Character")
{
	data = global.data(data, class);
	
	unlock(data, class);
	if (data.AnimID < array_length(global.UnlockedAnimatronics) && is_unlocked(data, class))
		global.UnlockedAnimatronics[data.AnimID] = true;
}

// allowWhacked exists because Rockstar Foxy's chest doesn't check for Whack status...
function generate_summon_list(allowWhacked = false)
{
	var summonables = [];
	
	for (var i = 0; i < array_length(DataLib.ID); i++)
	{
		if (!is_struct(DataLib.ID[i]))
			continue;
		
		if (!in_group(i, "Animatronic") && !has_tag(i, "Summonable"))
			continue;
		
		if (room == Office)
		{
			if (character_active(i))
				continue;
			
			// deathcoined animatronics can't be resummoned
			if (!instance_exists(get_animatronic_object(i)) && !allowWhacked)
				continue;
		}
		else
		{
		// this function can be used outside of office
		// (e.g. Rockstar Foxy's chest)
			if (array_contains(global.AllTimeSalvages, i))
				continue;
			
			if (!allowWhacked && struct_exists(global.EndlessInventory, "WhackedChars") && array_contains(global.EndlessInventory.WhackedChars, i))
				continue;
		}
		
		array_push(summonables, i);
	}

	return summonables;
}

function sanitize_key(str)
{
	var ret = "";
	var len = string_length(str);
	
	for (var i = 1; i <= len; i++) 
	{
		var char = string_char_at(str, i);
		var code = ord(char);
		
		// 0-9 (48-57), A-Z (65-90), a-z (97-122), underscore (95)
		if ((code >= 48 && code <= 57) || (code >= 65 && code <= 90) || (code >= 97 && code <= 122) || code == 95) 
			ret += char;
	}
	
	return ret;
}

function is_paused()
{
	if (instance_exists(oPauser))
		return oPauser.Paused;
	
	if (instance_exists(oPersistentPauser))
		return oPersistentPauser.Paused;
	
	return false;
}

function call_listeners(name, listenerType, context = {})
{
	with (DataLib)
	{
		var listeners_struct = struct_get(variable_instance_get(id, listenerType), name)
		if (is_undefined(listeners_struct))
			exit;
		var is_hooks = listenerType == "Hooks"
		listeners_array = array_concat(listeners_struct.DataEntries, listeners_struct.Objects)

		for (var i = 0; i < array_length(listeners_array); i++)
		{
			if (is_hooks && global.DataLib_EndHook)
				break;
			var context_to_pass = is_hooks ? context : variable_clone(context, 1)
			listeners.DataEntries[i].Method(context_to_pass)
		}

		global.DataLib_EndHook = false;
	}
}

function emit_signal(signalName, context = {})
{
	call_listeners(signalName, "SignalListeners", context)
}

function run_hook(hookName, context = {})
{
	call_listeners(hookName, "Hooks", context)
}

function modify_tokens(tokens = 1, tags = [])
{
	// all encompasing token modifying function
	if (room == Office && tokens != 0)
	{
		if (is_string(tags))
			tags = [tags]

		var context = {
			Tokens : tokens,
			Tags : tags
		}
		
		run_hook("ModifyTokens", context)
		tokens = context.Tokens;
		tags = context.Tags;
		
		if (array_contains(tags, "Minigame")) // tokens from minigames
		{
			if (guard_ability(7)) // fredsweeper frank ability
            	tokens *= 1.5;
			
			if (guard_ability(19)) // sally ability
            	oCamera.MinigameCompletionPoints += tokens;

			global.Power += (tokens * global.GuardParameters.minigame_power_gain);

			var upgrade_mult = has_upgrade(5) ? 2 : (has_upgrade(4) ? 1.5 : (has_upgrade(3) ? 1.25 : 1)) //mini multiplier

			tokens *= upgrade_mult;

			if (array_contains(tags, "MinigameSound"))
				audio_play_sound(sfxBitCollect, 1, false);
		}

		if (array_contains(tags, "BlockedAnimatronic"))
		{
			tokens *= global.GuardParameters.blocked_token_multiplier;

			if (guard_ability(7)) // fredsweeper frank ability
				tokens *= 0;

			if (guard_ability(18)) // strings ability
            	global.Temperature += 4;

			var upgrade_mult = has_upgrade(35) ? 2 : (has_upgrade(34) ? 1.5 : 1)

			tokens *= upgrade_mult
		}

		context.Tokens = tokens;
		context.Tags = tags;
		run_hook("ModifyTokensLate", context)
		tokens = context.Tokens;
		tags = context.Tags;

		emit_signal("ModifyTokens", context)

		global.Tokens += tokens
	}
}

function string_contains(str, substr)
{
    return (string_pos(substr, str) > 0);
}