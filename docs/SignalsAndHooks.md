# Signals
Signals are designed to run code when certain events happen, such as the night ending.

## AfterInitialization

Called after DataLib has fully initialized itself.

No context is passed to this signal.

## BeforeNightEndTransition

Called upon succesfully completing any night, after the game has concluded that you've won.

No context is passed to this signal.

## CamRadar

Called to check which cam radar sprites to draw and where. Generally, to add cam radar functionality, you would check if your character is active, then call `radar_draw(sprite, cam_number)`. Note that DataLib will automatically draw cam radar sprites for any animatronic object if they have variables called both `Cam` and `SPRITE_CamRadar`, unless that animatronic has the tag `"DisableAutoCamRadar"`.

No context is passed to this signal.

## FanStep

Called each frame while the fan is on, immediately after the fan applies its temperature decrease.

No context is passed to this signal.

## HeaterStep

Called each frame while the heater is on, immediately after the heater applies its temperature increase.

No context is passed to this signal.

## Jumpscare

Called when a lethal jumpscare is triggered (aka not from The Phantoms).

The following is passed into the context struct:
- `AnimatronicID` (int) - Numeric ID of the animatronic that was blocked.
- `JumpscareIndex` (int) - Index of the jumpscare being triggered, for animatronics with multiple jumpscare sprites such as Funtime Freddy or The Mimic.
- `Side` (int) - The side of the office the jumpscare is tilted to come from. -1 for left, 0 for center, and 1 for right.

## JumpscareBlocked

Called when a jumpscare is blocked, either due to a beartrap or other form of immunity.

The following is passed into the context struct:
- `AnimatronicID` (int) - Numeric ID of the animatronic that was blocked.
- `JumpscareImmunity` (bool) - If the animatronic was blocked due to jumpscare immunity. Generally false if the block was from a beartrap/ultra beatrap, and true otherwise.

## ModifyTokens

Called when token count is modified during a night. This includes token gains from winning minigames or blocking animatronics, and token losses from stuff like Deedee or purchasing shop items. Use `context.Tags` to narrow down your effects.

The following is passed into the context struct:
- `Tokens` (int) - The number of tokens to be added. Negative values subtract tokens.
- `Tags` (array of strings) - An array of strings that specify what is causing the token modification. The following tags are used by vanilla effects:
    - `"Minigame"` - Passed when gaining tokens from a minigame
    - `"MinigameSound"` - Passed along with `"Minigame"` when it should play the usual sound for getting minigame tokens.
    - `"BlockedAnimatronics"` - Passed when gaining tokens from blocking/dealing with an animatronic
    - `"Animatronic"` - Passed when the tokens are a result of an animatronic's attack/effect. Used only by Deedee in vanilla, who also passes `"Deedee"` as a tag.
    - `"Purchase"` - Passed when paying the cost of a Mendo shop item.
    - `"Item"` - Passed when an item modifies token count. Passed in vanilla by Golden Cupcakes, Ultra Cupcakes, and Kings Prizes, who also pass `"GoldenCupcake"`, `"UltraCupcake"`, and `"KingsPrize"`, respectively.

## SetAI

Called after animatronic AI levels are changed during a night. You can change `global.AILevels` here to change the final resulting AI.

The following is passed into the context struct:
- `Animatronics` (array of ints) - An array containing numeric IDs of every animatronic having its AI level changed.
- `Level` (int) - The base level to passed to set the AI of the `Animatronic`s to. This may not match what the AI level actually ended up as; check `global.AILevels` for that.
- `IgnoreModifiers` (bool) - If the AI level skipped being passed through the modifiers of the current gamemode. For both base game and endless, this includes clamping the AI level between 0 and 20.

## StarterItems

Called to give the player items and tokens at the start of the night. Used for things like upgrades or guard abilities.

No context is passed to this signal.

## StartNight

Called after oCamera has done all of its initial setup.

No context is passed to this signal.


# Hooks

Hooks are for changing the outcome of certain functions. Unlike signals, the context struct is intended to be modified by hook functions and that will affect the parent function. Hooks can also cancel subsequent hooks by setting `global.DataLib_EndHook = true`. Note that this means **your hooks are not guarenteed to run every time**, so you should avoid putting important code like variable declaration in them.

## BackdoorRandomization

Called when the game is deciding which animatronics to summon from Backdoor Trading in the main game. Each possible animatronic is given a priority value, and the animatronics with highest priority are summoned.

The following is passed into the context struct:
- `PossibleAnimatronics` (array of structs) - An array containing some data about each animatronic in contention to be summoned. Each struct in the array contains the following:
    - `ID` (int) - Numeric ID of the animatronic
    - `Priority` (int) - Animatronics with higher priority are summoned first. Generally, each animatronic is given a random priority from 0-3, then +1 if they're one of the base game's extra characters and `FullPool` is false, then +1 if the character hasn't been unlocked yet (if this applies to the first or second characters in the array, they instead get +3 or +2, respectively).
- `FullPool` (bool) - If the pool of animatronics should contain every possible animatronic. If false, the array will generally contain only the seven base game extra characters, plus any animatronics from previous salvage locations. This value is set to true if either the Backdoor Trading Pool setting is set to Extended, *or* if currently playing Shuffler Mode. This value is not passed back into the function if changed in this hook.

## EndlessAnimatronicPriority

Called to get priority bonuses for animatronics to be offered in Endless mode. Increment or decrement the `Priority` field to make the animatronic more or less likely.

The following is passed into the context struct:
- `AnimatronicID` (int) - Numeric ID of the animatronic being polled.
- `Priority` (int) - Current priority bonus to apply to this animatronic. Add to this value to increase their likelyhood of appearing, and likewise subtract to make them less likely. Individual effects would usually only add/subtract 1 or 2, unless you want to nearly guarentee they do/don't show up, in which case you would change it by much more.

## GetShopInventory

Called to get what to offer the player at any given between-night shop. Use `global.Shop` to know which shop is being evaluated. Following this hook, the inventory array will be sorted by price (if applicable), then the reroll option (if applicable) and back option will be added.

The following is passed into the context struct:
- `ShopInventory` (array of structs) - Contains data on each shop item on offer. Each entry typically contains the following:
    - `Name` (string) - Name of the item, as displayed in the shop menu.
    - `Desc` (string) - A short description of the item shown when it's hovered over.
    - `Price` (float) - Cost to purchase the item. You should typically run the value through `calc_price(value)`.
    - `ID` (int) - Numeric ID of the item on offer. What this means is dependant on the shop.
- `RerollsAvaialble` (bool) - If the reroll option should be added to the shop. In vanilla, this is only true for the upgrade shop.
- `SortByPrice` (bool) - If the inventory should be sorted by price.

## GetShopLikliehood

Called in endless mode to decide which shops to offer the player between rounds. The three shops with the highest Likelihood are offered. Increment or decrement the value to make a shop more or less likely to show up.

The following is passed into the context struct:
- `CurrentShop` (int) - Numeric ID of the shop being evaluated.
- `Likelihood` (int) - Current likelihood of the shop.

## HasUpgrade & HasUpgradeLate

Called during the `has_upgrade` function, to determine if the player should be considered to have a certain upgrade. HasUpgrade is called before checking for the Eleanor challenge, HasUpgradeLate is called after that but before returning.

The following is passed into the context struct:
- `Outcome` (bool) - Contains the current return value. Change this to change the outcome of the function.
- `UpgradeId` (int) - Numeric ID of the upgrade being polled.
- `ConsiderModifiers` (bool) - If modifiers (such as Eleanor's The Real You challenge) should be factored in. Generally false for things like the Review Upgrades menu, and true for gameplay purposes.

## ImmuneToJumpscares

Called when the game has to check if jumpscares will be blocked by non-beartrap effects.

The following is passed into the context struct:
- `Immunity` (bool) - If the player should be considered immune to jumpscares.

## InventorySpace

Called when the game needs to know how many items the player can hold. Change `context.Space` to modify this.

The following is passed into the context struct:
- `Space` (int) - The number of items the player can hold. After all calculations and hooks, this value will be rounded and then set to 0 if its negative.

## Jumpscare

Called when the game is deciding what jumpscare to display for a lethal jumpscare.

The following is passed into the context struct:
- `AnimatronicID` (int) - Numeric ID of the character who's jumpscare to pull.
- `Side` (int) - The side of the office the jumpscare will be tilted to come from. -1 for left, 0 for center, and 1 for right.
- `JumpscareIndex` (int) - Index of the jumpscare being triggered, for animatronics with multiple jumpscare sprites such as Funtime Freddy or The Mimic.
- `SyncSprite` (bool) - Defaults to true. When true, the jumpscare sprite will be automatically pulled based on `AnimatronicID`. When false, you can set `Sprite` to override the sprite.
- `Sprite` (sprite asset) - Only used if `SyncSprite` is set to false. Defines the sprite asset to use for the jumpscare.
- `SyncImages` (bool) - Defaults to true. When true, the frames to use from the jumpscare sprite for the head and body are automatically determined based on `JumpscareIndex`. When false, you can set `BodyImage` and `HeadImage` to override the frame indexes.
- `BodyImage` (int) - Only used if `SyncImages` is set to false. Defines the index of the frame from the sprite to use for the jumpscare body.
- `BodyImage` (int) - Only used if `SyncImages` is set to false. Defines the index of the frame from the sprite to use for the jumpscare head.

## ModifyTokens & ModifyTokensLate

Called when token count is going to be modified during a night. This includes token gains from winning minigames or blocking animatronics, and token losses from stuff like Deedee or purchasing shop items. Use `context.Tags` to narrow down your effects. ModifyTokens is called before any other calculations, while ModifyTokensLate is called after calculations but before the ModifyTokens signal and before returning.

This hook is passed the same context as the [ModifyTokens signal](#modifytokens).

## SetAI

Called when changing an animatronic's AI value during a night, before doing any modifiers such as difficulty multipliers or clamping.

The following is passed into the context struct:
- `Animatronics` (array of ints) - An array containing numeric IDs of every animatronic to have its AI level changed.
- `Level` (int) - The level to set the AI of the `Animatronic`s to
- `IgnoreModifiers` (bool) - If the AI level should skip being passed through the modifiers of the current gamemode. For both base game and endless, this includes clamping the AI level between 0 and 20. If this is set to true, the AI will be set strictly to `Level` with no modification.

## ShopPrice

Called when the game needs to calculate price modifiers for between-night shops.

The following is passed into the context struct:
- `Price` (float) - The price of the item, before factoring in guard abilities and difficulty modifiers. After all calculations, will be rounded to the nearest $0.50.
- `GuardMultiplier` (float) - Multiplier to the price based on guard ability.
- `DifficultyMultiplier` (float) - Multiplier to the price based on difficulty. If using Edwin's ability, this is set to 1, otherwise is set to 0.75/1.00/1.25/1.50/1.75 based on difficulty. 

## SpeciesLists

Called when the game needs to get the lists of species and what characters are in them. Modded characters and species are added to these lists automatically, but you may want to use this hook if you want to change the order the species are listed in, or the ordering within a species.

The following is passed into the context struct:
- `Lists` (struct) - A struct for the species data, which contains:
    - `MetaOrder` (array of strings) - Contains the name of each species, in the order that they will be sorted in.
    - `[species name]` (arrays of strings) - Each species has an entry in the `Lists` struct, which is an ordered array of keys of animatronics of that species.

## UpgradeInPool

Called to determine if an upgrade should be available in shops. The hook is called before any vanilla checks, and vanilla checks like if the prequisite upgrade is owned are still run for modded upgrades. Note that you can also define a `InPool` function for your upgrade, and it will automatically be called to check if the upgrade is available.

The following is passed into the context struct:
- `Upgrade` (data entry struct) - The data entry for the upgrade being evaluated.
- `InPool` (bool) - If this is false after the hook is completed, the upgrade will not be placed in the pool.

## WearingMask

Called when the game checks if the player should be considered to be wearing the mask.

The following passed into the context struct:
- `WearingMask` (bool) - If the player should be considered to have the mask up.