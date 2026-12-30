#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets into the higher position commander seat.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Wiesel_MK20_fnc_getInCommanderHigher
 *
 * Public: No
 */

params ["_vehicle", "_player"];
TRACE_2("Get in commander higher pos",_vehicle,_player);

_player action ["moveToTurret", _vehicle, COMMANDER_HIGHER_TURRET_PATH];
[QEGVAR(Common,lockSeat), [_vehicle, COMMANDER_TURRET_PATH, _player]] call CBA_fnc_localEvent;
_vehicle setVariable ["Redd_wieselMk20_Bino_In", true, true];
