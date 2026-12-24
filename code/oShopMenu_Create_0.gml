/// PATCH


/// AFTER
var OptionY = (12 + (32 * o)) - OptionYOffset;
/// CODE
var has_id = struct_exists(ShopInventory[o], "ID")
var ItemImage = has_id ? ShopInventory[o].ID : sShopItemSalvageIcons;
/// END


/// REPLACE
draw_sprite(sShopItemSalvageIcons, ShopInventory[o].Value, 352 - (480 * FadeIn), OptionY + 16);
/// CODE
var upg = get_upgrades(ShopInventory[o].Value)
draw_sprite(upg.Sprite, upg.ImageIndex, 352 - (480 * FadeIn), OptionY + 16);
/// END


/// REPLACE
draw_sprite(sShopItemSalvageIcons, ShopInventory[o].UpgradeLost, 352 - (480 * FadeIn), OptionY + 16);
/// CODE
var lost = get_upgrades(ShopInventory[o].UpgradeLost)
draw_sprite(lost.Sprite, lost.ImageIndex, 352 - (480 * FadeIn), OptionY + 16);
/// END


/// REPLACE
ItemIcon = sShopItemSalvageIcons;
/// CODE
var recieve = get_upgrades(ShopInventory[o].ID)
ItemIcon = recieve.Sprite;
ItemImage = recieve.ImageIndex;
/// END


/// BEFORE
if (!array_contains(["Reroll", "Reset", "Back"], ShopInventory[o].Name) && ItemIcon != sNOTHING)
/// CODE
if (global.Shop == UnknownEnum.Value_0 && has_id)
{
    var upg = get_upgrades(ShopInventory[o].ID)
    ItemIcon = upg.Sprite;
    ItemImage = upg.ImageIndex;
}
/// END


/// REPLACE
draw_sprite(ItemIcon, ShopInventory[o].ID, OptionPositions[0] - 20 - (480 * FadeIn), OptionY + 16);
/// CODE
draw_sprite(ItemIcon, ItemImage, OptionPositions[0] - 20 - (480 * FadeIn), OptionY + 16);
/// END