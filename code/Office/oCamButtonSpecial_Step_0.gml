/// PATCH


/// REPLACE
        global.Temperature += ((HeaterSpeed * 2) / 60);
/// CODE
    {
        global.Temperature += ((HeaterSpeed * 2) / 60);
        emit_signal("HeaterStep")
    }
/// END