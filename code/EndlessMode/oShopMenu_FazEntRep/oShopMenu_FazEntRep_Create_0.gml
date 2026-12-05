/// PATCH

/// REPLACE
for (var i = 0; i <= 90; i++)
{
/// CODE
for (var i = 0; i < array_length(DataLib.ID); i++)
{
	if (!array_contains(DataLib.ID[i].Groups, "Animatronic"))
		continue;
/// END


/// REPLACE
var AnimName = global.UnlockedAnimatronics[SelectedTile] ? global.Descriptions[SelectedTile][0] : "???";
/// CODE
var AnimName = is_unlocked(SelectedTile) ? global.Descriptions[SelectedTile][0] : "???";
/// END


/// REPLACE
if (!global.UnlockedAnimatronics[ID])
/// CODE
if (!is_unlocked(ID))
/// END


/// REPLACE
draw_sprite(sEndlessStickers_Gray, global.EndlessStickers[SelectedTile] + 1, BoxX + 6 + 5 + 8, BoxY + 1 + 8 + 10);
/// CODE
draw_sprite(sEndlessStickers_Gray, sticker_get(SelectedData) + 1, BoxX + 6 + 5 + 8, BoxY + 1 + 8 + 10);
/// END