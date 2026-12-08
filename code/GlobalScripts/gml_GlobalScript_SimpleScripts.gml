/// PATCH

function win_night()
/// REPLACE
global.UnlockedAnimatronics[i] = true;
/// CODE
unlock_character(i);
/// END


function anon_name()
/// REPLACE
if (global.UnlockedAnimatronics[arg0])
/// CODE
if (is_unlocked(arg0))
/// END


function count_jumpscare()
/// BEFORE
global.DeathRecord[arg0]++;
/// CODE
stat_add(arg0, "DeathRecord");
if (arg0 < array_length(global.DeathRecord))
/// END


function count_jumpscare()
/// REPLACE
if (global.DeathRecord[arg0] >= 10)
/// CODE
if (stat_get(arg0, "DeathRecord") >= 10)
/// END


function count_jumpscare()
/// REPLACE
for (var i = 0; i <= UnknownEnum.Value_127; i++)
/// CODE
for (var i = 0; i < array_length(DataLib.ID); i++)
/// END


function count_jumpscare()
/// REPLACE
if (global.DeathRecord[i] == 0 && !is_nonlethal(i, false))
/// CODE
if (stat_get(arg0, "DeathRecord") == 0 && !is_nonlethal(i, false))
/// END


function is_nonlethal()
/// REPLACE
return Lethal == "Negligible" || (arg0 == UnknownEnum.Value_14 && arg1);
/// CODE
if (arg0 >= 0 && instance_exists(DataLib) && DataLib.Ready)
	return Lethal == "Negligible" || (array_contains(DataLib.ID[arg0].Tags, "PresumedNonlethal") && arg1);
else
	return Lethal == "Negligible"; 
	// the only time the game runs this during DataLib init
	// is to figure out jumpscare number of vanilla characters
	// meaning that the BB stuff is irrelevant.
	
/// END



/// AFTER
function end_of_night_killers()
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var dl_array = DataLib.Arrays.EndOfNightKillers;
	var final_array = [];
	for (var i = 0; i < array_length(dl_array); i++)
	{
		// maybe animatronics could define their logic on data entry level?
		array_push(final_array, dl_array[i].AnimID);
	}
	return final_array;
}
/// END