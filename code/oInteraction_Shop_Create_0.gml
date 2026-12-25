/// PATCH


/// BEFORE
    if (SortByPrice)
/// CODE
    var context = {
        ShopInventory : ShopInventory,
        RerollsAvailable : RerollsAvailable,
        SortByPrice : SortByPrice
    }
    run_hook("GetShopInventory", context)
    RerollsAvailable = context.RerollsAvailable;
/// END


/// REPLACE
                var UpgradeID = AvailableUpgrades[i];
                var Upgrade = UpgradeList[UpgradeID];
                
                if (array_contains(arg0, UpgradeID) || UpgradeID == UnknownEnum.Value_41)
                    continue;
                
                array_push(ShopInventory, 
                {
                    Name: Upgrade.Name,
                    Desc: Upgrade.Desc,
                    Price: calc_price(Upgrade.Price),
                    ID: UpgradeID
                });
/// CODE
                var Upgrade = global.data(AvailableUpgrades[i], "Upgrade");
                var UpgradeID = Upgrade.ID;
                
                if (array_contains(arg0, UpgradeID) || UpgradeID == UnknownEnum.Value_41)
                    continue;
                
                array_push(ShopInventory, 
                {
                    Name: value_or_method(Upgrade.Name),
                    Desc: value_or_method(Upgrade.Desc),
                    Price: calc_price(Upgrade.Price),
                    ID: UpgradeID,
                    Sprite: Upgrade.Sprite
                });
/// END