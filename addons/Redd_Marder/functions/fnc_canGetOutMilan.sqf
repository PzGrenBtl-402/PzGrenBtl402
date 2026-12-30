#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can get out of Milan.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * Can get out of Milan <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canGetOutMilan
 *
 * Public: No
 */

params ["_veh", "_player"];

(alive _veh) &&
{_veh turretUnit MILAN_TURRET_PATH isEqualTo _player}
