#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if gunner can move to passenger 1 seat.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 *
 * Return Value:
 * Gunner can move to passenger 1 seat <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canMoveGunnerToPassenger
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(alive _vehicle) &&
{_vehicle turretUnit GUNNER_TURRET isEqualTo _player} &&
{isNull (((fullCrew [_vehicle, "cargo", true]) param [0, []]) param [0, objNull])}
