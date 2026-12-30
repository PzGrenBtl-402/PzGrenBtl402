#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can get into MG3.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * Can get into MG3 <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_canGetInMG3
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(alive _vehicle) &&
{
    ((_vehicle turretUnit LOADER_TURRET_PATH isEqualTo _player) && {_vehicle animationSourcePhase "Hatch_R_Rear_Source" isEqualTo 1}) || // is loader and turned out
    {_vehicle turretUnit LOADER_HIGHER_TURRET_PATH isEqualTo _player} // is in loader turned higher
}
