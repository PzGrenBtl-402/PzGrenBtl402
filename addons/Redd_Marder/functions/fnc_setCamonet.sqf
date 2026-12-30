#include "script_component.hpp"
/*
 * Author: Timi007
 * Sets camonet on Marder.
 *
 * Arguments:
 * 0: Marder <OBJECT>
 * 1: Set (true) or remove (false) camonet <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, true] call PzGrenBtl402_Redd_Marder_fnc_setCamonet
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_setCamonet", true, [true]]];

if (isNull _vehicle) exitWith {};

private _camotnetAnimPhase = [1, 0] select _setCamonet;
private _camonetAnimSource = switch (typeOf _vehicle) do {
    case "Redd_Marder_1A5_Flecktarn": {"marder_netz_wanne_hide_Source"};
    case "Redd_Marder_1A5_Tropentarn": {"marder_netz_wanne_d_hide_Source"};
    case "Redd_Marder_1A5_Wintertarn": {"marder_netz_wanne_w_hide_Source"};
    default {""};
};

if (_camonetAnimSource isEqualTo "") exitWith {};

_vehicle setVariable ["has_camonet", _setCamonet, true];

_vehicle animateSource [_camonetAnimSource, _camotnetAnimPhase];
