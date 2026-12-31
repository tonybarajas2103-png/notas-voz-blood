; Instalador de Bloice Notes (Inno Setup 6). Lo arma ./empaquetar.sh, que pasa Version y Origen.
; Se instala para el usuario actual: no pide permisos de administrador.
[Setup]
AppId={{6D0B5B0E-6F0B-4C0B-9B1E-6B2F6E1C7A41}
AppName=Bloice Notes
AppVersion={#Version}
AppPublisher=tonybarajas2103-png
AppPublisherURL=https://github.com/tonybarajas2103-png/bloice-notes
DefaultDirName={localappdata}\Programs\Bloice Notes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
DisableProgramGroupPage=yes
DisableDirPage=yes
WizardStyle=modern dynamic
SetupIconFile=..\panel\bloice-notes.ico
UninstallDisplayIcon={app}\bloice-notes.exe
UninstallDisplayName=Bloice Notes
OutputBaseFilename=BloiceNotes-{#Version}-instalador
Compression=lzma2/max
SolidCompression=yes
CloseApplications=force
RestartApplications=no

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "arranque"; Description: "Abrir Bloice Notes al prender la PC"
Name: "escritorio"; Description: "Crear un acceso directo en el escritorio"

[Files]
Source: "{#Origen}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{autoprograms}\Bloice Notes"; Filename: "{app}\bloice-notes.exe"; Parameters: "abrir"
Name: "{autodesktop}\Bloice Notes"; Filename: "{app}\bloice-notes.exe"; Parameters: "abrir"; Tasks: escritorio

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "BloiceNotes"; ValueData: """{app}\bloice-notes.exe"""; Tasks: arranque
; También se quita al desinstalar si se activó después, desde Ajustes.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "BloiceNotes"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\bloice-notes.exe"; Parameters: "abrir"; Description: "Abrir Bloice Notes"; Flags: nowait postinstall skipifsilent

[Code]
{ La grabadora no tiene ventana visible: se le pide que se cierre antes de reemplazarla o quitarla. }
procedure Cerrar;
var
  R: Integer;
begin
  if FileExists(ExpandConstant('{app}\bloice-notes.exe')) then
  begin
    Exec(ExpandConstant('{app}\bloice-notes.exe'), 'salir', '', SW_HIDE, ewWaitUntilTerminated, R);
    Exec(ExpandConstant('{sys}\taskkill.exe'), '/IM bloice-notes-panel.exe', '', SW_HIDE, ewWaitUntilTerminated, R);
    Sleep(1500);
  end;
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  Cerrar;
  Result := '';
end;

{ Las notas y los audios se quedan en %USERPROFILE%\NotasVoz aunque se desinstale. }
procedure CurUninstallStepChanged(Paso: TUninstallStep);
begin
  if Paso = usUninstall then Cerrar;
end;
