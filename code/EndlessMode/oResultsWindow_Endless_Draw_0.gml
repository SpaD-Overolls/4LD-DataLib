/// PATCH


/// REPLACE
draw_sprite(sShopItemSalvageIcons, global.Upgrades[i], x + 60 + TileX + 16, y + 128 + 16);
/// CODE
var data = get_upgrades(global.Upgrades[i])
draw_sprite(data.Sprite, data.ImageIndex, x + 60 + TileX + 16, y + 128 + 16);
/// END