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



/// AFTER
function ai_set(arg0, arg1)
{
/// CODE
    // convert a key to numeric id
    if (is_string(arg0))
    {
        arg0 = global.data(arg0).ID
    }
/// END