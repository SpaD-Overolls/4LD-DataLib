/// PATCH



/// AFTER
function goto_menu(arg0, arg1)
{
/// CODE
if (arg0 == "Command Prompt")
{
	instance_create_depth(0, 0, -10, oCheatPrompter);
	CurrentOptions = [""];
    CurrentDesc = "";
	SelectedOption = 0;
	exit;
}
/// END



/// AFTER
CurrentOptions = ["New Game", "Options", "Play Four Layers Down"];
/// CODE
if (global.DevMode)
	array_insert(CurrentOptions, -1, "Command Prompt");
/// END



/// AFTER
array_push(CurrentOptions, "Options");
/// CODE
if (global.DevMode)
	array_push(CurrentOptions, "Command Prompt");
/// END



/// AFTER
CurrentDesc = "GAME PAUSED";
/// CODE
if (global.DevMode)
	array_insert(CurrentOptions, -2, "Command Prompt");
/// END