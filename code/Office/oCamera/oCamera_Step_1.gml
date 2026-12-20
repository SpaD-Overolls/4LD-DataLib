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
    var preset_data = DataLib.PS[global.Challenge]

    if (StartOfNight || HeadStart || HeadStartPlus || LateStart)
    {
        var ais_to_set = (get_time() < Hour) ? ActivationsBeforeStart : array_concat(ActivationsBeforeStart, ActivationsAtStart);
        for (var i = 0; i < array_length(ais_to_set); i++)
        {
            var key = ais_to_set[i]
            var lvl = struct_get(preset_data.Roster, key)
            lvl = lvl == "SP" ? 21 : lvl
            ai_set(key, lvl)
        }
    }
}
/// END


/// BEFORE
enum UnknownEnum
/// CODE
// process events
for (var i = 0; i < array_length(Events); i++)
{
    if (array_contains(EventsToIgnore, i))
        continue;
    
    var event = Events[i]
    var condition = struct_exists(event, "Condition") ? event.Condition : true;

    if (!value_or_method(condition))
        continue;

    var timetype = struct_exists(event, "TimeType") ? event.TimeType : "Moment";
    var time = struct_exists(event, "Time") ? event.Time : undefined;
    var time_is_now = false;
    var timer = global.Timer;

    if (!is_undefined(time) && is_numeric(time))
    {
        if (timetype == "Interval")
            time_is_now = (StartTime != timer && floor((timer * 60)) % time == 0);
        else
            time_is_now = time == timer / 60;
    }

    if (time_is_now || is_undefined(time) || time == "Step")
    {
        if (struct_exists(event, "SetAi"))
        {
            var ais = event.SetAi
            var anims = struct_keys(ais)
            for (var anim_i = 0; i < array_length(anims); i++)
            {   
                var key = anims[anim_i]
                var anim_data = global.data(anims[anim_i])

                if (is_undefined(anim_data))
                    continue;
                
                var lvl = struct_get(ais, key)
                lvl = lvl == "SP" ? 21 : lvl
                ai_set(anim_data.ID, lvl)
            }
        }

        if (struct_exists(event, "Function"))
            event.Function()

        if (struct_exists(event, "Notification"))
            notification(event.Notification)

        if (is_undefined(time))
            array_push(EventsToIgnore, i)
    }
}
/// END


/// REPLACE
    if (StartOfNight || HeadStart || HeadStartPlus || LateStart)
    {
        var StarterLevel = lerp(8, 12, global.Difficulty / 4);
        var Round10Level = StarterLevel + 5;
        var DiffFactor = lerp(StarterLevel, Round10Level, global.EndlessRound / 10);
        DiffFactor += max(0, 5 - global.EndlessRound);
        DiffFactor -= (global.DeathsThisRound * 2);
        DiffFactor *= ((1 + guard_ability(UnknownEnum.Value_10)) * AggroMultiplier);
        
        if (instance_exists(oFredbear))
            DiffFactor *= 0.66;
        
        DiffFactor = clamp(DiffFactor, 0, 20);
        var Array = (get_time() < Hour) ? ActivationsBeforeStart : array_concat(ActivationsBeforeStart, ActivationsAtStart);
        
        for (var i = 0; i < array_length(Array); i++)
        {
            if (array_contains(global.EndlessInventory.WhackedChars, Array[i]) && global.AILevels[Array[i]] == 0)
                notification($"{global.Descriptions[Array[i]][0]} has been reactivated!", 2);
            
            global.AILevels[Array[i]] = clamp(DiffFactor, 1, 20);
        }
    }
/// CODE
    if (StartOfNight || HeadStart || HeadStartPlus || LateStart)
    {
        var StarterLevel = lerp(8, 12, global.Difficulty / 4);
        var Round10Level = StarterLevel + 5;

        var Array = (get_time() < Hour) ? ActivationsBeforeStart : array_concat(ActivationsBeforeStart, ActivationsAtStart);
        ai_set(Array, lerp(StarterLevel, Round10Level, global.EndlessRound / 10))
    }
/// END