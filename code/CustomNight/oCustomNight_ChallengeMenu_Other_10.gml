/// IMPORT

// modified code from after challenges are definied in vanilla

SelectedChallenge = -1;
var CurrentCategory = 0;
var CurrentChallenge = 0;
var Count = 0;
CountsPerCategory = array_create(array_length(Challenges));
ClearedPerCategory = array_create(array_length(Challenges));

while (CurrentCategory < array_length(Challenges))
{
    for (var c = 0; c < array_length(Challenges[CurrentCategory]); c++)
    {
        if (array_length(global.ClearedChallenges) <= Count)
            array_push(global.ClearedChallenges, false);
        
        CountsPerCategory[CurrentCategory]++;
        
        if (global.ClearedChallenges[Count] > 0)
            ClearedPerCategory[CurrentCategory]++;
        
        Count++;
    }
    
    CurrentCategory++;
    CurrentChallenge = 0;
}

for (var cat = 0; cat < array_length(Challenges); cat++)
{
    for (var i = 0; i < array_length(Challenges[cat]); i++)
    {
        var Data = Challenges[cat][i];
        var Unlock = value_or_method(Data.UnlockCondition);
        var Names = array_concat(countup_array(MaxLvl, 1), ["SP"]);

        var disp_roster = struct_keys(Data.DisplayRoster)

        if (Unlock) {
            for (var roster_i = 0; roster_i < array_length(disp_roster); roster_i++)
            {
                if (!is_unlocked(disp_roster[roster_i]))
                {
                    Unlock = false;
                    break;
                }
            }
        }
        
        with (Challenges[cat][i])
        {
            Unlocked = Unlock;
            
            if (global.ClearedChallenges[Data.ID] > 0)
                Unlocked = true;
        }
    }
}

reset_challenge_alterations();
ChallengeInfoOffset = 0;
ChallengeInfoDragged = 0;
ChallengeButtonOffset = 0;
ChallengeButtonDragged = 0;