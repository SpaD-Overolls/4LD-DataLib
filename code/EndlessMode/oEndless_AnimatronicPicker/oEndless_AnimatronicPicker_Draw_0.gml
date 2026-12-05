/// PATCH

/// REPLACE
global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
reset_ai_levels();
/// END

/// BEFORE
global.SalvageRecord[Choices[i].ID]++;
/// CODE
stat_add(Choices[i].ID, "SalvageRecord");
if (Choices[i].ID <= 90)
/// END


/// REPLACE
draw_sprite(sEndlessStickers_Gray, ShowShape ? (global.EndlessStickers[SelectedData] + 1) : 0, InnerWindowX + 6 + 5, InnerWindowY + 11);
/// CODE
draw_sprite(sEndlessStickers_Gray, ShowShape ? (sticker_get(SelectedData) + 1) : 0, InnerWindowX + 6 + 5, InnerWindowY + 11);
/// END