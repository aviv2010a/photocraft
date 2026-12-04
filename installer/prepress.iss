[Setup]
AppId=PhotoCraftPrepressEdition
AppName=PhotoCraft Prepress Edition
AppVersion=0.2.0
DefaultDirName={localappdata}\Programs\PhotoCraft Prepress Edition
DefaultGroupName=PhotoCraft Prepress Edition
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\dist
OutputBaseFilename=PhotoCraft_Prepress_0.2.0_Setup
Compression=lzma2
SolidCompression=yes
UninstallDisplayIcon={app}\photocraft.exe
[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"
[Files]
Source: "..\target\release\photocraft.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\target\release\photocraft-cli.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE-MIT"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE-APACHE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\NOTICE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\ATTRIBUTION.md"; DestDir: "{app}"; Flags: ignoreversion
[Icons]
Name: "{group}\PhotoCraft Prepress Edition"; Filename: "{app}\photocraft.exe"
Name: "{userdesktop}\PhotoCraft Prepress Edition"; Filename: "{app}\photocraft.exe"; Tasks: desktopicon
[Run]
Filename: "{app}\photocraft.exe"; Description: "Launch PhotoCraft Prepress Edition"; Flags: nowait postinstall skipifsilent
