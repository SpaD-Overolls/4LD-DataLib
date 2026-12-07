/// IMPORT

// custom rockstar freddy animatronic
// this guy was written primarily in UTMT
// currently unfinished

ID = global.data("c_4LD_rockstar_freddy").AnimID;
AI = global.AILevels[ID];

WaitTimer = 1000;
KillTimer = 1000;

OfficeSprite = undefined;

Frame = 0;

TargetX = 1445;
SpeedX = 0;

TargetR = 0;
SpeedY = 0;

TargetY = 750;
SpeedR = 0;

SpringSpeed = 0.6;
SpringTight = 0.2;

State = "Idle";
wave = 0;
eased = 0;