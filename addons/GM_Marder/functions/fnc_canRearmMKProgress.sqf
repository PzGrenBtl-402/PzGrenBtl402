#include "script_component.hpp"
/*
 * Author: Timi007
 * Check if given MK20 magazine of vehicle can be rearmed. Used to check during rearming
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Can rearm <BOOL>
 *
 * Example:
 * [_target, _this, "gm_425Rnd_20x139mm_hei_t_dm81"] call PzGrenBtl402_GM_Marder_fnc_canRearmMKProgress
 *
 * Public: No
 */

params ["_vehicle", "_player"];

(_player isEqualTo (fullCrew [_vehicle, "turret", true] select 2 select 0)) &&
{!isTurnedOut _player}
