#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns the distance between the unit and a selection point on the vehicle.
 *
 * Arguments:
 * 0: The unit <OBJECT>
 * 1: The vehicle with a selection <OBJECT>
 * 2: The selection name on the vehicle. E.g. "shell_eject_pos" for turret, "machinegun_eject_pos" for mg, "smoke9_pos" for smoke launcher <OBJECT>
 *
 * Return Value:
 * Distance between selection pos and unit <NUMBER>
 *
 * Example:
 * [player, cursorObject, "shell_eject_pos"] call PzGrenBtl402_Rearm_fnc_distanceSelection
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], ["_vehicle", objNull, [objNull]], ["_selection", "", [""]]];

private _selectionPos = _vehicle selectionPosition _selection;
private _selectionPosASL = _vehicle modelToWorldWorld _selectionPos;

private _unitPosASL = getPosASL _unit;

_unitPosASL distance _selectionPosASL
