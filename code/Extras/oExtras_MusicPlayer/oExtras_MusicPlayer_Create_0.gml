/// PATCH

/// AFTER
function append_custom_music()
{
/// CODE
if (!DataLib.Ready)
    return;
/// END

/// BEFORE
array_push(MusicList, CustomMusic[j]);
/// CODE
add_datalib_stuff_to_custom_music(CustomMusic[j]);
/// END


/// BEFORE
function append_custom_music()
{
/// CODE
function add_datalib_stuff_to_custom_music(data)
{
    data.ID = array_length(MusicList) + array_length(DataLib.MUS);
    data.Tags = ["ModTheme"];
}
/// END


/// BEFORE
MusicList = [
{
/// CODE
if (!DataLib.Ready)
{
/// END


/// BEFORE
Selected = 0;
/// CODE
}
else
{
    array_push(MusicList, {
        Name: "",
        File: sfxNOTHING,
        Unlocked: true,
        Loop: true,
        BPM: 120,
        OrgName: "",
        OrgGame: "",
        Tags: ["FB3OpeningTheme"],
        ID: -1
    });
    
    for (var i = 0; i < array_length(DataLib.MUS); i++)
    {
        var data = DataLib.MUS[i];
        data.Unlocked = is_unlocked(data);
        
        if (has_tag(data, "HideFromExtras") || (!is_unlocked(data) && has_tag("HideFromExtrasUntilUnlocked")))
            continue;
        
        array_push(MusicList, data);
    }
}
/// END

/// REPLACE
Unlocked: global.UnlockedTrophies[UnknownEnum.Value_42] || global.DevMode,
/// CODE
Unlocked: false, // this statement breaks things in DL init; functionally this wont change anything
/// END


/// APPEND
if (DataLib.Ready)
{
    // Sorting
    var sorter_func = function(a, b)
    {
        var tag_order = ["FB3OpeningTheme", "NightTheme", "GameOverTheme", "VictoryTheme", 
            "StoryTheme", "SalvageLocationTheme", "AnimatronicTheme", "BossTheme", "FB3CreditsTheme",
            "CustomNightTheme", "ExtrasTheme", "Main4LDTheme", "ShopTheme", "Late4LDTheme", "ModTheme",
            "Default", "RewardTheme"];
        var tag_prefixes = {
            CustomNightTheme: "Custom Night",
            NightTheme: "Night ",
            SalvageLocationTheme: "Salvage Location "
        }
        
        var tag_postfixes = {
            StoryTheme: " Theme",
            AnimatronicTheme: " Theme"
        }
        
        var use_this_var_as_UMP_target_to_add_new_tags = 0;
        
        var type = function(song, order)
        {
            if (!struct_exists(song, "Tags"))
                return array_get_index(order, "Default");
            
            // reversed for phony
            for (var i = array_length(order) - 1; i >= 0; i--)
            {
                if (order[i] == "Default")
                    continue;
                
                if (has_tag(song, order[i]))
                    return i;
            }
            
            return array_get_index(order, "Default");
        }
        
        var type_a = type(a, tag_order);
        var type_b = type(b, tag_order);
        
        // sort different types in order
        if (type_a != type_b)
            return type_a - type_b;
        
        var name_a = value_or_method(a.Name);
        var name_b = value_or_method(b.Name);
        
        // prefixed types should force prefixed entries first
        if (array_contains(struct_keys(tag_prefixes),tag_order[type_a]))
        {
            var prefix = struct_get(tag_prefixes, tag_order[type_a])
            
            var has_prefix_a = string_starts_with(name_a, prefix);
            var has_prefix_b = string_starts_with(name_b, prefix);
            
            if (has_prefix_a != has_prefix_b)
                return has_prefix_a ? -1 : 1;
        }
        
        // same but postfix
        if (array_contains(struct_keys(tag_postfixes),tag_order[type_a]))
        {
            var postfix = struct_get(tag_postfixes, tag_order[type_a])
            
            var has_postfix_a = string_ends_with(name_a, postfix);
            var has_postfix_b = string_ends_with(name_b, postfix);
            
            if (has_postfix_a != has_postfix_b)
                return has_postfix_a ? -1 : 1;
        }
        
        return a.ID - b.ID;
    }

    array_sort(MusicList, sorter_func);
}
/// END

/// BEFORE
MusicPlaying = audio_play_sound(MusicList[arg0].File, 5, false);
/// CODE
if (struct_exists(MusicList[arg0], "Func") && is_method(MusicList[arg0].Func))
{
    if (MusicList[arg0].Func())
    {
        return;
    }
}
/// END