/// PATCH

function game_text()
Animatronic Salvage Dialogue
/// AFTER
            if (talk_to_animatronic(ID))
                break;
/// CODE
	var success = false;
	var salvage_dialogue_key = global.data(ID).Key;
	
	// This is where CMT will inject the dialogues
	switch(salvage_dialogue_key)
	{
		default:
			break;
	}
	
	if (success)
	{
		salvage_options(ID);
		break;
	}
/// END

SalvageRecord redirect for "Salvage_Yes"
/// AFTER
                audio_play_sound(sfxTallyTotal, 30, false);
                array_push(global.SalvagesCurrent, other.SalvageID);
                array_push(global.AllTimeSalvages, other.SalvageID);
/// CODE
stat_add(other.SalvageID, "SalvageRecord");
if (other.SalvageID < array_length(global.SalvageRecord))
/// END


SalvageRecord redirect for "Salvage_Yes_Special"
/// AFTER
                audio_play_sound(sfxTallyTotal, 30, false, 1, 0, 0.8);
                array_push(global.SalvagesCurrent, other.SalvageID);
                array_push(global.AllTimeSalvages, other.SalvageID);
/// CODE
stat_add(other.SalvageID, "SalvageRecord");
if (other.SalvageID < array_length(global.SalvageRecord))
/// END