/// PATCH


/// REPLACE
    for (var i = 0; i < 90; i++)
    {
        if (!array_contains(global.AllTimeSalvages, i) && global.UnlockedAnimatronics[i])
            array_push(Killables, i);
    }
/// CODE
    for (var i = 0; i < array_length(DataLib.Arrays.Animatronic); i++)
    {
        var anim = DataLib.Arrays.Animatronic[i]
        if (!array_contains(global.AllTimeSalvages, anim.ID) && is_unlocked(anim))
            array_push(Killables, anim.ID);
    }
/// END