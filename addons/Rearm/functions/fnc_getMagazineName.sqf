#include "script_component.hpp"
/*
 * Author: Timi007
 * Gets a the display name for a magazine.
 *
 * Arguments:
 * 0: Magazine Classname <STRING>
 *
 * Return Value:
 * Display Name <STRING>
 *
 * Example:
 * ["B_20mm_AP"] call PzGrenBtl402_Rearm_fnc_getMagazineName
 *
 * Public: No
 */

params [["_magazineClass", "", [""]]];

GVAR(magazineNameCache) getOrDefaultCall [_magazineClass, {
    private _displayName = getText (configFile >> "CfgMagazines" >> _magazineClass >> "displayName");

    if (_displayName isEqualTo "") then {
        _displayName = _magazineClass;
        WARNING_1("Magazine is missing display name [%1]",_magazineClass);
    };

    TRACE_2("Adding to cache",_magazineClass,_displayName);

    _displayName // return
}, true]
