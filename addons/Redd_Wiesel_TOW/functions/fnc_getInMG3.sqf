#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets into the MG3.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_getInMG3
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get in MG3",_vehicle,_player);

_player action ["moveToTurret", _vehicle, LOADER_MG3_TURRET_PATH];
[QEGVAR(Common,lockSeat), [_vehicle, LOADER_TURRET_PATH, _player]] call CBA_fnc_localEvent;

_vehicle animate ["Seat_R_Trans", 1];
