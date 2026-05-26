@echo off
REM Wrapper: run the CI4 HomeTest from this folder using the CI4 project's phpunit
REM Change working directory to the CI4 project so phpunit finds phpunit.xml and bootstrap
pushd "C:\xampp\htdocs\codeigniter4\codeigniter4-framework-e7753bc"
REM If vendor/autoload.php is missing, try to run Composer to install deps
if not exist "vendor\autoload.php" (
	echo vendor\autoload.php not found in the project. Attempting Composer install...
	REM Adjust composer path if composer is installed elsewhere on your system
	if exist "C:\Users\gaeto\AppData\Local\ComposerSetup\bin\composer.bat" (
		call "C:\Users\gaeto\AppData\Local\ComposerSetup\bin\composer.bat" install --no-interaction --optimize-autoloader
	) else (
		echo Composer not found at C:\Users\gaeto\AppData\Local\ComposerSetup\bin\composer.bat
		echo Please install Composer or run it from the CI4 project root, then re-run this script.
		popd
		exit /b 1
	)
)

php vendor\phpunit\phpunit\phpunit tests\app\Controllers\HomeTest.php --testdox %*
set EXITCODE=%ERRORLEVEL%
popd
exit /b %EXITCODE%
