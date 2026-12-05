/// PATCH

/// AFTER
function voiceline_database(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	return value_or_method(struct_get(entry, "Voicelines", {}));
}
/// END