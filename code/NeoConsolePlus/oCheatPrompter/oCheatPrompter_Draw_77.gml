/// IMPORT

depth = -9999;
if (instance_exists(oTipsyBird_Window))
    exit;

set_target_to_ui();

draw_set_alpha(0.75);
draw_rectangle_color(0, 0, display_get_gui_width(), display_get_gui_height(), c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

draw_set_font(global.FontW97White);

if (keyboard_check(vk_anykey))
    TimeSinceLastInput = 0;
else
    TimeSinceLastInput++;

var i;

for (i = 0; i < array_length(global.ConsoleOutput); i++)
{
    var Col = global.ConsoleOutput[i].LineColor;

    draw_text_color(8, (4 + (i * 16)) - PrompterOffset, "   " + global.ConsoleOutput[i].Text, Col, Col, Col, Col, 1);

	if (global.ConsoleOutput[i].DrawEntryCaret)
    	draw_text_color(8, (4 + (i * 16)) - PrompterOffset, ">", Col, Col, Col, Col, 1);
}

var vis_text = CurrentLine;

// Offset to draw the caret so text remains visible
TypingOffset += ((max(0, string_width(string_copy(vis_text, 1, column)) - 600) - TypingOffset) / 5)

if ((floor(TimeSinceLastInput / 30) % 2) == 0)
{
	if (column >= max_column)
	{
		vis_text = string_insert("_", vis_text, column);
	}
	else
		vis_text = string_insert("|", vis_text, column);
}

// Consistency's sake
draw_text_color(8 - TypingOffset, (4 + (i * 16)) - PrompterOffset, "   " + vis_text, c_white, c_white, c_white, c_white, 1);
draw_text_color(8 - TypingOffset, (4 + (i * 16)) - PrompterOffset, ">", c_white, c_white, c_white, c_white, 1);
PrompterOffset += ((max((i - 18 - PrompterOffsetOffset) * 16, 0) - PrompterOffset) / 10);

surface_reset_target();
