#include "..\script_component.hpp"
/*
 * Repairs the selected minor hitpoint until it is healthy, then continues with
 * the next row while the player still has spare-parts items.
 *
 * Arguments:
 * 0: Row to repair; nil uses the row selected in the dialog <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_selectedRow"];

private _display = findDisplay 1665;
private _partsList = _display displayCtrl 1400;
if (isNil "_selectedRow") then {
    _selectedRow = lnbCurSelRow _partsList;
};

private _target = missionNamespace getVariable (_partsList lnbData [0, 3]);
private _hitPoint = _partsList lnbText [_selectedRow, 1];
private _currentDamage = _target getHitPointDamage _hitPoint;
private _repairAmount = parseNumber (_partsList lnbText [_selectedRow, 2]);
private _newDamage = _currentDamage - _repairAmount / 100;

if (_currentDamage <= 0) exitWith {
    hint "No more parts in need of repair.";
};
if !([player, "advrepair_SpareParts"] call BIS_fnc_hasItem) exitWith {
    hint "No more spare parts found in inventory.";
};

private _nextRow = _selectedRow;
if (_newDamage <= 0) then {
    _newDamage = 0;
    _nextRow = _selectedRow + 1;
};

player removeItem "advrepair_SpareParts";
_target setHitPointDamage [_hitPoint, _newDamage];

private _healthText = format ["%1%% HP", round ((100 - 100 * _newDamage) * (10 ^ 2)) / (10 ^ 2)];
_partsList lnbSetText [[_selectedRow, 0], _healthText];

// Recursion preserves the original one-item-at-a-time repair behavior.
[_nextRow] call FUNC(guiRepairAllPart);
