/// PATCH

/// REPLACE
            if (global.Difficulty > global.EndlessStickers[ID])
            {
                global.EndlessStickers[ID] = global.Difficulty;
/// CODE
            if (global.Difficulty > sticker_get(ID))
            {
                sticker_set(ID, global.Difficulty)
/// END