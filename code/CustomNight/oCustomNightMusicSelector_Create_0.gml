/// IMPORT

TimeSetting = 0;

SettingsArray = [[{CN: "Default"}, undefined]];

var CNM_array = DataLib.Arrays.CustomNightMusic;

var sorter_func = function(a, b)
{
    var tag_order = ["CustomNightTheme", "NightTheme", "Default", "BossTheme"];
    var tag_prefixes = {
        CustomNightTheme: "Custom ",
        NightTheme: "Night ",
        BossTheme: "Salvage" // this is my solution to the vanilla order inconsistency
    }
    
    var use_this_var_as_UMP_target_to_add_new_tags = 0;
    
    var type = function(song, order)
    {
        for (var i = 0; i < array_length(order); i++)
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
    
    // prefixed types should force prefixed entries first
    if (array_contains(struct_keys(tag_prefixes),tag_order[type_a]))
    {
        var prefix = struct_get(tag_prefixes, tag_order[type_a])
        
        var name_a = value_or_method(a.CN);
        var name_b = value_or_method(b.CN);
        
        var has_prefix_a = string_starts_with(name_a, prefix);
        var has_prefix_b = string_starts_with(name_b, prefix);
        
        if (has_prefix_a != has_prefix_b)
            return has_prefix_a ? -1 : 1;
    }
    
    return a.ID - b.ID;
}

array_sort(CNM_array, sorter_func);

for (var i = 0; i < array_length(CNM_array); i++)
{
    var data = CNM_array[i];
    
    if (is_unlocked(data))
        array_push(SettingsArray, [data, value_or_method(data.File)]);
}

while (global.CustomNightMusic != SettingsArray[TimeSetting][1] && (TimeSetting + 1) < array_length(SettingsArray))
{
    TimeSetting++;
}

if (TimeSetting > array_length(SettingsArray))
    TimeSetting = 0;

Text = method_or_value(SettingsArray[TimeSetting][0].CN);
global.CustomNightMusic = SettingsArray[TimeSetting][1];