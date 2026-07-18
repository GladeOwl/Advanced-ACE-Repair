#include "..\script_component.hpp"
/*
 * Applies one spare-parts item to the minor hitpoint selected in the dialog.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _display = findDisplay 1665;
private _partsList = _display displayCtrl 1400;
private _selectedRow = lnbCurSelRow _partsList;
private _target = missionNamespace getVariable (_partsList lnbData [0, 3]);
private _hitPoint = _partsList lnbText [_selectedRow, 1];
private _currentDamage = _target getHitPointDamage _hitPoint;
private _repairAmount = parseNumber (_partsList lnbText [_selectedRow, 2]);
private _newDamage = _currentDamage - _repairAmount / 100;

if (_currentDamage <= 0) exitWith {
    _partsList lnbSetText [[_selectedRow, 0], "100% HP"];
    hint "Selected part is not in need of any repair.";
};
if !([player, "advrepair_SpareParts"] call BIS_fnc_hasItem) exitWith {
    hint "No spare parts found in inventory.";
};

if (_newDamage < 0) then {
    _newDamage = 0;
};

player removeItem "advrepair_SpareParts";
_target setHitPointDamage [_hitPoint, _newDamage];

private _healthText = format ["%1%% HP", round ((100 - 100 * _newDamage) * (10 ^ 2)) / (10 ^ 2)];
_partsList lnbSetText [[_selectedRow, 0], _healthText];

hint "Repair Successful";
