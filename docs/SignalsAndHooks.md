# Signals
Signals are designed to run code when certain events happen, such as the night ending.

## BeforeNightEndTransition

Called upon succesfully completing any night, after the game has concluded that you've won.

No context is passed to this signal.


# Hooks
Hooks are for changing the outcome of certain functions. Unlike signals, the context struct is intended to be modified by hook functions and that will affect the parent function. Hooks can also cancel subsequent hooks by setting `global.DataLib_EndHook = true`.

## HasUpgrade & HasUpgradeLate
Called during the `has_upgrade` function, to determine if the player should be considered to have a certain upgrade. HasUpgrade is called before checking for the Eleanor challenge, HasUpgradeLate is called after that but before returning.

The following is passed into the context struct:
- `Outcome` (bool) - Contains the current return value. Change this to change the outcome of the function.
- `UpgradeId` (int) - Numeric ID of the upgrade being polled.
- `ConsiderModifiers` (bool) - If modifiers (such as Eleanor's The Real You challenge) should be factored in. Generally false for things like the Review Upgrades menu, and true for gameplay purposes.