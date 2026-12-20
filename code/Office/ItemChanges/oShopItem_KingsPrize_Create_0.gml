/// PATCH

/// REPLACE
    if (array_contains(KillList, i))
        array_push(Killables, i);
    else if (instance_exists(get_animatronic_object(i)))
        array_push(Summonables, i);
/// CODE
	// doing this in the loop to kill two chicas with one stone
	Killables = KillList;
	Summonables = generate_summon_list();
	break;
/// END


/// REPLACE
global.Tokens += 1;
/// CODE
modify_tokens(1, ["Item", "KingsPrize"])
/// END


/// REPLACE
global.Tokens += 5;
/// CODE
modify_tokens(5, ["Item", "KingsPrize"])
/// END


/// REPLACE
global.Tokens += 10;
/// CODE
modify_tokens(10, ["Item", "KingsPrize"])
/// END


/// REPLACE
global.Tokens += 25;
/// CODE
modify_tokens(25, ["Item", "KingsPrize"])
/// END


/// REPLACE
global.Tokens += 50;
/// CODE
modify_tokens(50, ["Item", "KingsPrize"])
/// END


/// REPLACE
global.AILevels[other.AnimatronicToSummon] = 10;
/// CODE
oCamera.ai_set(other.AnimatronicToSummon, 10, true);
/// END


/// REPLACE
global.AILevels[UnknownEnum.Value_118] = 20;
/// CODE
oCamera.ai_set(other.AnimatronicToSummon, 20, true);
/// END