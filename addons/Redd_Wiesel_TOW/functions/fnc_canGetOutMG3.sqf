#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can get out of MG3.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * Can get out of MG3 <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_canGetOutMG3
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(alive _vehicle) &&
{_vehicle turretUnit LOADER_MG3_TURRET_PATH isEqualTo _player}
