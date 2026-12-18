Snake Cute siya - Windows build

BUILD
1. Install Python 3.13.
2. Install dependencies:
   py -3.13 -m pip install pygame pyinstaller
3. Install Inno Setup 6 and make sure ISCC.exe is on PATH.
4. Run BUILD_EXE.bat.

OUTPUT
- dist\Snake Cute siya.exe (standalone executable)
- Output\Snake Cute siya Setup.exe (per-user installer)

INSTALL LOCATION
%LOCALAPPDATA%\Programs\VJDY Official\Snake Cute siya

USER DATA
%LOCALAPPDATA%\VJDY Official\Snake Cute siya\settings.json

The installer uses PrivilegesRequired=lowest and does not require administrator
permissions. Existing settings from %USERPROFILE%\.snake_cute_siya.json are
migrated to the new user-data location on first launch.

ICON
icon.ico already contains 16x16, 24x24, 32x32, 48x48, 64x64, 128x128,
and 256x256 images. The 16x16 variant is used for the pygame window icon;
the full ICO is used by Windows for the executable, installer and shortcuts.
