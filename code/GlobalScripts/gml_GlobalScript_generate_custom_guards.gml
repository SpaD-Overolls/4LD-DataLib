/// PATCH

function generate_face_tiles()
/// REPLACE
for (var i = 0; i < UnknownEnum.Value_201; i++)
/// CODE
if (!instance_exists(DataLib) || !DataLib.Ready)
	exit;

for (var i = 0; i < array_length(DataLib.ID); i++)
/// END


/// AFTER
        folder = file_find_next();
/// CODE
		// if this was a search for skins for a particular animatronic, keep searching through for keys
		if (folder == "" && arg0 == "skins" && string_digits(arg1) != "")
		{
			file_find_close();
			var anim_id = string_to_int_before_underscore(arg1);
			arg1 = ""; // clear arg1 so this doesnt conditional doesnt run again

			folder = file_find_first(working_directory + arg0 + "/" + DataLib.ID[anim_id].Key + "_*", 16);
		}
/// END


/// BEFORE
    global.GuardAmount = array_length(global.GuardNames);
/// CODE
	file_find_close(); // they never close this file find in vanilla
/// END