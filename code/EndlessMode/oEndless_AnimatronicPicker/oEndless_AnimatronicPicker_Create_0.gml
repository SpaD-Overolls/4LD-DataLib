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


/// BEFORE
function ability_check(arg0)
/// CODE
function get_animatronic_priority(animId)
{
	var priority = irandom_range(-2, 2)

	priority += array_contains(global.GuardParameters.boosted_animatronics, animId) * 2

	priority += regimen_check(animId, global.EndlessInventory.BobbiedotRegimen) * 2

	priority += regimen_check(animId, global.GuardParameters.natural_regimen) * 2

	priority += ability_check(animId)

	priority += progress_check(animId)

	priority += array_contains(global.RepeatPrevention.Animatronics, animId) * -2

	priority += (array_contains(global.EndlessInventory.WhackedChars, animId) * -10)

	context = {
		Animatronic : animId,
		Priority : priority
	}
	run_hook("EndlessAnimatronicPriority", context);
	priority = context.Priority;

	return priority
}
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


/// REPLACE
var _Priority = irandom_range(-2, 2) + (array_contains(global.GuardParameters.boosted_animatronics, i) * 2) + (regimen_check(i, _Regimen) * 2) + (regimen_check(i, global.GuardParameters.natural_regimen) * 2) + ability_check(i) + progress_check(i) + (array_contains(global.RepeatPrevention.Animatronics, i) * -2) + (array_contains(global.EndlessInventory.WhackedChars, i) * -10);
/// CODE
var _Priority = get_animatronic_priority(i)
/// END