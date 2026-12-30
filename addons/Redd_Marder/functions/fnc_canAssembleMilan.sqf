#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns true if MILAN can be assembled.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Can assemble MILAN <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canAssembleMilan
 *
 * Public: No
 */

params ["_veh", "_player"];

private _backbacks = backpackCargo _veh;

(alive _veh) &&
{_veh animationSourcePhase "Hide_Milan_Source" > 0} &&
{
    ((_player isEqualTo commander _veh) && {_veh animationSourcePhase "hatchCommander" isEqualTo 1}) || // is commander and turned out
    {_veh turretUnit COMMANDER_HIGHER_TURRET_PATH isEqualTo _player} // is in command turned higher
} &&
{("Redd_Milan_Static_Tripod" in _backbacks) || {"gm_milan_launcher_weaponBag" in _backbacks}}
