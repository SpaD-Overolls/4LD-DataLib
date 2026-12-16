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
    exit;
}
/// CODE
for (var char = 0; char < array_length(DataLib.ID); char++)
{
	var entry = DataLib.ID[char];
	
	if (!is_struct(entry))
		continue;
	
	if (struct_exists(entry, "ExtrasRender"))
	{
		if (is_handle(entry.ExtrasRender) && sprite_exists(entry.ExtrasRender))
			ExtrasDatabase[char].Image = entry.ExtrasRender;
	}
	
	if (struct_exists(entry, "ExtrasDesc"))
	{
		if (is_array(entry.ExtrasDesc))
			ExtrasDatabase[char].Desc = entry.ExtrasDesc;
		else if (is_string(entry.ExtrasDesc))
			ExtrasDatabase[char].Desc[0] = entry.ExtrasDesc;
	}
}
/// END


/// AFTER
function get_jumpscares_per_char(arg0)
{
/// CODE
if (arg0 >= 0 && instance_exists(DataLib) && DataLib.Ready)
{
	var entry = global.data(arg0);
	if (is_undefined(entry))
		return 0;
	if (struct_exists(entry, "JumpscareCount"))
		return value_or_method(entry.JumpscareCount);
	else
		return is_nonlethal(arg0, false) ? 0 : 1;
}
/// END


/// AFTER
function get_jumpscare_templates(arg0, arg1 = -1, arg2 = [])
{
/// CODE
	if (is_undefined(global.data(arg0)))
		return [];
/// END


/// AFTER
function get_animatronic_scream(arg0, arg1, arg2 = true)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready && (global.Skins[arg0] < 0 || !arg2))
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


/// AFTER
function string_to_int_before_underscore(arg0)
{
    try
    {
/// CODE
		/// convert a key prefix into an id
        if (string_char_at(arg0, 1) = "c")
        {
			var ret = undefined;
			var key_len = 0;
            for (var i = 0; i < array_length(DataLib.ID); i++)
            {
                if (!is_struct(DataLib.ID[i]))
			        continue;
                
                if (!has_tag(i, "SupportsSkins"))
			        continue;
				
				// check keys and take the longest one that's a match
				// we don't break after the first match, so that i.e. a mod with c_MOD_jake and c_MOD_jake_jr dont get confused for each other
				var key = DataLib.ID[i].Key
				var cur_key_len = string_length(key)
                if (string_starts_with(arg0, key) && cur_key_len > key_len)
                {
                    ret = i;
					key_len = cur_key_len;
                }
            }
			return ret
        }
/// END


/// REPLACE
        var ReturnVal = int64(string_copy(arg0, 0, 2)) - 1;
/// CODE
		var ReturnVal = int64(string_copy(arg0, 0, string_pos("_", arg0) - 1)) - 1;
/// END


/// REPLACE
        show_message($"ERR: Your skin file \"{arg0}\" does not start with a number, and thus cannot be read.");
/// CODE
        show_message($"ERR: Your skin file \"{arg0}\" does not start with a number or valid key, and thus cannot be read.");
/// END


function get_jumpscare_templates()
/// AFTER
    for (var i = 0; i < get_jumpscares_per_char(arg0); i++)
    {
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var data = global.data(arg0);
	if (struct_exists(data, "JumpscareTemplate"))
	{
		array_push(returnArr, method_or_value(data.JumpscareTemplate, i, arg1));
		if (!is_method(data.JumpscareTemplate))
		{
			returnArr[array_length(returnArr) - 1].JumpID = i;
			returnArr[array_length(returnArr) - 1].JumpSprite = arg1;
		}
		continue;
	}
}
/// END



function generate_extras_descriptions()
/// REPLACE
            var JumpscareSpriteNumber = get_jumpscares_per_char(_JumpID);
/// CODE
			var JumpscareSpriteNumber = 0
			if (global.data(_JumpID))
				JumpscareSpriteNumber = get_jumpscares_per_char(_JumpID);
			else
			{
				/*
				/// originally i was gonna try to infer the jumpscares based on sprites but that was a lot more troublesome than it was worth
				var path = working_directory + "skins/" + folders[i] + "/"
				if (file_exists(path + JumpscareSprites[1]))
					JumpscareSpriteNumber = 1;
				else
				{
					while (file_exists(path + "jumpscare" + string(JumpscareSpriteNumber + 1) + "_head"))
						JumpscareSpriteNumber++;
				}
				*/
				JumpscareSpriteNumber = 0;
			}
/// END