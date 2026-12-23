/// PATCH

/// AFTER
function reset_descriptions()
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	DataLib.reset_descriptions();
	exit;
}
/// END


/// AFTER
function get_animatronic_data(arg0)
{
/// CODE
if (arg0 >= 0 && instance_exists(DataLib) && DataLib.Ready)
	return is_struct(DataLib.ID[arg0]) ? DataLib.ID[arg0] : {};
/// END


/// AFTER
function get_animatronic_object(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	if (!is_struct(DataLib.ID[arg0]) || !struct_exists(DataLib.ID[arg0], "Object"))
		return oShaderTest;
	
	return DataLib.ID[arg0].Object;
}
/// END


/// PREPEND
global.data = function(input, class = "Character")
{
	if (is_string(input)) 
		return struct_get(DataLib.Data, input);
	
	if (!is_struct(input)) 
	{
		var arr = undefined;
		
		// exclude characters because their array is non-sequential
		if (struct_exists(DataLib.ClassPrefixMap, class) && class != "Character") 
		{
			var prefix = struct_get(DataLib.ClassPrefixMap, class);
			
			if (variable_instance_exists(DataLib, prefix))
				arr = variable_instance_get(DataLib, prefix);
		} 
		else if (struct_exists(DataLib.Arrays, class)) 
		{
			arr = struct_get(DataLib.Arrays, class);
		}
		
		if (is_undefined(arr))
			arr = DataLib.ID;
		
		if (input >= 0 && input < array_length(arr)) 
			return arr[input];
		
		// if failed to find an array, return undefined;
		return undefined;
	}
	
	return input;
}
/// END


/// REPLACE
function generate_shuffle_array(arg0 = true)
{
    var _animatronics = countup_array(90);
    var _minigames = countup_array(15);
/// CODE
function generate_shuffle_array(arg0 = true)
{
	var _animatronics, _minigames
	if (instance_exists(DataLib) && DataLib.Ready)
	{
		_animatronics = [];
		_minigames = [];
		var _anim_data_array = DataLib.Arrays.Animatronic
		for (var i = 0; i < array_length(_anim_data_array); i++)
			array_push(_animatronics, _anim_data_array[i].AnimID)
		for (var i = 0; i < array_length(DataLib.MG); i++)
		{
			var minigame = DataLib.MG[i]
			if (!array_contains(minigame.Tags, "ExcludeFromShuffler"))
				array_push(_minigames, minigame.ID)
		}
	}
	else
	{
		_animatronics = countup_array(90);
		_minigames = countup_array(15);
	}
/// END