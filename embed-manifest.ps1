# Embeds app.manifest as RT_MANIFEST (id 1) into the exe. The command-line msbuild of
# C++Builder skips the IDE's manifest step; without it Windows draws the old blocky
# (unthemed) controls, e.g. segmented progress bars instead of smooth meter bars.
param([string]$Exe, [string]$Manifest)
Add-Type -TypeDefinition @"
using System; using System.Runtime.InteropServices;
public static class ResUpd {
  [DllImport("kernel32.dll", SetLastError=true, CharSet=CharSet.Unicode)] public static extern IntPtr BeginUpdateResource(string f, bool del);
  [DllImport("kernel32.dll", SetLastError=true)] public static extern bool UpdateResource(IntPtr h, IntPtr type, IntPtr name, ushort lang, byte[] data, uint len);
  [DllImport("kernel32.dll", SetLastError=true)] public static extern bool EndUpdateResource(IntPtr h, bool discard);
}
"@
$data = [System.IO.File]::ReadAllBytes($Manifest)
$h = [ResUpd]::BeginUpdateResource($Exe, $false)
if ($h -eq [IntPtr]::Zero) { Write-Error "BeginUpdateResource failed"; exit 1 }
if (-not [ResUpd]::UpdateResource($h, [IntPtr]24, [IntPtr]1, 0, $data, [uint32]$data.Length)) { Write-Error "UpdateResource failed"; exit 1 }
if (-not [ResUpd]::EndUpdateResource($h, $false)) { Write-Error "EndUpdateResource failed"; exit 1 }
Write-Output "manifest embedded in $Exe"
