#include "..\script_component.hpp"
/*
 * Repairs a portable vehicle part and consumes one spare-parts item.
 *
 * Arguments:
 * 0: Unit performing the repair <OBJECT>
 * 1: Portable part being repaired <OBJECT>
 * 2: Hitpoint supplied by the ACE callback (unused) <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_part", "_hitPoint"];
TRACE_3("params",_unit,_part,_hitPoint);

private _repairAmount = ([typeOf _part] call FUNC(getPartRepairAmount)) / 100;
private _newDamage = damage _part - _repairAmount;

if (_newDamage <= 0) then {
    _newDamage = 0;
};

_part setDamage _newDamage;

if (ACEVAR(repair,DisplayTextOnRepair)) then {
    [localize LSTRING(AdvMajorRepaired)] call ace_common_fnc_displayTextStructured;
};

_unit removeItem "advrepair_SpareParts";
