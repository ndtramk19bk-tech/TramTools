# coding: utf-8
"""Load the correct compiled TramTools lifecycle for the active Revit host."""
import os
import clr

version = str(__revit__.Application.VersionNumber)
supported_versions = ("2022", "2023", "2024", "2025", "2026", "2027")
if version not in supported_versions:
    print("This TramTools package does not contain a DLL for Revit " + version)
else:
    extension_root = os.path.dirname(__file__)
    assembly_path = os.path.join(extension_root, "bin", version, "TramTools.dll")
    clr.AddReferenceToFileAndPath(assembly_path)
    from TramTools import PyRevitBootstrap
    PyRevitBootstrap.Start(__revit__)