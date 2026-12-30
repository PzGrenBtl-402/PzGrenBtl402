#include "script_component.hpp"
/*
 * Author: Timi007
 * Remove a Weapon/Magazine/Item from the blacklist so that it is no longer trapped.
 * This function is local.
 *
 * Arguments:
 * 0: The Weapon/Magazine/Item classname <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["HandGrenade"] call PzGrenBtl402_Antiloot_fnc_removeFromBlacklist
 *
 * Public: Yes
 */

params [["_class", "", [""]]];

GVAR(blacklist) deleteAt (toLowerANSI _class);

nil
