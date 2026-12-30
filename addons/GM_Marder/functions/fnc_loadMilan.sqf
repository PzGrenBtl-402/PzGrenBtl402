#include "script_component.hpp"
/*
 * Author: Lemonberries, Timi007
 * Loads MILAN.
 *
 * Arguments:
 * 0: Vehicle (Marder) <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call PzGrenBtl402_GM_Marder_fnc_loadMilan
 *
 * Public: No
 */

params ["_veh"];

[QEGVAR(Milan,removeMagazinesTurret), [_veh, [MILAN_MAGAZINE, MILAN_TURRET_PATH]], _veh, MILAN_TURRET_PATH] call CBA_fnc_turretEvent; // Remove fired magazines, otherwise the autoReload will not reload immediately
[QEGVAR(Milan,addMagazineTurret), [_veh, [MILAN_MAGAZINE, MILAN_TURRET_PATH]], _veh, MILAN_TURRET_PATH] call CBA_fnc_turretEvent;
[_veh, "Redd_Milan_Static_Barrel"] call CBA_fnc_removeBackpackCargo;
