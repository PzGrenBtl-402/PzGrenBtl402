#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets out of the Milan.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_getOutMilan
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get out milan",_vehicle,_player);

_player action ["moveToTurret", _vehicle, COMMANDER_TURRET_PATH];
[QEGVAR(Common,unlockSeat), [_player]] call CBA_fnc_localEvent;
_vehicle setVariable ["Redd_Marder_Commander_Up", false, true];
_vehicle setVariable ["Redd_Marder_Bino_In", false, true];
