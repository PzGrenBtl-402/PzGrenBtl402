#include "script_component.hpp"
/*
 * Author: Timi007
 * Wrapper around the BWMod Puma gunner display script. Calls the original script, then replaces the
 * distance digits with the current zeroing distance instead of the lasered range.
 * This function is called once per frame.
 *
 * Arguments:
 * 0: onLoad event handler displays parameter <ARRAY>
 *     0: Puma gunner display <DISPLAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call PzGrenBtl402_BwMod_Puma_fnc_drawDisplayPumaGunner
 *
 * Public: No
 */

(_this select 0) params ["_display"];

_this call BWA3_fnc_drawDisplay_Puma_Gunner;

if (cameraView != "GUNNER") exitWith {};

private _gunner = gunner cameraOn;
if (isNull _gunner) exitWith {};

_gunner currentZeroing [currentWeapon cameraOn] params ["_distance", "_zeroingIndex"];

// -1 for laser rangefinding; already handled by original BWA3_fnc_drawDisplay_Puma_Gunner function
if (_zeroingIndex isEqualTo -1) exitWith {};

if (_distance < MIN_DISTANCE) then {_distance = 0};
if (_distance > MAX_DISTANCE) then {_distance = 9999};

private _digits = [_distance, 4] call BWA3_fnc_numberToDigits;

{
    _x ctrlSetText format ["\bwa3_puma\rsc\bwa3_puma_digit%1.paa", _digits select _forEachIndex];
} forEach [
    _display displayCtrl IDC_DIGIT_1,
    _display displayCtrl IDC_DIGIT_2,
    _display displayCtrl IDC_DIGIT_3,
    _display displayCtrl IDC_DIGIT_4
];
