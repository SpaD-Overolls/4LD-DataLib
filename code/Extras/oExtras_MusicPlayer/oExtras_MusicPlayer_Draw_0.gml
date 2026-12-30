/// PATCH


/// REPLACE
MusicList[i].Unlocked = true;
/// CODE
var dont = true;
/// END

/// REPLACE
if (clicked(0 + (MenuOffset + 6), YPos + 30, 194, 14) && YPos > -14 && YPos < 281 && MusicList[i].Unlocked)
/// CODE
if (clicked(0 + (MenuOffset + 6), YPos + 30, 194, 14) && YPos > -14 && YPos < 281 && (is_unlocked(MusicList[i]) || global.DevMode))
/// END


/// REPLACE
if (!MusicList[i].Unlocked)
/// CODE
if (!is_unlocked(MusicList[i]) && !global.DevMode)
/// END

/// REPLACE
var Text = MusicList[i].Name;
/// CODE
var Text = value_or_method(MusicList[i].Name);
/// END

/// REPLACE
draw_text(MenuOffset + 11, 320, MusicList[Selected].OrgName);
/// CODE
if (struct_exists(MusicList[Selected], "OrgName"))
    draw_text(MenuOffset + 11, 320, value_or_method(MusicList[Selected].OrgName));
/// END


/// REPLACE
draw_text(MenuOffset + 11, 334, MusicList[Selected].OrgGame);
/// CODE
if (struct_exists(MusicList[Selected], "OrgGame"))
    draw_text(MenuOffset + 11, 334, value_or_method(MusicList[Selected].OrgGame));
/// END

/// AFTER
var FredFrame = 0;
/// CODE 
var BPM = value_or_method(struct_get_with_fallback(MusicList[Selected], "BPM", 120));
/// END


/// REPLACE
FredFrame = ((DanceFrame * 0.1 * (MusicList[Selected].BPM / 120)) % 12) + 1;
/// CODE
FredFrame = ((DanceFrame * 0.1 * (BPM / 120)) % 12) + 1;
/// END

/// REPLACE
FredFrame = ((DanceFrame * 0.13333333333333333 * (MusicList[Selected].BPM / 120)) % 4) + 1;
/// CODE
FredFrame = ((DanceFrame * 0.13333333333333333 * (BPM / 120)) % 4) + 1;
/// END

/// REPLACE
FredFrame = ((DanceFrame * 0.13333333333333333 * (MusicList[Selected].BPM / 120)) % 8) + 1;
/// CODE
FredFrame = ((DanceFrame * 0.13333333333333333 * (BPM / 120)) % 8) + 1;
/// END