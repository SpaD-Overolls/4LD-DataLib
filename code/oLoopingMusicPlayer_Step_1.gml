/// PATCH

/// AFTER
var TrackEnd = audio_sound_get_loop_end(MusicPlaying);
/// CODE
if (TrackEnd == 0)
    TrackEnd = audio_sound_length(MusicPlaying);
/// END