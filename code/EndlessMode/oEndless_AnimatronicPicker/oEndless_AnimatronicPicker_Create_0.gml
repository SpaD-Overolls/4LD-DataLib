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


/// REPLACE
function ability_check(arg0)
{
    var CharData = get_animatronic_data(arg0);
    
    if (array_contains(UltraPickerChar, arg0))
        return 99;
    
    if (guard_ability(UnknownEnum.Value_0) && CharData.SalvageValue <= 1000)
        return 1;
    
    if (guard_ability(UnknownEnum.Value_2) && CharData.SalvageValue >= 1800)
        return 1;
    
    if (guard_ability(UnknownEnum.Value_4) && arg0 <= UnknownEnum.Value_46)
        return 2;
    
    if (guard_ability(UnknownEnum.Value_5) && arg0 > UnknownEnum.Value_46)
        return 2;
    
    return 0;
}
/// CODE
function ability_check(arg0)
{
    var CharData = get_animatronic_data(arg0);

	var bonus = 0;
    
    if (array_contains(UltraPickerChar, arg0))
        bonus += 99;
    
    if (guard_ability(UnknownEnum.Value_0) && CharData.SalvageValue <= 1000)
        bonus += 1;
    
    if (guard_ability(UnknownEnum.Value_2) && CharData.SalvageValue >= 1800)
        bonus += 1;
    
    if (guard_ability(UnknownEnum.Value_4) && DataLib.ID[arg0].Mod == "FB3")
        bonus += 2;
    
    if (guard_ability(UnknownEnum.Value_5) && DataLib.ID[arg0].Mod == "4LD")
        bonus += 2;

	context = {
		Animatronic : arg0,
		Bonus : bonus
	}
	run_hook("EndlessAnimatronicBoost", context);
	bonus = context.Bonus;
    
    return bonus;
}
/// END