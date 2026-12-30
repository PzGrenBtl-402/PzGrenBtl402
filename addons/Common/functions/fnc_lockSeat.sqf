#include "script_component.hpp"
/*
 * Author: Timi007
 * Locks the given seat. Seat is unlocks in the event that the player is not occupying the related seat anymore.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Turret <ARRAY>
 * 2: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, [0, 0], player] call PzGrenBtl402_Common_fnc_lockSeat
 *
 * Public: No
 */

params ["_vehicle", "_turret", "_unit"];

[_vehicle, [_turret, true]] remoteExecCall ["lockTurret"];
TRACE_3("Locked seat",_unit,_vehicle,_turret);
_unit setVariable [QGVAR(lockedSeat), [_vehicle, _turret], true];
