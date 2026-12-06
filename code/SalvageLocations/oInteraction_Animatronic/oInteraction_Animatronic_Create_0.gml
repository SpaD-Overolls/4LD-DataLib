/// PATCH

function get_animatronic_height()
/// AFTER
    if (CustomHeight)
        return CustomHeight;
/// CODE
	if (is_struct(DataLib.ID[AnimatronicID]) && struct_exists(DataLib.ID[AnimatronicID], "SalvageeHeight"))
		return value_or_method(DataLib.ID[AnimatronicID].SalvageHeight);
	
/// END

/// PREPEND
StandaloneSprite = -1;
/// END