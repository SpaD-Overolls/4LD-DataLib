/// PATCH

function pick_choices()
/// REPLACE
    for (var i = 0; i <= 90; i++)
    {
/// CODE
	for (var i = 0; i < array_length(DataLib.ID); i++)
	{
		var entry = DataLib.ID[i];
		
		if (!is_struct(entry))
    		continue;
		
		if (struct_exists(entry, "InPool4LD") && !value_or_method(entry.InPool4LD))
			continue;
		else if (!in_group(entry, "Animatronic"))
			continue;
/// END

function ability_check()
Michael's ability
/// REPLACE
if (guard_ability(UnknownEnum.Value_4) && arg0 <= UnknownEnum.Value_46)
/// CODE
if (guard_ability(UnknownEnum.Value_4) && DataLib.ID[arg0].Mod == "FB3")
/// END

function ability_check()
Vannabelle's ability
/// REPLACE
if (guard_ability(UnknownEnum.Value_5) && arg0 > UnknownEnum.Value_46)
/// CODE
if (guard_ability(UnknownEnum.Value_5) && DataLib.ID[arg0].Mod == "4LD")
/// END