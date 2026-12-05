/// PATCH

/// AFTER
function voiceline_database(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	if (is_struct(entry))
		return value_or_method(struct_get(entry, "Voicelines", {}));
	else
		return {};
}
/// END