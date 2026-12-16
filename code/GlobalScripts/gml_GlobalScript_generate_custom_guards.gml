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
    var folder = file_find_first(working_directory + arg0 + "/" + arg1, 16);
/// CODE
	// i tried to do this with a function so i didnt have to write this twice but trying to a function within a function with local vars involved is just not gonna work cleanly
	if (arg0 == "skins" && string_digits(arg1) != "")
	{
		var anim_id = string_to_int_before_underscore(arg1);
		if (array_length(DataLib.ID) <= anim_id || is_undefined(DataLib.ID[anim_id]))
		{
			file_find_close();
			return []
		}
		if (folder == "")
		{
			file_find_close();
			arg1 = ""; // clear arg1 so this doesnt conditional doesnt run again
			folder = file_find_first(working_directory + arg0 + "/" + DataLib.ID[anim_id].Key + "_*", 16);
		}
	}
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


/// BEFORE
    return folders;
/// CODE
	if (arg0 == "skins" && arg1 == "*")
	{
		// sort skins folder array to make sure skins that use key prefixes still appear next to ones using traditional ids
		array_sort(folders, function(current, next)
		{
			var current_id = string_to_int_before_underscore(current);
			var next_id = string_to_int_before_underscore(next);
			if (!is_int64(current_id))
				return 1
			if (!is_int64(next_id))
				return -1

			var id_diff = current_id - next_id;
			if (id_diff != 0)
				return id_diff
			else
			{
				// avoid returning 0 to make sure the order is consistent
				if (current < next)
					return -1
				return 1
			}
		})

		if (room != Extras)
		{
			//remove entries that are for invalid animatronics
			var valid_func = function(element, index) {
				var id_num = string_to_int_before_underscore(element)
				if (!is_undefined(id_num) && global.data(id_num))
					return true;
				return false;
			}
			var last_valid = array_find_index(folders, valid_func, -1, -infinity)
			array_delete(folders, last_valid + 1, infinity)
		}
	}
/// END



apply_skins()

/// REPLACE
global.SkinsFunctional = array_create(202, -1);
/// CODE
global.SkinsFunctional = array_create(array_length(DataLib.ID), -1);
/// END


generate_voicelines()

/// REPLACE
for (var i = 0; i <= UnknownEnum.Value_201; i++)
/// CODE
if (!instance_exists(DataLib) || !DataLib.Ready)
    exit;

for (var i = 0; i < array_length(DataLib.ID); i++)
/// END


