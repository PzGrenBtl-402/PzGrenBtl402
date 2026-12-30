#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if ramp can be closed.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit which should close the ramp <OBJECT>
 *
 * Return Value:
 * Can close ramp <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canCloseRamp
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

(alive _vehicle) &&
{_unit in [driver _vehicle, gunner _vehicle, _vehicle turretUnit [0, 3]]} &&
{_vehicle animationSourcePhase "heck_luke_rotation" > 0}
