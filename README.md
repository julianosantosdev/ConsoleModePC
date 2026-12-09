# ConsoleModePC
Personal project about being able to use Windows 11 as Game Console with Steam BigPicture or Playnite.


1. Go to REGEDIT: HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\Winlogon.
2. Create a String Value named "shell".
3. Value is the .bat path (ex: "C:/Script/ConsoleMode.bat")