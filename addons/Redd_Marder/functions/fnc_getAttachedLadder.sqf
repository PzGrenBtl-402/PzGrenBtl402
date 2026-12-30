#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets the ladder from the vehicle ladder cache. If ladder is not attached to the vehicle anymore
 * the cache is fixed and objNull is returned.
 *
 * Arguments:
 * 0: Vehicle (marder) the ladder is attached to <OBJECT>
 * 1: Variable name/identifier the ladder is stored in the vehicle namespace <STRING>
 *
 * Return Value:
 * Attached ladder or objNull if there is none <OBJECT>
 *
 * Example:
 * [veh, "PzGrenBtl402_Redd_Marder_ladderLeft"] call PzGrenBtl402_Redd_Marder_fnc_getAttachedLadder
 *
 * Public: No
 */

params ["_veh", "_ladderCache"];

private _ladder = _veh getVariable [_ladderCache, objNull];

// Check if ladder was somehow detached (e.g. when repositioning with ACE)
if (!isNull _ladder && {(attachedTo _ladder) isNotEqualTo _veh}) then {
    _veh setVariable [_ladderCache, objNull, true];
    _ladder = objNull;
};

_ladder
