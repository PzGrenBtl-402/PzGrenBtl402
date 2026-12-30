#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns the smoke launcher muzzle of the vehicle.
 *
 * Arguments:
 * 0: Vehicle class <STRING>
 *
 * Return Value:
 * Smoke launcher muzzle <STRING>
 *
 * Example:
 * ["Redd_Marder_1A5_base"] call PzGrenBtl402_SmokeLauncher_fnc_getSmokeLauncher
 *
 * Public: No
 */

params [["_vehicleClass", "", [""]]];

if (_vehicleClass isEqualTo "") exitWith {ERROR("Empty vehicle class."); ""};

GVAR(smokeLauncherMuzzleCache) getOrDefaultCall [_vehicleClass, {
    getText (configFile >> "CfgVehicles" >> _vehicleClass >> "PzGrenBtl402_smokeLauncherMuzzle")
}, true]
