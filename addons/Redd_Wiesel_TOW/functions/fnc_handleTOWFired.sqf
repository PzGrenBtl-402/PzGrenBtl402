#include "script_component.hpp"
/*
 * Author: Timi007
 * Event trigger when Wiesel fires a weapon.
 *
 * Arguments:
 * 0: Wiesel <OBJECT>
 * 1: Weapon class which fired <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, "Redd_TOW"] call PzGrenBtl402_Redd_Wiesel_TOW_fnc_handleTOWFired
 *
 * Public: No
 */

params ["_vehicle", "_weapon"];

if (_weapon == "Redd_TOW") then {
    [QGVAR(removeMagazinesTurret), [_vehicle, [TOW_MAGAZINE, TOW_TURRET_PATH]], _vehicle, TOW_TURRET_PATH] call CBA_fnc_turretEvent;
};
