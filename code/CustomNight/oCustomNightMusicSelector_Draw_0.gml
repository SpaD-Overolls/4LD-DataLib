/// PATCH


/// REPLACE
    TimeSetting--;
    Text = SettingsArray[TimeSetting][0];
/// CODE
    TimeSetting--;
    Text = value_or_method(SettingsArray[TimeSetting][0].CN);
/// END


/// REPLACE
    TimeSetting++;
    Text = SettingsArray[TimeSetting][0];
/// CODE
    TimeSetting++;
    Text = value_or_method(SettingsArray[TimeSetting][0].CN);
/// END


/// REPLACE
draw_set_halign(fa_right);
draw_text(x + 82, y + 1, Text);
/// CODE
draw_set_halign(fa_center);
draw_text(x + 68, y + 1, Text);
/// END