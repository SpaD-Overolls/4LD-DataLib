/// PATCH

/// AFTER
function get_upgrades(arg0 = -1)
{
/// CODE
    if (instance_exists(DataLib) && DataLib.Ready)
    {
        if (!is_numeric(arg0) || arg0 >= 0)
	        return global.data(arg0, "Upgrade")
        else
        {
            var ret = []
            array_copy(ret, 0, DataLib.UG, 0, infinity)
            return ret;
        }
    }
/// END


/// REPLACE
global.UpgradeRecord[arg0]++;
/// CODE
if (arg0 <= 65)
    global.UpgradeRecord[arg0]++;
stat_add(arg0, "TimesBought", 1, "Upgrade")
/// END


/// REPLACE
    for (var i = 0; i < array_length(global.Upgrades); i++)
    {
        if (array_contains(ItemDowngrades, global.Upgrades[i]))
            array_delete(global.Upgrades, i, 1);
    }
/// CODE
    for (var i = 0; i < array_length(ItemDowngrades); i++)
    {
        var downg_ind = array_get_index(global.Upgrades, global.data(ItemDowngrades[i], "Upgrade").ID)
        if (downg_ind != -1)
            array_delete(global.Upgrades, downg_ind, 1)
    }
/// END


/// BEFORE
if (UpgradeList[i].Name == "")
/// CODE
var context = {
    Upgrade : UpgradeList[i],
    InPool : true
}
run_hook("UpgradeInPool", context)
if (!context.InPool)
    continue;

if (!value_or_method(UpgradeList[i].InPool))
    continue;
/// END


/// REPLACE
                var NextStepID = Upgrade.StepUp[irandom(array_length(Upgrade.StepUp) - 1)];
                var NextStep = UpgradeList[NextStepID];
/// CODE
                var NextStepIndex = Upgrade.StepUp[irandom(array_length(Upgrade.StepUp) - 1)]
                var NextStep = global.data(NextStepIndex, "Upgrade");
                var NextStepID = NextStep.ID;
/// END


/// REPLACE
var StepUpStepUpArray = UpgradeList[StepUpArray[n]].StepUp;
/// CODE
var StepUpStepUpArray = global.data(StepUpArray[n], "Upgrade").StepUp;
/// END