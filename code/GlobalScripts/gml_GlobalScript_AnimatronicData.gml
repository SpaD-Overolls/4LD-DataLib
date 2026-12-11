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
	{
		input = struct_get(DataLib.Data, input, undefined);
	}    
	else if (!is_struct(input))
	{
		if (class == "Minigame")
		{
			input = (input >= 0 && input < array_length(DataLib.MG)) ? DataLib.MG[input] : undefined;
		}
		else if (class != "Character" && struct_exists(DataLib.Arrays, class))
		{
			var arr = struct_get(DataLib.Arrays, class);
			input = (input >= 0 && input < array_length(arr)) ? arr[input] : undefined;
		}
		else
		{
			input = (input >= 0 && input < array_length(DataLib.ID)) ? DataLib.ID[input] : undefined;
		}
	}

	return input;
}
/// END