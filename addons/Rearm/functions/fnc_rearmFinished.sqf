#include "script_component.hpp"
/*
 * Author: Timi007
 * Handles success and error case of progress bar.
 *
 * Arguments:
 * 0: Arguments from fnc_rearm <ARRAY>
 * 1: Elapsed Time <NUMBER>
 * 2: Total time rearming will take <NUMBER>
 * 3: Error code of progress bar <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call PzGrenBtl402_Rearm_fnc_rearmFinished
 *
 * Public: No
 */

params ["_args", "_elapsedTime", "_totalTime", "_errorCode"];
_args params ["_vehicle", "_turretPath", "_magazineClass", "_magazineName"];

TRACE_2("Rearm finished",_errorCode,_this);

private _rearmingMags = _vehicle getVariable [QGVAR(rearming), []];
private _i = _rearmingMags findIf {_x == _magazineClass};
if (_i < 0) exitWith {ERROR_1("%1 was not rearmed",_magazineClass)};
_rearmingMags deleteAt _i;
_vehicle setVariable [QGVAR(rearming), _rearmingMags, true];

TRACE_1("Removing rearming from queue",_rearmingMags);

// Enable turret if no other players are rearming
if (_rearmingMags isEqualTo []) then {
    private _originalDamage = _vehicle getVariable [QGVAR(originalTurretDamage), 0];
    _vehicle setVariable [QGVAR(originalTurretDamage), nil, true];
    [QGVAR(setTurretDamage), [_vehicle, _originalDamage], _vehicle] call CBA_fnc_targetEvent;
};

if (_errorCode isNotEqualTo 0) then {
    [LLSTRING(rearmInterrupted), 1, [0.9, 0, 0, 1]] call CBA_fnc_notify;
};
