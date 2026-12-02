; LangSwitch installer — Inno Setup 6
; Put LangSwitch.exe and LangSwitch.ico in the same folder as this file, then compile it.

[Setup]
AppName=LangSwitch
AppVersion=1.0.0
AppPublisher=Digitall Sell
AppPublisherURL=https://github.com/digitall-sell
DefaultDirName={autopf}\LangSwitch
DefaultGroupName=LangSwitch
OutputDir=Output
OutputBaseFilename=LangSwitch-Setup-1.0.0
SetupIconFile=LangSwitch.ico
UninstallDisplayIcon={app}\LangSwitch.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "LangSwitch.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "LangSwitch.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\LangSwitch"; Filename: "{app}\LangSwitch.exe"
Name: "{group}\Uninstall LangSwitch"; Filename: "{uninstallexe}"
Name: "{autodesktop}\LangSwitch"; Filename: "{app}\LangSwitch.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\LangSwitch.exe"; Description: "{cm:LaunchProgram,LangSwitch}"; Flags: nowait postinstall skipifsilent
