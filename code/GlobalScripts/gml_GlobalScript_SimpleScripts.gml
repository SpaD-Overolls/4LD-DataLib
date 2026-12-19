/// PATCH

function win_night()
/// REPLACE
global.UnlockedAnimatronics[i] = true;
/// CODE
unlock_character(i);
/// END


/// REPLACE
global.ClearedChallenges[global.Challenge] = max(1 + oCamera.Itemless, global.ClearedChallenges[global.Challenge]);
/// CODE
var completion_val = 1 + oCamera.Itemless
if (global.Challenge < array_length(global.ClearedChallenges))
	global.ClearedChallenges[global.Challenge] = max(completion_val, global.ClearedChallenges[global.Challenge]);
stat_set(global.Challenge, "CompletedChallenges", max(completion_val, stat_get(global.Challenge, "CompletedChallenges", "Preset")), "Preset")
/// END


/// REPLACE
for (var i = 0; i < 32; i++)
        {
            if (global.ClearedChallenges[i] > 0)
            {
                Cleared++;
                
                if (global.ClearedChallenges[i] > 1)
                {
                    ClearedNDC++;
                    
                    if (global.ClearedChallenges[i] > 2)
                        ClearedNPU++;
                }
            }
        }
/// CODE
for (var i = 0; i < array_length(DataLib.PS); i++)
		{
			var chal = DataLib.PS[i]
			if (!is_undefined(chal) && has_tag(chal.Category, "CountsTowardCompletion"))
			{
				var stat = stat_get(chal, "CompletedChallenges")
				Cleared += stat > 0
				ClearedNDC += stat > 1
				ClearedNPU += stat > 2
			}
		}
/// END


/// BEFORE
    save_permanent_data();
    instance_destroy(oAnimatronicParent);
/// CODE
	emit_signal("BeforeNightEndTransition")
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
	return Lethal == "Negligible" || (array_contains(DataLib.ID[arg0].Tags, "NonlethalWithLethalJumpscare") && arg1);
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

/// AFTER
function numbered_night()
{
/// CODE
// WHY IS THIS HARDCODED???
return (!is_string(global.Night));
/// END


function generate_kill_list()
/// REPLACE
var SorterArray = get_sorter_array(countup_array(90));
/// CODE
var ToSort = [];

for (var i = 0; i < array_length(DataLib.ID); i++)
{	
	if (!is_struct(DataLib.ID[i]))
		continue;
	
	var char = DataLib.ID[i];
	
	// dedicated function takes priority
	// data.Killable(isUltraDeathcoin = false, forDeathcoinMenu = false);
	if (struct_exists(char, "Killable"))
	{
		if (!value_or_method(char.Killable, arg0, arg1))
			continue;
	}
	else if (!in_group(char, "Animatronic") && !has_tag("Killable"))
		continue;
	
	array_push(ToSort, i);
}

var SorterArray = get_sorter_array(ToSort);
/// END


/// REPLACE
    if (arg1 && instance_exists(oSalvage))
        array_push(Killables, UnknownEnum.Value_120);
/// CODE
	// Salvage's Killable is moved to Salvage's data entry
/// END


/// AFTER
function character_active(arg0)
{
/// CODE
var data = global.data(arg0);

// dedicated method
if (struct_exists(data, "IsActive"))
	return value_or_method(data.IsActive);

/// END


/// AFTER
function in_salvage_location()
{
/// CODE
return (string_pos("MinigameMaze", room_get_name(room)) != 0);
/// END



jumpscare()

/// REPLACE
instance_create_layer(0, 0, "Room", get_animatronic_object(arg0));
/// CODE
DataLib.create_animatronic_object(arg0);
/// END



/// REPLACE
function has_upgrade(arg0, arg1 = true)
{
    if (eleanor_challenge_active(UnknownEnum.Value_12) && arg1)
        return false;
    
    return array_contains(global.Upgrades, arg0);
}
/// CODE
function has_upgrade(arg0, arg1 = true)
{
	var ret = array_contains(global.Upgrades, arg0);
	
	var context = {
		Outcome : ret,
		UpgradeId : arg0,
		ConsiderModifiers : arg1
	}
	run_hook("HasUpgrade", context)
	arg1 = context.ConsiderModifiers

    if (eleanor_challenge_active(UnknownEnum.Value_12) && arg1)
        ret = false;
	
	run_hook("HasUpgradeLate", context)
	ret = context.Outcome;
    
    return ret;
}
/// END