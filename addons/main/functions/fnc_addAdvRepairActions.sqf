#include "..\script_component.hpp"

/*
 * Registers advanced repair interactions for a vehicle class and caches the
 * major hitpoints used by the repair GUI.
 *
 * Arguments:
 * 0: Vehicle used to inspect the class's hitpoints <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if !(ACEVAR(common,settingsInitFinished)) exitWith {
    ACEVAR(common,runAtSettingsInitialized) pushBack [FUNC(addAdvRepairActions), _this];
};
if !(hasInterface && {ACEVAR(repair,enabled)}) exitWith {};

params ["_vehicle"];

private _vehicleClass = typeOf _vehicle;
TRACE_2("addAdvRepairActions",_vehicle,_vehicleClass);

private _initializedClasses = missionNamespace getVariable [QACEVAR(repair,initializedClasses), []];
if (_vehicleClass in _initializedClasses || {_vehicleClass == ""}) exitWith {};

private _icon = ["a3\ui_f\data\igui\cfg\actions\repair_ca.paa", "#FFFFFF"];
private _majorParts = _vehicle call FUNC(getVehicleMajorParts);

{
    _x params ["_hitPoint", "_selection", "_hitPointIndex", "_actionSuffix", "", "_distance", "_traceLabel"];

    // Wheel
    if (_actionSuffix == "Wheel") then {
        private _position = compile format ["_target selectionPosition ['%1', 'HitPoints', 'AveragePoint'];", _selection];
        TRACE_3("Adding Wheel Actions",_hitPoint,_hitPointIndex,_selection);

        // Replace Wheel
        private _replaceName = format ["Replace_%1_%2", _hitPointIndex, _hitPoint];
        private _replaceCondition = {[_this select 1, _this select 0, _this select 2 select 0, "ReplaceWheel"] call ace_repair_fnc_canRepair};
        private _replaceStatement = {[_this select 1, _this select 0, _this select 2 select 0, "ReplaceWheel"] call ace_repair_fnc_repair};
        private _replaceAction = [
            _replaceName,
            localize ACESTRING(ReplaceWheel),
            _icon,
            _replaceStatement,
            _replaceCondition,
            {},
            [_hitPoint],
            _position,
            2
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [], _replaceAction] call ace_interact_menu_fnc_addActionToClass;

        // Wheel removal and patching remain grouped under the wheel root action.
        private _rootName = format ["Wheel_%1_%2", _hitPointIndex, _hitPoint];
        private _rootAction = [
            _rootName,
            localize ACESTRING(Wheel),
            ["", "#FFFFFF"],
            {},
            {true},
            {},
            [_hitPoint],
            _position,
            2,
            nil,
            {call ace_repair_fnc_modifySelectionInteraction}
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [], _rootAction] call ace_interact_menu_fnc_addActionToClass;

        // Remove Wheel
        private _removeName = format ["Remove_%1_%2", _hitPointIndex, _hitPoint];
        private _removeCondition = {[_this select 1, _this select 0, _this select 2 select 0, "RemoveWheel"] call ace_repair_fnc_canRepair};
        private _removeStatement = {[_this select 1, _this select 0, _this select 2 select 0, "RemoveWheel"] call ace_repair_fnc_repair};
        private _removeAction = [
            _removeName,
            localize ACESTRING(RemoveWheel),
            _icon,
            _removeStatement,
            _removeCondition,
            {},
            [_hitPoint],
            _position,
            2
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [_rootName], _removeAction] call ace_interact_menu_fnc_addActionToClass;

        // Patch Wheel
        private _patchName = format ["Patch_%1_%2", _hitPointIndex, _hitPoint];
        private _patchCondition = {
            "vehicle" in ACEVAR(repair,patchWheelLocation) &&
            {[_this select 1, _this select 0, _this select 2 select 0, "PatchWheel"] call ace_repair_fnc_canRepair}
        };
        private _patchStatement = {[_this select 1, _this select 0, _this select 2 select 0, "PatchWheel"] call ace_repair_fnc_repair};
        private _patchAction = [
            _patchName,
            localize ACESTRING(PatchWheel),
            "\z\ace\addons\repair\ui\patch_ca.paa",
            _patchStatement,
            _patchCondition,
            {},
            [_hitPoint],
            _position,
            2
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [_rootName], _patchAction] call ace_interact_menu_fnc_addActionToClass;

        continue;
    };

    // Track
    if (_actionSuffix == "Track") then {
        private _position = compile format ["_target selectionPosition ['%1', 'HitPoints', 'AveragePoint'];", _selection];
        TRACE_3("Adding Track Actions",_hitPoint,_hitPointIndex,_selection);

        // Replace Track
        private _replaceName = format ["Replace_%1_%2", _hitPointIndex, _hitPoint];
        private _replaceCondition = {[_this select 1, _this select 0, _this select 2 select 0, "ReplaceTrack"] call ace_repair_fnc_canRepair};
        private _replaceStatement = {[_this select 1, _this select 0, _this select 2 select 0, "ReplaceTrack"] call ace_repair_fnc_repair};
        private _replaceAction = [
            _replaceName,
            localize ACESTRING(ReplaceTrack),
            _icon,
            _replaceStatement,
            _replaceCondition,
            {},
            [_hitPoint],
            _position,
            _distance
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [], _replaceAction] call ace_interact_menu_fnc_addActionToClass;

        private _rootName = format ["Track_%1_%2", _hitPointIndex, _hitPoint];
        private _rootAction = [
            _rootName,
            localize LSTRING(Track),
            ["", "#FFFFFF"],
            {},
            {true},
            {},
            [_hitPoint],
            _position,
            _distance,
            nil,
            {call ace_repair_fnc_modifySelectionInteraction}
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [], _rootAction] call ace_interact_menu_fnc_addActionToClass;

        // Remove Track
        private _removeName = format ["Remove_%1_%2", _hitPointIndex, _hitPoint];
        private _removeCondition = {[_this select 1, _this select 0, _this select 2 select 0, "RemoveTrack"] call ace_repair_fnc_canRepair};
        private _removeStatement = {[_this select 1, _this select 0, _this select 2 select 0, "RemoveTrack"] call ace_repair_fnc_repair};
        private _removeAction = [
            _removeName,
            localize ACESTRING(RemoveTrack),
            _icon,
            _removeStatement,
            _removeCondition,
            {},
            [_hitPoint],
            _position,
            _distance
        ] call ace_interact_menu_fnc_createAction;
        [_vehicleClass, 0, [_rootName], _removeAction] call ace_interact_menu_fnc_addActionToClass;

        continue;
    };

    // Everything else
    private _position = compile format ["_target selectionPosition ['%1', 'HitPoints'];", _selection];
    TRACE_4("Adding major part actions",_traceLabel,_hitPoint,_hitPointIndex,_selection);
    [
        _vehicleClass,
        _hitPointIndex,
        _hitPoint,
        _position,
        _icon,
        _actionSuffix,
        _distance
    ] call FUNC(addMajorPartActions);

} forEach _majorParts;

private _openGuiCondition = {[_this select 1, _this select 0, "", "OpenRepairGUI"] call ace_repair_fnc_canRepair};
private _openGuiStatement = {[_this select 1, _this select 0, "", "OpenRepairGUI"] call ace_repair_fnc_repair};
private _openGuiAction = [
    "OpenRepairGUI",
    localize LSTRING(OpenRepairGUI),
    _icon,
    _openGuiStatement,
    _openGuiCondition,
    {},
    [],
    "",
    4
] call ace_interact_menu_fnc_createAction;
[_vehicleClass, 0, ["ACE_MainActions"], _openGuiAction] call ace_interact_menu_fnc_addActionToClass;

// Keep labels for display and suffixes for action dispatch in the same cache.
_vehicle setVariable ["HitpointsMajorVar", [
    _majorParts apply {_x select 0},
    _majorParts apply {_x select 4},
    _majorParts apply {_x select 3}
]];

_initializedClasses pushBack _vehicleClass;
missionNamespace setVariable [QACEVAR(repair,initializedClasses), _initializedClasses];
