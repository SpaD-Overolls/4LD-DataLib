/// PATCH


/// REPLACE
for (var i = 0; i < array_length(global.Upgrades); i++)
    draw_sprite(sShopItemSalvageIcons, global.Upgrades[i], BoxX + 4 + (i * EntrySpace) + 18, BoxY + 174 + 18);
/// CODE
var upgrade_data = get_upgrades()
for (var i = 0; i < array_length(global.Upgrades); i++)
{
    var data = upgrade_data[global.Upgrades[i]]
    draw_sprite(data.Sprite, data.ImageIndex, BoxX + 4 + (i * EntrySpace) + 18, BoxY + 174 + 18);
}
/// END