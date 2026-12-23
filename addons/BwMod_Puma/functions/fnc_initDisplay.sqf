#include "script_component.hpp"
/**
 *  Author: marc_book, commy2, Timi007
 *
 *  Description:
 *      Entry point for display onLoad. Calls the replacement
 *      display draw function for the Puma gunner optics.
 *
 *  Parameter(s):
 *      See onLoad event handler parameter.
 *
 *  Returns:
 *       Nothing.
 *
 *  Example:
 *      _this call PzGrenBtl402_BwMod_Puma_fn_initDisplay
 *
 */

["onLoad", _this, "RscUnitInfo", "IGUI"] call (uiNamespace getVariable "BIS_fnc_initDisplay");

if (isClass (configFile >> "CfgPatches" >> "ace_fcs")) then {
    (_this select 0) params ["_display"];
    uiNamespace setVariable ["ACE_dlgRangefinder", _display];
};

[missionNamespace getVariable ["BWA3_ScriptedDisplayPFHID", -1]] call CBA_fnc_removePerFrameHandler;
BWA3_ScriptedDisplayPFHID = [LINKFUNC(drawDisplayPumaGunner), 0, _this] call CBA_fnc_addPerFrameHandler;
