/// PATCH

/// REPLACE
var SalvageValue = get_animatronic_data(ID).SalvageValue;
/// CODE
var SalvageValue = struct_get_with_fallback(get_animatronic_data(ID), "SalvageValue", 4.04);
/// END

/// REPLACE
if (global.UnlockedAnimatronics[ID])
/// CODE
if (is_unlocked(ID))
/// END