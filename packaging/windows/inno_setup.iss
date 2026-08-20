#define AppUserModelID "Thonny.Thonny"
#define ThonnyPyProgID "Thonny.py"
; Give AppVer and SourceFolder from command line, eg:
; "C:\Program Files (x86)\Inno Setup 5\iscc" /dAppVer=1.13 /dSourceFolder=build inno_setup.iss 
#define AppVer "5.0.0"
#define InstallerPrefix "tunpy-setup"
#define SourceFolder "C:\thonny-5.0.0\packaging\windows\build"
#define SupportedArchitectures "x64"
#define Arch "x64"
#define AppExeName "tunpy.exe"


[Setup]
AppId=Thonny
AppName=Tunpy
AppVersion={#AppVer}
AppVerName=Tunpy {#AppVer} - Thonny IDE tweaked by Ahmed B.A
;AppComments string is displayed on the "Support" dialog of the Add/Remove Programs Control Panel applet
AppComments=Tunpy est une version améliorée de Tunpy spécialement conçue pour le programme Tunisien
AppPublisher=Ahmed Benali
AppPublisherURL=https://ahmedev.com
AppSupportURL=https://ahmedev.com
AppUpdatesURL=https://ahmedev.com

; Actual privileges depend on how user started the installer
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=commandline dialog

; Compatibility
MinVersion=10.0
ArchitecturesAllowed={#SupportedArchitectures}
ArchitecturesInstallIn64BitMode={#SupportedArchitectures}

; Will show important info on welcome page
DisableWelcomePage=no

DisableProgramGroupPage=auto
DefaultGroupName=Tunpy

; Note that DefaultDirName can be overridden with installer's /DIR=... parameter
DefaultDirName={autopf}\Tunpy
DisableDirPage=auto
DirExistsWarning=auto
UsePreviousAppDir=yes

DisableReadyPage=no
AlwaysShowDirOnReadyPage=yes
Encryption=yes
Password=tunpy*is*mine

; Request extra space for precompiling libraries
ExtraDiskSpaceRequired=25000000
OutputDir=dist
OutputBaseFilename={#InstallerPrefix}-{#AppVer}-{#Arch}
Compression=lzma2/ultra
SolidCompression=yes

LicenseFile=license-for-win-installer.txt
WizardImageFile=screenshot_with_logo_semidark.bmp
WizardSmallImageFile=small_logo.bmp
ChangesAssociations=yes

; Signing
; Certum Unizeto provides free certs for open source
; http://www.certum.eu/certum/cert,offer_en_open_source_cs.xml
; http://pete.akeo.ie/2011/11/free-code-signing-certificate-for-open.html
; http://blog.ksoftware.net/2011/07/exporting-your-code-signing-certificate-to-a-pfx-file-from-firefox/
; http://certhelp.ksoftware.net/support/solutions/articles/17157-how-do-i-export-my-code-signing-certificate-from-internet-explorer-or-chrome-
; http://blog.ksoftware.net/2011/07/how-to-automate-code-signing-with-innosetup-and-ksign/
; https://www.digicert.com/code-signing/signcode-signtool-command-line.htm
; http://www.jrsoftware.org/ishelp/index.php?topic=setup_signtool
;
; signtool prefix to be configured in Tools => Configure sign tools:
; "C:\Program Files (x86)\Windows Kits\10\App Certification Kit\signtool.exe" sign /n "Open Source Developer Aivar Annamaa" $p
; "C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x86\signtool.exe" sign /n "Open Source Developer Aivar Annamaa" $p
; NB! Don't forget the trailing $p
;SignTool=signtool /tr http://time.certum.pl /td sha256 /fd sha256 /d $qInstaller for Thonny {#AppVer}$q /du $qhttps://thonny.org$q $f


[Languages]
Name: "Francais"; MessagesFile: "compiler:Languages\French.isl"

[InstallDelete]
; Clean old installation before copying new files
; (list specific subdirectories to avoid disaster when user selects a wrong directory for installation)
Type: filesandordirs; Name: "{app}\DLLs"
Type: filesandordirs; Name: "{app}\Doc"
Type: filesandordirs; Name: "{app}\include"
Type: filesandordirs; Name: "{app}\Lib"
Type: filesandordirs; Name: "{app}\libs"
Type: filesandordirs; Name: "{app}\Scripts"
Type: filesandordirs; Name: "{app}\tcl"
Type: filesandordirs; Name: "{app}\Tools"
Type: filesandordirs; Name: "{app}\python*"

[Tasks]
Name: CreateDesktopIcon; Description: "Ajouter une icône bureau pour Tunpy";
Name: CreatePyQt5Icon; Description: "Ajouter une icône bureau pour Qt5 Designer";

[Files]
Source: "{#SourceFolder}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{group}\Tunpy"; Filename: "{app}\tunpy.exe"; IconFilename: "{app}\tunpy.exe"
Name: "{autodesktop}\Tunpy"; Filename: "{app}\tunpy.exe"; IconFilename: "{app}\tunpy.exe"; Tasks: CreateDesktopIcon
Name: "{autodesktop}\Designer Qt5"; Filename: "{app}\Lib\site-packages\PyQt5\Qt5\bin\designer.exe"; IconFilename: "{app}\Lib\site-packages\PyQt5\Qt5\bin\designer.exe"; Tasks: CreatePyQt5Icon


[Registry]
; Register the application
; http://msdn.microsoft.com/en-us/library/windows/desktop/ee872121%28v=vs.85%29.aspx
; https://docs.microsoft.com/en-us/windows/desktop/shell/app-registration
; TODO: investigate also SupportedProtocols subkey of this key
Root: HKA; Subkey: "Software\Microsoft\Windows\CurrentVersion\App Paths\tunpy.exe"; ValueType: string; ValueName: "";                 ValueData: "{app}\tunpy.exe"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe";                       ValueType: string; ValueName: "";                 ValueData: "Tunpy";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe";                       ValueType: string; ValueName: "FriendlyAppName";  ValueData: "Tunpy";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe";                       ValueType: string; ValueName: "AppUserModelID";   ValueData: "{#AppUserModelID}";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe\SupportedTypes";        ValueType: string; ValueName: ".py";              ValueData: "";        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe\SupportedTypes";        ValueType: string; ValueName: ".pyw";             ValueData: "";        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe\SupportedTypes";        ValueType: string; ValueName: ".pyde";            ValueData: "";        Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe\shell\open\command";    ValueType: string; ValueName: "";                 ValueData: """{app}\tunpy.exe"" ""%1"""; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\tunpy.exe\shell\Modifier avec Tunpy\command";   ValueType: string; ValueName: "";      ValueData: """{app}\tunpy.exe"" ""%1"""; Flags: uninsdeletekey

; Explicit marker for the modern 64-bit install mode.
Root: HKA; Subkey: "Software\Tunpy"; ValueType: string; ValueName: "InstallMode"; ValueData: "64-bit"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Tunpy"; ValueType: string; ValueName: "InstallArchitecture"; ValueData: "{#Arch}"; Flags: uninsdeletevalue

; Add link to Tunpy under existing Python.File ProgID
Root: HKA; Subkey: "Software\Classes\Python.File\shell\Modifier avec Tunpy"; ValueType: none; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Python.File\shell\Modifier avec Tunpy\command"; ValueType: string; ValueName: ""; ValueData: """{app}\tunpy.exe"" ""%1""";  Flags: uninsdeletekey

; Create separate ProgID (Tunpy.py) which represents Tunpy's ability to handle Python files
; These settings will be used when user chooses Tunpy as default program for opening *.py files
Root: HKA; Subkey: "Software\Classes\{#ThonnyPyProgID}"; ValueType: string; ValueName: "";                 ValueData: "Fichier Python";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\{#ThonnyPyProgID}"; ValueType: string; ValueName: "FriendlyTypeName"; ValueData: "Fichier Python";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\{#ThonnyPyProgID}"; ValueType: string; ValueName: "AppUserModelID"; ValueData: "{#AppUserModelID}";  Flags: uninsdeletekey

Root: HKA; Subkey: "Software\Classes\{#ThonnyPyProgID}\shell\open\command";     ValueType: string; ValueName: ""; ValueData: """{app}\tunpy.exe"" ""%1""";  Flags: uninsdeletekey

; Relate this ProgID with *.pyde, *.py and *.pyw extensions
Root: HKA; Subkey: "Software\Classes\.py\OpenWithProgIds";  ValueType: string; ValueName: "{#ThonnyPyProgID}";   Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\.pyw\OpenWithProgIds"; ValueType: string; ValueName: "{#ThonnyPyProgID}";   Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\.pyde\OpenWithProgIds"; ValueType: string; ValueName: "{#ThonnyPyProgID}";   Flags: uninsdeletevalue

; Add "Python file" to Explorer's "New" context menu (don't remove on uninstallation)
Root: HKA; Subkey: "Software\Classes\.py\ShellNew";  ValueType: string; ValueData: "Python.File";  
Root: HKA; Subkey: "Software\Classes\.py\ShellNew";  ValueType: string; ValueName: "NullFile"; ValueData: "";

; --- Enregistrement et ouverture directe des fichiers .ui avec Qt Designer ---
Root: HKA; Subkey: "Software\Microsoft\Windows\CurrentVersion\App Paths\designer.exe"; ValueType: string; ValueName: "";                 ValueData: "{app}\designer.exe"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\.ui"; ValueType: string; ValueName: "";                 ValueData: "Tunpy.DesignerFile"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\Tunpy.DesignerFile"; ValueType: string; ValueName: "";                 ValueData: "Interface Qt Designer (Tunpy)"; Flags: uninsdeletekey

; Optionnel : Si designer.exe possède sa propre icône interne, utilisez "{app}\designer.exe,0"
Root: HKA; Subkey: "Software\Classes\Tunpy.DesignerFile\DefaultIcon"; ValueType: string; ValueName: "";                 ValueData: "{app}\designer.exe,0"

; Commande d'ouverture par défaut : Double-clic ouvre directement le concepteur graphique
Root: HKA; Subkey: "Software\Classes\Tunpy.DesignerFile\shell\open\command"; ValueType: string; ValueName: "";                 ValueData: """{app}\designer.exe"" ""%1"""

; Enregistrement dans les applications Windows recommandées pour le type .ui
Root: HKA; Subkey: "Software\Classes\Applications\designer.exe";                       ValueType: string; ValueName: "";                 ValueData: "Qt Designer";  Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\designer.exe\shell\open\command";    ValueType: string; ValueName: "";                 ValueData: """{app}\designer.exe"" ""%1"""; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\.ui\OpenWithProgIds";  ValueType: string; ValueName: "Tunpy.DesignerFile";   Flags: uninsdeletevalue

[Run]
Filename: "{app}\pythonw.exe"; Parameters: "-m compileall ."; StatusMsg: "Compilation de la bibliothèque standard... (veuillez patienter)"


[UninstallDelete]
Type: filesandordirs; Name: "{app}\*"
Type: filesandordirs; Name: "{app}"

[Messages]
FinishedHeadingLabel=Tunpy est installé maintenant!



[Code]


const
  ModernInstallKey = 'Software\Tunpy';
  ModernInstallModeValue = '64-bit';

var
  QuoteLabel: TLabel;
  Upgraded : Boolean;

function StartedForAllUsers(): Boolean;
begin
    Result := IsAdminInstallMode();
end;

function StartedForThisUser(): Boolean;
begin
    Result := not IsAdminInstallMode();
end;

function InstalledForAllUsers(): Boolean;
begin
    Result := RegKeyExists(HKEY_LOCAL_MACHINE, 'Software\Classes\Applications\tunpy.exe');
end;

function InstalledForThisUser(): Boolean;
begin
    Result := RegKeyExists(HKEY_CURRENT_USER, 'Software\Classes\Applications\tunpy.exe');
end;


function GetRandomQuote(): String;
var
    Quotes: array[0..13] of string;
begin
    Quotes[0] := 'Verily, in the remembrance of Allah do hearts find rest.'#13#10'– Quran (13:28) ';
    Quotes[1] := 'And be patient, [O Muhammad], for the decision of your Lord, for indeed, you are in Our eyes.'#13#10'– Quran (52:48) ';
    Quotes[2] := 'Indeed, with hardship comes ease.'#13#10#13#10'– Quran (94:6) ';
    Quotes[3] := 'And there is no creature on earth but that upon Allah is its provision.'#13#10#13#10'– Quran (11:6) ';
    Quotes[4] := 'Do not despair of the mercy of Allah.'#13#10#13#10'– Quran (39:53) ';
    Quotes[5] := 'Allah is subtle and kind to His servants.'#13#10#13#10'– Quran (42:19) ';
    Quotes[6] := 'And your Lord is going to give you, and you will be satisfied.'#13#10#13#10'– Quran (93:5) ';
    Quotes[7] := 'Do not grieve; indeed Allah is with us.'#13#10'– Quran (9:40) ';
    Quotes[8] := 'If you are grateful, I will surely increase you [in favor].'#13#10#13#10'– Quran (14:7) ';
    Quotes[9] := 'So endure patiently, with beautiful patience.'#13#10#13#10'– Quran (70:5) ';
    Quotes[10] := 'And whoever puts all his trust in Allah. He will be enough for him'#13#10#13#10'– Quran (65:3) ';
    Quotes[11] := 'Then you have taken a decision, put your trust in Allah. Certainly, Allah loves those who put their trust (in Him)'#13#10#13#10'– Quran (3:159) ';
    Quotes[12] := 'Be tolerant and command what is right: pay no attention to foolish people.'#13#10#13#10'– Quran (7:199) ';
    Quotes[13] := 'And whatever you have of favor, it is from Allah.'#13#10#13#10'– Quran (16:53) ';

    Result := Quotes[StrToInt(GetDateTimeString('ss', #0, #0)) mod Length(Quotes)];
end;

procedure InitializeWizard;
var
  DualWarningLabel: TLabel;
begin
  Upgraded := False;
  WizardForm.PasswordEdit.Text := 'tunpy*is*mine'
  WizardForm.WelcomeLabel1.Caption := 'Bienvenue dans l''assistant d''installation de Tunpy !';
  DualWarningLabel := TLabel.Create(WizardForm);

  if StartedForAllUsers() then
  begin
    WizardForm.WelcomeLabel2.Caption := 'Cet assistant va installer Tunpy {#AppVer} pour tous les utilisateurs.';
    if InstalledForThisUser() then
    begin    
      DualWarningLabel.Caption := 'Attention !'
          + ''#13#10''
          + ''#13#10''
          + 'Il semble que Tunpy soit déjà installé pour votre compte utilisateur actuel. Pour éviter tout conflit, il est recommandé d''annuler cet assistant et de désinstaller d''abord la version mono-utilisateur.';
    end
    else if InstalledForAllUsers() then
    begin
      WizardForm.WelcomeLabel2.Caption := 'Cet assistant va mettre à jour Tunpy vers la version {#AppVer} pour tous les utilisateurs.';
      Upgraded := True;
    end;
  end
  else  // single user
  begin
    WizardForm.WelcomeLabel2.Caption := 'Cet assistant va installer Tunpy {#AppVer} pour votre compte utilisateur.';
    if InstalledForAllUsers() then
    begin    
      DualWarningLabel.Caption := 'Attention !'
        + ''#13#10''
        + ''#13#10''
        + 'Il semble que Tunpy soit déjà installé pour tous les utilisateurs du système. Pour éviter tout conflit, il est recommandé d''annuler cet assistant et de désinstaller d''abord la version globale.';
    end
    else if InstalledForThisUser() then
    begin
      WizardForm.WelcomeLabel2.Caption := 'Cet assistant va mettre à jour Tunpy vers la version {#AppVer} pour votre compte utilisateur.';
      Upgraded := True;
    end;

  end;


  WizardForm.WelcomeLabel2.AutoSize := True;

  DualWarningLabel.Parent := WizardForm.WelcomePage;
  DualWarningLabel.AutoSize := True;
  DualWarningLabel.WordWrap := True;
  DualWarningLabel.Left := WizardForm.WelcomeLabel2.Left;
  DualWarningLabel.Width := WizardForm.WelcomeLabel2.Width;
  DualWarningLabel.Font.Style := [fsBold];
  //DualWarningLabel.Color := clRed;
  DualWarningLabel.Top := WizardForm.WelcomePage.Height - DualWarningLabel.Height - ScaleY(20);
  
  // Quotes
  QuoteLabel := TLabel.Create(WizardForm);
  QuoteLabel.Caption := GetRandomQuote();

  QuoteLabel.Parent := WizardForm.FinishedPage;

  // make accepting license the default
  WizardForm.LicenseAcceptedRadio.Checked := True;

end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  if (CurPageID = wpSelectDir) and (pos('&', WizardDirValue) > 1) then
  begin
    MsgBox('Les chemins de dossiers contenant le caractère "&" provoquent des erreurs dans Tunpy.'
          + ''#13#10''
          + 'Veuillez choisir un autre emplacement !', mbError, MB_OK);
    Result := False
  end
  else
  begin
    Result := True
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
    if CurPageID = wpFinished then
    begin
      if Upgraded then
        WizardForm.FinishedLabel.Caption := 'Tunpy a été mis à jour avec succès.'
      else
        WizardForm.FinishedLabel.Caption := 'Tunpy a été installé avec succès.';
      WizardForm.FinishedLabel.Caption := WizardForm.FinishedLabel.Caption 
        + ' Lancez-le via son raccourci ou faites un clic droit sur un fichier *.py et sélectionnez "Modifier avec Tunpy".';

      WizardForm.FinishedLabel.AutoSize := True;

      QuoteLabel.WordWrap := True;
      QuoteLabel.Width := round(WizardForm.FinishedLabel.Width * 0.8);
      QuoteLabel.AutoSize := True;
      
      // for some reason AutoSize doesn't work for longer quotes -- they are cropped from the bottom
      QuoteLabel.Height := ScaleY(60);
      if Length(QuoteLabel.Caption) > 100 then
      begin
        QuoteLabel.Height := ScaleY(80);
      end;
      QuoteLabel.Left := WizardForm.FinishedLabel.Left + (WizardForm.FinishedLabel.Width - QuoteLabel.Width);
      QuoteLabel.Alignment := taRightJustify;
      //QuoteLabel.Font.Style := [fsItalic]; // causes cropping in leftmost letters
      
      QuoteLabel.Top := WizardForm.FinishedPage.Height - QuoteLabel.Height - ScaleY(20);
    end;
end;

function Modern64BitInstallMarkerExists(RootKey: Integer): Boolean;
var
  InstallMode: String;
begin
  Result := False;
  if RegQueryStringValue(RootKey, ModernInstallKey, 'InstallMode', InstallMode) then
    Result := CompareText(InstallMode, ModernInstallModeValue) = 0;
end;

function InitializeSetup(): Boolean;
var
  Msg: String;
begin
  Result := True;

  if (InstalledForAllUsers() or InstalledForThisUser()) 
    and not (Modern64BitInstallMarkerExists(HKEY_CURRENT_USER) or Modern64BitInstallMarkerExists(HKEY_LOCAL_MACHINE)) then
  begin
      Msg := 'Une installation précédente de Tunpy générée par un ancien assistant a été détectée.';

    Msg := Msg + #13#10#13#10 +
      'Si vous continuez, Tunpy risque d''être dupliqué sur votre système.' + #13#10 +
      'Il est vivement recommandé de désinstaller l''ancienne version d''abord.' + #13#10#13#10 +
      'Voulez-vous tout de même continuer ?';

    if MsgBox(Msg, mbConfirmation, MB_YESNO) <> IDYES then
      Result := False;
  end; 
end;
