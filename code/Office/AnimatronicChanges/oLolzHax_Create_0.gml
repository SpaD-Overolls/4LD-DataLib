/// PATCH

/// PREPEND
SummonFilter = function(animID, index)
{
	if (global.FourLayersDownMode || (global.ShuffleMode && numbered_night()))
		return true;
	
	return animID < 47;
}
/// END


/// REPLACE
function generate_summon_list()
/// CODE
function generate_summon_list_lolzhax()
/// END


/// REPLACE
        if (!character_active(i) && instance_exists(get_animatronic_object(i)))
            array_push(Summonables, i);
/// CODE
		// this is not needed because generate_summon_list() exists.
		break;
/// END



/// AFTER
var FullRoster = global.FourLayersDownMode || (global.ShuffleMode && numbered_night());
/// CODE
Summonables = generate_summon_list();
Summonables = array_filter(Summonables, SummonFilter);
/// END

/// REPLACE
    if (global.AILevels[i] == 0)
        array_push(ChallengeArray, i);
/// CODE
	// just generate a summonables list...
	break;
/// END


/// AFTER
ChallengeArray = [];
/// CODE
ChallengeArray = generate_summon_list();
ChallengeArray = array_filter(ChallengeArray, SummonFilter);
/// END