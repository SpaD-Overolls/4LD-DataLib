/// PATCH

/// AFTER
function get_tips(arg0, arg1 = -1)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	var tips = struct_get_with_fallback(entry, "Tips", [""]);
	
	if (arg1 == -99)
	{
		return tips;
	}
	
	if (arg0 < array_length(global.Skins))
	{
		if (global.Skins[arg0] > -1)
			tips = skin_get_attribute(arg0, "Tips", tips);
	}
	
	if (arg1 == -1)
        arg1 = ((stat_get(arg0, "DeathRecord") + global.FunValue[0]) * global.FunValue[1]) % array_length(tips);
    
    return tips[arg1];
}
/// END

function get_tips()
UTMT compile workaround; fstring is finnicky to compile otherwise
/// REPLACE
Tips[arg0] = [$"You were killed by {global.Descriptions[arg0][0]}."];
/// CODE
Tips[arg0] = ["You were killed by " + global.Descriptions[arg0][0] + "."];
/// END