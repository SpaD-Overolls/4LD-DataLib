/// PATCH

function cn_button()
/// REPLACE
global.AILevels = array_create(200, 0);
/// CODE
reset_ai_levels();
/// END


/// REPLACE
        else if (arg5 != "Expert Presets" && arg5 != "Cruel Presets")
/// CODE
        else if (has_tag(DataLib.PSC[arg0], "ShowsCompletionCount"))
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
            var match = (arg0 == "SP") ? (thisAi == "SP" || thisAi == 21) : (thisAi == arg0)
            if (match)
                array_push(rosterAtLvl, global.data(roster[i]).ID)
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