/// PATCH

/// REPLACE
SorterArray = get_sorter_array(countup_array(UnknownEnum.Value_201 - !global.UnlockedAnimatronics[UnknownEnum.Value_201]));
/// CODE
SorterArray = []
for (var i = 0; i < array_length(DataLib.ID); i++)
{
	var entry = global.data(i);
	if (!is_struct(entry))
		continue;
		
	var tags = struct_get(entry, "Tags", []);
	var unlocked = is_unlocked(i);
	
	if (!array_contains(tags, "HideFromExtras") && (!array_contains(tags, "HideFromExtrasUntilUnlocked") || unlocked))
		array_push(SorterArray, i);
	
	UnlockedArray[i] = unlocked;
}

SorterArray = get_sorter_array(SorterArray);
/// END


/// AFTER
    var folders = get_folders("skins");
/// CODE
	array_sort(folders, sort_folders_by_animatronic)
/// END