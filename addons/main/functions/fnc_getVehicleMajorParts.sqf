#include "..\script_component.hpp"
/*
 * Collects the ordered major-part entries for one vehicle. This is the single
 * source of truth for ignored selections, wheel detection, and deduplication.
 *
 * Arguments:
 * 0: Vehicle to inspect <OBJECT>
 *
 * Return Value:
 * Entries in the form [hitpoint, selection, index, action suffix, GUI label,
 * interaction distance, trace label] <ARRAY>
 *
 * Public: No
 */

params ["_vehicle"];

private _selectionsToIgnore = _vehicle call ace_repair_fnc_getSelectionsToIgnore;
(getAllHitPointsDamage _vehicle) params [
    ["_hitPoints", []],
    ["_hitSelections", []]
];
([_vehicle] call ace_common_fnc_getWheelHitPointsWithSelections) params ["", "_wheelHitSelections"];

private _vehicleConfig = configOf _vehicle;
private _engineSize = getNumber (_vehicleConfig >> "FL_advrepair" >> "vehicleenginesize");
private _fuelTankSize = getNumber (_vehicleConfig >> "FL_advrepair" >> "vehiclefueltanksize");
private _engineType = getText (_vehicleConfig >> "FL_advrepair" >> "vehicleengine");

private _majorParts = [];
private _processedSelections = [];

{
    private _selection = _x;
    private _hitPoint = toLowerANSI (_hitPoints select _forEachIndex);

    if (_forEachIndex in _selectionsToIgnore) then {
        TRACE_3("Skipping ignored hitpoint",_hitPoint,_forEachIndex,_selection);
        continue;
    };

    private _definition = if (_selection in _wheelHitSelections) then {
        ["Wheel", "Spare Wheel", 2, "wheel"]
    } else {
        [_vehicle, _hitPoint, _engineSize, _engineType, _fuelTankSize] call FUNC(getMajorPartDefinition)
    };
    if (_definition isEqualTo []) then {
        continue;
    };

    _definition params ["_actionSuffix", "_partLabel", "_distance", "_traceLabel"];

    // Wheels and tracks historically permit repeated selection names. Other
    // custom parts use the selection to collapse duplicate hitpoint entries.
    if (
        !(_actionSuffix in ["Wheel", "Track"]) &&
        {_selection in _processedSelections}
    ) then {
        TRACE_3("Skipping duplicate major part",_hitPoint,_forEachIndex,_selection);
        continue;
    };

    _majorParts pushBack [
        _hitPoint,
        _selection,
        _forEachIndex,
        _actionSuffix,
        _partLabel,
        _distance,
        _traceLabel
    ];

    if !(_actionSuffix in ["Wheel", "Track"]) then {
        _processedSelections pushBack _selection;
    };
} forEach _hitSelections;

_majorParts
