/// PATCH

/// REPLACE
                CurrentOptions[i] = Upgrades[global.Upgrades[i]].Name;
                DescriptionList[i] = Upgrades[global.Upgrades[i]].Desc;
/// CODE
                CurrentOptions[i] = value_or_method(Upgrades[global.Upgrades[i]].Name);
                DescriptionList[i] = value_or_method(Upgrades[global.Upgrades[i]].Desc);
/// END