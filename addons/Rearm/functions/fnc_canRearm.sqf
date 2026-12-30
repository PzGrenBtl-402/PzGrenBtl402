#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if other players currently rearm given magazine class of the vehicle.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Magazine class <STRING>
 *
 * Return Value:
 * No players currently rearm given magazine class <BOOL>
 *
 * Example:
 * [vehicle, "Redd_MK20_HE_Mag"] call PzGrenBtl402_Rearm_fnc_canRearm
 *
 * Public: No
 */

params ["_vehicle", "_magazineClass"];

!(_magazineClass in (_vehicle getVariable [QGVAR(rearming), []]))
