#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if any player is able to get in commander seat of given vehicle. Does not check if seat
 * are locked.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Can get in commander <BOOL>
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_Redd_Marder_fnc_canGetInCommander
 *
 * Public: No
 */

params ["_vehicle"];

(alive _vehicle) &&
{isNull (commander _vehicle)} &&
{isNull (_vehicle turretUnit MILAN_TURRET_PATH)} &&
{isNull (_vehicle turretUnit COMMANDER_HIGHER_TURRET_PATH)}
