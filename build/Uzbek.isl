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
LanguageName=Lotin (özbek)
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
SetupAppTitle=Örnatiş
SetupWindowTitle=Örnatiş - %1
UninstallAppTitle=Öçiriş
UninstallAppFullTitle=%1 - Öçiriş

; *** Misc. common
InformationTitle=Ma’lumot
ConfirmTitle=Tasdiqlaş
ErrorTitle=Xato

; *** SetupLdr messages
SetupLdrStartupMessage=%1 örnatiladi. Davom ettirmoqçimisiz?
LdrCannotCreateTemp=Vaqtinçalik fayl yaratib bölmadi. Örnatiş töxtatildi
LdrCannotExecTemp=Vaqtinçalik katalogdagi faylni işga tuşirib bölmadi. Örnatiş töxtatildi
HelpTextNote=

; *** Startup error messages
LastErrorMessage=%1.%n%nXato %2: %3
SetupFileMissing=Örnatiş katalogida %1 fayli yöq. Iltimos, muammoni tuzating yoki dasturning yangi nusxasini oling.
SetupFileCorrupt=Örnatiş fayllari şikastlangan. Iltimos, dasturning yangi nusxasini oling.
SetupFileCorruptOrWrongVer=Örnatiş fayllari şikastlangan yoki Örnatiş dasturining uşbu versiyasiga mos emas. Iltimos, muammoni tuzating yoki dasturning yangi nusxasini oling.
InvalidParameter=Buyruq satrida notöğri parametr berildi:%n%n%1
SetupAlreadyRunning=Örnatiş dasturi allaqaçon işlamoqda.
WindowsVersionNotSupported=Bu dastur kompyuteringizda işlayotgan Windows versiyasini qöllab-quvvatlamaydi.
WindowsServicePackRequired=Bu dastur uçun %1 Service Pack %2 yoki undan keyingisi talab qilinadi.
NotOnThisPlatform=Bu dastur %1 tizimida işlamaydi.
OnlyOnThisPlatform=Bu dastur %1 tizimida işga tuşirilişi kerak.
OnlyOnTheseArchitectures=Bu dasturni faqat quyidagi protsessor arxitekturalari uçun möljallangan Windows versiyalariga örnatiş mumkin:%n%n%1
WinVersionTooLowError=Bu dastur uçun %1 %2 versiyasi yoki undan keyingisi talab qilinadi.
WinVersionTooHighError=Bu dasturni %1 %2 versiyasi yoki undan keyingisiga örnatib bölmaydi.
AdminPrivilegesRequired=Bu dasturni örnatiş uçun tizimga administrator sifatida kirgan bölişingiz kerak.
; 'Power Users group' is an outdated term but should still be translated, not dropped or modernized
PowerUserPrivilegesRequired=Bu dasturni örnatiş uçun tizimga administrator yoki Tajribali foydalanuvçilar (Power Users) guruhi a’zosi sifatida kirgan bölişingiz kerak.
; 'instance' may also be translated as 'copy'
SetupAppRunningError=Örnatiş dasturi %1 hozir işlayotganini aniqladi.%n%nIltimos, uning barça nusxalarini hozir yoping, söng davom etiş uçun OK, çiqiş uçun esa Bekor qiliş tugmasini bosing.
UninstallAppRunningError=Öçiriş dasturi %1 hozir işlayotganini aniqladi.%n%nIltimos, uning barça nusxalarini hozir yoping, söng davom etiş uçun OK, çiqiş uçun esa Bekor qiliş tugmasini bosing.

; *** Startup questions
PrivilegesRequiredOverrideTitle=Örnatiş rejimini tanlaş
PrivilegesRequiredOverrideInstruction=Örnatiş rejimini tanlang
PrivilegesRequiredOverrideText1=%1 barça foydalanuvçilar uçun (administrator huquqlari talab qilinadi) yoki faqat siz uçun örnatilişi mumkin.
PrivilegesRequiredOverrideText2=%1 faqat siz uçun yoki barça foydalanuvçilar uçun (administrator huquqlari talab qilinadi) örnatilişi mumkin.
PrivilegesRequiredOverrideAllUsers=&Barça foydalanuvçilar uçun örnatiş
PrivilegesRequiredOverrideAllUsersRecommended=&Barça foydalanuvçilar uçun örnatiş (tavsiya etiladi)
PrivilegesRequiredOverrideCurrentUser=Faqat &men uçun örnatiş
PrivilegesRequiredOverrideCurrentUserRecommended=Faqat &men uçun örnatiş (tavsiya etiladi)

; *** Misc. errors
ErrorCreatingDir=Örnatiş dasturi "%1" katalogini yarata olmadi
ErrorTooManyFilesInDir="%1" katalogida fayl yaratib bölmadi, çunki unda juda köp fayl bor

; *** Setup common messages
ExitSetupTitle=Örnatişdan çiqiş
ExitSetupMessage=Örnatiş tugallanmadi. Hozir çiqsangiz, dastur örnatilmaydi.%n%nÖrnatişni tugallaş uçun Örnatiş dasturini boşqa vaqtda yana işga tuşirişingiz mumkin.%n%nÖrnatişdan çiqilsinmi?
AboutSetupMenuItem=Örnatiş &haqida...
AboutSetupTitle=Örnatiş haqida
AboutSetupMessage=%1 %2%n%3%n%n%1 boş sahifasi:%n%4
AboutSetupNote=
TranslatorNote=

; *** Buttons
ButtonBack=< &Orqaga
ButtonNext=&Keyingi >
ButtonInstall=Ö&rnatiş
ButtonOK=OK
ButtonCancel=Bekor qiliş
ButtonYes=&Ha
ButtonYesToAll=&Barçasiga ha
ButtonNo=&Yöq
ButtonNoToAll=Barçasiga y&öq
ButtonFinish=&Tugatiş
ButtonBrowse=&Körib çiqiş...
ButtonWizardBrowse=Körib &çiqiş...
ButtonNewFolder=&Yangi jild yaratiş

; *** "Select Language" dialog messages
SelectLanguageTitle=Örnatiş tilini tanlaş
SelectLanguageLabel=Örnatiş vaqtida foydalaniladigan tilni tanlang.

; *** Common wizard text
ClickNext=Davom etiş uçun Keyingi, Örnatişdan çiqiş uçun esa Bekor qiliş tugmasini bosing.
BeveledLabel=
BrowseDialogTitle=Jildni tanlaş
BrowseDialogLabel=Quyidagi röyxatdan jildni tanlang, söng OK tugmasini bosing.
NewFolderName=Yangi jild

; *** "Welcome" wizard page
WelcomeLabel1=[name] örnatiş ustasiga xuş kelibsiz
WelcomeLabel2=Kompyuteringizga [name/ver] örnatiladi.%n%nDavom etişdan oldin boşqa barça ilovalarni yopiş tavsiya etiladi.

; *** "Password" wizard page
WizardPassword=Parol
PasswordLabel1=Bu örnatiş parol bilan himoyalangan.
PasswordLabel3=Iltimos, parolni kiriting, söng davom etiş uçun Keyingi tugmasini bosing. Parollarda katta-kiçik harflar farqlanadi.
PasswordEditLabel=&Parol:
IncorrectPassword=Siz kiritgan parol notöğri. Iltimos, qaytadan urinib köring.

; *** "License Agreement" wizard page
WizardLicense=Litsenziya şartnomasi
LicenseLabel=Iltimos, davom etişdan oldin quyidagi muhim ma’lumotni öqib çiqing.
LicenseLabel3=Iltimos, quyidagi Litsenziya şartnomasini öqib çiqing. Örnatişni davom ettirişdan oldin uşbu şartnoma şartlarini qabul qilişingiz kerak.
LicenseAccepted=Şartnomani &qabul qilaman
LicenseNotAccepted=Şartnomani qabul q&ilmayman

; *** "Information" wizard pages
WizardInfoBefore=Ma’lumot
InfoBeforeLabel=Iltimos, davom etişdan oldin quyidagi muhim ma’lumotni öqib çiqing.
InfoBeforeClickLabel=Örnatişni davom ettirişga tayyor bölganingizda Keyingi tugmasini bosing.
WizardInfoAfter=Ma’lumot
InfoAfterLabel=Iltimos, davom etişdan oldin quyidagi muhim ma’lumotni öqib çiqing.
InfoAfterClickLabel=Örnatişni davom ettirişga tayyor bölganingizda Keyingi tugmasini bosing.

; *** "User Information" wizard page
WizardUserInfo=Foydalanuvçi ma’lumotlari
UserInfoDesc=Iltimos, ma’lumotlaringizni kiriting.
UserInfoName=&Foydalanuvçi nomi:
UserInfoOrg=&Taşkilot:
UserInfoSerial=&Seriya raqami:
UserInfoNameRequired=Ism kiritişingiz kerak.

; *** "Select Destination Location" wizard page
WizardSelectDir=Örnatiş joyini tanlaş
SelectDirDesc=[name] qayerga örnatilsin?
SelectDirLabel3=Örnatiş dasturi [name] dasturini quyidagi jildga örnatadi.
SelectDirBrowseLabel=Davom etiş uçun Keyingi tugmasini bosing. Boşqa jildni tanlamoqçi bölsangiz, Körib çiqiş tugmasini bosing.
DiskSpaceGBLabel=Kamida [gb] GB böş disk joyi talab qilinadi.
DiskSpaceMBLabel=Kamida [mb] MB böş disk joyi talab qilinadi.
CannotInstallToNetworkDrive=Örnatiş dasturi tarmoq diskiga örnata olmaydi.
CannotInstallToUNCPath=Örnatiş dasturi UNC yöliga örnata olmaydi.
InvalidPath=Disk harfi bilan töliq yölni kiritişingiz kerak; masalan:%n%nC:\App%n%nyoki quyidagi körinişdagi UNC yölini:%n%n\\server\şare
InvalidDrive=Siz tanlagan disk yoki UNC umumiy resursi mavjud emas yoki unga kirib bölmaydi. Iltimos, boşqasini tanlang.
DiskSpaceWarningTitle=Diskda joy yetarli emas
DiskSpaceWarning=Örnatiş uçun kamida %1 KB böş joy talab qilinadi, lekin tanlangan diskda faqat %2 KB böş joy bor.%n%nBaribir davom ettirmoqçimisiz?
DirNameTooLong=Jild nomi yoki yöli juda uzun.
InvalidDirName=Jild nomi yaroqsiz.
BadDirName32=Jild nomlarida quyidagi belgilarning birortasi bölişi mumkin emas:%n%n%1
DirExistsTitle=Jild mavjud
DirExists=Quyidagi jild:%n%n%1%n%nallaqaçon mavjud. Baribir şu jildga örnatmoqçimisiz?
DirDoesntExistTitle=Jild mavjud emas
DirDoesntExist=Quyidagi jild:%n%n%1%n%nmavjud emas. Jild yaratilsinmi?

; *** "Select Components" wizard page
WizardSelectComponents=Komponentlarni tanlaş
SelectComponentsDesc=Qaysi komponentlar örnatilsin?
SelectComponentsLabel2=Örnatmoqçi bölgan komponentlarni belgilang; örnatişni istamagan komponentlardan belgini olib taşlang. Davom etişga tayyor bölganingizda Keyingi tugmasini bosing.
; don't translate 'Full' as 'Normal' or 'Default'
FullInstallation=Töliq örnatiş
; don't translate 'Compact' as 'Minimal' or 'Default'
CompactInstallation=Ixçam örnatiş
CustomInstallation=Maxsus örnatiş
NoUninstallWarningTitle=Komponentlar mavjud
NoUninstallWarning=Örnatiş dasturi quyidagi komponentlar kompyuteringizda allaqaçon örnatilganini aniqladi:%n%n%1%n%nBu komponentlardan belgini olib taşlaş ularni öçirmaydi.%n%nBaribir davom ettirmoqçimisiz?
ComponentSize1=%1 KB
ComponentSize2=%1 MB
ComponentsDiskSpaceGBLabel=Joriy tanlov uçun kamida [gb] GB disk joyi talab qilinadi.
ComponentsDiskSpaceMBLabel=Joriy tanlov uçun kamida [mb] MB disk joyi talab qilinadi.

; *** "Select Additional Tasks" wizard page
WizardSelectTasks=Qöşimça vazifalarni tanlaş
SelectTasksDesc=Qaysi qöşimça vazifalar bajarilsin?
SelectTasksLabel2=[name] örnatilayotganda Örnatiş dasturi bajarişini istagan qöşimça vazifalarni tanlang, söng Keyingi tugmasini bosing.

; *** "Select Start Menu Folder" wizard page
WizardSelectProgramGroup=Start menyusi jildini tanlaş
SelectStartMenuFolderDesc=Örnatiş dasturi dastur yorliqlarini qayerga joylaştirsin?
SelectStartMenuFolderLabel3=Örnatiş dasturi dastur yorliqlarini Start menyusidagi quyidagi jildda yaratadi.
SelectStartMenuFolderBrowseLabel=Davom etiş uçun Keyingi tugmasini bosing. Boşqa jildni tanlamoqçi bölsangiz, Körib çiqiş tugmasini bosing.
MustEnterGroupName=Jild nomini kiritişingiz kerak.
GroupNameTooLong=Jild nomi yoki yöli juda uzun.
InvalidGroupName=Jild nomi yaroqsiz.
BadGroupName=Jild nomida quyidagi belgilarning birortasi bölişi mumkin emas:%n%n%1
NoProgramGroupCheck2=Start menyusida jild &yaratilmasin

; *** "Ready to Install" wizard page
WizardReady=Örnatişga tayyor
ReadyLabel1=Örnatiş dasturi endi kompyuteringizga [name] dasturini örnatişni boşlaşga tayyor.
ReadyLabel2a=Örnatişni davom ettiriş uçun Örnatiş tugmasini bosing yoki biror sozlamani körib çiqiş yoki özgartiriş uçun Orqaga tugmasini bosing.
ReadyLabel2b=Örnatişni davom ettiriş uçun Örnatiş tugmasini bosing.
ReadyMemoUserInfo=Foydalanuvçi ma’lumotlari:
ReadyMemoDir=Örnatiş joyi:
ReadyMemoType=Örnatiş turi:
ReadyMemoComponents=Tanlangan komponentlar:
ReadyMemoGroup=Start menyusi jildi:
ReadyMemoTasks=Qöşimça vazifalar:

; *** TDownloadWizardPage wizard page and DownloadTemporaryFile
DownloadingLabel2=Fayllar yuklab olinmoqda...
ButtonStopDownload=Yuklab olişni &töxtatiş
StopDownload=Yuklab olişni haqiqatan ham töxtatmoqçimisiz?
ErrorDownloadAborted=Yuklab oliş töxtatildi
ErrorDownloadFailed=Yuklab olib bölmadi: %1 %2
ErrorDownloadSizeFailed=Hajmni aniqlab bölmadi: %1 %2
ErrorProgress=Yaroqsiz jarayon: %1 / %2
ErrorFileSize=Yaroqsiz fayl hajmi: %1 kutilgan edi, %2 aniqlandi

; *** TExtractionWizardPage wizard page and ExtractArchive
ExtractingLabel=Fayllar çiqarib olinmoqda...
ButtonStopExtraction=Çiqarib olişni &töxtatiş
StopExtraction=Çiqarib olişni haqiqatan ham töxtatmoqçimisiz?
ErrorExtractionAborted=Çiqarib oliş töxtatildi
ErrorExtractionFailed=Çiqarib olib bölmadi: %1

; *** Archive extraction failure details
ArchiveIncorrectPassword=Parol notöğri
ArchiveIsCorrupted=Arxiv şikastlangan
ArchiveUnsupportedFormat=Arxiv formati qöllab-quvvatlanmaydi

; *** "Preparing to Install" wizard page
WizardPreparing=Örnatişga tayyorlaniş
PreparingDesc=Örnatiş dasturi kompyuteringizga [name] dasturini örnatişga tayyorlanmoqda.
PreviousInstallNotCompleted=Avvalgi dasturni örnatiş/öçiriş tugallanmagan. Uni tugallaş uçun kompyuteringizni qayta işga tuşirişingiz kerak böladi.%n%nKompyuteringiz qayta işga tuşganidan söng, [name] örnatilişini tugallaş uçun Örnatiş dasturini yana işga tuşiring.
CannotContinue=Örnatiş dasturi davom eta olmaydi. Iltimos, çiqiş uçun Bekor qiliş tugmasini bosing.
ApplicationsFound=Quyidagi ilovalar Örnatiş dasturi yangilaşi kerak bölgan fayllardan foydalanmoqda. Örnatiş dasturiga bu ilovalarni avtomatik yopişga ruxsat beriş tavsiya etiladi.
ApplicationsFound2=Quyidagi ilovalar Örnatiş dasturi yangilaşi kerak bölgan fayllardan foydalanmoqda. Örnatiş dasturiga bu ilovalarni avtomatik yopişga ruxsat beriş tavsiya etiladi. Örnatiş tugallangaç, Örnatiş dasturi ilovalarni qayta işga tuşirişga harakat qiladi.
CloseApplications=Ilovalarni &avtomatik yopiş
DontCloseApplications=Ilovalarni &yopmaslik
ErrorCloseApplications=Örnatiş dasturi barça ilovalarni avtomatik yopa olmadi. Davom etişdan oldin Örnatiş dasturi yangilaşi kerak bölgan fayllardan foydalanayotgan barça ilovalarni yopiş tavsiya etiladi.
PrepareToInstallNeedsRestart=Örnatiş dasturi kompyuteringizni qayta işga tuşirişi kerak. Kompyuteringiz qayta işga tuşganidan söng, [name] örnatilişini tugallaş uçun Örnatiş dasturini yana işga tuşiring.%n%nHozir qayta işga tuşirilsinmi?

; *** "Installing" wizard page
WizardInstalling=Örnatilmoqda
InstallingLabel=Iltimos, Örnatiş dasturi kompyuteringizga [name] dasturini örnatgunça kuting.

; *** "Setup Completed" wizard page
FinishedHeadingLabel=[name] örnatiş ustasi yakunlanmoqda
FinishedLabelNoIcons=Örnatiş dasturi kompyuteringizga [name] dasturini örnatişni tugatdi.
FinishedLabel=Örnatiş dasturi kompyuteringizga [name] dasturini örnatişni tugatdi. Ilovani örnatilgan yorliqlar orqali işga tuşiriş mumkin.
ClickFinish=Örnatişdan çiqiş uçun Tugatiş tugmasini bosing.
FinishedRestartLabel=[name] örnatilişini tugallaş uçun Örnatiş dasturi kompyuteringizni qayta işga tuşirişi kerak. Hozir qayta işga tuşirilsinmi?
FinishedRestartMessage=[name] örnatilişini tugallaş uçun Örnatiş dasturi kompyuteringizni qayta işga tuşirişi kerak.%n%nHozir qayta işga tuşirilsinmi?
ShowReadmeCheck=Ha, README faylini körmoqçiman
YesRadio=&Ha, kompyuter hozir qayta işga tuşirilsin
NoRadio=&Yöq, kompyuterni keyinroq qayta işga tuşiraman
; used for example as 'Run MyProg.exe'
RunEntryExec=Işga tuşiriş: %1
; used for example as 'View Readme.txt'
RunEntryShellExec=Köriş: %1

; *** "Setup Needs the Next Disk" stuff
ChangeDiskTitle=Örnatiş dasturiga keyingi disk kerak
SelectDiskLabel2=Iltimos, %1-diskni joylang va OK tugmasini bosing.%n%nAgar bu diskdagi fayllar quyida körsatilgan jilddan boşqa jildda bölsa, töğri yölni kiriting yoki Körib çiqiş tugmasini bosing.
PathLabel=&Yöl:
FileNotInDir2="%1" fayli "%2" içidan topilmadi. Iltimos, töğri diskni joylang yoki boşqa jildni tanlang.
SelectDirectoryLabel=Iltimos, keyingi disk joylaşuvini körsating.

; *** Installation phase messages
SetupAborted=Örnatiş tugallanmadi.%n%nIltimos, muammoni tuzating va Örnatiş dasturini qayta işga tuşiring.
AbortRetryIgnoreSelectAction=Amalni tanlang
AbortRetryIgnoreRetry=&Qayta uriniş
AbortRetryIgnoreIgnore=&Xatoga e’tibor bermasdan davom etiş
AbortRetryIgnoreCancel=Örnatişni bekor qiliş
RetryCancelSelectAction=Amalni tanlang
RetryCancelRetry=&Qayta uriniş
RetryCancelCancel=Bekor qiliş

; *** Installation status messages
StatusClosingApplications=Ilovalar yopilmoqda...
StatusCreateDirs=Kataloglar yaratilmoqda...
StatusExtractFiles=Fayllar çiqarib olinmoqda...
StatusDownloadFiles=Fayllar yuklab olinmoqda...
StatusCreateIcons=Yorliqlar yaratilmoqda...
StatusCreateIniEntries=INI yozuvlari yaratilmoqda...
StatusCreateRegistryEntries=Reyestr yozuvlari yaratilmoqda...
StatusRegisterFiles=Fayllar röyxatdan ötkazilmoqda...
StatusSavingUninstall=Öçiriş ma’lumotlari saqlanmoqda...
StatusRunProgram=Örnatiş yakunlanmoqda...
StatusRestartingApplications=Ilovalar qayta işga tuşirilmoqda...
StatusRollback=Özgarişlar bekor qilinmoqda...

; *** Misc. errors
ErrorInternal2=Içki xato: %1
ErrorFunctionFailedNoCode=%1 bajarilmadi
ErrorFunctionFailed=%1 bajarilmadi; kod %2
ErrorFunctionFailedWithMessage=%1 bajarilmadi; kod %2.%n%3
ErrorExecutingProgram=Faylni işga tuşirib bölmadi:%n%1

; *** Registry errors
ErrorRegOpenKey=Reyestr kalitini oçişda xato:%n%1\%2
ErrorRegCreateKey=Reyestr kalitini yaratişda xato:%n%1\%2
ErrorRegWriteKey=Reyestr kalitiga yozişda xato:%n%1\%2

; *** INI errors
ErrorIniEntry="%1" faylida INI yozuvini yaratişda xato.

; *** File copying errors
FileAbortRetryIgnoreSkipNotRecommended=Bu faylni &ötkazib yuboriş (tavsiya etilmaydi)
FileAbortRetryIgnoreIgnoreNotRecommended=&Xatoga e’tibor bermasdan davom etiş (tavsiya etilmaydi)
SourceIsCorrupted=Manba fayl şikastlangan
SourceDoesntExist="%1" manba fayli mavjud emas
SourceVerificationFailed=Manba faylni tekşirib bölmadi: %1
VerificationSignatureDoesntExist="%1" imzo fayli mavjud emas
VerificationSignatureInvalid="%1" imzo fayli yaroqsiz
VerificationKeyNotFound="%1" imzo fayli noma’lum kalitdan foydalanadi
VerificationFileNameIncorrect=Fayl nomi notöğri
VerificationFileTagIncorrect=Fayl tegi notöğri
VerificationFileSizeIncorrect=Fayl hajmi notöğri
VerificationFileHashIncorrect=Fayl xeşi notöğri
ExistingFileReadOnly2=Mavjud faylni almaştirib bölmadi, çunki u faqat öqiş uçun deb belgilangan.
ExistingFileReadOnlyRetry=&Faqat öqiş uçun atributini olib taşlab, qayta uriniş
ExistingFileReadOnlyKeepExisting=&Mavjud faylni saqlab qoliş
ErrorReadingExistingDest=Mavjud faylni öqişda xato yuz berdi:
FileExistsSelectAction=Amalni tanlang
FileExists2=Fayl allaqaçon mavjud.
FileExistsOverwriteExisting=Mavjud fayl &ustidan yoziş
FileExistsKeepExisting=&Mavjud faylni saqlab qoliş
FileExistsOverwriteOrKeepAll=&Keyingi ziddiyatlarda ham şunday qiliş
ExistingFileNewerSelectAction=Amalni tanlang
ExistingFileNewer2=Mavjud fayl Örnatiş dasturi örnatmoqçi bölgan fayldan yangiroq.
ExistingFileNewerOverwriteExisting=Mavjud fayl &ustidan yoziş
ExistingFileNewerKeepExisting=&Mavjud faylni saqlab qoliş (tavsiya etiladi)
ExistingFileNewerOverwriteOrKeepAll=&Keyingi ziddiyatlarda ham şunday qiliş
ErrorChangingAttr=Mavjud faylning atributlarini özgartirişda xato yuz berdi:
ErrorCreatingTemp=Maqsad katalogda fayl yaratişda xato yuz berdi:
ErrorReadingSource=Manba faylni öqişda xato yuz berdi:
ErrorCopying=Faylni nusxalaşda xato yuz berdi:
ErrorDownloading=Faylni yuklab olişda xato yuz berdi:
ErrorExtracting=Arxivni çiqarib olişda xato yuz berdi:
ErrorReplacingExistingFile=Mavjud faylni almaştirişda xato yuz berdi:
; 'RestartReplace' is an internal name, you may keep it as is
ErrorRestartReplace=RestartReplace bajarilmadi:
ErrorRenamingTemp=Maqsad katalogdagi fayl nomini özgartirişda xato yuz berdi:
ErrorRegisterServer=DLL/OCX röyxatdan ötkazilmadi: %1
ErrorRegSvr32Failed=RegSvr32 %1 çiqiş kodi bilan bajarilmadi
ErrorRegisterTypeLib=Turlar kutubxonasini röyxatdan ötkazib bölmadi: %1

; *** Uninstall display name markings
; used for example as 'My Program (32-bit)'
UninstallDisplayNameMark=%1 (%2)
; used for example as 'My Program (32-bit, All users)'
UninstallDisplayNameMarks=%1 (%2, %3)
UninstallDisplayNameMark32Bit=32 bitli
UninstallDisplayNameMark64Bit=64 bitli
UninstallDisplayNameMarkAllUsers=Barça foydalanuvçilar
UninstallDisplayNameMarkCurrentUser=Joriy foydalanuvçi

; *** Post-installation errors
ErrorOpeningReadme=README faylini oçişda xato yuz berdi.
ErrorRestartingComputer=Örnatiş dasturi kompyuterni qayta işga tuşira olmadi. Iltimos, buni qölda bajaring.

; *** Uninstaller messages
UninstallNotFound="%1" fayli mavjud emas. Öçirib bölmaydi.
UninstallOpenError="%1" faylini oçib bölmadi. Öçirib bölmaydi
UninstallUnsupportedVer="%1" öçiriş jurnali fayli Öçiriş dasturining uşbu versiyasi tanimaydigan formatda. Öçirib bölmaydi
UninstallUnknownEntry=Öçiriş jurnalida noma’lum yozuv (%1) uçradi
ConfirmUninstall=%1 va uning barça komponentlarini haqiqatan ham butunlay öçirib taşlamoqçimisiz?
UninstallOnlyOnWin64=Bu örnatilgan dasturni faqat 64 bitli Windowsda öçiriş mumkin.
OnlyAdminCanUninstall=Bu örnatilgan dasturni faqat administrator huquqlariga ega foydalanuvçi öçira oladi.
UninstallStatusLabel=Iltimos, %1 kompyuteringizdan öçirilgunça kuting.
UninstalledAll=%1 kompyuteringizdan muvaffaqiyatli öçirildi.
UninstalledMost=%1 dasturini öçiriş yakunlandi.%n%nAyrim elementlarni öçirib bölmadi. Ularni qölda öçiriş mumkin.
UninstalledAndNeedsRestart=%1 dasturini öçirişni tugallaş uçun kompyuteringiz qayta işga tuşirilişi kerak.%n%nHozir qayta işga tuşirilsinmi?
UninstallDataCorrupted="%1" fayli şikastlangan. Öçirib bölmaydi

; *** Uninstallation phase messages
ConfirmDeleteSharedFileTitle=Umumiy fayl öçirilsinmi?
ConfirmDeleteSharedFile2=Tizim ma’lumotiga köra, quyidagi umumiy fayldan endi heç qaysi dastur foydalanmayapti. Öçiriş dasturi bu umumiy faylni öçirsinmi?%n%nAgar biror dastur hali ham bu fayldan foydalanayotgan bölsa va fayl öçirilsa, u dasturlar töğri işlamasligi mumkin. Işonçingiz komil bölmasa, Yöq tugmasini tanlang. Faylni tizimingizda qoldiriş heç qanday zarar keltirmaydi.
SharedFileNameLabel=Fayl nomi:
SharedFileLocationLabel=Joylaşuvi:
WizardUninstalling=Öçiriş holati
StatusUninstalling=%1 öçirilmoqda...

; *** Shutdown block reasons
ShutdownBlockReasonInstallingApp=%1 örnatilmoqda.
ShutdownBlockReasonUninstallingApp=%1 öçirilmoqda.

; The custom messages below aren't used by Setup itself, but if you make
; use of them in your scripts, you'll want to translate them.

[CustomMessages]

NameAndVersion=%1 %2-versiya
AdditionalIcons=Qöşimça yorliqlar:
CreateDesktopIcon=&Iş stolida yorliq yaratiş
CreateQuickLaunchIcon=&Tezkor işga tuşiriş panelida yorliq yaratiş
ProgramOnTheWeb=%1 Internetda
UninstallProgram=%1 dasturini öçiriş
LaunchProgram=%1 dasturini işga tuşiriş
AssocFileExtension=%1 dasturini %2 fayl kengaytmasi bilan &boğlaş
AssocingFileExtension=%1 dasturi %2 fayl kengaytmasi bilan boğlanmoqda...
AutoStartProgramGroupDescription=Avtomatik işga tuşiriş:
AutoStartProgram=%1 dasturini avtomatik işga tuşiriş
AddonHostProgramNotFound=%1 siz tanlagan jilddan topilmadi.%n%nBaribir davom ettirmoqçimisiz?
