; UAP Community Edition - Windows Installer (Inno Setup 6+)

#define MyAppName "UAP Community"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "杭州览风网络科技有限公司"
#define MyBuildTime GetDateTimeString('yyyymmdd-hhnnss', '', '')

[Setup]
AppId={{9C2E1A74-4D58-4B1E-8A2C-6F3E9D8B2101}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\UAP
DefaultGroupName={#MyAppName}
LicenseFile=..\LICENSE
OutputDir=build
OutputBaseFilename=uap-community-win-v{#MyAppVersion}-{#MyBuildTime}
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "chinesesimp"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "build\uap-server.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\web\*.*"; DestDir: "{app}\web"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "build\vendor\mongo\*.*"; DestDir: "{app}\vendor\mongo"; Flags: ignoreversion recursesubdirs createallsubdirs skipifsourcedoesntexist
Source: "build\seed\qxerp-seed.archive"; DestDir: "{app}\seed"; Flags: ignoreversion skipifsourcedoesntexist
Source: "build\config\config.yaml"; DestDir: "{app}\config"; Flags: ignoreversion onlyifdoesntexist uninsneveruninstall
Source: "build\config\config.example.yaml"; DestDir: "{app}\config"; Flags: ignoreversion
Source: "scripts\install-service.bat"; DestDir: "{app}\scripts"; Flags: ignoreversion
Source: "scripts\uninstall-service.bat"; DestDir: "{app}\scripts"; Flags: ignoreversion
Source: "scripts\open-browser-when-ready.ps1"; DestDir: "{app}\scripts"; Flags: ignoreversion

[Dirs]
Name: "{app}\data"; Flags: uninsneveruninstall
Name: "{app}\data\mongo"; Flags: uninsneveruninstall
Name: "{app}\data\files"; Flags: uninsneveruninstall
Name: "{app}\data\keys"; Flags: uninsneveruninstall
Name: "{app}\logs"; Flags: uninsneveruninstall
Name: "{app}\config"; Flags: uninsneveruninstall

[Icons]
Name: "{group}\UAP Community"; Filename: "http://127.0.0.1:9881"
Name: "{group}\Uninstall UAP Community"; Filename: "{uninstallexe}"
Name: "{autodesktop}\UAP Community"; Filename: "http://127.0.0.1:9881"; Tasks: desktopicon

[Run]
Filename: "{app}\scripts\install-service.bat"; StatusMsg: "Installing UAP Community Windows service..."; Flags: runhidden waituntilterminated
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\scripts\open-browser-when-ready.ps1"" -Port 9881 -TimeoutSeconds 120"; StatusMsg: "Waiting for UAP Community to start..."; Flags: runhidden nowait

[UninstallRun]
Filename: "{app}\scripts\uninstall-service.bat"; Flags: runhidden waituntilterminated
