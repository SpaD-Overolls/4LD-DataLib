/// PATCH


/// PREPEND
var CategoryData = (Category == -1) ? -1 : DataLib.PSC[Category]
/// END


/// REPLACE
if (Category >= 2)
/// CODE
if (Category != -1 && !has_tag(CategoryData, "CountsTowardCompletion"))
/// END