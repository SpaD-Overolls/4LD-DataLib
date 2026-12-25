/// PATCH


/// AFTER
    global.Temperature -= ((FanSpeed * 2) / 60);
/// CODE
    emit_signal("FanStep")
/// END