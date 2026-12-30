#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Loads the TOW.
 *
 * Arguments:
 * 0: Wiesel <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_loadTOW
 *
 * Public: No
 */

params ["_vehicle"];

[_vehicle, "Redd_Milan_Static_Barrel"] call CBA_fnc_removeBackpackCargo;
[QGVAR(addMagazineTurret), [_vehicle, [TOW_MAGAZINE, TOW_TURRET_PATH]], _vehicle, TOW_TURRET_PATH] call CBA_fnc_turretEvent;
