
#!/bin/bash

set -e

# Solicitar permisos de administrador
sudo -v

# ==========================================
# 1. ACTUALIZACION DEL SISTEMA
# ==========================================

echo "Actualizando el sistema..."

sudo apt-get update
sudo apt-get upgrade -y

echo "Actualización completada..."

# ==========================================
# 2. INSTALACION DE HERRAMIENTAS BASICAS
# ==========================================

echo "Instalando herramientas basicas..."

sudo apt-get install -y git open-vm-tools-desktop curl wget

echo "Herramientas basicas completado"

# ==========================================
# 3. INSTALACION DE VISUAL STUDIO CODE
# ==========================================

echo "Instalando Visual Studio Code..."

wget -O vscode.deb "https://go.microsoft.com/fwlink/?LinkID=760868"
sudo apt install -y ./vscode.deb
rm vscode.deb

echo "VS Code completado..."

# ==========================================
# 4. CONFIGURACION GLOBAL DE GIT
# ==========================================

echo "Configurando Git..."

read -rp "Introduce tu nombre para Git: " GIT_NAME
read -rp "Introduce tu correo para Git: " GIT_EMAIL

git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global init.defaultBranch "main"
git config --global core.editor "code --wait"
git config --global core.autocrlf input

git config --global alias.superlog "log --graph --abbrev-commit --decorate --date=relative --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all"

echo "Configuración de GIT completada"

# ==========================================
# 5. INSTALACION DE PYTHON
# ==========================================

echo "Instalando Python..."

sudo apt-get install -y python3 python3-pip python3-venv

echo "Instalación de Python completada..."

# ==========================================
# FINALIZACION
# ==========================================

echo "=========================================="
echo "Configuracion completada exitosamente."
echo "=========================================="
