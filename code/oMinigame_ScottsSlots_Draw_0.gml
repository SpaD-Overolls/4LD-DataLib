/// PATCH

/// REPLACE
global.Tokens--;
/// CODE
modify_tokens(-1, ["SlotsBet"])
/// END


/// REPLACE
global.Tokens -= (5 - Bet);
/// CODE
modify_tokens(-(5 - Bet), ["SlotsBet"])
/// END