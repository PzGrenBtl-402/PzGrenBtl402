#include "script_component.hpp"
/*
 * Author: Lemonberries
 * Adds tow load action to wiesel.
 *
 * Arguments:
 * 0: Wiesel <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, player] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_addLoadAction
 *
 * Public: No
 */

params ["_veh"];

if (!hasInterface) exitWith {};

private _icon = "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_connect_ca.paa";
[
    _veh,
    LLSTRING(loadTOW),
    _icon,
    _icon,
    QUOTE([ARR_2(_target,_this)] call FUNC(canLoadTOW)),
    QUOTE([ARR_2(_target,_caller)] call FUNC(canLoadTOW)),
    {},
    {},
    LINKFUNC(loadTOW),
    {},
    [],
    10,
    nil,
    false,
    false,
    false
] call BIS_fnc_holdActionAdd;
