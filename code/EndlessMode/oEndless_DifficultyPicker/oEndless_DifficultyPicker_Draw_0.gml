/// PATCH

/// REPLACE
draw_text(ButtonX + 6 + 17, ButtonY + 1, $"{StickerPercent}/{91}");
/// CODE
draw_text(ButtonX + 6 + 17, ButtonY + 1, $"{StickerPercent}/{array_length(DataLib.Arrays.Animatronic)}");
/// END


/// REPLACE
            for (var s = 0; s <= 90; s++)
            {
                if (global.EndlessStickers[s] >= global.Difficulty)
                    StickerPercent++;
            }
/// CODE
            for (var s = 0; s < array_length(DataLib.Arrays.Animatronic); s++)
            {
                if (sticker_get(DataLib.Arrays.Animatronic[s]) >= global.Difficulty)
                    StickerPercent++;
            }
/// END