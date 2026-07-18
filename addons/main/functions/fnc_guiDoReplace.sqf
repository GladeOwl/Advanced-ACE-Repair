#include "..\script_component.hpp"
/*
 * Starts the ACE replacement action selected in the major-parts dialog.
 *
 * Arguments:
 * 0: Vehicle shown in the dialog <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_target"];

private _display = findDisplay 1665;
private _partsList = _display displayCtrl 1400;
private _selectedRow = lnbCurSelRow _partsList;

(_target getVariable "HitpointsMajorVar") params ["_majorHitPoints", "", "_majorActionSuffixes"];
private _hitPoint = _majorHitPoints select _selectedRow;
private _className = "Replace" + (_majorActionSuffixes select _selectedRow);

if ([player, _target, _hitPoint, _className] call ace_repair_fnc_canRepair) then {
    [player, _target, _hitPoint, _className] call ace_repair_fnc_repair;
};
