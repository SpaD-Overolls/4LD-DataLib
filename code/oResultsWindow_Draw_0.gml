/// PATCH


/// BEFORE
for (var i = 0; i < array_length(global.Upgrades); i++)
/// CODE
var upgrade_data = get_upgrades()
/// END


/// REPLACE
draw_sprite(sShopItemSalvageIcons, global.Upgrades[i], x + 60 + TileX + 16, y + 128 + 16);
/// CODE
var upg = upgrade_data[global.Upgrades[i]]
draw_sprite(upg.Sprite, upg.ImageIndex, x + 60 + TileX + 16, y + 128 + 16);
/// END