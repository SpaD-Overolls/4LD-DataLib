/// PATCH

function game_text()
Animatronic Salvage Dialogue
/// AFTER
            if (talk_to_animatronic(ID))
                break;
/// CODE
	if (global.talk_to_animatronic_DataLib(ID))
		break;
/// END


/// PREPEND
global.talk_to_animatronic_DataLib = function(ID)
{
	var entry = DataLib.ID[ID];
	
	if (struct_exists(entry, "SalvageDialogue"))
	{
		read_script(value_or_method(entry.SalvageDialogue));
		salvage_options(ID);
		return true;
	}
	else
	{
		if (ID <= 90)
			return false;
		else
		{
			salvage_options(ID);
			return true;
		}
	}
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