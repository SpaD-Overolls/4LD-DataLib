/// PATCH

/// AFTER
function get_minigame_data(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	return global.data(arg0, "Minigame");
}
/// END


/// AFTER
function get_shop_minigames(arg0 = -1)
{
/// CODE
// very ugly. sorry...
if (instance_exists(DataLib) && DataLib.Ready)
{
	if (arg0 == -1)
	{
		var ret_array = [];
		for (var g = 0; g < array_length(DataLib.Arrays.ShopMinigame); g++)
		{
			var data = global.data(g, "ShopMinigame");
			array_push(ret_array, {
						Name: value_or_method(struct_get_with_fallback(data, "Cartridge", string("{0} Cartridge", data.Key))),
						Desc: value_or_method(struct_get_with_fallback(data, "CartridgeDesc", string("Lets you play {0} from the Games menu.", data.Name))),
						Price: value_or_method(struct_get_with_fallback(data, "Price", 15)),
					});
		}
		return ret_array;
	}
	else
	{
		var data = global.data(arg0, "Minigame");
		if (in_group(data, "ShopMinigame"))
		{
			return {
				Name: value_or_method(struct_get_with_fallback(data, "Cartridge", string("{0} Cartridge", data.Key))),
				Desc: value_or_method(struct_get_with_fallback(data, "CartridgeDesc", string("Lets you play {0} from the Games menu.", data.Name))),
				Price: value_or_method(struct_get_with_fallback(data, "Price", 15)),
			};
		}
		else
		{
			return { Name: "??? Cartridge", Desc: "This isn't supposed to be here...", Price: 999 };
		}
	}
}
/// END


/// AFTER
function get_minigame_icon(arg0)
{
/// CODE
var data = global.data(arg0, "Minigame");
if (struct_exists(data, "Icon"))
	return value_or_method(struct_get(data, "Icon"));
/// END


function get_toyfreddy_scores(arg0)
/// AFTER
var TFScores = [];
/// CODE
TFScores = array_create(array_length(DataLib.MG), -1);
for (var g = 0; g < array_length(DataLib.MG); g++)
{
	var data = DataLib.MG[g];
	if (struct_exists(data, "TFScores"))
	{
		var ret = value_or_method(data.TFScores, AI);
		if (is_array(ret))
			TFScores[g] = calc_high_score(ret[0], ret[1], AI);
		else
			TFScores[g] = ret;
	}
}
/// END


/// AFTER
function timer_based_minigame(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	return has_tag(arg0, "TimerBased", "Minigame");
}
/// END

/// AFTER
function initialize_minigame_scores()
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	for (var g = 0; g < array_length(DataLib.MG); g++)
		global.HiScores[g] = value_or_method(DataLib.MG[g].DefaultHiScore);
	
	
	exit;
}
/// END