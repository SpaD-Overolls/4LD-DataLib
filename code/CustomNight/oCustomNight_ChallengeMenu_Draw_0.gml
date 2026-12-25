/// PATCH


/// PREPEND
var CategoryData = (Category == -1) ? -1 : DataLib.PSC[Category]
/// END


/// REPLACE
if (Category >= 2)
    draw_text_ext(502, 32 + (c * 22) + 1, "These challenges aren't required for 100% completion. Play them only if you're up to the challenge!", 15, 132);
/// CODE
if (Category != -1 && !has_tag(CategoryData, "CountsTowardCompletion"))
{
    var notice = "These challenges aren't required for 100% completion." + (num_categories <= 6 ? "Play them only if you're up to the challenge!" : "")
    draw_text_ext(502, 32 + (c * 22) + 1, notice, 15, 132);
}
/// END


/// REPLACE
var Cleared = global.ClearedChallenges[ChallengeSet[c].ID];
/// CODE
var Cleared = stat_get(ChallengeSet[c], "CompletedChallenges")
/// END


/// REPLACE
for (c = 0; c < array_length(Challenges); c++)
/// CODE
var num_categories = array_length(Challenges)
var stop_point = num_categories > MaxPerPage ? MaxPerPage + 1 : num_categories
for (c = 0; c < stop_point; c++)
/// END


/// REPLACE
    var ButtX, ButtWidth;
/// CODE
    var ButtX = MainboxWidth + 16;
    var ButtWidth = 640 - (MainboxWidth + 16 + 160);
/// END


/// REPLACE
        ButtX = MainboxWidth + 16;
        var ButtY = (22 * c) - ChallengeButtonOffset;
        ButtWidth = 640 - (MainboxWidth + 16 + 160);
/// CODE
        var ButtY = (22 * c) - ChallengeButtonOffset;
/// END


/// REPLACE
draw_sprite(sShopItemSalvageIcons, ThisField[i], ItemX + 18, ItemY + 18);
/// CODE
var data = DataLib.UG[ThisField[i]]
draw_sprite(data.Sprite, data.ImageIndex, ItemX + 18, ItemY + 18);
/// END


/// REPLACE
draw_mechanic_box(Upgrade.Name + ": " + Upgrade.Desc);
/// CODE
draw_mechanic_box(value_or_method(Upgrade.Name) + ": " + value_or_method(Upgrade.Desc));
/// END