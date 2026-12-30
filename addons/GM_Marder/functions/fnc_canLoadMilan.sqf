#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Returns true if MILAN can be loaded.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Can load MILAN <BOOL>
 *
 * Example:
 * [this, player] call PzGrenBtl402_GM_Marder_fnc_canLoadMilan
 *
 * Public: No
 */

params ["_veh", "_player"];

(alive _veh) &&
{_veh magazinesTurret [MILAN_TURRET_PATH, false] isEqualTo []} &&
{"Redd_Milan_Static_Barrel" in backpackCargo _veh} &&
{
    ((_player isEqualTo commander _veh) && {isTurnedOut _player}) || // is commander and turned out
    {(_veh turretUnit HATCH_RIGHT_FRONT_TURRET_PATH isEqualTo _player) && {isTurnedOut _player}} // is unit in hatch right
}
