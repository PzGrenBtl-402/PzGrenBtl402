#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can adjust attached ladder on vehicle.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 * 2: Vehicle side (left or right) <STRING>
 *
 * Return Value:
 * Can adjust ladder <BOOL>
 *
 * Example:
 * [vehicle player, player, "left"] call PzGrenBtl402_Redd_Marder_fnc_canAdjustLadder
 *
 * Public: No
 */

params ["_veh", "_player", "_side"];

private _turret = [];
private _ladder = objNull;
switch (_side) do {
    case "left": {
        _turret = [0, 1];
        _ladder = [_veh, QGVAR(ladderLeft)] call FUNC(getAttachedLadder);
    };
    case "right": {
        _turret = [0, 2];
        _ladder = [_veh, QGVAR(ladderRight)] call FUNC(getAttachedLadder);
    };
};

!isNull _ladder &&
{isNull EGVAR(Ladder,ladder)} && // Does not currently adjust the ladder
{(_veh turretUnit _turret) isEqualTo _player} &&
{isTurnedOut _player} &&
{[_ladder] call ace_tacticalladder_fnc_isLadderEmpty}
