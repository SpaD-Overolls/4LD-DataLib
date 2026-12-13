/// PATCH


/// PREPEND
var CategoryData = (Category == -1) ? -1 : DataLib.PSC[Category]
/// END


/// REPLACE
if (Category >= 2)
/// CODE
if (Category != -1 && !has_tag(CategoryData, "CountsTowardCompletion"))
/// END


/// REPLACE
var Cleared = global.ClearedChallenges[ChallengeSet[c].ID];
/// CODE
var Cleared = stat_get(ChallengeSet[c], "CompletedChallenges")
/// END