#include "script_component.hpp"
/*
 * Author: Mishkar, Timi007
 * Closes ramp of the Marder.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Close ramp instantly, do not play animation. (default: false) <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_GM_Marder_fnc_closeRamp
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_instantly", false, [false]]];

_vehicle animateDoor ["hatch_1_1_source", 0, _instantly];
[QGVAR(lock), [_vehicle, 2], _vehicle] call CBA_fnc_targetEvent;
