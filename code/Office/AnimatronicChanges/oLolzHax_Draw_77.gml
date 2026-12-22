/// PATCH

/// REPLACE
generate_summon_list();
/// CODE
generate_summon_list_lolzhax();
/// END


/// REPLACE
global.AILevels[CurrentChar] = global.AILevels[UnknownEnum.Value_39];
/// CODE
oCamera.ai_set(CurrentChar, global.AILevels[39], true)
/// END