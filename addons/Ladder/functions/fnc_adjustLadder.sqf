#include "script_component.hpp"
/*
 * Author: Rocko, Ruthberg, Timi007
 * Adjust tactical ladder.
 *
 * Arguments:
 * 0: Ladder <OBJECT>
 * 0: Player <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call PzGrenBtl402_Redd_Marder_fnc_adjustLadder
 *
 * Public: No
 */

params ["_ladder", "_player"];

private _currentStep = 0;
for "_step" from 1 to 11 do {
    if (_ladder animationPhase (format ["extract_%1", _step]) isEqualTo 0) then {
        break;
    };
    _currentStep = _step;
};

// ACE interaction for ladder
GVAR(ladder) = _ladder;
GVAR(currentStep) = _currentStep max MIN_ALLOWED_STEP;
GVAR(currentAngle) = _ladder animationPhase "rotate";

[
    "",
    LLSTRING(deployLadder),
    localize "STR_ACE_TacticalLadder_Adjust",
    [["control", LLSTRING(adjustTiltLadder)]]
] call ace_interaction_fnc_showMouseHint;
