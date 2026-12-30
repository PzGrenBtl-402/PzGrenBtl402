#include "script_component.hpp"
/*
 * Author: Timi007
 * Disassembles the milan.
 *
 * Arguments:
 * 0: Milan <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call PzGrenBtl402_GM_Milan_fnc_disassemble
 *
 * Public: No
 */

params ["_milan"];

private _player = call CBA_fnc_currentUnit;
_player playAction "PutDown";

[{((animationState (_this select 1)) select [25, 7]) isEqualTo "putdown"}, {
    params ["_milan", "_player"];

    deleteVehicle _milan;
    _player addBackpackGlobal "gm_milan_launcher_weaponBag";
}, [_milan, _player]] call CBA_fnc_waitUntilAndExecute;
