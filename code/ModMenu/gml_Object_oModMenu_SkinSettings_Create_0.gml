/// PATCH

/// REPLACE
CharsWithSkins = 91;
/// CODE
CharsWithSkins = array_length(DataLib.ID);
/// END


/// AFTER
    var curID = string_to_int_before_underscore(folders[i]);
/// CODE
    if (curID >= CharsWithSkins)
        continue;
/// END


/// PREPEND
ShowDataLibKeys = false;
/// END