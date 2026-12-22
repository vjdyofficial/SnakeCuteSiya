; Snake Cute siya - per-user installer (no administrator prompt)
#define MyAppName "Snake Cute Siya"
#define MyAppVersion "26.12.23.2"
#define MyAppPublisher "VJDY Official Pictures"
#define MyAppExeName "Snake Cute Siya.exe"

[Setup]
AppId={{A64D78D9-71B0-4C6B-9C5A-6F9A7F3A2D41}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={localappdata}\Programs\Snake Cute Siya
DefaultGroupName=Snake Cute siya
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
DisableProgramGroupPage=yes
OutputDir=Output
OutputBaseFilename=snakecutesiya-setup
SetupIconFile=icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
ArchitecturesInstallIn64BitMode=x64
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\VJDY Official\Snake Cute Siya"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"
Name: "{autodesktop}\Snake Cute Siya"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon; Comment: "Snake Cute Siya - A cute and fun Snake game inspired from a classic Google Snake."

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Open mo na ang Snake Cute siya"; Flags: nowait postinstall skipifsilent
