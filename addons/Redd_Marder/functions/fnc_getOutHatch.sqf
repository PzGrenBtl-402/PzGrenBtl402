#include "script_component.hpp"
/*
 * Author: Mishkar, Timi007
 * Player action to get out of a marder through the hatch.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player which gets out <OBJECT>
 * 2: Hatch ("commander", "driver", "left", "right", "middle") <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, "commander"] call PzGrenBtl402_Redd_Marder_fnc_getOutHatch
 *
 * Public: No
 */

params ["_vehicle", "_unit", "_hatch"];

_unit action ["getOut", _vehicle];

[{isNull objectParent (_this select 1)}, { // wait until player is out of vehicle
    params ["_vehicle", "_unit", "_hatch"];

    switch (_hatch) do {
        case "commander": {
            _unit attachTo [_vehicle, [1, 0, -0.3]];
        };

        case "driver": {
            _unit attachTo [_vehicle, [-0.9, 1.6, -0.6]];
        };

        case "left": {
            _unit attachTo [_vehicle, [-0.6, -1.8, -0.4]];
            _unit setDir 270;
        };

        case "right": {
            _unit attachTo [_vehicle, [0.6, -1.8, -0.4]];
            _unit setDir 90;
        };

        case "middle": {
            _unit attachTo [_vehicle, [0, -2.7, -0.4]];
            _unit setDir 180;
        };
    };

    [{
        params ["_unit"];
        detach _unit;
    }, [_unit], 0.1] call CBA_fnc_waitAndExecute;
}, _this] call CBA_fnc_waitUntilAndExecute;
