/// PATCH

/// REPLACE
            for (var i = 0; i < 100; i += 1)
            {
/// CODE
var Chars = oCustomNightMenu.SorterArray
for (var i = 0; i < array_length(Chars); i += 1)
{
	if (!is_unlocked(Chars[i]))
		continue;

	switch (ButtonVal)
	{
		case 0:
			global.AILevels[Chars[i]] = 0;

		case 1:
			global.AILevels[Chars[i]] = 0;
			break;

		case 2:
			global.AILevels[Chars[i]] = min(global.AILevels[Chars[i]] + 1, 20);
			break;

		case 3:
			global.AILevels[Chars[i]] = min(global.AILevels[Chars[i]] + 5, 20);
			break;

		case 4:
			global.AILevels[Chars[i]] = 20;
			break;

		case 7:
			break;
	}
	
	continue;
/// END