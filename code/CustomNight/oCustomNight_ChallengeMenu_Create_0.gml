/// PATCH

function cn_button()
/// REPLACE
global.AILevels = array_create(200, 0);
/// CODE
reset_ai_levels();
/// END


/// BEFORE
draw_sprite_stretched(sTextBox_Windows, arg6 || !arg8, arg1, arg2, arg3, arg4);
/// CODE
var page_arrows = arg0 == MaxPerPage && arg7 == "Category";
if (arg7 == "Category" && !page_arrows)
{
    arg0 += MaxPerPage * Page
    if (arg0 >= array_length(Challenges))
        exit;
    arg5 = CategoryNames[arg0];
    arg6 = Category == arg0;
}
var page_max = ceil(array_length(Challenges) / MaxPerPage) - 1
/// END


/// REPLACE
        draw_set_halign(fa_right);
        
        if (ClearedPerCategory[arg0] >= CountsPerCategory[arg0])
            draw_sprite(sCustomNightChallengeSticker, 0, (arg1 + arg3) - 20, arg2 + 2);
        else if (arg5 != "Expert Presets" && arg5 != "Cruel Presets")
            draw_text((arg1 + arg3) - 5, arg2 + 1, $"{ClearedPerCategory[arg0]}/{CountsPerCategory[arg0]}");
/// CODE
        if (page_arrows)
            draw_sprite_stretched(sCustomNightDurationSetter, Page == 0 ? 1 : (Page == page_max ? 2 : 0), arg1, arg2, arg3, arg4);
        else
        {
            draw_set_halign(fa_right);
            
            if (ClearedPerCategory[arg0] >= CountsPerCategory[arg0])
                draw_sprite(sCustomNightChallengeSticker, 0, (arg1 + arg3) - 20, arg2 + 2);
            else if (has_tag(DataLib.PSC[arg0], "ShowsCompletionCount"))
                draw_text((arg1 + arg3) - 5, arg2 + 1, $"{ClearedPerCategory[arg0]}/{CountsPerCategory[arg0]}");
        }
/// END


/// REPLACE
    if (arg8)
        draw_text_ext(arg1 + 6, arg2 + 1, arg5, 15, arg3 - 12);
/// CODE
    var halfway = arg1 + (arg3 / 2)

    if (arg8)
    {
        if (page_arrows)
        {
            draw_set_halign(fa_center)
            draw_set_color(c_white)
            draw_rectangle(arg1 + 20, arg2 + 4, halfway, arg2 + arg4 - 4, false)
            draw_set_color(c_black)
            draw_text(halfway, arg2 + 1, "Page " + string(Page + 1) + "/" + string(page_max + 1))
            draw_set_halign(fa_left)
        }
        else
            draw_text_ext(arg1 + 6, arg2 + 1, arg5, 15, arg3 - 12);
    }
/// END


/// BEFORE
                Category = arg0;
/// CODE
                if (page_arrows)
                {
                    var halfway = arg1 + (arg3 / 2)
                    if (mouse_x <= halfway)
                        Page--;
                    else
                        Page++;
                    Page = clamp(Page, 0, page_max)
                    break;
                }
/// END


function draw_entry_box()
/// REPLACE
    if (Exists || arg0 == 22)
/// CODE
    var dl = (instance_exists(DataLib) && DataLib.Ready)
    var rosterAtLvl = []
    if (dl && arg0 != 21)
    {
        var roster = struct_keys(Data.DisplayRoster)
        
        for (var i = 0; i < array_length(roster); i++)
        {
            var thisAi = struct_get(Data.DisplayRoster, roster[i])
            var char_data = global.data(roster[i])
            var match = (arg0 == "SP") ? (array_contains(["SP", 21], thisAi) && has_tag(char_data, "HasSP")) : (thisAi == arg0)
            if (match)
                array_push(rosterAtLvl, char_data.ID)
        }
    }
    var rosterLvlSize = array_length(rosterAtLvl)

    if (Exists || arg0 == 22 || rosterLvlSize)
/// END


/// BEFORE
        for (var i = 0; i < array_length(ThisField); i++)
            global.AILevels[ThisField[i]] = (arg0 == "SP") ? 21 : arg0;
/// CODE
        if (dl)
        {
            if (rosterLvlSize)
                ThisField = rosterAtLvl;
            else if (arg0 != 22)
                exit;
        }
/// END


/// BEFORE
CategoryNames = ["Standard Presets", "Special Presets", "Expert Presets", "Cruel Presets"];
/// CODE
MaxPerPage = 7;
Page = 0;

if (instance_exists(DataLib) && DataLib.Ready)
{
    CategoryNames = [];
    Challenges = [];
    LevelXs = [];
    for (var i = 0; i < array_length(DataLib.PSC); i++)
    {
        var category = DataLib.PSC[i]
        array_push(CategoryNames, category.Name)
        array_push(Challenges, [])

        for (var chal_i = 0; chal_i < array_length(category.Presets); chal_i++)
        {
            var chal = category.Presets[chal_i]
            var keys = array_union(struct_keys(chal.Roster), struct_keys(chal.DisplayRoster))
            var leave = false;

            for (var key_i = 0; key_i < array_length(keys); key_i++)
            {
                key = keys[key_i]
                anim_data = struct_get(DataLib.Data, key)
                if (is_undefined(anim_data) || anim_data.Type != "Animatronic")
                {
                    leave = true;
                    break;
                }
            }

            if (!leave)
                array_push(Challenges[i], chal)
        }
    }

    event_user(0);

    exit;
}
/// END