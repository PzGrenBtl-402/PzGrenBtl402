#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if ladder can be attacked to marder.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 * 2: Vehicle side (left or right) <STRING>
 *
 * Return Value:
 * Can attack ladder to vehicle <BOOL>
 *
 * Example:
 * [vehicle player, player, "left"] call PzGrenBtl402_Redd_Marder_fnc_canAttachLadder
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

(alive _veh) &&
{isNull _ladder} &&
{(_veh turretUnit _turret) isEqualTo _player} &&
{isTurnedOut _player} &&
{"ACE_TacticalLadder_Pack" in backpackCargo _veh}
