#include "script_component.hpp"
/*
 * Author: Timi007
 * Empty M120 Mortar magazine after one shot was fired.
 *
 * Arguments:
 * 0: M120 Mortar <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call PzGrenBtl402_Redd_ACE_Compat_fnc_m120HandleFired
 *
 * Public: No
 */

params ["_mortar"];

private _turret = [0];
private _mags = _mortar magazinesTurret _turret;

if (_mags isEqualTo []) exitWith {};

[_mortar, [_mags select 0, _turret]] remoteExecCall ["removeMagazinesTurret"];
