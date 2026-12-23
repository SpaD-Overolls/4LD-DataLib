/// PATCH

/// AFTER
function voiceline_database(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	if (is_struct(entry))
		return value_or_method(struct_get_with_fallback(entry, "Voicelines", {}));
	else
		return {};
}
/// END


/// REPLACE
arg1 = ((global.DeathRecord[arg0] + global.FunValue[0]) * global.FunValue[1]) % array_length(VoiceLines);
/// CODE
arg1 = ((stat_get(arg0, "DeathRecord") + global.FunValue[0]) * global.FunValue[1]) % array_length(VoiceLines);
/// END