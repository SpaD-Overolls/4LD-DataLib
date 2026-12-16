/// PATCH

/// REPLACE
var Unlocked = global.UnlockedAnimatronics[TileID];
/// CODE
var Unlocked = is_unlocked(TileID);
/// END


/// REPLACE
var SPCharacters = [UnknownEnum.Value_6, UnknownEnum.Value_14, UnknownEnum.Value_17, UnknownEnum.Value_19, UnknownEnum.Value_31, UnknownEnum.Value_37, UnknownEnum.Value_39, UnknownEnum.Value_42, UnknownEnum.Value_41, UnknownEnum.Value_40, UnknownEnum.Value_52, UnknownEnum.Value_80, UnknownEnum.Value_81, UnknownEnum.Value_51, UnknownEnum.Value_59];
/// CODE
/// END


/// REPLACE
if (global.Cheats[UnknownEnum.Value_1] && array_contains(SPCharacters, TileID))
/// CODE
if (global.Cheats[UnknownEnum.Value_1] && has_tag(TileID, "HasSP"))
/// END