#include "script_component.hpp"
/*
 * Author: Timi007
 * Check if given MK20 magazine of vehicle can be rearmed.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player <OBJECT>
 * 2: Magazine of vehicle to rearm <STRING>
 *
 * Return Value:
 * Can rearm <BOOL>
 *
 * Example:
 * [_target, _this, "gm_425Rnd_20x139mm_hei_t_dm81"] call PzGrenBtl402_GM_Marder_fnc_canRearmMK
 *
 * Public: No
 */

params ["_vehicle", "_player", "_magazineClass"];

([_vehicle, _player] call FUNC(canRearmMKProgress)) &&
{[_vehicle, _magazineClass] call EFUNC(Rearm,canRearm)}
