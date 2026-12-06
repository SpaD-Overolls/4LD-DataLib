/// PATCH

/// REPLACE
generate_extras_descriptions(other.ModsMenu, other.ModsMenu ? array_length(other.ModNames) : 202);
/// CODE
generate_extras_descriptions(other.ModsMenu, other.ModsMenu ? array_length(other.ModNames) : array_length(DataLib.ID));
/// END

/// REPLACE
        if (ShowStickers && !ModsMenu && global.EndlessStickers[ID] > -1)
            draw_sprite_ext(sEndlessStickers, global.EndlessStickers[ID], TileX, TileY, TileSize, TileSize, TileAngle, c_white, 1);
/// CODE
        if (ShowStickers && !ModsMenu && sticker_get(ID) > -1)
            draw_sprite_ext(sEndlessStickers, sticker_get(ID), TileX, TileY, TileSize, TileSize, TileAngle, c_white, 1);
/// END

/// REPLACE
        if (ShowStickers && !ModsMenu && (ID >= UnknownEnum.Value_159 && ID <= UnknownEnum.Value_179) && global.EndlessGuardStickers[ID - UnknownEnum.Value_159] > -1)
            draw_sprite_ext(sEndlessStickers, global.EndlessGuardStickers[ID - UnknownEnum.Value_159], TileX, TileY, TileSize, TileSize, TileAngle, c_white, 1);
/// CODE
	// DataLib fuses EndlessStickers and EndlessGuardStickers into the same stat, so the second draw call is not needed
/// END