#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if ramp can be opened.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit which should open the ramp <OBJECT>
 *
 * Return Value:
 * Can open ramp <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canOpenRamp
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

(alive _vehicle) &&
{_unit in [driver _vehicle, gunner _vehicle, _vehicle turretUnit HATCH_MIDDLE_TURRET_PATH]} &&
{_vehicle animationSourcePhase "heck_luke_rotation" isEqualTo 0}
