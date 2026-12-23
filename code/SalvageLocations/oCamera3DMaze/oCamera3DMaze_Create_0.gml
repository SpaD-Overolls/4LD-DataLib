/// PATCH

function randomize_animatronics()
/// REPLACE
PossibleAnimatronics = countup_array(90, UnknownEnum.Value_40);
/// CODE
{
	for (var i = 0; i < array_length(DataLib.Arrays.Animatronic); i++)
	{
		var entry = DataLib.Arrays.Animatronic[i];
		// the infernal 47 are handled by the code already
		if (entry.AnimID < 47)
			continue;
		
		if (array_contains(entry.Tags, "NotInSalvageLocations"))
			continue;

		if (!value_or_method(struct_get_with_fallback(entry, "InBackdoorPool", true)))
			continue;
		
		// we store the index to the animatronic in the group array, not the animatronics id
		array_push(PossibleAnimatronics, i);
		
	}
}
/// END


/// REPLACE
    if (array_length(global.ShuffleData.Animatronics) < 91)
    {
        var LastAnimatronic = array_length(global.ShuffleData.Animatronics);
        
        for (var a = LastAnimatronic; a <= 90; a++)
            array_push(global.ShuffleData.Animatronics, a);
    }
/// CODE
	var anims = DataLib.Arrays.Animatronic
	var total_anims = array_length(anims)
    if (array_length(global.ShuffleData.Animatronics) < total_anims)
    {
        for (var a = 0; a < total_anims; a++)
		{
			if (array_contains(global.ShuffleData.Animatronics, anims[a].AnimID))
				continue;

			array_push(global.ShuffleData.Animatronics, anims[a].AnimID)

			if (array_length(global.ShuffleData.Animatronics) == total_anims)
				break;
		}
    }
/// END


/// REPLACE
    for (var i = 0; i < array_length(PossibleAnimatronics); i++)
    {
        var CurID = PossibleAnimatronics[i];
        var PriorityVal = irandom(3);
        
        if (!FullPool && array_contains([UnknownEnum.Value_41, UnknownEnum.Value_40, UnknownEnum.Value_42, UnknownEnum.Value_43, UnknownEnum.Value_44, UnknownEnum.Value_45, UnknownEnum.Value_46], CurID))
            PriorityVal++;
        
        if (!global.UnlockedAnimatronics[CurID])
            PriorityVal += max(3 - i, 1);
        
        PossibleAnimatronics[i] = 
        {
            ID: CurID,
            Priority: PriorityVal
        };
    }
/// CODE
    for (var i = 0; i < array_length(PossibleAnimatronics); i++)
    {
        var CurID = DataLib.Arrays.Animatronic[PossibleAnimatronics[i]].ID;
        var PriorityVal = irandom(3);
        
        if (!FullPool && array_contains([UnknownEnum.Value_41, UnknownEnum.Value_40, UnknownEnum.Value_42, UnknownEnum.Value_43, UnknownEnum.Value_44, UnknownEnum.Value_45, UnknownEnum.Value_46], CurID))
            PriorityVal++;
        
		// priority boost should apply only to characters that use standard unlock conditions
        if (!is_unlocked(CurID) && (!is_method(struct_get_with_fallback(DataLib.ID[CurID], "Unlocked", false))) || array_contains(DataLib.ID[CurID].Tags, "BoostBackdoorChanceIfNotUnLocked"))
            PriorityVal += max(3 - i, 1);
        
        PossibleAnimatronics[i] = 
        {
            ID: CurID,
            Priority: PriorityVal,
            Index : PossibleAnimatronics[i]
        };
    }

    var context = {
        PossibleAnimatronics : PossibleAnimatronics,
        FullPool : FullPool
    }
    run_hook("BackdoorRandomization", context)
/// END


/// REPLACE
AnimatronicID = Shufflers[PossibleAnimatronics[i].ID];
/// CODE
AnimatronicID = Shufflers[PossibleAnimatronics[i].Index];
/// END