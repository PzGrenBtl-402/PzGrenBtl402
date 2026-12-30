#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can get into TOW.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * Can get into TOW <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_canGetInTOW
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(alive _vehicle) &&
{
    ((_player isEqualTo commander _vehicle) && {_vehicle animationSourcePhase "Hatch_L_Rear_Source" isEqualTo 1}) || // is commander and turned out
    {_vehicle turretUnit COMMANDER_HIGHER_TURRET_PATH isEqualTo _player} // is in command turned higher
}
