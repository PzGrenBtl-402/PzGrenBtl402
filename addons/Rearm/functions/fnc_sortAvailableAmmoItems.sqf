#include "script_component.hpp"
/*
 * Author: Timi007
 * Sorts ammo items according to given classname priority list
 *
 * Arguments:
 * 0: Ammo items and their counts in format [classnames, counts] <ARRAY>
 * 1: Classname priority list <ARRAY>
 *
 * Return Value:
 * Sorted ammo items according to priority list <ARRAY>
 *
 * Example:
 * [_availableMagazines, _ammoItems] call PzGrenBtl402_Rearm_fnc_sortAvailableAmmoItems
 *
 * Public: No
 */

params ["_ammoItems", "_ammoItemPriority"];
_ammoItems params ["_items", "_counts"];

TRACE_1("Called sortAvailableAmmoItems",_this);

private _sortedItems = [];
private _sortedCounts = [];

private "_priority";
{
    _priority = _x;

    {
        if (_x != _priority) then {
            continue;
        };

        _sortedItems pushBack _x;
        _sortedCounts pushBack (_counts select _forEachIndex);
    } forEach _items;
} forEach _ammoItemPriority;

TRACE_2("Sorted items",_sortedItems,_sortedCounts);

[_sortedItems, _sortedCounts]
