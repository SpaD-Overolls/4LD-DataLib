/// PATCH

/// REPLACE
    if (!character_active(i) && instance_exists(get_animatronic_object(i)))
        array_push(PossibleItems, i);
/// CODE
	PossibleItems = generate_summon_list();
	break;
/// END



Bugfix - vanilla crashes when this tries to summon when all animatronics are active

/// BEFORE
array_shuffle(PossibleItems);
/// CODE
if (array_length(PossibleItems) == 0)
	exit;
/// END