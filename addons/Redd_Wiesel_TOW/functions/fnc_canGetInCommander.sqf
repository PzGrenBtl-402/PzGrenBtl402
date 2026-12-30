#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if any player is able to get in commander seat of given vehicle. Does not check if seat are locked.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Can get in commander <BOOL>
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_canGetInCommander
 *
 * Public: No
 */

params ["_vehicle"];

(alive _vehicle) &&
{isNull (_vehicle turretUnit COMMANDER_TURRET_PATH)} &&
{isNull (_vehicle turretUnit TOW_TURRET_PATH)} &&
{isNull (_vehicle turretUnit COMMANDER_HIGHER_TURRET_PATH)}
