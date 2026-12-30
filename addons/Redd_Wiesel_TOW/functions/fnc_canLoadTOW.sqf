#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Checks if the TOW can be loaded.
 *
 * Arguments:
 * 0: Wiesel <OBJECT>
 * 1: Player who loads TOW <OBJECT>
 *
 * Return Value:
 * TOW can be loaded <BOOL>
 *
 * Example:
 * [this, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_canLoadTOW
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(alive _vehicle) &&
{_player isEqualTo (_vehicle turretUnit TOW_TURRET_PATH)} &&
{"Redd_Milan_Static_Barrel" in backpackCargo _vehicle} &&
{_vehicle magazinesTurret TOW_TURRET_PATH isEqualTo []}
