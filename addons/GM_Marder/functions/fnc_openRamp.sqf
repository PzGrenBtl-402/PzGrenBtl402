#include "script_component.hpp"
/*
 * Author: Mishkar, Timi007
 * Opens ramp of the Marder.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Open ramp instantly, do not play animation. (default: false) <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_GM_Marder_fnc_openRamp
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_instantly", false, [false]]];

_vehicle animateDoor ["hatch_1_1_source", 1, _instantly];

[{_this doorPhase "hatch_1_1_source" > 0.85}, {
    [QGVAR(lock), [_this, 0], _this] call CBA_fnc_targetEvent;
}, _vehicle] call CBA_fnc_waitUntilAndExecute;
