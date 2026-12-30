#include "script_component.hpp"
/*
 * Author: Timi007
 * Disassemble MILAN.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call PzGrenBtl402_Redd_Marder_fnc_canDisassembleMilan
 *
 * Public: No
 */

params ["_veh"];

_veh animateSource ["Hide_Milan_Source", 1];

private _milanClass = _veh getVariable [QGVAR(milanTripod), "Redd_Milan_Static_Tripod"];
_veh setVariable [QGVAR(milanTripod), nil, true]; // Remove var again
_veh addBackpackCargoGlobal [_milanClass, 1];
