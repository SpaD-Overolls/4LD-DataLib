/// PATCH

/// REPLACE
if (global.Difficulty > global.EndlessStickers[ID])
/// CODE
if (global.Difficulty > sticker_get(ID))
/// END

/// REPLACE
global.EndlessStickers[ID] = global.Difficulty;
/// CODE
sticker_set(ID, global.Difficulty);
/// END


/// REPLACE
    for (var i = 0; i <= 90; i++)
    {
        if (global.EndlessStickers[i] < BestSticker)
            BestSticker = global.EndlessStickers[i];
    }
/// CODE
	for (var i = 0; i < array_length(Data.ID); i++)
	{
		var data = global.data(i);
		
		if (!in_group(data, "Animatronic"))
			continue;
		
		var this_sticker = sticker_get(i);
		
		if (this_sticker < BestSticker)
			BestSticker = this_sticker;
	}
/// END

// TODO: TODO: TODO: TODO:
// GUARD STICKERS | GUARD STICKERS | GUARD STICKERS
