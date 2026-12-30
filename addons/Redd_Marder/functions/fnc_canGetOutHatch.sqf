#include "script_component.hpp"
/*
 * Author: Timi007
 * Checks if player can get out using the hatch.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Player/Caller <OBJECT>
 * 2: Hatch ("commander", "driver", "left", "right", "middle") <STRING>
 *
 * Return Value:
 * Can get out using the hatch <BOOL>
 *
 * Example:
 * [vehicle player, player, "commander"] call PzGrenBtl402_Redd_Marder_fnc_canGetOutHatch
 *
 * Public: No
 */

params ["_veh", "_player", "_hatch"];

private _isInTurret = switch (_hatch) do {
    case "commander": {(_veh turretUnit COMMANDER_TURRET_PATH isEqualTo _player) || {_veh turretUnit COMMANDER_HIGHER_TURRET_PATH isEqualTo _player}};
    case "driver": {_veh turretUnit DRIVER_TURRET_PATH isEqualTo _player};
    case "left": {_veh turretUnit HATCH_LEFT_TURRET_PATH isEqualTo _player};
    case "right": {_veh turretUnit HATCH_RIGHT_TURRET_PATH isEqualTo _player};
    case "middle": {_veh turretUnit HATCH_MIDDLE_TURRET_PATH isEqualTo _player};
};

(alive _veh) &&
_isInTurret &&
{isTurnedOut _player}
