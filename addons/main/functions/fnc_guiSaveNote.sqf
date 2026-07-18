#include "..\script_component.hpp"
/*
 * Saves the maintenance note entered in the vehicle overview dialog.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _target = localNamespace getVariable "advrep_GUI_Target";
private _display = findDisplay 1664;
private _noteControl = _display displayCtrl 1400;
private _note = ctrlText _noteControl;

_target setVariable ["advrep_GUI_note", _note];

hint "Text saved";
