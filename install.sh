#!/bin/bash

# ================================
#        RUSY PANEL INSTALLER
#      Futuristic Edition v1.0
# ================================

RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
BLUE='\033[1;34m'
MAGENTA='\033[1;35m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
NC='\033[0m'

clear

banner() {
echo -e "${CYAN}"
cat << "EOF"

██████╗ ██╗   ██╗███████╗██╗   ██╗
██╔══██╗██║   ██║██╔════╝╚██╗ ██╔╝
██████╔╝██║   ██║███████╗ ╚████╔╝
██╔══██╗██║   ██║╚════██║  ╚██╔╝
██║  ██║╚██████╔╝███████║   ██║
╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝

██████╗  █████╗ ███╗   ██╗███████╗██╗
██╔══██╗██╔══██╗████╗  ██║██╔════╝██║
██████╔╝███████║██╔██╗ ██║█████╗  ██║
██╔═══╝ ██╔══██║██║╚██╗██║██╔══╝  ██║
██║     ██║  ██║██║ ╚████║███████╗███████╗
╚═╝     ╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚══════╝

EOF
echo -e "${NC}"
}

loading() {
echo
echo -ne "${MAGENTA}Initializing Installer "
for i in {1..30}; do
    echo -ne "█"
    sleep 0.05
done
echo -e " ${GREEN}100%${NC}"
sleep 0.5
}

line() {
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

banner
loading
line

echo -e "${GREEN}[✓] Preparing Environment...${NC}"
sleep 1

echo -e "${GREEN}[✓] Cloning Repository...${NC}"
git clone https://github.com/ggghosain58-ship-it/MusicBot.git

cd MusicBot || exit

echo -e "${GREEN}[✓] Creating Panel Directory...${NC}"
mkdir -p panel

echo -e "${GREEN}[✓] Extracting RUSY PANEL...${NC}"
unzip -o rusy-panel.zip -d panel

cd panel || exit

echo -e "${GREEN}[✓] Launching Installer...${NC}"
sleep 1

line
echo -e "${CYAN}🚀 RUSY PANEL INSTALLATION STARTING...${NC}"
line

bash install-local.sh

line
echo -e "${GREEN}"
echo "╔══════════════════════════════════════════════╗"
echo "║         INSTALL FINISHED SUCCESSFULLY       ║"
echo "║                                              ║"
echo "║      Thank you for using RUSY PANEL 🚀       ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"
