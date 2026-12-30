#include "script_component.hpp"
/*
 * Author: Timi007
 * Event triggered when someone gets in the vehicle.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Role <STRING>
 * 2: Unit <OBJECT>
 * 3: Turret <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call PzGrenBtl402_Redd_Wiesel_MK20_fnc_handleGetIn
 *
 * Public: No
 */

params ["_vehicle", "_role", "_unit", "_turret"];

if (!local _unit) exitWith {};

if (_turret isEqualTo COMMANDER_TURRET_PATH) then {
    // Reset variables
    _vehicle setVariable ["Redd_wieselMk20_Bino_In", false, true];
};

if (_vehicle getVariable ['has_camonet_large', false]) then {
    _unit setVariable [QGVAR(camouflageCoef), _unit getUnitTrait "camouflageCoef", true];
    _unit setUnitTrait ["camouflageCoef", 0.1];
};

if (_vehicle getVariable ['has_camonet', false]) then {
    _unit setVariable [QGVAR(camouflageCoef), _unit getUnitTrait "camouflageCoef", true];

    private _camouflage = getNumber (configOf _unit >> "camouflage");
    _unit setUnitTrait ["camouflageCoef", _camouflage * 0.8];
};
