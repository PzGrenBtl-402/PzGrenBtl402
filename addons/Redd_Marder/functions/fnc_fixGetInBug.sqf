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
 * [cursorTarget] call PzGrenBtl402_Redd_Marder_fnc_fixGetInBug
 *
 * Public: No
 */

params ["_vehicle"];

if (isNull (_vehicle turretUnit MILAN_TURRET_PATH) && {isNull (_vehicle turretUnit COMMANDER_HIGHER_TURRET_PATH)}) then {
    [_vehicle, [COMMANDER_TURRET_PATH, false]] remoteExecCall ["lockTurret"];
};
