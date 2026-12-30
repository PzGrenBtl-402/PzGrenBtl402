#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns true if MILAN can be disassembled.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Can disassemble MILAN <BOOL>
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_canDisassembleMilan
 *
 * Public: No
 */

params ["_veh", "_player"];

(alive _veh) &&
{_veh animationSourcePhase "Hide_Milan_Source" isEqualTo 0} &&
{_veh magazinesTurret MILAN_TURRET_PATH isEqualTo []} &&
{
    ((_player isEqualTo commander _veh) && {_veh animationSourcePhase "hatchCommander" isEqualTo 1}) || // is commander and turned out
    {_veh turretUnit COMMANDER_HIGHER_TURRET_PATH isEqualTo _player} // is in command turned higher
}
