#include "script_component.hpp"
/*
 * Author: Timi007
 * Add action to Fuchs for placing map onto the vehicle.
 *
 * Arguments:
 * 0: Fuchs <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorTarget] call PzGrenBtl402_Redd_Fuchs_fnc_initMapActions
 *
 * Public: No
 */

params ["_veh"];

if (isNil "mts_map_fnc_getPlaceMapOnVehicleAction" || !hasInterface) exitWith {};

// On the doors at the back
private _action = [
    [-0.318359, -3.41504, -0.402802],
    [[1, 0, -0.0131426], [0, -1, 0.00305415]],
    {
        params ["_vehicle"];
        _vehicle animationSourcePhase "door3_Source" == 0 &&
        {_vehicle getVariable ["PzGrenBtl402_showMapAction", true]}
    },
    []
] call mts_map_fnc_getPlaceMapOnVehicleAction;
[_veh, 0, [], _action] call ace_interact_menu_fnc_addActionToObject;
