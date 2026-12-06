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
		input = struct_get(DataLib.Data, input, {});
	}	
	else if (!is_struct(input))
	{
		switch(class)
		{
			default:
				input = DataLib.ID[input];
				break;
		}
	}
	
	return input;
}

/// END