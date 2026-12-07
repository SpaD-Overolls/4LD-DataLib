/// PATCH

/// BEFORE
if (global.Settings[3][UnknownEnum.Value_4] != 0)
/// CODE

// displaying the console output
var displayed_entries = [];
var i = array_length(global.ConsoleOutput) - 1;

while (i >= 0)
{
    if (array_length(displayed_entries) >= 4)
        global.ConsoleOutput[i].Timer = 0;
    
    if (global.ConsoleOutput[i].Timer > 0)
        array_insert(displayed_entries, 0, global.ConsoleOutput[i]);
    
    i--;
}

var entry_count = array_length(displayed_entries);
var entry_offset = 0;

if (entry_count > 0)
    entry_offset = min(displayed_entries[0].Timer - 60, 0) / 60;

if (!instance_exists(oCheatPrompter) || instance_exists(oTipsyBird_Window))
{
    draw_set_alpha(0.5);
    draw_rectangle_color(0, 0, display_get_gui_width(), ((entry_count + entry_offset) * 16), c_black, c_black, c_black, c_black, false);
    draw_set_alpha(1);
    
	
	
    for (i = 0; i < entry_count; i++)
    {
		displayed_entries[i].Timer -= (instance_exists(oCheatPrompter) || i != 0) ? 0.8 : 1.5;
		var curtime = displayed_entries[i].Timer;
		displayed_entries[i].Timer = (i == 0) ? curtime : max(curtime, 120);
		
        draw_set_font(global.FontW97White);
        draw_set_valign(fa_top);
        var Col = displayed_entries[i].LineColor;
        var text = "   " + displayed_entries[i].Text;
        draw_text_color(8, ((i + entry_offset) * 16) - 2, text, Col, Col, Col, Col, 1);
		
		if (displayed_entries[i].DrawEntryCaret)
			draw_text_color(8, ((i + entry_offset) * 16) - 2, ">", Col, Col, Col, Col, 1);
    }
}

/// END