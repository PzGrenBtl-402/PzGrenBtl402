#include "script_component.hpp"
/*
 * Author: Timi007
 * Remove the trap from the container. This function is local.
 *
 * Arguments:
 * 0: Container containing the trap <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorTarget] call PzGrenBtl402_Antiloot_fnc_removeTrapFromContainerLocal
 *
 * Public: No
 */

params [["_container", objNull, [objNull]]];
TRACE_1("Remove trap (local)",_container);

private _handle = _container getVariable [QGVAR(handle), -1];
if (_handle < 0) exitWith {};

_container setVariable [QGVAR(handle), nil];
_container removeEventHandler ["ContainerOpened", _handle];
