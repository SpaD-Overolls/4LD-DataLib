/// PATCH


/// BEFORE
ImageApplied = true;
/// CODE
else if (is_struct(DataLib.ID[AnimatronicID]) && struct_get_with_fallback(DataLib.ID[AnimatronicID], "SalvageSprite", -1) != -1)
{
	StandaloneSprite = struct_get_with_fallback(DataLib.ID[AnimatronicID], "SalvageSprite", -1);
}
/// END

/// REPLACE
if (CustomSprite != -1)
/// CODE
var has_custom = !is_undefined(CustomSprite) && CustomSprite != -1 && sprite_exists(CustomSprite);
var has_standalone = !is_undefined(StandaloneSprite) && StandaloneSprite != -1 && sprite_exists(StandaloneSprite);

if (has_custom || has_standalone)
/// END

/// REPLACE
Texture = sprite_get_texture(CustomSprite, 0);
/// CODE
Texture = sprite_get_texture(has_custom ? CustomSprite : StandaloneSprite, 0);
/// END