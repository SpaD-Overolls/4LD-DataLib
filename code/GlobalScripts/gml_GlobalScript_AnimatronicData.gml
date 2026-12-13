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
		return struct_get(DataLib.Data, input, undefined);
	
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