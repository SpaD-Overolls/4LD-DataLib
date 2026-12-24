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