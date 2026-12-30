#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Unloads MILAN.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call PzGrenBtl402_Redd_Marder_fnc_unloadMilan
 *
 * Public: No
 */

params ["_veh"];

[QEGVAR(Milan,removeMagazineTurret), [_veh, [MILAN_MAGAZINE, MILAN_TURRET_PATH]], _veh, MILAN_TURRET_PATH] call CBA_fnc_turretEvent;
_veh addBackpackCargoGlobal ["Redd_Milan_Static_Barrel", 1];
_veh animateSource ["ReloadMagazine", 1];
