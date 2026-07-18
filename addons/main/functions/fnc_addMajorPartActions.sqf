#include "..\script_component.hpp"
/*
 * Registers the remove and replace interactions for one custom major part.
 *
 * Arguments:
 * 0: Vehicle class receiving the interactions <STRING>
 * 1: Hitpoint index used to make action names unique <NUMBER>
 * 2: Hitpoint handled by the interactions <STRING>
 * 3: Interaction position <CODE or ARRAY>
 * 4: Interaction icon <ARRAY>
 * 5: Action suffix used by ACE_Repair config classes <STRING>
 * 6: Maximum interaction distance <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_vehicleClass", "_hitPointIndex", "_hitPoint", "_position", "_icon", "_actionSuffix", "_distance"];

private _addAction = {
    params ["_operation", "_modifier"];

    private _repairClass = _operation + _actionSuffix;
    private _name = format ["%1_%2_%3", _operation, _hitPointIndex, _hitPoint];
    private _text = localize (format ["STR_advrepair_main_%1", _repairClass]);

    // ACE callbacks run after this initialization scope is gone, so compile the
    // stable config class into the callback while retaining the original data.
    private _condition = compile format [
        "[_this select 1, _this select 0, _this select 2 select 0, ""%1""] call ace_repair_fnc_canRepair",
        _repairClass
    ];
    private _statement = compile format [
        "[_this select 1, _this select 0, _this select 2 select 0, ""%1""] call ace_repair_fnc_repair",
        _repairClass
    ];

    private _actionArguments = [
        _name,
        _text,
        _icon,
        _statement,
        _condition,
        {},
        [_hitPoint],
        _position,
        _distance
    ];
    if !(isNil "_modifier") then {
        _actionArguments append [nil, _modifier];
    };

    private _action = _actionArguments call ace_interact_menu_fnc_createAction;
    [_vehicleClass, 0, [], _action] call ace_interact_menu_fnc_addActionToClass;
};

// Only removal actions need ACE's selection-specific interaction modifier.
["Remove", ace_repair_fnc_modifySelectionInteraction] call _addAction;
["Replace", nil] call _addAction;
