/// PATCH


/// AFTER
function get_sorting_array_order(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var sort_array = []
	for (var i = 0; i < array_length(DataLib.ID); i++)
	{
		if (is_struct(DataLib.ID[i]) && struct_exists(DataLib.ID[i], "Key"))
			array_push(sort_array, DataLib.ID[i])
	}

	switch (arg0)
	{
		case 0: array_sort(sort_array, default_sort); break;
		case 1: array_sort(sort_array, by_game_sort); break;
		case 3: array_sort(sort_array, by_location_sort); break;
		case 4: array_sort(sort_array, by_date_sort); break;
		case 5: array_sort(sort_array, by_species_sort); break;
		case 6: array_sort(sort_array, by_color_sort); break;
	}
		

	var ret = []

	for (var i = 0; i < array_length(sort_array); i++)
		array_push(ret, sort_array[i].ID)

	return ret
}
/// END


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


/// REPLACE
function get_animatronic_debut(arg0)
{
/// CODE
function get_animatronic_debut(arg0, exact = false)
{
	if (instance_exists(DataLib) && DataLib.Ready)
	{
		var data = global.data(arg0);
		var ret = {Name: "", Year: infinity}
		if (is_struct(data))
		{
			var data_debut = struct_get_with_fallback(data, "Debut", {Name: "", Year: infinity})
			ret.Name = data.Debut.Name;
			ret.Year = exact ? data.Debut.Year : floor(data.Debut.Year)
		}
		
		return ret;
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