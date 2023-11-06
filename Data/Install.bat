@echo off

REM Install works only with ADMIN rights !!
net session >nul 2>&1
if %errorLevel% neq 0 (
	echo.
	echo ERROR : You must launch "Install.bat" with ADMIN rights to install KaraFan !!
	goto End
)

set VERSION=3.11
set PYTHON=python-3.11.6-amd64.exe
set DOWNLOAD=https://www.python.org/ftp/python/3.11.6/%PYTHON%

echo.
echo Choose your installation for Python & Microsoft Visual C++ (x64) :
echo.
echo 1. FORCE Install ALL
echo 2. Install only if not already installed
echo 3. Download only the LAST "Setup.py"
echo Q. Quit
echo.

choice /N /C 12Q /M "Your choice --> "

if errorlevel 4 goto End
if errorlevel 3 goto Final
if errorlevel 1 set FORCE_INSTALL=1
if errorlevel 2 set FORCE_INSTALL=0

REM Check if Python is already installed AND if the version is correct
if %FORCE_INSTALL% equ 0 (
	py -%VERSION% -V >nul 2>&1
) else (
    set errorlevel=1
)

if %errorLevel% neq 0 (
	echo.
	echo FIRST : Install correct Version of Python from https://www.python.org
	echo ...... and with correct Parameters !!
	
	bitsadmin.exe /transfer "Download Python" %DOWNLOAD% "%~dp0%PYTHON%"
	if errorlevel 1 (
		echo.
		echo ERROR : Unable to download "%PYTHON%" !
		goto End
	)
	
	echo.
	echo Choose your Python installation type :
	echo.
	echo 1. Easy Install
	echo 2. Install in a Custom Path
	echo Q. Quit
	echo.
	
	choice /N /C 12Q /M "Your choice --> "
	
	if errorlevel 3 goto End
	if errorlevel 2 goto Custom
	if errorlevel 1 goto Easy
	
	:Easy
	"%~dp0%PYTHON%" SimpleInstall=1 SimpleInstallDescription="Python for KaraFan - by Captain FLAM" InstallAllUsers=0 CompileAll=1 PrependPath=1 Include_doc=0 Include_launcher=1 InstallLauncherAllUsers=1 Include_tcltk=0 Include_test=0
	goto Next
	
	:Custom
	"%~dp0%PYTHON%" InstallAllUsers=0 CompileAll=1 PrependPath=1 Include_doc=0 Include_launcher=1 InstallLauncherAllUsers=1 Include_tcltk=0 Include_test=0
)

:Next

REM Download & Install Microsoft Visual C++ (x64) if it is not installed
REM **  Needed for PyTorch CUDA  **

if %FORCE_INSTALL% equ 0 (
	if exist "C:\Windows\System32\msvcp140.dll" (
		set errorlevel=0
	) else (
		set errorlevel=1
	)
) else (
    set errorlevel=1
)

if %errorLevel% neq 0 (
	echo.
	echo SECOND : Install "Microsoft Visual C++ 2015-2022 (x64)"
	
	bitsadmin.exe /transfer "Download Microsoft Visual C++ 2015-2022 (x64)" https://aka.ms/vs/17/release/vc_redist.x64.exe "%~dp0vc_redist.x64.exe"
	if errorlevel 1 (
		echo.
		echo ERROR : Unable to download "vc_redist.x64.exe" !
		goto End
	)
	
	"%~dp0vc_redist.x64.exe" /install /quiet /norestart

	if errorlevel 1 (
		echo.
		echo ERROR : Unable to install "vc_redist.x64.exe" !
		goto End
	)
)

:Final

echo.
echo Download the LAST "Setup.py" from GitHub...

bitsadmin.exe /transfer "Download SETUP.py" https://github.com/Captain-FLAM/KaraFan/wiki/Data/Setup.py "%~dp0Setup.py"
if errorlevel 1 (
	echo.
	echo ERROR : Unable to download "Setup.py" !
	goto End
)
REM Replace owner of Setup.py to Current User
takeown /S "%COMPUTERNAME%" /U "%USERNAME%" /F "%~dp0Setup.py" >nul 2>&1
icacls "%~dp0Setup.py" /setowner "%USERNAME%" /T >nul 2>&1

echo.
echo Well done !
echo Ecosystem is ready to install KaraFan...
echo.
echo Now, you have to execute "Setup.py" to install KaraFan !!
echo (as a Normal User : YOU !)
echo.
echo Simply double-click on "Setup.py".

REM Remove installer files
if exist "%~dp0%PYTHON%" del "%~dp0%PYTHON%" >nul
if exist "%~dp0vc_redist.x64.exe" del "%~dp0vc_redist.x64.exe" >nul

:End
echo.
pause
exit
