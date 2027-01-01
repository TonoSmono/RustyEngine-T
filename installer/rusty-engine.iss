; RustyEngine-T — Windows Installer Script (Inno Setup 6)
; Builds RustyEngine-T-<version>-win-x64-setup.exe with EN / CS / DE / PL / UK UI,
; optional autostart, optional official PawnIO driver install, and clean upgrades.

#ifndef AppVersion
  #define AppVersion "2.1.0"
#endif

#ifndef StageDir
  #define StageDir AddBackslash(SourcePath) + "..\publish\stage"
#endif

#ifndef OutDir
  #define OutDir AddBackslash(SourcePath) + "..\publish\dist"
#endif

[Setup]
AppId={{69444901-5D73-4C48-9D3F-DE873BFD80EC}
AppName=RustyEngine-T
AppVersion={#AppVersion}
AppVerName=RustyEngine-T {#AppVersion}
AppPublisher=TonoSmono
AppPublisherURL=https://github.com/TonoSmono/RustyEngine-T
AppSupportURL=https://github.com/TonoSmono/RustyEngine-T/issues
AppUpdatesURL=https://github.com/TonoSmono/RustyEngine-T/releases
DefaultDirName={autopf}\RustyEngine-T
DefaultGroupName=RustyEngine-T
AllowNoIcons=yes
LicenseFile=..\LICENSE.txt
OutputDir={#OutDir}
OutputBaseFilename=RustyEngine-T-{#AppVersion}-win-x64-setup
SetupIconFile=..\assets\app-icon.ico
UninstallDisplayIcon={app}\RustyEngine-T.exe
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "czech"; MessagesFile: "compiler:Languages\Czech.isl"
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "polish"; MessagesFile: "compiler:Languages\Polish.isl"
Name: "ukrainian"; MessagesFile: "compiler:Languages\Ukrainian.isl"

[CustomMessages]
english.GroupAutostart=Windows Startup:
czech.GroupAutostart=Spuštění s Windows:
german.GroupAutostart=Windows-Autostart:
polish.GroupAutostart=Autostart systemu Windows:
ukrainian.GroupAutostart=Автозапуск Windows:

english.TaskAutostartGroup=Start RustyEngine-T automatically with Windows (minimized to tray)
czech.TaskAutostartGroup=Spouštět RustyEngine-T automaticky s Windows (minimalizovaně v oznamovací oblasti)
german.TaskAutostartGroup=RustyEngine-T automatisch mit Windows starten (minimiert im Infobereich)
polish.TaskAutostartGroup=Uruchamiaj RustyEngine-T automatycznie z Windows (w zasobniku)
ukrainian.TaskAutostartGroup=Запускати RustyEngine-T автоматично з Windows (у треї)

english.TaskAutostart=Standard user (HKCU Run)
czech.TaskAutostart=Běžný uživatel (HKCU Run)
german.TaskAutostart=Normaler Benutzer (HKCU Run)
polish.TaskAutostart=Zwykły użytkownik (HKCU Run)
ukrainian.TaskAutostart=Звичайний користувач (HKCU Run)

english.TaskAutostartAdmin=As Administrator via Task Scheduler (no UAC prompt, full CPU sensors)
czech.TaskAutostartAdmin=Jako správce přes Plánovač úloh (bez výzvy UAC, všechny senzory CPU)
german.TaskAutostartAdmin=Als Administrator über die Aufgabenplanung (ohne UAC-Abfrage, alle CPU-Sensoren)
polish.TaskAutostartAdmin=Jako Administrator przez Harmonogram Zadań (bez UAC, pełne sensory CPU)
ukrainian.TaskAutostartAdmin=Як Адміністратор через Планувальник завдань (без UAC, повні сенсори CPU)

english.TaskPawnIo=Install PawnIO driver (optional — enables CPU temperature & power sensors)
czech.TaskPawnIo=Nainstalovat ovladač PawnIO (volitelné — teplota a spotřeba CPU)
german.TaskPawnIo=PawnIO-Treiber installieren (optional — für Temperatur und Leistungsaufnahme der CPU)
polish.TaskPawnIo=Zainstaluj sterownik PawnIO (opcjonalnie — temperatura i moc CPU)
ukrainian.TaskPawnIo=Встановити драйвер PawnIO (необов'язково — температура й потужність CPU)

english.TaskDesktopIcon=Create a desktop shortcut
czech.TaskDesktopIcon=Vytvořit zástupce na ploše
german.TaskDesktopIcon=Desktopverknüpfung erstellen
polish.TaskDesktopIcon=Utwórz skrót na pulpicie
ukrainian.TaskDesktopIcon=Створити ярлик на робочому столі

english.LaunchAfterInstall=Launch RustyEngine-T now
czech.LaunchAfterInstall=Spustit RustyEngine-T
german.LaunchAfterInstall=RustyEngine-T jetzt starten
polish.LaunchAfterInstall=Uruchom RustyEngine-T teraz
ukrainian.LaunchAfterInstall=Запустити RustyEngine-T зараз

[Tasks]
Name: "autostart"; Description: "{cm:TaskAutostartGroup}"; GroupDescription: "{cm:GroupAutostart}"; Check: not IsInAppUpdate
Name: "autostart\standard"; Description: "{cm:TaskAutostart}"; GroupDescription: "{cm:GroupAutostart}"; Flags: exclusive; Check: not IsInAppUpdate
Name: "autostart\admin"; Description: "{cm:TaskAutostartAdmin}"; GroupDescription: "{cm:GroupAutostart}"; Flags: exclusive unchecked; Check: IsAdminInstallMode and (not IsInAppUpdate)
Name: "desktopicon"; Description: "{cm:TaskDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked; Check: not IsInAppUpdate
#if FileExists(StageDir + "\PawnIO_setup.exe")
Name: "pawnio"; Description: "{cm:TaskPawnIo}"; GroupDescription: "Optional Hardware Driver"; Check: NeedsPawnIo and (not IsInAppUpdate)
#endif

[Files]
Source: "{#StageDir}\RustyEngine-T.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#StageDir}\rusty-engine-probe.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#StageDir}\LICENSE.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#StageDir}\THIRD_PARTY_NOTICES.md"; DestDir: "{app}"; Flags: ignoreversion
#if FileExists(StageDir + "\PawnIO_setup.exe")
Source: "{#StageDir}\PawnIO_setup.exe"; DestDir: "{app}"; Flags: ignoreversion
#endif
#if FileExists(StageDir + "\PawnIO-NOTICE.txt")
Source: "{#StageDir}\PawnIO-NOTICE.txt"; DestDir: "{app}"; Flags: ignoreversion
#endif
#if FileExists(StageDir + "\pawnio\AMDFamily17.bin")
Source: "{#StageDir}\pawnio\AMDFamily17.bin"; DestDir: "{app}\pawnio"; Flags: ignoreversion
#endif
#if FileExists(StageDir + "\pawnio\IntelMSR.bin")
Source: "{#StageDir}\pawnio\IntelMSR.bin"; DestDir: "{app}\pawnio"; Flags: ignoreversion
#endif
#if FileExists(StageDir + "\pawnio\COPYING.txt")
Source: "{#StageDir}\pawnio\COPYING.txt"; DestDir: "{app}\pawnio"; Flags: ignoreversion
#endif

[Icons]
Name: "{group}\RustyEngine-T"; Filename: "{app}\RustyEngine-T.exe"
Name: "{group}\{cm:UninstallProgram,RustyEngine-T}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\RustyEngine-T"; Filename: "{app}\RustyEngine-T.exe"; Tasks: desktopicon; Check: not IsInAppUpdate

[Registry]
; Clean up legacy SteelSeriesEngine.ResourceMonitor startup entry during migration
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "SteelSeriesEngine.ResourceMonitor"; Flags: deletevalue
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "SteelSeries.SysMonitor"; Flags: deletevalue
; Register RustyEngine-T standard autostart when selected (skipped during silent in-app update to preserve user Settings)
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "RustyEngine-T"; ValueData: """{app}\RustyEngine-T.exe"" --minimized"; Flags: uninsdeletevalue; Tasks: autostart\standard; Check: not IsInAppUpdate

[Run]
Filename: "{app}\RustyEngine-T.exe"; Parameters: "--install-elevated-task"; Flags: runhidden waituntilterminated; Tasks: autostart\admin; Check: not IsInAppUpdate
#if FileExists(StageDir + "\PawnIO_setup.exe")
Filename: "{app}\PawnIO_setup.exe"; Description: "{cm:TaskPawnIo}"; StatusMsg: "Installing PawnIO driver..."; Flags: shellexec waituntilterminated; Tasks: pawnio; Check: not IsInAppUpdate
#endif
Filename: "{app}\RustyEngine-T.exe"; Description: "{cm:LaunchAfterInstall}"; Flags: nowait postinstall skipifsilent
Filename: "{app}\RustyEngine-T.exe"; Parameters: "--minimized"; Flags: nowait runasoriginaluser; Check: ShouldRelaunchUser
Filename: "{app}\RustyEngine-T.exe"; Parameters: "--minimized"; Flags: nowait; Check: ShouldRelaunchElevated

[UninstallRun]
Filename: "schtasks.exe"; Parameters: "/Delete /TN ""RustyEngine-T"" /F"; Flags: runhidden waituntilterminated; RunOnceId: "RemoveRustyEngineTTask"

[Code]
function NeedsPawnIo(): Boolean;
begin
  Result := not RegKeyExists(HKLM, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\PawnIO');
end;

function HasCmdFlag(const Flag: String): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
  begin
    if CompareText(ParamStr(I), Flag) = 0 then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function ShouldRelaunchUser(): Boolean;
begin
  Result := HasCmdFlag('/RELAUNCHAFTERUPDATE');
end;

function ShouldRelaunchElevated(): Boolean;
begin
  Result := HasCmdFlag('/RELAUNCHELEVATED');
end;

function IsInAppUpdate(): Boolean;
begin
  Result := ShouldRelaunchUser() or ShouldRelaunchElevated();
end;

function InitializeSetup(): Boolean;
var
  WaitedMs: Integer;
begin
  Result := True;
  if IsInAppUpdate() then
  begin
    WaitedMs := 0;
    while CheckForMutexes('Local\RustyEngine-T') and (WaitedMs < 25000) do
    begin
      Sleep(100);
      WaitedMs := WaitedMs + 100;
    end;
    if CheckForMutexes('Local\RustyEngine-T') then
    begin
      Result := False;
      Exit;
    end;
    Sleep(300);
  end
  else
  begin
    while CheckForMutexes('Local\RustyEngine-T') do
    begin
      if WizardSilent() then
      begin
        Result := False;
        Exit;
      end;
      if MsgBox(
        FmtMessage(SetupMessage(msgSetupAppRunningError), ['RustyEngine-T']),
        mbError,
        MB_OKCANCEL
      ) = IDCANCEL then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
end;

function InitializeUninstall(): Boolean;
begin
  Result := True;
  while CheckForMutexes('Local\RustyEngine-T') do
  begin
    if UninstallSilent() then
    begin
      Result := False;
      Exit;
    end;
    if MsgBox(
      FmtMessage(SetupMessage(msgUninstallAppRunningError), ['RustyEngine-T']),
      mbError,
      MB_OKCANCEL
    ) = IDCANCEL then
    begin
      Result := False;
      Exit;
    end;
  end;
end;
