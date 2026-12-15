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
            var num_id = global.data(key).ID
            var lvl = struct_get(preset_data.Roster, key)
            lvl = lvl == "SP" ? 21 : lvl
            global.AILevels[num_id] = lvl;
        }
    }

    // process events
    if (struct_exists_from_hash(preset_data, EventHashes.Events))
    {
        for (var i = 0; i < array_length(preset_data.Events); i++)
        {
            if (array_contains(EventsToIgnore, i))
                continue;
            
            var event = preset_data.Events[i]
            var condition = struct_exists_from_hash(event, EventHashes.Condition) ? event.Condition : true;

            if (!value_or_method(condition))
                continue;

            var timetype = struct_exists_from_hash(event, EventHashes.TimeType) ? event.TimeType : "Moment";
            var time = struct_exists_from_hash(event, EventHashes.Time) ? event.Time : undefined;
            var time_is_now = false;
            var timer = global.Timer;

            if (!is_undefined(time) && is_numeric(time))
            {
                if (timetype == "Interval")
                    time_is_now = (StartTime != timer && (timer - StartTime) % time == 0);
                else
                    time_is_now = get_time() == time;
            }

            if (time_is_now || is_undefined(time) || time == "Step")
            {
                if (struct_exists_from_hash(event, EventHashes.SetAi))
                {
                    var ais = struct_get_from_hash(event, EventHashes.SetAi)
                    var anims = struct_keys(ais)
                    for (var anim_i = 0; i < array_length(anims); i++)
                    {   
                        var key = anims[anim_i]
                        var anim_data = global.data(anims[anim_i])

                        if (is_undefined(anim_data))
                            continue;
                        
                        var lvl = struct_get(ais, key)
                        lvl = lvl == "SP" ? 21 : lvl
                        global.AILevels[anim_data.ID] = lvl
                    }
                }

                if (struct_exists_from_hash(event, EventHashes.Function))
                    event.Function()

                if (struct_exists_from_hash(event, EventHashes.Notification))
                    notification(event.Notification)

                if (is_undefined(time))
                    array_push(EventsToIgnore, i)
            }
        }
    }
}
/// END