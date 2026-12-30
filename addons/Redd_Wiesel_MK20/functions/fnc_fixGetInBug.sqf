#include "script_component.hpp"
/*
 * Author: Timi007
 * Unlocks the commander turret. This is here for emergencies should the normal system not unlock the seat.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorTarget] call PzGrenBtl402_Redd_Wiesel_MK20_fnc_fixGetInBug
 *
 * Public: No
 */

params ["_vehicle"];

if (isNull (_vehicle turretUnit COMMANDER_HIGHER_TURRET_PATH)) then {
    [_vehicle, [COMMANDER_TURRET_PATH, false]] remoteExecCall ["lockTurret"];

    // Reset variables
    _vehicle setVariable ["Redd_wieselMk20_Bino_In", false, true];
};
