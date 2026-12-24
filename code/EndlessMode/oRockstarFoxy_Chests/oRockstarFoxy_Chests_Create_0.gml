/// PATCH

/// REPLACE
                if (array_contains(global.AllTimeSalvages, i))
                    continue;
                
                array_push(PossibleAnimatronics, i);
/// CODE
// vanilla doesn't check for Whacked here...
PossibleAnimatronics = generate_summon_list(true);
break;
/// END