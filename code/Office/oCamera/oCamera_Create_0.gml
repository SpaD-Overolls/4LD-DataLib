/// PATCH

/// APPEND
DataLib.setUpOfficeAnimatronics();
/// END


/// REPLACE
if (numbered_night())
{
    global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
if (numbered_night())
{
	reset_ai_levels();
/// END



/// REPLACE
if (global.Night == "Endless")
{
    global.AILevels = array_create(UnknownEnum.Value_201, 0);
/// CODE
if (global.Night == "Endless")
{
    reset_ai_levels();
/// END