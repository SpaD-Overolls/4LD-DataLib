/// PATCH

function game_text()
Animatronic salvage dialogue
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