#include "script_component.hpp"
/*
 * Author: Lemonberries
 * Unloads the milan.
 *
 * Arguments:
 * 0: Milan to unload <OBJECT>
 * 1: Player who unloads the milan <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, player] call PzGrenBtl402_Redd_Milan_fnc_unload
 *
 * Public: No
 */

params ["_milan", "_player"];

[QEGVAR(Milan,removeMagazines), [_milan, MILAN_MAGAZINE], _milan] call CBA_fnc_targetEvent;
_player addBackpackGlobal "Redd_Milan_Static_Barrel";
_milan animateSource ["ReloadMagazine", 1, true];
