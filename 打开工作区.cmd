@echo off
chcp 65001 >nul
rem 双击本文件：打开一个已配置好 Git 的 PowerShell 窗口，并定位到本工作区
set "PATH=%PATH%;%USERPROFILE%\Git\cmd"
cd /d "%~dp0"
start "" pwsh -NoExit -NoLogo
exit
