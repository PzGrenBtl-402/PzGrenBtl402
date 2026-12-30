#include "script_component.hpp"
/*
 * Author: Timi007
 * Add Weapon/Magazine/Item to the blacklist that will trigger a trap. This function is local.
 *
 * Arguments:
 * 0: Weapon/Magazine/Item classname that will trigger the trap <STRING>
 * 1: Probability (0-1) that will trigger the trap when the Weapon/Magazine/Item is picked up <NUMBER>
 * 2: Probability (0-1) that will trigger the trap when the Weapon is fired or the Magazine is used <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * // 10 % chance that picking up an RPG7 and 50 % chance on fire will trigger a trap (detonation).
 * ["launch_RPG7_F", 0.1, 0.5] call PzGrenBtl402_Antiloot_fnc_addToBlacklist
 * // 50 % chance that picking up a HandGrenade and 100 % chance on throw will trigger a trap (detonation).
 * ["HandGrenade", 0.5, 1] call PzGrenBtl402_Antiloot_fnc_addToBlacklist
 *
 * Public: Yes
 */

params [["_class", "", [""]], ["_probPickup", 0, [0]], ["_probFired", 0, [0]]];

GVAR(blacklist) set [toLowerANSI _class, [_probPickup, _probFired]];

nil
