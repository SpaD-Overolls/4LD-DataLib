/// PATCH

/// AFTER
if (ChosenMinigame == -1)
{
/// CODE
var valid_game_found = false;
for (var g = 0; g < array_length(oCameraUI.AvailableMinigames); g++)
{
	if (TFScores[oCameraUI.AvailableMinigames[g]] != -1)
	{
		valid_game_found = true;
		break;
	}
}

if (!valid_game_found)
{
	error();
	audio_play_sound(sfxBiteOf87, 100, false);
    notification("Eleanor couldn't set a score!");
    reverb_sound(voc_Eleanor_Leave, 0, -200);
    instance_destroy();
}

/// END


/// REPLACE
if (ChosenMinigame == UnknownEnum.Value_0 || ChosenMinigame == UnknownEnum.Value_4 || ChosenMinigame == UnknownEnum.Value_7)
/// CODE
if (timer_based_minigame(ChosenMinigame))
/// END