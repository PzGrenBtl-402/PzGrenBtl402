#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if object can be cut down.
 *
 * Arguments:
 * 0: Object to cut <OBJECT>
 *
 * Return Value:
 * Object can be cut <BOOL>
 *
 * Example:
 * [cursorTarget] call PzGrenBtl402_Wirecutter_fnc_canCut
 *
 * Public: No
 */

params ["_object"];

(toLower (getModelInfo _object select 0)) in GVAR(possibleObjects)
