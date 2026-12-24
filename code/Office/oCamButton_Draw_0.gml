/// PATCH


/// AFTER
    if (instance_exists(oSalvage))
        radar_draw(sCamRadarIcon_Salvage, oSalvage.CurrentCam);
/// CODE
    for (var i = 91; i < array_length(DataLib.Arrays.Animatronic); i++)
    {
        // automatic cam radar for custom animatronics
        var data = DataLib.Arrays.Animatronic[i]
        if (!character_active(data.ID) || !instance_exists(data.Object) || has_tag(data, "DisableAutoCamRadar"))
            continue;

        var sprite, cam;
        with (data.Object)
        {
            sprite = variable_instance_get(id, "SPRITE_CamRadar")
            cam = variable_instance_get(id, "Cam")
        }
        if (is_undefined(sprite) || is_undefined(cam))
            continue;

        radar_draw(sprite, cam)
    }
    emit_signal("CamRadar")
/// END