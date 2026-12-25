/// PATCH


/// AFTER
function get_animatronic_role(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var char = DataLib.ID[arg0];
	if (struct_exists(char, "Role"))
	{
		if (is_array(char.Role))
			return char.Role;
		else
			return [char.Role];
	}
	else
	{
		var groups = char.Groups;
		for (var i = 0; i < array_length(groups); i++)
		{
			switch(char.Type)
			{
				case "Animatronic":
					return ["Enemy", "Animatronic"];
				
				case "Jumpscarer":
					return ["Enemy", "Jumpscarer"];
				
				case "Boss":
					return ["Enemy", "Boss"];
				
				case "Shop":
					return ["NPC", "Shopkeeper"];
				
				case "Guard":
					return ["Guard"];
			}
		}
		
		return ["NPC", "Story Character"];
	}
}
/// END


/// AFTER
function get_animatronic_colors(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].Colors;
/// END


/// AFTER
function get_animatronic_gender(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].Gender;
/// END


/// AFTER
function get_animatronic_debut(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var data = global.data(arg0);
	if (!is_struct(data))
		return {Name: "", Year: infinity};
	
	return struct_get_with_fallback(data, "Debut", {Name: "", Year: infinity});
}
/// END


/// AFTER
function get_animatronic_va(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].VA;
/// END


/// AFTER
function get_animatronic_set(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].AnimatronicSet;
/// END