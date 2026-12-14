/// PATCH


/// AFTER
var Hour = StartTime / 60;
/// CODE
if (global.Night == "Custom" && global.Challenge != undefined)
{
    
    var StartOfNight = get_time() == Hour;
    var HeadStart = get_time() == (Hour - (floor(speedup_seconds(15)) / 60));
    var HeadStartPlus = get_time() == (Hour - (floor(speedup_seconds(30)) / 60));
    var LateStart = get_time() == (Hour + (floor(speedup_seconds(30)) / 60));

    if (StartOfNight || HeadStart || HeadStartPlus || LateStart)
    {
        var ais_to_set = (get_time() < Hour) ? ActivationsBeforeStart : array_concat(ActivationsBeforeStart, ActivationsAtStart);
        var preset_data = DataLib.PS[global.Challenge]
        for (var i = 0; i < array_length(ais_to_set); i++)
        {
            var key = ais_to_set[i]
            var num_id = global.data(key).ID
            var lvl = struct_get(preset_data.Roster, ais_to_set[i])
            lvl = lvl == "SP" ? 21 : lvl
            global.AILevels[num_id] = struct_get(preset_data.Roster, lvl)
        }
    }
}
/// END