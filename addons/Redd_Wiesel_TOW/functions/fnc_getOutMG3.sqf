#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets out of the MG3.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_getOutMG3
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get out of MG3",_vehicle,_player);

_player action ["moveToTurret", _vehicle, LOADER_TURRET_PATH];
[QEGVAR(Common,unlockSeat), [_player]] call CBA_fnc_localEvent;
_vehicle setVariable ["Redd_WieselTOW_Bino2_In", false, true];

_vehicle animate ["Seat_R_Trans", 0];
