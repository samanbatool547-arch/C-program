@echo off
title Student Skill Exchange System - University of Lahore
echo Starting Student Skill Exchange System...
java -jar dist\StudentSkillExchange.jar
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Trying fallback with compiled classes...
    java -cp "build\classes" studentskillexchange.Main
)
pause
