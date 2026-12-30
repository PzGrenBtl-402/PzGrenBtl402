#include "script_component.hpp"
/*
 * Author: Timi007
 * Returns the maximum ammo capacity of the magazine.
 *
 * Arguments:
 * 0: Magazine classname <STRING>
 *
 * Return Value:
 * Maximum ammo capacity <NUMBER>
 *
 * Example:
 * ["Redd_MK20_HE_Mag"] call PzGrenBtl402_Rearm_fnc_getMagazineMaxAmmo
 *
 * Public: No
 */

params ["_magazineClass"];

GVAR(magazineMaxAmmoCache) getOrDefaultCall [_magazineClass, {
    getNumber (configFile >> "CfgMagazines" >> _magazineClass >> "count")
}, true]
