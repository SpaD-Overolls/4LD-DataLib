/// PATCH

/// AFTER
    if (array_contains(global.GuardParameters.disabled_shops, ID))
        PossibleShops[i].Likelihood -= 99;
/// CODE
    var context = {
        CurrentShop : ID,
        Likelihood : PossibleShops[i].Likelihood
    }
    run_hook("GetShopLikelihood", context)
    PossibleShops[i].Likelihood = context.Likelihood
/// END