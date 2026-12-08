/// PATCH

/// REPLACE
    if (!character_active(i) && instance_exists(get_animatronic_object(i)))
        array_push(PossibleItems, i);
/// CODE
	PossibleItems = generate_summon_list();
	break;
/// END