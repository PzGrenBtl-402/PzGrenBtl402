#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Loads the milan.
 *
 * Arguments:
 * 0: Milan to load <OBJECT>
 * 1: Player who loads the milan <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, player] call PzGrenBtl402_Redd_Milan_fnc_load
 *
 * Public: No
 */

params ["_milan", "_player"];

_milan addMagazineGlobal MILAN_MAGAZINE;
[QEGVAR(Milan,reload), [_milan], _milan] call CBA_fnc_targetEvent;
removeBackpackGlobal _player;
