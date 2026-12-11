/// PATCH

/// BEFORE
var DescriptionText = "Select a game from the menu above!";
/// CODE
var data = global.data(SelectedMinigame, "Minigame");
/// END


/// REPLACE
DescriptionText = get_minigame_data(SelectedMinigame).Desc;
/// CODE
DescriptionText = value_or_method(get_minigame_data(SelectedMinigame).Desc);
/// END


/// REPLACE
draw_text_color(ButtonX + 21, ButtonY - 1, Data.Name, TexColor, TexColor, TexColor, TexColor, 1);
/// CODE
draw_text_color(ButtonX + 21, ButtonY - 1, value_or_method(Data.Name), TexColor, TexColor, TexColor, TexColor, 1);
/// END