/// PATCH

/// APPEND
DataLib.setUpOfficeAnimatronics();
/// END


/// REPLACE
if (numbered_night())
{
    global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
if (global.Night == "Custom" && global.Challenge != undefined)
{
    var preset_data = DataLib.PS[global.Challenge]
    ActivationsAtStart = [];
    ActivationsBeforeStart = [];
    EventsToIgnore = [];
    EventHashes = {
        Time : variable_get_hash("Time"),
        TimeType : variable_get_hash("TimeType"),
        Condition : variable_get_hash("Condition"),
        SetAi : variable_get_hash("SetAi"),
        Function : variable_get_hash("Function"),
        Notification : variable_get_hash("Notification"),
        Events : variable_get_hash("Events")
    }
    var preset_animatronics = struct_keys(preset_data.Roster)
    for (var i = 0; i < array_length(preset_animatronics); i++)
    {
        var key = preset_animatronics[i]
        var animatronic_data = global.data(key)
        if (animatronic_data.ScheduleType == 2)
            array_push(ActivationsBeforeStart, key)
        else
            array_push(ActivationsAtStart, key)
    }
}

if (global.Night != "Custom" || global.Challenge != undefined)
    reset_ai_levels();

if (numbered_night())
{
/// END



/// REPLACE
if (global.Night == "Endless")
{
    global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
if (global.Night == "Endless")
{
/// END



/// AFTER
function ai_set(arg0, arg1)
{
/// CODE
    // convert a key to numeric id
    if (is_string(arg0))
    {
        arg0 = global.data(arg0).ID
    }
/// END