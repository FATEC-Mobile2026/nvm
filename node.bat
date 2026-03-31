@echo off
setlocal

echo ==============================
echo Instalando NVM para Windows...
echo ==============================

:: Caminhos FIXOS sem espaço (ESSENCIAL)
set NVM_HOME=C:\nvm
set NVM_SYMLINK=C:\nodejs

:: Criar pastas
if not exist "%NVM_HOME%" mkdir "%NVM_HOME%"
if not exist "%NVM_SYMLINK%" mkdir "%NVM_SYMLINK%"

:: URL do instalador
set NVM_URL=https://github.com/coreybutler/nvm-windows/releases/latest/download/nvm-setup.exe
set NVM_INSTALLER=%TEMP%\nvm-setup.exe

:: Baixar instalador
echo Baixando NVM...
powershell -Command "Invoke-WebRequest -Uri '%NVM_URL%' -OutFile '%NVM_INSTALLER%'"

:: Instalar silenciosamente com caminhos definidos
echo Instalando NVM em %NVM_HOME%...
start /wait "" "%NVM_INSTALLER%" /SILENT /DIR="%NVM_HOME%"

:: Configurar variáveis de ambiente corretamente
echo Configurando variaveis de ambiente...

setx NVM_HOME "%NVM_HOME%" /M
setx NVM_SYMLINK "%NVM_SYMLINK%" /M

:: Atualizar PATH (evita duplicar)
set PATH_ATUAL=%PATH%
echo %PATH_ATUAL% | find /I "%NVM_HOME%" >nul || setx PATH "%PATH_ATUAL%;%NVM_HOME%;%NVM_SYMLINK%" /M

echo ==============================
echo Instalando Node.js (LTS)...
echo ==============================

:: IMPORTANTE: novo shell para reconhecer NVM
echo Reinicie o terminal apos esta etapa se der erro

:: Pequeno delay
timeout /t 3 >nul

:: Tentar usar NVM
call "%NVM_HOME%\nvm.exe" install lts
call "%NVM_HOME%\nvm.exe" use lts

echo ==============================
echo Instalacao concluida!
echo ==============================

echo Testando versoes:
node -v
call "%NVM_HOME%\nvm.exe" version

pause