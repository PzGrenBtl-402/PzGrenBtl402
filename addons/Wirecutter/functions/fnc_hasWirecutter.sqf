#include "script_component.hpp"
/*
 * Author: ACE, Timi007
 * Checks if unit has a wirecutter.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Unit has a wirecutter <BOOL>
 *
 * Example:
 * [player] call PzGrenBtl402_Wirecutter_fnc_hasWirecutter
 *
 * Public: No
 */

params ["_unit"];

((_unit call ace_common_fnc_uniqueItems) arrayIntersect ace_logistics_wirecutter_possibleWirecutters) isNotEqualTo [] ||
{getNumber ((configOf (backpackContainer _unit)) >> "ace_logistics_wirecutter_hasWirecutter") == 1} ||
{getNumber (configFile >> "CfgWeapons" >> (vest _unit) >> "ace_logistics_wirecutter_hasWirecutter") == 1}
