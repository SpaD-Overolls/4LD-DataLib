/// PATCH

/// REPLACE
global.Skins = array_create(202, -1);
/// CODE
global.Skins = array_create(array_length(DataLib.ID), -1);
/// END


/// BEFORE
draw_sprite_stretched(sUIBox_Black, 2 + global.RandomizeSkins, BoxX, BoxY, 16, 16);
/// CODE
draw_sprite_stretched(sUIBox_Black, 2 + ShowDataLibKeys, BoxX, BoxY, 16, 16);
draw_text(BoxX + 30, BoxY - 2, "Show DataLib Keys");
if (mouse_in_zone(BoxX, BoxY, 16, 16))
{
    HoveredText = "DataLib keys will be shown instead of numeric IDs.";
    if (mouse_check_button_pressed(mb_left))
    {
        ShowDataLibKeys = !ShowDataLibKeys;
        audio_play_sound(sfxBump, 5, false);
    }
}
BoxY += 24;
/// END


/// BEFORE
if (TilesPerEntry[i] == 0 && !ShowAll)
/// CODE
if (!has_tag(i, "SupportsSkins"))
	continue;
/// END


/// AFTER
EntryText = $"{i + 1}: {global.Descriptions[i][0]}\n";
/// CODE
if (ShowDataLibKeys)
	EntryText = $"{DataLib.ID[i].Key}: {global.Descriptions[i][0]}\n"; 
/// END