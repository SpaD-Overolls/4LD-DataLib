/// IMPORT

CurrentLine = "";
SplitLine = [""];

// command index stuff
CommandIndex = {};

event_user(0);
event_user(1);

function RunCommand()
{
	if (struct_exists(CommandIndex, string_lower(SplitLine[0])))
	{
		var command = struct_get(CommandIndex, SplitLine[0]);
		
		// developer mode permission check
		// irrelevant for standalone release
		var usable = true;
		
		if (struct_exists(command, "usable"))
			usable = value_or_method(command.usable);
		
		
		if (usable != true && !global.DevMode && room != CheatRoom)
		{
			if (is_string(usable))
				output(string("ERR: {0}.", usable), c_red);
			else
				output(string("ERR: Command \"{0}\" cannot be used.", SplitLine[0]), c_red);
			
			exit;
		}
		
		// parsing the command
		if (struct_exists(command, "parser"))
		{
			if (is_method(command.parser))
			{
				var parse_ret = command.parser(SplitLine);
				if (is_string(parse_ret))
				{
					output(string("ERR: {0}.", parse_ret[1]), c_red);
					exit;
				}
				else if (!parse_ret)
				{
					output("ERR: Failed to parse the command.", c_red);
					exit;
				}
			}
		}
		
		// running the command
		if (struct_exists(command, "func"))
		{
			if (is_method(command.func))
			{
                var func_ret = command.func(SplitLine);
				if (is_array(func_ret))
					output(func_ret[0], func_ret[1]);
            }
			else
				output("ERR: Command's functionality is not a method.", c_red);
		}
		else
		{
			output("ERR: Command has no functionality.", c_red);
		}
	}
	else
	{
		output(string("ERR: Command \"{0}\" does not exist.", SplitLine[0]), c_red);
	}
}

BackspaceHeld = 0;
DeleteHeld = 0;
TimeSinceLastInput = 0;

HistoryOffset = 0;
PrompterOffsetOffset = 0;
TypingOffset = 0;

Success = false;

output = function(text, color, system = 1)
{
    global.output(text, color, system);
}

function snap_to_bottom()
{
	PrompterOffsetOffset = 0;
	PrompterOffset = max((array_length(global.ConsoleOutput) - 18 - PrompterOffsetOffset) * 16, 0);
}

var i = 0;
while (i < array_length(global.ConsoleOutput)) 
{
	if (global.ConsoleOutput[i].System != -1)
		i++;
	else
		array_delete(global.ConsoleOutput, i, 1); 
}

// put a divider message if there are previous logs
if (array_length(global.ConsoleOutput) > 0)
	output("", c_white, -1);

var tutorial_text = string("Welcome to the command prompt!\n");

tutorial_text += string ("Press {0} to quit.\n", (room == CheatRoom) ? "F12 again" : "ESC")

output(tutorial_text, c_lime, -1);


PrompterOffset = 0;
keyboard_string = "";


column = 0;
min_column = 1;
max_column = 9999;

function enforce_column()
{
	max_column = string_length(CurrentLine);
	
	if (max_column != 0) // This is needed to handle empty lines
	{
		max_column += 1;
	}
	else
	{
		max_column = min_column;
		column = min_column;
		exit;
	}
	
	column = clamp(column, min_column, max_column);
}

function paste(substr)
{
	var ret = string_insert(substr, CurrentLine, column);
	column += string_length(substr);
	
	if (CurrentLine == "")
		column += 1;
	
	snap_to_bottom();
	CurrentLine = ret;
}

SidewaysTimer = 0;
function handle_horizonal()
{
	if ((keyboard_check(vk_right) && SidewaysTimer >= 30) || keyboard_check_pressed(vk_right))
	{
		if (column < max_column)
		{
			column += 1;
			snap_to_bottom();
			
			if (keyboard_check_pressed(vk_right))
				audio_play_sound(sfxTick, 1, false);
		}
	}
	else if ((keyboard_check(vk_left) && SidewaysTimer >= 30) || keyboard_check_pressed(vk_left))
	{
		if (column > min_column)
		{
			column -= 1;
			snap_to_bottom();
			
			if (keyboard_check_pressed(vk_left))
				audio_play_sound(sfxTick, 1, false);
		}
	}
	
	if (keyboard_check(vk_left) || keyboard_check(vk_right))
	{
		if (SidewaysTimer > 30)
			SidewaysTimer = 25;
		
		SidewaysTimer += 1;
		enforce_column();
	}
	else
	{
		SidewaysTimer = 0;
	}
}

function handle_vertical()
{
    var change = 0;
    if (keyboard_check(vk_shift))
        change += (keyboard_check(vk_up) - keyboard_check(vk_down));
    
    change += (mouse_wheel_up() - mouse_wheel_down());
    PrompterOffsetOffset += change;
    PrompterOffsetOffset = max(min(PrompterOffsetOffset, array_length(global.ConsoleOutput) - 18), 0);
}

snap_to_bottom();