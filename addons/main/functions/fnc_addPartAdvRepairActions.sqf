#include "..\script_component.hpp"
/*
 * Adds the advanced repair interaction to a portable vehicle part.
 *
 * Arguments:
 * 0: Portable part <OBJECT>
 *
 * Return Value:
 * 20 (retained for compatibility) <NUMBER>
 *
 * Public: No
 */

params ["_part"];

private _partClass = typeOf _part;
private _initializedClasses = missionNamespace getVariable [QACEVAR(repair,initializedClasses), []];

// ACE interactions are registered per class, so each part class is added once.
if (_partClass in _initializedClasses || {_partClass == ""}) exitWith {};

private _repairAmount = [_partClass] call FUNC(getPartRepairAmount);
private _icon = ["a3\ui_f\data\igui\cfg\actions\repair_ca.paa", "#FFFFFF"];
private _displayText = format ["%1 %2%%", localize LSTRING(AdvMajorRepair), _repairAmount];
private _condition = {[_this select 1, _this select 0, "", "AdvMajorRepair"] call ace_repair_fnc_canRepair};
private _statement = {[_this select 1, _this select 0, "", "AdvMajorRepair"] call ace_repair_fnc_repair};
private _action = ["AdvMajorRepair", _displayText, _icon, _statement, _condition, {}, [], "", 4] call ace_interact_menu_createAction;
[_partClass, 0, ["ACE_MainActions"], _action] call ace_interact_menu_addActionToClass;

_initializedClasses pushBack _partClass;
missionNamespace setVariable [QACEVAR(repair,initializedClasses), _initializedClasses];

20
