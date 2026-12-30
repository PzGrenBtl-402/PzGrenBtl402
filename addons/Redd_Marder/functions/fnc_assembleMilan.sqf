#include "script_component.hpp"
/*
 * Author: Lemonberries
 * Assembles MILAN (only the Tripod; ammo has to be loaded separately)
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call PzGrenBtl402_Redd_Marder_fnc_assembleMilan
 *
 * Public: No
 */

params ["_veh"];

_veh animateSource ["Hide_Milan_Source", 0];

// Use GM tripod if available
private _milanClass = ["Redd_Milan_Static_Tripod", "gm_milan_launcher_weaponBag"] select ("gm_milan_launcher_weaponBag" in backpackCargo _veh);

_veh setVariable [QGVAR(milanTripod), _milanClass, true];
[_veh, _milanClass] call CBA_fnc_removeBackpackCargo;
