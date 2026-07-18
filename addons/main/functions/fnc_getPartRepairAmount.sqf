#include "..\script_component.hpp"
/*
 * Returns the configured percentage repaired by one spare-parts item.
 *
 * Arguments:
 * 0: Portable part class <STRING>
 *
 * Return Value:
 * Repair percentage <NUMBER>
 *
 * Public: No
 */

params ["_partClass"];

switch (_partClass) do {
    case "FL_parts_gunfcs":             {GVAR(GunFCSRepair)};
    case "FL_parts_turretdrive":        {GVAR(TurretDrive)};
    case "FL_parts_avionics":           {GVAR(Avionics)};
    case "FL_parts_controlsurfaces":    {GVAR(ControlSurfaces)};
    case "FL_parts_engineturbinesmall": {GVAR(EngTurbineSmall)};
    case "FL_parts_engineturbinelarge": {GVAR(EngTurbineLarge)};
    case "FL_parts_enginepistonsmall":  {GVAR(EngPistonSmall)};
    case "FL_parts_enginepistonmedium": {GVAR(EngPistonMedium)};
    case "FL_parts_enginepistonlarge":  {GVAR(EngPistonLarge)};
    case "FL_parts_rotorassembly":      {GVAR(RotorAssembly)};
    case "FL_parts_fueltanksmall":      {GVAR(FuelTankSmall)};
    case "FL_parts_fueltanklarge":      {GVAR(FuelTankLarge)};
    case "ACE_Wheel":                   {GVAR(WheelRepair)};
    case "ACE_Track":                   {GVAR(TrackRepair)};
    default                              {20};
};
