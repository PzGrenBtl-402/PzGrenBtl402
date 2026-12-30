#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Checks if player can load the Milan.
 *
 * Arguments:
 * 0: Milan <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Player can load Milan <BOOL>
 *
 * Example:
 * [this, player] call PzGrenBtl402_Redd_Milan_fnc_canLoad
 *
 * Public: No
 */

params ["_milan", "_player"];

(_player distance _milan) < ACTION_DISTANCE &&
{objectParent _player isNotEqualTo _milan} &&
{'Redd_Milan_Static_Barrel' isEqualTo (backpack _player)} &&
{magazines _milan isEqualTo []}
