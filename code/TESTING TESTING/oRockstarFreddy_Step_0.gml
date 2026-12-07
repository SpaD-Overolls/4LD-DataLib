/// IMPORT

AI = global.AILevels[ID];
if (!character_active(ID))
    exit;

if (OfficeSprite == undefined)
    OfficeSprite = instance_create_layer(1600, 750, "Behind_Wall", oOfficeSprite);

switch (State)
{
	// inactive
    case "Idle":
        TargetX = 1600;
        TargetY = 750;
        break;
    
    case "Arriving":
        TargetX = 1445;
        TargetY = 750;
        OfficeSprite.image_index = 1;
        
        if (OfficeSprite != undefined && abs(TargetX - OfficeSprite.x) < 5 && abs(SpeedX) < 1)
        {
            State = "Window";
            Frame = -60;
            OfficeSprite.image_index = 0;
        }
        
        break;
    
	// Waiting for player action
    case "Window":
        TargetX = 1445;
        
        if (Frame < 0)
            Frame += 1;
        else
            Frame += max(AI / 20, 0.2);
        
        TargetY = 750 + (eased * 10);
        break;
    
	// Short animation before jumpscare
    case "Death":
        TargetX = 1445;
        TargetY = 734;
        TargetR = 0;
        Frame += 1;
        OfficeSprite.image_index = 1;
        break;
}

// up and down movement for window
wave = sin(max(Frame, 0) * 0.1);
eased = sign(wave) * (1 - power(1 - abs(wave), 2));

// debug inputs
if (global.DevMode && keyboard_check_pressed(vk_enter))
    State = (State == "Idle") ? "Arriving" : "Idle";

if (global.DevMode && keyboard_check_pressed(ord("P")))
{
    State = "Death";
    Frame = -30;
}

if (keyboard_check_pressed(ord("O")))
    global.output($"X = {o3DMouse.x - OfficeSprite.x}; Y = {o3DMouse.y - OfficeSprite.y}");


if (OfficeSprite != undefined)
{
	// springy animation
    SpeedX = lerp(SpeedX, (TargetX - OfficeSprite.x) * SpringSpeed, SpringTight);
    OfficeSprite.x += SpeedX;
    SpeedY = lerp(SpeedY, (TargetY - OfficeSprite.y) * SpringSpeed, SpringTight);
    OfficeSprite.y += SpeedY;
    
    if (State != "Window" && State != "Death")
        TargetR = clamp(-SpeedX * 0.8, -30, 30);
    else if (State != "Death")
        TargetR = ((eased * 2) + 1) * -10;
    
    SpeedR = lerp(SpeedR, (TargetR - OfficeSprite.image_angle) * SpringSpeed * 3, SpringTight);
    OfficeSprite.image_angle += SpeedR;
    
    with (OfficeSprite)
    {
        sprite_index = sShopkeep_RockstarFreddy;
        image_speed = 0;
        image_xscale = 0.8;
        image_yscale = 0.8;
        DrawDepth = -10;
    }
}

if (KillTimer <= 0)
    jumpscare(ID, 0);