#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns true if player can rearm vehicle from the outside on a selection.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: Player <OBJECT>
 * 2: Selection <STRING>
 * 3: Max radius from the selection <NUMBER>
 * 4: Magazine class <STRING>
 *
 * Return Value:
 * Can rearm from outside <BOOL>
 *
 * Example:
 * [cursorObject, player, "machinegun_eject_pos", 2, "Redd_MK20_HE_Mag"] call PzGrenBtl402_Rearm_fnc_canRearmFromOutside
 *
 * Public: No
 */

params ["_vehicle", "_player", "_selection", "_radius", "_magazineClass"];

isNull objectParent _player && // not in vehicle
{([_player, _vehicle, _selection] call FUNC(distanceSelection)) < _radius} && // "machinegun_eject_pos" for mg; "smoke9_pos" for smoke launcher
{[_vehicle, _magazineClass] call FUNC(canRearm)}
