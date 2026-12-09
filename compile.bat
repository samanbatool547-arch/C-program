@echo off
title Compile Student Skill Exchange System
echo Compiling Student Skill Exchange System...
if not exist "build\classes" mkdir "build\classes"
javac -d "build\classes" -sourcepath "src" src\studentskillexchange\*.java
if %ERRORLEVEL% EQU 0 (
    echo Compilation successful!
    if not exist "dist" mkdir "dist"
    jar cfe "dist\StudentSkillExchange.jar" studentskillexchange.Main -C "build\classes" .
    echo Build complete. You can now run "run.bat" or open the project in NetBeans.
) else (
    echo Compilation failed with error code %ERRORLEVEL%.
)
pause
