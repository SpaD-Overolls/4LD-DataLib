/// PATCH

function get_voicelines()
/// REPLACE
if ((arg0 < UnknownEnum.Value_159 || arg0 > UnknownEnum.Value_179) || global.EndlessGuardStickers[arg0 - UnknownEnum.Value_159] > -1 || global.DevMode)
/// CODE

// TODO: rewrite this to be multi-group compatible
if (!in_group(arg0, "Guard") || sticker_get(arg0) > -1 || global.DevMode)

/// END


function generate_extras_descriptions()
/// BEFORE
var Character = UnknownEnum.Value_0;
/// CODE
for (var char = 0; char < array_length(DataLib.ID); char++)
{
	var entry = DataLib.ID[char];
	
	if (!is_struct(entry))
		continue;
	
	with(ExtrasDatabase[char])
	{
		Desc = struct_get(entry, "ExtrasDesc", ["This character doesn't have a description.","This character doesn't have developer notes."]);
		Image = struct_get(entry, "ExtrasRender", sNOTHING);
	}
}
/// END


function generate_extras_descriptions()
bugfix - vanilla creates an unintentional mod limit here
/// REPLACE
Name: global.Descriptions[Character][0],
/// CODE
Name: arg0 ? "Unknown" : global.Descriptions[Character][0],
/// END


/// AFTER
function get_jumpscares_per_char(arg0)
{
/// CODE
if (arg0 >= 0 && instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	return value_or_method(struct_get(entry, "JumpscareCount", {}));
}
/// END


/// AFTER
function get_animatronic_scream(arg0, arg1, arg2 = true)
{
/// CODE
// TODO: Skin support
if (instance_exists(DataLib) && DataLib.Ready)
{
	var char = DataLib.ID[arg0];
	if (struct_exists(char, "Scream"))
	{
		if (is_array(char.Scream))
		{
			return char.Scream[arg1];
		}
		else
		{
			return char.Scream;
		}
	}
	else
	{
		return sfxJumpscareNormal;
	}
}
/// END


function get_voicelines()
/// AFTER
var voicelineDatabase = voiceline_database(arg0);
/// CODE
// this is a hack. idk why it goes undefined here
if (!is_struct(voicelineDatabase))
    voicelineDatabase = {};
/// END