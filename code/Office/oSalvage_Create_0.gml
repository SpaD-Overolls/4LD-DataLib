/// PATCH

/// REPLACE
global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
reset_ai_levels();
/// END


/// REPLACE
global.AILevels[CharID] = max(global.AILevels[CharID], clamp(round(lerp(8, 16, global.Difficulty / 3)), global.AILevels[CharID], 20));
/// CODE
oCamera.ai_set(CharID, max(global.AILevels[CharID], clamp(round(lerp(8, 16, global.Difficulty / 3)), global.AILevels[CharID], 20)), true)
/// END