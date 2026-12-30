#include "script_component.hpp"
/*
 * Author: Lemonberries
 * Adds load and unload actions to milan.
 *
 * Arguments:
 * 0: Milan to add the actions to <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call PzGrenBtl402_Redd_Milan_fnc_addActions
 *
 * Public: No
 */

params ["_milan"];

if (!hasInterface) exitWith {};

private _loadIcon = QPATHTOEF(Milan,data\ui\holdaction_load_milan);
// Milan laden
[
    _milan,
    LELSTRING(Milan,load),
    _loadIcon,
    _loadIcon,
    QUOTE([ARR_2(_target,_this)] call FUNC(canLoad)),
    QUOTE([ARR_2(_target,_caller)] call FUNC(canLoad)),
    {},
    {},
    LINKFUNC(load),
    {},
    [],
    10,
    nil,
    false,
    false,
    false
] call BIS_fnc_holdActionAdd;

private _unloadIcon = QPATHTOEF(Milan,data\ui\holdaction_unload_milan);
// Milan entladen
[
    _milan,
    LELSTRING(Milan,unload),
    _unloadIcon,
    _unloadIcon,
    QUOTE([ARR_2(_target,_this)] call FUNC(canUnload)),
    QUOTE([ARR_2(_target,_caller)] call FUNC(canUnload)),
    {},
    {},
    LINKFUNC(unload),
    {},
    [],
    10,
    nil,
    false,
    false,
    false
] call BIS_fnc_holdActionAdd;
