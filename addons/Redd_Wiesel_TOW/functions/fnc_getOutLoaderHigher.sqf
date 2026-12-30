#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets out of the higher position loader seat.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_getOutLoaderHigher
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get out loader higher pos",_vehicle,_player);

_player action ["moveToTurret", _vehicle, LOADER_TURRET_PATH];
[QEGVAR(Common,unlockSeat), [_player]] call CBA_fnc_localEvent;
_vehicle setVariable ["Redd_WieselTOW_Bino2_In", false, true];
