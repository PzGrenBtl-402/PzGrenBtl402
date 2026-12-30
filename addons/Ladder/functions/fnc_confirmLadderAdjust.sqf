#include "script_component.hpp"
/*
 * Author: Timi007
 * Confirm ladder adjustments.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: Key pressed <NUMBER>
 *
 * Return Value:
 * Success
 *
 * Example:
 * [player, 1] call PzGrenBtl402_Redd_Marder_fnc_confirmLadderAdjust
 *
 * Public: No
 */

params ["_player", "_key"];

TRACE_1("Cancel ladder adjustment",_key);

if (isNull GVAR(ladder) || isNull _player || _key isNotEqualTo 1) exitWith {};

// remove mouse buttons and hint
call ace_interaction_fnc_hideMouseHint;

GVAR(ladder) = objNull;

false
