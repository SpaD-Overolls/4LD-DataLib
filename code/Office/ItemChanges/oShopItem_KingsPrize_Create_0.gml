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