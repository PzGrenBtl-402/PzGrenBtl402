#include "script_component.hpp"
/*
 * Author: Timi007
 * Event triggered when someone gets out of the vehicle.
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
 * _this call PzGrenBtl402_Redd_Marder_fnc_handleGetOut
 *
 * Public: No
 */

params ["_vehicle", "_role", "_unit", "_turret"];
TRACE_3("handleGetOut",_this,local _vehicle,local _unit);

if (local _vehicle && {_turret isEqualTo COMMANDER_TURRET_PATH} || {_turret isEqualTo MILAN_TURRET_PATH} || {_turret isEqualTo COMMANDER_HIGHER_TURRET_PATH}) then {
    LOG("Unlock commander seat.");
    [QEGVAR(Common,unlockSeat), [_unit]] call CBA_fnc_localEvent;

    // Reset variables
    _vehicle setVariable ["Redd_Marder_Commander_Up", false, true];
    _vehicle setVariable ["Redd_Marder_Bino_In", false, true];
    _vehicle setVariable ['Redd_Marder_Commander_Winkelspiegel', false, true];
};

if (local _unit && {_vehicle getVariable ["has_camonet_large", false] || {_vehicle getVariable ["has_camonet", false]}}) then {
    private _camoCoef = _unit getVariable [QGVAR(camouflageCoef), getNumber (configOf _unit >> "camouflage")];
    _unit setUnitTrait ["camouflageCoef", _camoCoef];
};
