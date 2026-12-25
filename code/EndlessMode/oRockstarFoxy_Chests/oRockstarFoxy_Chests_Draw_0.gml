/// PATCH


/// REPLACE
sprite = sShopItemSalvageIcons;
/// CODE
var upgrade_data = get_upgrades(Reward.ID);
sprite = upgrade_data.Sprite;
img = upgrade_data.ImageIndex;
/// END
