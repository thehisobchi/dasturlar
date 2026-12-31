; THIjara örnatuvçisi (Inno Setup 6) — THE HISOBCHI. Foydalanuvçi papkasiga örnatiladi (administrator ruxsati şart emas).
#ifndef APPVER
  #define APPVER "1.0.0"
#endif

[Setup]
AppId={{4F1C2A7E-9B3D-4E61-A8C5-3D7E2B9F1A60}
AppName=THE HISOBCHI Ijara
AppVersion={#APPVER}
AppVerName=THE HISOBCHI Ijara {#APPVER}
AppPublisher=THE HISOBCHI
AppPublisherURL=https://thehisobchi.uz/ijara.html
AppSupportURL=https://t.me/TheHisobchiAloqaBot
AppUpdatesURL=https://thehisobchi.uz/ijara.html
DefaultDirName={localappdata}\Programs\THIjara
DefaultGroupName=THIjara
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\out
OutputBaseFilename=THIjara-Ornatish
SetupIconFile=thijara.ico
UninstallDisplayIcon={app}\THIjara.exe
UninstallDisplayName=THE HISOBCHI Ijara
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
ShowLanguageDialog=yes

[Languages]
Name: "uz"; MessagesFile: "Uzbek-lotin.isl"
Name: "kr"; MessagesFile: "Uzbek-kirill.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
uz.Och=THE HISOBCHI Ijara’ni hozir oçiş
kr.Och=THE HISOBCHI Ijara’ни ҳозир очиш
ru.Och=Открыть THE HISOBCHI Ijara сейчас
en.Och=Open THE HISOBCHI Ijara now

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\dist\THIjara\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\THIjara"; Filename: "{app}\THIjara.exe"; AppUserModelID: "uz.thehisobchi.thijara"
Name: "{autodesktop}\THIjara"; Filename: "{app}\THIjara.exe"; AppUserModelID: "uz.thehisobchi.thijara"; Tasks: desktopicon

[Run]
Filename: "{app}\THIjara.exe"; Description: "{cm:Och}"; Flags: nowait postinstall skipifsilent
