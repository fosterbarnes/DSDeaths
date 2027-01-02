[Code]
var
  RemoveLogsAndSettings: Boolean;

// Windows can't delete a program while it runs. Uninstalling would leave it behind with no way to remove it.
function IsAppRunning(): Boolean;
var
  Exe: TFileStream;
begin
  Result := False;
  if not FileExists(ExpandConstant('{app}\{#ExeName}')) then
    Exit;
  try
    Exe := TFileStream.Create(ExpandConstant('{app}\{#ExeName}'), fmOpenReadWrite);
    Exe.Free;
  except
    Result := True;
  end;
end;

function InitializeUninstall(): Boolean;
var
  AppDir: String;
begin
  Result := True;
  while Result and IsAppRunning() do
    Result := SuppressibleMsgBox('{#AppName} is still running. Close it, then click OK.', mbError, MB_OKCANCEL, IDCANCEL) = IDOK;
  if not Result then
    Exit;

  RemoveLogsAndSettings := False;
  AppDir := ExpandConstant('{app}');

  if FileExists(AppDir + '\DSDeaths.txt') and not UninstallSilent() then
    RemoveLogsAndSettings := MsgBox(
      'Do you also want to remove your death logs (DSDeaths.txt) and all settings stored in:' + #13#10 + #13#10 +
      AppDir + #13#10 + #13#10 +
      'This cannot be undone.',
      mbConfirmation, MB_YESNO) = IDYES;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  AppDir: String;
begin
  if (CurUninstallStep = usPostUninstall) and RemoveLogsAndSettings then
  begin
    AppDir := ExpandConstant('{app}');
    if DirExists(AppDir) then
      DelTree(AppDir, True, True, True);
  end;
end;
