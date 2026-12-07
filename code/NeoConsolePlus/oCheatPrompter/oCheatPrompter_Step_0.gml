/// IMPORT

// I'm overriding the entire event because of how much I'm changing about the how it works

if (instance_exists(oTipsyBird_Window))
{
    keyboard_string = "";
    
    if (!instance_exists(oTextBox))
        instance_destroy(oTipsyBird_Window);
    
    exit;
}
else if (keyboard_check_pressed(vk_escape) && room != CheatRoom)
{
	instance_destroy(self);
	exit;
}

enforce_column();

if (keyboard_check_pressed(vk_enter))
{
	HistoryOffset = 0;
	snap_to_bottom();
    output(CurrentLine, 4210752, 0);
    SplitLine = string_split(CurrentLine, " ");
	
	// This is where the command is parsed
	RunCommand();
	
	CurrentLine = "";
}

if (keyboard_check(vk_backspace))
    BackspaceHeld++;
else
    BackspaceHeld = 0;

if ((keyboard_check_pressed(vk_backspace) || BackspaceHeld >= 30) && string_length(CurrentLine) > 0 && column > min_column)
{
    CurrentLine = string_delete(CurrentLine, column - 1, 1);
	column -= 1;

	if (keyboard_check(vk_shift))
	{
		CurrentLine = "";
		column = 0;
	}

	if (keyboard_check_pressed(vk_backspace))
		audio_play_sound(sfxTick, 1, false);

	snap_to_bottom();
    keyboard_string = "";
}

if (keyboard_check(vk_delete))
    DeleteHeld++;
else
    DeleteHeld = 0;

if ((keyboard_check_pressed(vk_delete) || DeleteHeld >= 30) && string_length(CurrentLine) > 0 && column < max_column)
{
    CurrentLine = string_delete(CurrentLine, column, 1);

	if (keyboard_check_pressed(vk_delete))
		audio_play_sound(sfxTick, 1, false);

	snap_to_bottom();
    keyboard_string = "";
}

if (keyboard_check(vk_control))
{
	if (keyboard_check_pressed(ord("V")))
	{
		if (keyboard_check(vk_shift))
		{
			CurrentLine = clipboard_get_text();
			column = 99999;
		}
		else
		{
			paste(clipboard_get_text());
		}

		keyboard_string = "";
		snap_to_bottom();
		audio_play_sound(sfxBump, 1, false);
	}
	else if (keyboard_check_pressed(ord("C")) || keyboard_check_pressed(ord("X")))
	{
		clipboard_set_text(CurrentLine);
		keyboard_string = "";
		if (keyboard_check_pressed(ord("X")))
			CurrentLine = "";

		snap_to_bottom();
		audio_play_sound(sfxBump, 1, false);
	}
}

if (!keyboard_check(vk_shift))
{
	var change = (keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down));
	if (change != 0)
	{
		var valid_entries = [""];

		for (var ii = (array_length(global.ConsoleOutput) - 1); ii >= 0; ii--)
		{
			if (global.ConsoleOutput[ii].System == 0)
				array_push(valid_entries, global.ConsoleOutput[ii].Text);
		}

		var target_entry = HistoryOffset + change;
		if (target_entry < array_length(valid_entries) && target_entry >= 0)
		{
			audio_play_sound(sfxBump, 1, false);
			HistoryOffset += change;

			CurrentLine = valid_entries[target_entry];

			column = 9999;
            enforce_column();
			snap_to_bottom();
		}
	}
}

if (keyboard_string != "")
{
    paste(keyboard_string);

	if (keyboard_check_pressed(vk_anykey))
		audio_play_sound(sfxClick, 5, false);
    keyboard_string = "";
	snap_to_bottom();
}

handle_vertical();
handle_horizonal();
