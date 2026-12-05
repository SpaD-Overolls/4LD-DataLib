/// PATCH

/// PREPEND

// run data shouldn't be used here
DataLib.flush_run_data(false);

/// END

/// REPLACE
var SorterArray = get_sorter_array(countup_array(90));
/// CODE

var ToSort = [];

for (var i = 0; i < array_length(DataLib.ID); i++)
{	
	if (!is_struct(DataLib.ID[i]))
		continue;
	
	var char = DataLib.ID[i];
	
	// CN property takes priority
	if (struct_exists(char, "ShowInCustomNight"))
	{
		if (value_or_method(char.ShowInCustomNight))
			array_push(ToSort, i);
		else
			global.AILevels[i] = 0;
	}
	else if (array_contains(char.Groups ,"Animatronic"))
	{
		array_push(ToSort, i);
	}
	else
	{
		global.AILevels[i] = 0;
	}
}

SorterArray = get_sorter_array(ToSort);
/// END

/// REPLACE
TileID = SorterArray[i];
/// CODE
TileID = other.SorterArray[i];
/// END

/// REPLACE
for (var i = 0; i <= 90; i += 1)
/// CODE
for (var i = 0; i < array_length(SorterArray); i += 1)
/// END

/// REPLACE
    if (!global.UnlockedAnimatronics[i])
        global.AILevels[i] = 0;
/// CODE
    if (!is_unlocked(SorterArray[i]))
        global.AILevels[SorterArray[i]] = 0;
/// END