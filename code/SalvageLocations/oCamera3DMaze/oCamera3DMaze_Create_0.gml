/// PATCH

function randomize_animatronics()
/// REPLACE
PossibleAnimatronics = countup_array(90, UnknownEnum.Value_40);
/// CODE
{
	var keys = struct_keys(DataLib.Character);
	global.output(string(array_length(keys)))
	for (var i = 0; i < array_length(keys); i++)
	{
		var entry = global.data(keys[i]);
		// the infernal 47 are handled by the code already
		if (entry.AnimID < 47)
			continue;
		
		if (array_contains(entry.Tags, "NotInSalvageLocations"))
			continue;

		if (!value_or_method(struct_get_with_fallback(entry, "InBackdoorPool", true)))
			continue;
		
		array_push(PossibleAnimatronics, entry.AnimID);
		
	}
}
/// END

function randomize_animatronics()
/// REPLACE
if (!global.UnlockedAnimatronics[CurID])
/// CODE
// priority boost should apply only to characters that use standard unlock conditions
if (!is_unlocked(CurID) && (!is_method(struct_get_with_fallback(DataLib.ID[CurID], "Unlocked", false))) || array_contains(DataLib.ID[CurID].Tags, "BoostBackdoorChanceIfNotUnLocked"))
/// END


/// AFTER
var FullPool = global.ShuffleMode || global.Settings[3][UnknownEnum.Value_5];
/// CODE
global.output(string(FullPool))
/// END