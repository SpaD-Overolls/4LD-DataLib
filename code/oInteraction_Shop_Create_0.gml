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