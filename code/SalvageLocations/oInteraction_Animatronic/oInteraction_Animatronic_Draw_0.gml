/// PATCH


/// BEFORE
ImageApplied = true;
/// CODE
else if (struct_get(DataLib.ID[AnimatronicID], "SalvageSprite", -1) != -1)
{
	StandaloneSprite = struct_get(DataLib.ID[AnimatronicID], "SalvageSprite", -1);
}
/// END

/// REPLACE
if (CustomSprite != -1)
/// CODE
if (CustomSprite != -1 || StandaloneSprite != -1)
/// END

/// REPLACE
Texture = sprite_get_texture(CustomSprite, 0);
/// CODE
Texture = sprite_get_texture(CustomSprite != 1 ? CustomSprite : StandaloneSprite, 0);
/// END