#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets into the Milan.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_getInMilan
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get in milan",_vehicle,_player);

_player action ["moveToTurret", _vehicle, MILAN_TURRET_PATH];
[QEGVAR(Common,lockSeat), [_vehicle, COMMANDER_TURRET_PATH, _player]] call CBA_fnc_localEvent;
