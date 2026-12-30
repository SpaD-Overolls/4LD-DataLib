/// PATCH

/// AFTER
function define_music_loops()
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
    for (var i = 0; i < array_length(DataLib.MUS); i++)
    {
        var data = DataLib.MUS[i];
        if (!data.Loop)
            continue;
        
        audio_sound_loop_start(data.File, value_or_method(struct_get_with_fallback(data, "LoopStart", 0)));
        audio_sound_loop_end(data.File, value_or_method(struct_get_with_fallback(data, "LoopEnd", 0)));
    }
    exit;
}
/// END