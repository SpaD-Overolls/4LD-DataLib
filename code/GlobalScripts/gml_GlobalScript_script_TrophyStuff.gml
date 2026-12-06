/// PATCH

function completion_checks()
/// REPLACE
    for (var i = 0; i <= UnknownEnum.Value_200; i++)
    {
/// CODE
	for (var i = 0; i < array_length(DataLib.ID); i++)
	{
		if (!is_struct(DataLib.ID[i]))
			continue;
/// END

function completion_checks()
/// REPLACE
var Unlocked = global.UnlockedAnimatronics[i];
/// CODE
var Unlocked = is_unlocked(i);
/// END

function completion_checks()
/// REPLACE
if (i <= 90)
/// CODE
if (in_group(i, "Animatronic"))
/// END

function completion_checks()
/// REPLACE
if (global.EndlessStickers[i] > -1)
/// CODE
if (sticker_get(i) > -1)
/// END

