#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Event triggered when the Marder fires a weapon. Hides MILAN Tube and resets MILAN magazines when
 * MILAN is fired (for some reason the magazine stays even when the MILAN was fired).
 * Triggers Redd's SmokeLauncher.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 * 1: The weapon that was fired <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, "Redd_MILAN"] call PzGrenBtl402_Redd_Marder_fnc_marderFired
 *
 * Public: No
 */

params ["_veh", "_weapon"];

if (_weapon == "Redd_Milan") then {
    _veh animateSource ["ReloadMagazine", 1, true];
    [QEGVAR(Milan,removeMagazinesTurret), [_veh, [MILAN_MAGAZINE, MILAN_TURRET_PATH]], _veh, MILAN_TURRET_PATH] call CBA_fnc_turretEvent;
};

if (_weapon == QGVAR(SmokeLauncher)) then {
    [_veh] call Redd_fnc_SmokeLauncher;
};
