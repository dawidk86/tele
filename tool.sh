#!/bin/bash
# --- COMMENTED LOGO (inserted by logo tool) ---
# [93m
# 
#       ,--.-,   _.---.,_   .--, .-.--,     ,----.               
#      |==' -| .'  - , `.-, |  |=| -\==\ ,-.--` , \  .-.,.---.   
#      |==|- |/ -  ,  ,_\==\|  `-' _|==||==|-  _.-` /==/  `   \  
#    __|==|, |     .=.   |==\     , |==||==|   `.-.|==|-, .=., | 
# ,--.-'\=|- | -  :=; : _|==|`--.  -|==/==/_ ,    /|==|   '='  / 
# |==|- |=/ ,|     `=` , |==|    \_ |==|==|    .-' |==|- ,   .'  
# |==|. /=| -|\ _,    - /==/     |  \==\==|_  ,`-._|==|_  . ,'.  
# \==\, `-' /  `.   - .`=.`       \ /==/==/ ,     //==/  /\ ,  ) 
#  `--`----'     ``--'--'          `--``--`-----`` `--`-`--`--'  
# ➪  ᴊ04ᴇʀ ᴛᴏᴏʟꜱ ➪
# 
# 
# [0m
# --- END COMMENTED LOGO ---

# --- RUNTIME DISPLAY (runs on start) ---
_logo='[93m
      ,--.-,   _.---.,_   .--, .-.--,     ,----.               
     |=='\'' -| .'\''  - , `.-, |  |=| -\==\ ,-.--` , \  .-.,.---.   
     |==|- |/ -  ,  ,_\==\|  `-'\'' _|==||==|-  _.-` /==/  `   \  
   __|==|, |     .=.   |==\     , |==||==|   `.-.|==|-, .=., | 
,--.-'\''\=|- | -  :=; : _|==|`--.  -|==/==/_ ,    /|==|   '\''='\''  / 
|==|- |=/ ,|     `=` , |==|    \_ |==|==|    .-'\'' |==|- ,   .'\''  
|==|. /=| -|\ _,    - /==/     |  \==\==|_  ,`-._|==|_  . ,'\''.  
\==\, `-'\'' /  `.   - .`=.`       \ /==/==/ ,     //==/  /\ ,  ) 
 `--`----'\''     ``--'\''--'\''          `--``--`-----`` `--`-`--`--'\''  
➪  ᴊ04ᴇʀ ᴛᴏᴏʟꜱ ➪

[0m'
printf "%s\n" "$_logo"
sleep 3
# --- END RUNTIME ---

# ===============================================
# Ultimate Installer 
# Run as: sudo bash this_script.sh
# ===============================================

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Starting installation of all tools...${NC}"

# ——————— 1. Install individual scripts to /bin ———————
echo -e "${YELLOW}Installing individual scripts to /bin/...${NC}"

scripts=(
    "docklog.sh:docklog"
    "script.sh:script"
)

for entry in "${scripts[@]}"; do
    src="${entry%%:*}"
    dest="${entry##*:}"
    
    if [[ ! -f "$src" ]]; then
        echo -e "${RED}Warning: $src not found! Skipping...${NC}"
        continue
    fi
    
    echo -e "${GREEN}Installing $src → $dest${NC}"
    sudo cp "$src" "/bin/$dest"
    sudo chmod +x "/bin/$dest"
done


# ——————— Final message ———————
echo -e "${GREEN}"
echo "=========================================="
echo "     ALL TOOLS INSTALLED SUCCESSFULLY!    "
echo "=========================================="
echo "TOOLS MADE BY J04er   🅙̣̣  ⓿̣̣  ❹̣̣  🅔̣̣  🅡̣̣  🎩" 
echo "=========================================="
echo -e "${NC}"

exit 0