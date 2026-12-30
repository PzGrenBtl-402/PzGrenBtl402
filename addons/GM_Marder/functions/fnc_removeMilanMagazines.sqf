#include "script_component.hpp"
/*
 * Author: Timi007
 * Removes all MILAN magazines of the Marder.
 *
 * Arguments:
 * 0: Marder <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_GM_Marder_fnc_removeMilanMagazines
 *
 * Public: No
 */

params ["_vehicle"];

if (_vehicle turretLocal MILAN_TURRET_PATH) then {
    _vehicle removeMagazinesTurret [MILAN_MAGAZINE, MILAN_TURRET_PATH];
};
