@echo off

REM Install works only with ADMIN rights !!
net session > nul
if %errorLevel% neq 0 (
	echo.
	echo ERROR : You must launch "Install.bat" with ADMIN rights to install KaraFan !!
	goto End
)

set VERSION=3.11
set PYTHON=python-3.11.6-amd64.exe
set DOWNLOAD=https://www.python.org/ftp/python/3.11.6/%PYTHON%

REM Download & Install Python if not exist
if not exist "%~dp0%PYTHON%" (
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
	echo Choose your installation type :
	echo.
	echo 1. Easy Install
	echo 2. Custom Install
	echo Q. Quit
	echo.
	echo Choose 2 if you want to change the installation path.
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

REM Download & Install Microsoft Visual C++ 2015-2019 (x64) if it is not installed
REM **  Needed for PyTorch CUDA  **

if not exist "C:\Windows\System32\msvcp140.dll" (
	echo.
	echo SECOND : Install "Microsoft Visual C++ 2015-2019 (x64)"
	
	bitsadmin.exe /transfer "Download Microsoft Visual C++ 2015-2019 (x64)" https://aka.ms/vs/16/release/vc_redist.x64.exe "%~dp0vc_redist.x64.exe"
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

REM Download Setup if not exist
if not exist "%~dp0Setup.py" (
	echo.
	echo Downloading "Setup.py"
	
	bitsadmin.exe /transfer "Download SETUP" https://github.com/Captain-FLAM/KaraFan/wiki/Data/Setup.py "%~dp0Setup.py"
	if errorlevel 1 (
		echo.
		echo ERROR : Unable to download "Setup.py" !
		goto End
	)
	REM Replace owner of Setup.py to Current User
	takeown /S "%COMPUTERNAME%" /U "%USERNAME%" /F "%~dp0Setup.py" > nul
	icacls "%~dp0Setup.py" /setowner "%USERNAME%" /T > nul
)

echo.
echo Well done !
echo Ecosystem is ready to install KaraFan...
echo.
echo Now, you have to execute "Setup.py" to install KaraFan !!
echo (as a Normal User : YOU !)
echo.
echo Simply double-click on "Setup.py".

REM Remove installer files
del "%~dp0%PYTHON%" > nul
del "%~dp0vc_redist.x64.exe" > nul
del "%~dp0Install.bat" > nul

:End
echo.
pause
exit
