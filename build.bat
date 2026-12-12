@echo off
echo Building the mod, this can take a few minutes the first time...
call gradlew.bat build
echo.
echo If it worked, your mod is in the build\libs folder (use claude-credits-1.2.0.jar, NOT the -sources one).
pause
