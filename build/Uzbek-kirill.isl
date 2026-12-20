; *** Inno Setup version 6.5.0+ Uzbek messages ***
;
; Translated from English by Husanboy Qodirov, husanboy.me@gmail.com
; Based in part on the earlier Uzbek translation by Shamsiddinov Zafar
;
; Note: When translating this text:
; - All translations should back-translate to the same meaning.
; - Do not add to or change the meaning of messages to suit your personal taste.
; - Do not add or remove sentences, or add or omit information within sentences.
; - Do not remove these words: all, only, automatically, now, later, may, must, and not.
; - Do not add periods (.) or colons (:) or ellipses (...) to the end of messages that didn't have them already.
;   Exception: for languages with their own period character, such as Japanese and Chinese, it was added
;   to the end of messages as needed.
; - Do not remove periods or colons or ellipses or question marks from the end of messages.
;   Exception: Thai and Lao remove trailing periods and question marks.
; - Do not replace periods with colons. Replacing '...' with '…' is allowed.
; - Do not add or remove number placeholders (%1, %2, etc.). Changing the order is allowed.
; - Do not add or remove named placeholders ([name], [name/ver], etc.). Do not replace one with another.
; - Do not add or remove line breaks (%n).
; - Do not add accelerators (&) or create collisions. Remove an accelerator only if it cannot be moved to another letter.
; - Do not add new custom messages to the [CustomMessages] section.
; - Do not translate comments like these.
; - Keep AboutSetupNote empty.
; Before you start, decide how you will translate each of these recurring terms:
; - Setup, Uninstall (the program), uninstall (the verb), Cannot uninstall,
;   program, application, component, task,
;   shortcut, Start menu, folder, directory, path, location, drive,
;   existing file, source file, registry, INI entries, README,
;   computer, Windows, version, administrator, all users, current user,
;   Downloading files, Extracting files, aborted, corrupted, close (applications), restart,
;   Select action, try again, anyway, at least,
;   and the button captions OK, Cancel, Yes, No, Next, Back, Install, Browse, Finish.
; - When in doubt, use Microsoft Terminology Search from:
;   https://msit.powerbi.com/view?r=eyJrIjoiODJmYjU4Y2YtM2M0ZC00YzYxLWE1YTktNzFjYmYxNTAxNjQ0IiwidCI6IjcyZjk4OGJmLTg2ZjEtNDFhZi05MWFiLTJkN2NkMDExZGI0NyIsImMiOjV9
; - Also use Microsoft's Localization Style Guide for your language, from:
;   https://learn.microsoft.com/en-us/globalization/reference/microsoft-style-guides
; Removing this section from your translation is allowed, but do not disregard it.

[LangOptions]
; The following three entries are very important. Be sure to read and
; understand the '[LangOptions] section' topic in the help file.
LanguageName=Кирилл (ўзбек)
LanguageID=$0443
; LanguageCodePage should always be set if possible, even if this file is Unicode
; For English it's set to zero anyway because English only uses ASCII characters
LanguageCodePage=1254
; If the language you are translating to requires special font faces or
; sizes, uncomment any of the following entries and change them accordingly.
;DialogFontName=
;DialogFontSize=9
;DialogFontBaseScaleWidth=7
;DialogFontBaseScaleHeight=15
;WelcomeFontName=Segoe UI
;WelcomeFontSize=14

[Messages]

; *** Application titles
SetupAppTitle=Ўрнатиш
SetupWindowTitle=Ўрнатиш - %1
UninstallAppTitle=Ўчириш
UninstallAppFullTitle=%1 - Ўчириш

; *** Misc. common
InformationTitle=Маълумот
ConfirmTitle=Тасдиқлаш
ErrorTitle=Хато

; *** SetupLdr messages
SetupLdrStartupMessage=%1 ўрнатилади. Давом эттирмоқчимисиз?
LdrCannotCreateTemp=Вақтинчалик файл яратиб бўлмади. Ўрнатиш тўхтатилди
LdrCannotExecTemp=Вақтинчалик каталогдаги файлни ишга тушириб бўлмади. Ўрнатиш тўхтатилди
HelpTextNote=

; *** Startup error messages
LastErrorMessage=%1.%n%nХато %2: %3
SetupFileMissing=Ўрнатиш каталогида %1 файли йўқ. Илтимос, муаммони тузатинг ёки дастурнинг янги нусхасини олинг.
SetupFileCorrupt=Ўрнатиш файллари шикастланган. Илтимос, дастурнинг янги нусхасини олинг.
SetupFileCorruptOrWrongVer=Ўрнатиш файллари шикастланган ёки Ўрнатиш дастурининг ушбу версиясига мос эмас. Илтимос, муаммони тузатинг ёки дастурнинг янги нусхасини олинг.
InvalidParameter=Буйруқ сатрида нотўғри параметр берилди:%n%n%1
SetupAlreadyRunning=Ўрнатиш дастури аллақачон ишламоқда.
WindowsVersionNotSupported=Бу дастур компьютерингизда ишлаётган Windows версиясини қўллаб-қувватламайди.
WindowsServicePackRequired=Бу дастур учун %1 Service Pack %2 ёки ундан кейингиси талаб қилинади.
NotOnThisPlatform=Бу дастур %1 тизимида ишламайди.
OnlyOnThisPlatform=Бу дастур %1 тизимида ишга туширилиши керак.
OnlyOnTheseArchitectures=Бу дастурни фақат қуйидаги процессор архитектуралари учун мўлжалланган Windows версияларига ўрнатиш мумкин:%n%n%1
WinVersionTooLowError=Бу дастур учун %1 %2 версияси ёки ундан кейингиси талаб қилинади.
WinVersionTooHighError=Бу дастурни %1 %2 версияси ёки ундан кейингисига ўрнатиб бўлмайди.
AdminPrivilegesRequired=Бу дастурни ўрнатиш учун тизимга администратор сифатида кирган бўлишингиз керак.
; 'Power Users group' is an outdated term but should still be translated, not dropped or modernized
PowerUserPrivilegesRequired=Бу дастурни ўрнатиш учун тизимга администратор ёки Тажрибали фойдаланувчилар (Power Усерс) гуруҳи аъзоси сифатида кирган бўлишингиз керак.
; 'instance' may also be translated as 'copy'
SetupAppRunningError=Ўрнатиш дастури %1 ҳозир ишлаётганини аниқлади.%n%nИлтимос, унинг барча нусхаларини ҳозир ёпинг, сўнг давом этиш учун ОК, чиқиш учун эса Бекор қилиш тугмасини босинг.
UninstallAppRunningError=Ўчириш дастури %1 ҳозир ишлаётганини аниқлади.%n%nИлтимос, унинг барча нусхаларини ҳозир ёпинг, сўнг давом этиш учун ОК, чиқиш учун эса Бекор қилиш тугмасини босинг.

; *** Startup questions
PrivilegesRequiredOverrideTitle=Ўрнатиш режимини танлаш
PrivilegesRequiredOverrideInstruction=Ўрнатиш режимини танланг
PrivilegesRequiredOverrideText1=%1 барча фойдаланувчилар учун (администратор ҳуқуқлари талаб қилинади) ёки фақат сиз учун ўрнатилиши мумкин.
PrivilegesRequiredOverrideText2=%1 фақат сиз учун ёки барча фойдаланувчилар учун (администратор ҳуқуқлари талаб қилинади) ўрнатилиши мумкин.
PrivilegesRequiredOverrideAllUsers=&Барча фойдаланувчилар учун ўрнатиш
PrivilegesRequiredOverrideAllUsersRecommended=&Барча фойдаланувчилар учун ўрнатиш (тавсия этилади)
PrivilegesRequiredOverrideCurrentUser=Фақат &мен учун ўрнатиш
PrivilegesRequiredOverrideCurrentUserRecommended=Фақат &мен учун ўрнатиш (тавсия этилади)

; *** Misc. errors
ErrorCreatingDir=Ўрнатиш дастури "%1" каталогини ярата олмади
ErrorTooManyFilesInDir="%1" каталогида файл яратиб бўлмади, чунки унда жуда кўп файл бор

; *** Setup common messages
ExitSetupTitle=Ўрнатишдан чиқиш
ExitSetupMessage=Ўрнатиш тугалланмади. Ҳозир чиқсангиз, дастур ўрнатилмайди.%n%nЎрнатишни тугаллаш учун Ўрнатиш дастурини бошқа вақтда яна ишга туширишингиз мумкин.%n%nЎрнатишдан чиқилсинми?
AboutSetupMenuItem=Ўрнатиш &ҳақида...
AboutSetupTitle=Ўрнатиш ҳақида
AboutSetupMessage=%1 %2%n%3%n%n%1 бош саҳифаси:%n%4
AboutSetupNote=
TranslatorNote=

; *** Buttons
ButtonBack=< &Орқага
ButtonNext=&Кейинги >
ButtonInstall=Ў&рнатиш
ButtonOK=ОК
ButtonCancel=Бекор қилиш
ButtonYes=&Ҳа
ButtonYesToAll=&Барчасига ҳа
ButtonNo=&Йўқ
ButtonNoToAll=Барчасига й&ўқ
ButtonFinish=&Тугатиш
ButtonBrowse=&Кўриб чиқиш...
ButtonWizardBrowse=Кўриб &чиқиш...
ButtonNewFolder=&Янги жилд яратиш

; *** "Select Language" dialog messages
SelectLanguageTitle=Ўрнатиш тилини танлаш
SelectLanguageLabel=Ўрнатиш вақтида фойдаланиладиган тилни танланг.

; *** Common wizard text
ClickNext=Давом этиш учун Кейинги, Ўрнатишдан чиқиш учун эса Бекор қилиш тугмасини босинг.
BeveledLabel=
BrowseDialogTitle=Жилдни танлаш
BrowseDialogLabel=Қуйидаги рўйхатдан жилдни танланг, сўнг ОК тугмасини босинг.
NewFolderName=Янги жилд

; *** "Welcome" wizard page
WelcomeLabel1=[name] ўрнатиш устасига хуш келибсиз
WelcomeLabel2=Компьютерингизга [name/ver] ўрнатилади.%n%nДавом этишдан олдин бошқа барча иловаларни ёпиш тавсия этилади.

; *** "Password" wizard page
WizardPassword=Пароль
PasswordLabel1=Бу ўрнатиш пароль билан ҳимояланган.
PasswordLabel3=Илтимос, паролни киритинг, сўнг давом этиш учун Кейинги тугмасини босинг. Паролларда катта-кичик ҳарфлар фарқланади.
PasswordEditLabel=&Пароль:
IncorrectPassword=Сиз киритган пароль нотўғри. Илтимос, қайтадан уриниб кўринг.

; *** "License Agreement" wizard page
WizardLicense=Лицензия шартномаси
LicenseLabel=Илтимос, давом этишдан олдин қуйидаги муҳим маълумотни ўқиб чиқинг.
LicenseLabel3=Илтимос, қуйидаги Лицензия шартномасини ўқиб чиқинг. Ўрнатишни давом эттиришдан олдин ушбу шартнома шартларини қабул қилишингиз керак.
LicenseAccepted=Шартномани &қабул қиламан
LicenseNotAccepted=Шартномани қабул қ&илмайман

; *** "Information" wizard pages
WizardInfoBefore=Маълумот
InfoBeforeLabel=Илтимос, давом этишдан олдин қуйидаги муҳим маълумотни ўқиб чиқинг.
InfoBeforeClickLabel=Ўрнатишни давом эттиришга тайёр бўлганингизда Кейинги тугмасини босинг.
WizardInfoAfter=Маълумот
InfoAfterLabel=Илтимос, давом этишдан олдин қуйидаги муҳим маълумотни ўқиб чиқинг.
InfoAfterClickLabel=Ўрнатишни давом эттиришга тайёр бўлганингизда Кейинги тугмасини босинг.

; *** "User Information" wizard page
WizardUserInfo=Фойдаланувчи маълумотлари
UserInfoDesc=Илтимос, маълумотларингизни киритинг.
UserInfoName=&Фойдаланувчи номи:
UserInfoOrg=&Ташкилот:
UserInfoSerial=&Серия рақами:
UserInfoNameRequired=Исм киритишингиз керак.

; *** "Select Destination Location" wizard page
WizardSelectDir=Ўрнатиш жойини танлаш
SelectDirDesc=[name] қаерга ўрнатилсин?
SelectDirLabel3=Ўрнатиш дастури [name] дастурини қуйидаги жилдга ўрнатади.
SelectDirBrowseLabel=Давом этиш учун Кейинги тугмасини босинг. Бошқа жилдни танламоқчи бўлсангиз, Кўриб чиқиш тугмасини босинг.
DiskSpaceGBLabel=Камида [gb] ГБ бўш диск жойи талаб қилинади.
DiskSpaceMBLabel=Камида [mb] МБ бўш диск жойи талаб қилинади.
CannotInstallToNetworkDrive=Ўрнатиш дастури тармоқ дискига ўрната олмайди.
CannotInstallToUNCPath=Ўрнатиш дастури УНС йўлига ўрната олмайди.
InvalidPath=Диск ҳарфи билан тўлиқ йўлни киритишингиз керак; масалан:%n%nС:\Апп%n%nёки қуйидаги кўринишдаги УНС йўлини:%n%n\\сервер\шаре
InvalidDrive=Сиз танлаган диск ёки УНС умумий ресурси мавжуд эмас ёки унга кириб бўлмайди. Илтимос, бошқасини танланг.
DiskSpaceWarningTitle=Дискда жой етарли эмас
DiskSpaceWarning=Ўрнатиш учун камида %1 КБ бўш жой талаб қилинади, лекин танланган дискда фақат %2 КБ бўш жой бор.%n%nБарибир давом эттирмоқчимисиз?
DirNameTooLong=Жилд номи ёки йўли жуда узун.
InvalidDirName=Жилд номи яроқсиз.
BadDirName32=Жилд номларида қуйидаги белгиларнинг бирортаси бўлиши мумкин эмас:%n%n%1
DirExistsTitle=Жилд мавжуд
DirExists=Қуйидаги жилд:%n%n%1%n%nаллақачон мавжуд. Барибир шу жилдга ўрнатмоқчимисиз?
DirDoesntExistTitle=Жилд мавжуд эмас
DirDoesntExist=Қуйидаги жилд:%n%n%1%n%nмавжуд эмас. Жилд яратилсинми?

; *** "Select Components" wizard page
WizardSelectComponents=Компонентларни танлаш
SelectComponentsDesc=Қайси компонентлар ўрнатилсин?
SelectComponentsLabel2=Ўрнатмоқчи бўлган компонентларни белгиланг; ўрнатишни истамаган компонентлардан белгини олиб ташланг. Давом этишга тайёр бўлганингизда Кейинги тугмасини босинг.
; don't translate 'Full' as 'Normal' or 'Default'
FullInstallation=Тўлиқ ўрнатиш
; don't translate 'Compact' as 'Minimal' or 'Default'
CompactInstallation=Ихчам ўрнатиш
CustomInstallation=Махсус ўрнатиш
NoUninstallWarningTitle=Компонентлар мавжуд
NoUninstallWarning=Ўрнатиш дастури қуйидаги компонентлар компьютерингизда аллақачон ўрнатилганини аниқлади:%n%n%1%n%nБу компонентлардан белгини олиб ташлаш уларни ўчирмайди.%n%nБарибир давом эттирмоқчимисиз?
ComponentSize1=%1 КБ
ComponentSize2=%1 МБ
ComponentsDiskSpaceGBLabel=Жорий танлов учун камида [gb] ГБ диск жойи талаб қилинади.
ComponentsDiskSpaceMBLabel=Жорий танлов учун камида [mb] МБ диск жойи талаб қилинади.

; *** "Select Additional Tasks" wizard page
WizardSelectTasks=Қўшимча вазифаларни танлаш
SelectTasksDesc=Қайси қўшимча вазифалар бажарилсин?
SelectTasksLabel2=[name] ўрнатилаётганда Ўрнатиш дастури бажаришини истаган қўшимча вазифаларни танланг, сўнг Кейинги тугмасини босинг.

; *** "Select Start Menu Folder" wizard page
WizardSelectProgramGroup=Старт менюси жилдини танлаш
SelectStartMenuFolderDesc=Ўрнатиш дастури дастур ёрлиқларини қаерга жойлаштирсин?
SelectStartMenuFolderLabel3=Ўрнатиш дастури дастур ёрлиқларини Старт менюсидаги қуйидаги жилдда яратади.
SelectStartMenuFolderBrowseLabel=Давом этиш учун Кейинги тугмасини босинг. Бошқа жилдни танламоқчи бўлсангиз, Кўриб чиқиш тугмасини босинг.
MustEnterGroupName=Жилд номини киритишингиз керак.
GroupNameTooLong=Жилд номи ёки йўли жуда узун.
InvalidGroupName=Жилд номи яроқсиз.
BadGroupName=Жилд номида қуйидаги белгиларнинг бирортаси бўлиши мумкин эмас:%n%n%1
NoProgramGroupCheck2=Старт менюсида жилд &яратилмасин

; *** "Ready to Install" wizard page
WizardReady=Ўрнатишга тайёр
ReadyLabel1=Ўрнатиш дастури энди компьютерингизга [name] дастурини ўрнатишни бошлашга тайёр.
ReadyLabel2a=Ўрнатишни давом эттириш учун Ўрнатиш тугмасини босинг ёки бирор созламани кўриб чиқиш ёки ўзгартириш учун Орқага тугмасини босинг.
ReadyLabel2b=Ўрнатишни давом эттириш учун Ўрнатиш тугмасини босинг.
ReadyMemoUserInfo=Фойдаланувчи маълумотлари:
ReadyMemoDir=Ўрнатиш жойи:
ReadyMemoType=Ўрнатиш тури:
ReadyMemoComponents=Танланган компонентлар:
ReadyMemoGroup=Старт менюси жилди:
ReadyMemoTasks=Қўшимча вазифалар:

; *** TDownloadWizardPage wizard page and DownloadTemporaryFile
DownloadingLabel2=Файллар юклаб олинмоқда...
ButtonStopDownload=Юклаб олишни &тўхтатиш
StopDownload=Юклаб олишни ҳақиқатан ҳам тўхтатмоқчимисиз?
ErrorDownloadAborted=Юклаб олиш тўхтатилди
ErrorDownloadFailed=Юклаб олиб бўлмади: %1 %2
ErrorDownloadSizeFailed=Ҳажмни аниқлаб бўлмади: %1 %2
ErrorProgress=Яроқсиз жараён: %1 / %2
ErrorFileSize=Яроқсиз файл ҳажми: %1 кутилган эди, %2 аниқланди

; *** TExtractionWizardPage wizard page and ExtractArchive
ExtractingLabel=Файллар чиқариб олинмоқда...
ButtonStopExtraction=Чиқариб олишни &тўхтатиш
StopExtraction=Чиқариб олишни ҳақиқатан ҳам тўхтатмоқчимисиз?
ErrorExtractionAborted=Чиқариб олиш тўхтатилди
ErrorExtractionFailed=Чиқариб олиб бўлмади: %1

; *** Archive extraction failure details
ArchiveIncorrectPassword=Пароль нотўғри
ArchiveIsCorrupted=Архив шикастланган
ArchiveUnsupportedFormat=Архив формати қўллаб-қувватланмайди

; *** "Preparing to Install" wizard page
WizardPreparing=Ўрнатишга тайёрланиш
PreparingDesc=Ўрнатиш дастури компьютерингизга [name] дастурини ўрнатишга тайёрланмоқда.
PreviousInstallNotCompleted=Аввалги дастурни ўрнатиш/ўчириш тугалланмаган. Уни тугаллаш учун компьютерингизни қайта ишга туширишингиз керак бўлади.%n%nКомпьютерингиз қайта ишга тушганидан сўнг, [name] ўрнатилишини тугаллаш учун Ўрнатиш дастурини яна ишга туширинг.
CannotContinue=Ўрнатиш дастури давом эта олмайди. Илтимос, чиқиш учун Бекор қилиш тугмасини босинг.
ApplicationsFound=Қуйидаги иловалар Ўрнатиш дастури янгилаши керак бўлган файллардан фойдаланмоқда. Ўрнатиш дастурига бу иловаларни автоматик ёпишга рухсат бериш тавсия этилади.
ApplicationsFound2=Қуйидаги иловалар Ўрнатиш дастури янгилаши керак бўлган файллардан фойдаланмоқда. Ўрнатиш дастурига бу иловаларни автоматик ёпишга рухсат бериш тавсия этилади. Ўрнатиш тугаллангач, Ўрнатиш дастури иловаларни қайта ишга туширишга ҳаракат қилади.
CloseApplications=Иловаларни &автоматик ёпиш
DontCloseApplications=Иловаларни &ёпмаслик
ErrorCloseApplications=Ўрнатиш дастури барча иловаларни автоматик ёпа олмади. Давом этишдан олдин Ўрнатиш дастури янгилаши керак бўлган файллардан фойдаланаётган барча иловаларни ёпиш тавсия этилади.
PrepareToInstallNeedsRestart=Ўрнатиш дастури компьютерингизни қайта ишга тушириши керак. Компьютерингиз қайта ишга тушганидан сўнг, [name] ўрнатилишини тугаллаш учун Ўрнатиш дастурини яна ишга туширинг.%n%nҲозир қайта ишга туширилсинми?

; *** "Installing" wizard page
WizardInstalling=Ўрнатилмоқда
InstallingLabel=Илтимос, Ўрнатиш дастури компьютерингизга [name] дастурини ўрнатгунча кутинг.

; *** "Setup Completed" wizard page
FinishedHeadingLabel=[name] ўрнатиш устаси якунланмоқда
FinishedLabelNoIcons=Ўрнатиш дастури компьютерингизга [name] дастурини ўрнатишни тугатди.
FinishedLabel=Ўрнатиш дастури компьютерингизга [name] дастурини ўрнатишни тугатди. Иловани ўрнатилган ёрлиқлар орқали ишга тушириш мумкин.
ClickFinish=Ўрнатишдан чиқиш учун Тугатиш тугмасини босинг.
FinishedRestartLabel=[name] ўрнатилишини тугаллаш учун Ўрнатиш дастури компьютерингизни қайта ишга тушириши керак. Ҳозир қайта ишга туширилсинми?
FinishedRestartMessage=[name] ўрнатилишини тугаллаш учун Ўрнатиш дастури компьютерингизни қайта ишга тушириши керак.%n%nҲозир қайта ишга туширилсинми?
ShowReadmeCheck=Ҳа, РЕАДМЕ файлини кўрмоқчиман
YesRadio=&Ҳа, компьютер ҳозир қайта ишга туширилсин
NoRadio=&Йўқ, компьютерни кейинроқ қайта ишга тушираман
; used for example as 'Run MyProg.exe'
RunEntryExec=Ишга тушириш: %1
; used for example as 'View Readme.txt'
RunEntryShellExec=Кўриш: %1

; *** "Setup Needs the Next Disk" stuff
ChangeDiskTitle=Ўрнатиш дастурига кейинги диск керак
SelectDiskLabel2=Илтимос, %1-дискни жойланг ва ОК тугмасини босинг.%n%nАгар бу дискдаги файллар қуйида кўрсатилган жилддан бошқа жилдда бўлса, тўғри йўлни киритинг ёки Кўриб чиқиш тугмасини босинг.
PathLabel=&Йўл:
FileNotInDir2="%1" файли "%2" ичидан топилмади. Илтимос, тўғри дискни жойланг ёки бошқа жилдни танланг.
SelectDirectoryLabel=Илтимос, кейинги диск жойлашувини кўрсатинг.

; *** Installation phase messages
SetupAborted=Ўрнатиш тугалланмади.%n%nИлтимос, муаммони тузатинг ва Ўрнатиш дастурини қайта ишга туширинг.
AbortRetryIgnoreSelectAction=Амални танланг
AbortRetryIgnoreRetry=&Қайта уриниш
AbortRetryIgnoreIgnore=&Хатога эътибор бермасдан давом этиш
AbortRetryIgnoreCancel=Ўрнатишни бекор қилиш
RetryCancelSelectAction=Амални танланг
RetryCancelRetry=&Қайта уриниш
RetryCancelCancel=Бекор қилиш

; *** Installation status messages
StatusClosingApplications=Иловалар ёпилмоқда...
StatusCreateDirs=Каталоглар яратилмоқда...
StatusExtractFiles=Файллар чиқариб олинмоқда...
StatusDownloadFiles=Файллар юклаб олинмоқда...
StatusCreateIcons=Ёрлиқлар яратилмоқда...
StatusCreateIniEntries=ИНИ ёзувлари яратилмоқда...
StatusCreateRegistryEntries=Реестр ёзувлари яратилмоқда...
StatusRegisterFiles=Файллар рўйхатдан ўтказилмоқда...
StatusSavingUninstall=Ўчириш маълумотлари сақланмоқда...
StatusRunProgram=Ўрнатиш якунланмоқда...
StatusRestartingApplications=Иловалар қайта ишга туширилмоқда...
StatusRollback=Ўзгаришлар бекор қилинмоқда...

; *** Misc. errors
ErrorInternal2=Ички хато: %1
ErrorFunctionFailedNoCode=%1 бажарилмади
ErrorFunctionFailed=%1 бажарилмади; код %2
ErrorFunctionFailedWithMessage=%1 бажарилмади; код %2.%n%3
ErrorExecutingProgram=Файлни ишга тушириб бўлмади:%n%1

; *** Registry errors
ErrorRegOpenKey=Реестр калитини очишда хато:%n%1\%2
ErrorRegCreateKey=Реестр калитини яратишда хато:%n%1\%2
ErrorRegWriteKey=Реестр калитига ёзишда хато:%n%1\%2

; *** INI errors
ErrorIniEntry="%1" файлида ИНИ ёзувини яратишда хато.

; *** File copying errors
FileAbortRetryIgnoreSkipNotRecommended=Бу файлни &ўтказиб юбориш (тавсия этилмайди)
FileAbortRetryIgnoreIgnoreNotRecommended=&Хатога эътибор бермасдан давом этиш (тавсия этилмайди)
SourceIsCorrupted=Манба файл шикастланган
SourceDoesntExist="%1" манба файли мавжуд эмас
SourceVerificationFailed=Манба файлни текшириб бўлмади: %1
VerificationSignatureDoesntExist="%1" имзо файли мавжуд эмас
VerificationSignatureInvalid="%1" имзо файли яроқсиз
VerificationKeyNotFound="%1" имзо файли номаълум калитдан фойдаланади
VerificationFileNameIncorrect=Файл номи нотўғри
VerificationFileTagIncorrect=Файл теги нотўғри
VerificationFileSizeIncorrect=Файл ҳажми нотўғри
VerificationFileHashIncorrect=Файл хеши нотўғри
ExistingFileReadOnly2=Мавжуд файлни алмаштириб бўлмади, чунки у фақат ўқиш учун деб белгиланган.
ExistingFileReadOnlyRetry=&Фақат ўқиш учун атрибутини олиб ташлаб, қайта уриниш
ExistingFileReadOnlyKeepExisting=&Мавжуд файлни сақлаб қолиш
ErrorReadingExistingDest=Мавжуд файлни ўқишда хато юз берди:
FileExistsSelectAction=Амални танланг
FileExists2=Файл аллақачон мавжуд.
FileExistsOverwriteExisting=Мавжуд файл &устидан ёзиш
FileExistsKeepExisting=&Мавжуд файлни сақлаб қолиш
FileExistsOverwriteOrKeepAll=&Кейинги зиддиятларда ҳам шундай қилиш
ExistingFileNewerSelectAction=Амални танланг
ExistingFileNewer2=Мавжуд файл Ўрнатиш дастури ўрнатмоқчи бўлган файлдан янгироқ.
ExistingFileNewerOverwriteExisting=Мавжуд файл &устидан ёзиш
ExistingFileNewerKeepExisting=&Мавжуд файлни сақлаб қолиш (тавсия этилади)
ExistingFileNewerOverwriteOrKeepAll=&Кейинги зиддиятларда ҳам шундай қилиш
ErrorChangingAttr=Мавжуд файлнинг атрибутларини ўзгартиришда хато юз берди:
ErrorCreatingTemp=Мақсад каталогда файл яратишда хато юз берди:
ErrorReadingSource=Манба файлни ўқишда хато юз берди:
ErrorCopying=Файлни нусхалашда хато юз берди:
ErrorDownloading=Файлни юклаб олишда хато юз берди:
ErrorExtracting=Архивни чиқариб олишда хато юз берди:
ErrorReplacingExistingFile=Мавжуд файлни алмаштиришда хато юз берди:
; 'RestartReplace' is an internal name, you may keep it as is
ErrorRestartReplace=RestartReplace бажарилмади:
ErrorRenamingTemp=Мақсад каталогдаги файл номини ўзгартиришда хато юз берди:
ErrorRegisterServer=ДЛЛ/ОСХ рўйхатдан ўтказилмади: %1
ErrorRegSvr32Failed=РегСвр32 %1 чиқиш коди билан бажарилмади
ErrorRegisterTypeLib=Турлар кутубхонасини рўйхатдан ўтказиб бўлмади: %1

; *** Uninstall display name markings
; used for example as 'My Program (32-bit)'
UninstallDisplayNameMark=%1 (%2)
; used for example as 'My Program (32-bit, All users)'
UninstallDisplayNameMarks=%1 (%2, %3)
UninstallDisplayNameMark32Bit=32 битли
UninstallDisplayNameMark64Bit=64 битли
UninstallDisplayNameMarkAllUsers=Барча фойдаланувчилар
UninstallDisplayNameMarkCurrentUser=Жорий фойдаланувчи

; *** Post-installation errors
ErrorOpeningReadme=РЕАДМЕ файлини очишда хато юз берди.
ErrorRestartingComputer=Ўрнатиш дастури компьютерни қайта ишга тушира олмади. Илтимос, буни қўлда бажаринг.

; *** Uninstaller messages
UninstallNotFound="%1" файли мавжуд эмас. Ўчириб бўлмайди.
UninstallOpenError="%1" файлини очиб бўлмади. Ўчириб бўлмайди
UninstallUnsupportedVer="%1" ўчириш журнали файли Ўчириш дастурининг ушбу версияси танимайдиган форматда. Ўчириб бўлмайди
UninstallUnknownEntry=Ўчириш журналида номаълум ёзув (%1) учради
ConfirmUninstall=%1 ва унинг барча компонентларини ҳақиқатан ҳам бутунлай ўчириб ташламоқчимисиз?
UninstallOnlyOnWin64=Бу ўрнатилган дастурни фақат 64 битли Windowsda ўчириш мумкин.
OnlyAdminCanUninstall=Бу ўрнатилган дастурни фақат администратор ҳуқуқларига эга фойдаланувчи ўчира олади.
UninstallStatusLabel=Илтимос, %1 компьютерингиздан ўчирилгунча кутинг.
UninstalledAll=%1 компьютерингиздан муваффақиятли ўчирилди.
UninstalledMost=%1 дастурини ўчириш якунланди.%n%nАйрим элементларни ўчириб бўлмади. Уларни қўлда ўчириш мумкин.
UninstalledAndNeedsRestart=%1 дастурини ўчиришни тугаллаш учун компьютерингиз қайта ишга туширилиши керак.%n%nҲозир қайта ишга туширилсинми?
UninstallDataCorrupted="%1" файли шикастланган. Ўчириб бўлмайди

; *** Uninstallation phase messages
ConfirmDeleteSharedFileTitle=Умумий файл ўчирилсинми?
ConfirmDeleteSharedFile2=Тизим маълумотига кўра, қуйидаги умумий файлдан энди ҳеч қайси дастур фойдаланмаяпти. Ўчириш дастури бу умумий файлни ўчирсинми?%n%nАгар бирор дастур ҳали ҳам бу файлдан фойдаланаётган бўлса ва файл ўчирилса, у дастурлар тўғри ишламаслиги мумкин. Ишончингиз комил бўлмаса, Йўқ тугмасини танланг. Файлни тизимингизда қолдириш ҳеч қандай зарар келтирмайди.
SharedFileNameLabel=Файл номи:
SharedFileLocationLabel=Жойлашуви:
WizardUninstalling=Ўчириш ҳолати
StatusUninstalling=%1 ўчирилмоқда...

; *** Shutdown block reasons
ShutdownBlockReasonInstallingApp=%1 ўрнатилмоқда.
ShutdownBlockReasonUninstallingApp=%1 ўчирилмоқда.

; The custom messages below aren't used by Setup itself, but if you make
; use of them in your scripts, you'll want to translate them.

[CustomMessages]

NameAndVersion=%1 %2-версия
AdditionalIcons=Қўшимча ёрлиқлар:
CreateDesktopIcon=&Иш столида ёрлиқ яратиш
CreateQuickLaunchIcon=&Тезкор ишга тушириш панелида ёрлиқ яратиш
ProgramOnTheWeb=%1 Интернетда
UninstallProgram=%1 дастурини ўчириш
LaunchProgram=%1 дастурини ишга тушириш
AssocFileExtension=%1 дастурини %2 файл кенгайтмаси билан &боғлаш
AssocingFileExtension=%1 дастури %2 файл кенгайтмаси билан боғланмоқда...
AutoStartProgramGroupDescription=Автоматик ишга тушириш:
AutoStartProgram=%1 дастурини автоматик ишга тушириш
AddonHostProgramNotFound=%1 сиз танлаган жилддан топилмади.%n%nБарибир давом эттирмоқчимисиз?
