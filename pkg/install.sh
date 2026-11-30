#!/bin/bash

read -s -p "please enter admin password:" mypasswd

echo

OS_NAME=$(uname -s)

case "$OS_NAME" in
  Linux*)
      command -v timeout >/dev/null 2>&1 || { echo >&2 "I require timeout but it is not installed. Please install timeout by: apt install timeout(linux). installing..."; echo $mypasswd | sudo -S apt install timeout -y;}
      command -v traceroute >/dev/null 2>&1 || { echo >&2 "I require traceroute but it is not installed. Please install traceroute by: apt install traceroute(linux). installing..."; echo $mypasswd | sudo -S apt install traceroute -y;}
     
      command -v parallel >/dev/null 2>&1 || { echo >&2 "I require parallel but it is not installed. Please install parallel by apt install parallel(linux). installing..."; echo $mypasswd | sudo -S apt install parallel -y;}
      command -v xxd >/dev/null 2>&1 || { echo >&2 "I require xxd but it is not installed. Please install xxd by apt install xxd(linux). installing..."; echo $mypasswd |  sudo -S apt install xxd -y; }
      command -v whois >/dev/null 2>&1 || { echo >&2 "I require whois but it is not installed. Please install whois by apt install whois(linux). installing..."; echo $mypasswd |  sudo -S apt install whois -y; }
      command -v git >/dev/null 2>&1 || { echo >&2 "I require git but it is not installed. Please install git by port install git(mac). installing..."; echo $mypasswd | sudo -S apt install git -y; }
      command -v logrotate >/dev/null 2>&1 || { echo >&2 "I require logrotate but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S apt install logrotate -y; }
      command -v nmap >/dev/null 2>&1 || { echo >&2 "I require nmap but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S apt install nmap -y; }
      command -v xmlstarlet >/dev/null 2>&1 || { echo >&2 "I require nmap but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S apt install xmlstarlet -y; }
     
      ;;
  Darwin*)
      command -v port >/dev/null 2>&1 || { echo >&2 "I require port but it is not installed. Please install port. installing..."; echo $mypasswd | ./install_port.sh;}
      command -v traceroute >/dev/null 2>&1 || { echo >&2 "I require traceroute but it is not installed. Please install traceroute by: apt install traceroute(linux). installing..."; echo $mypasswd | sudo -S port install traceroute;}
     
      command -v timeout >/dev/null 2>&1 || { echo >&2 "I require timeout but it is not installed. Please install timeout by: port install timeout(mac) or apt install timeout(linux). installing..."; echo $mypasswd | sudo -S port install timeout;}
      command -v parallel >/dev/null 2>&1 || { echo >&2 "I require parallel but it is not installed. Please install parallel by port install parallel(mac) or apt install parallel(linux). installing..."; echo $mypasswd | sudo -S port install parallel;}
      
      #command -v brew >/dev/null 2>&1 || { echo >&2 "I require brew but it is not installed. Please install brew. install...";   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; }
      #command -v brew >/dev/null 2>&1 || { echo >&2 "I require brew but it is not installed. installing..."; echo $mypasswd | sudo -S installer -pkg Homebrew.pkg -target / ; }
      
      command -v xxd >/dev/null 2>&1 || { echo >&2 "I require xxd but it is not installed. Please install xxd by port install xxd(mac) or apt install xxd(linux). installing..."; echo $mypasswd | sudo -S port install xxd; }
      command -v whois >/dev/null 2>&1 || { echo >&2 "I require whois but it is not installed. Please install whois by port install whois(mac) or apt install whois(linux). installing..."; echo $mypasswd | sudo -S port install whois; }
      command -v git >/dev/null 2>&1 || { echo >&2 "I require git but it is not installed. Please install git by port install git(mac). installing..."; echo $mypasswd | sudo -S port install git; }
      command -v logrotate >/dev/null 2>&1 || { echo >&2 "I require logrotate but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S port install logrotate; }
      command -v nmap >/dev/null 2>&1 || { echo >&2 "I require nmap but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S port install nmap; }
      command -v jq >/dev/null 2>&1 || { echo >&2 "I require jq but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S port install jq; }
      command -v xmlstarlet>/dev/null 2>&1 || { echo >&2 "I require xmlstarlet but it is not installed. Please install logrotate by port install logrotate(mac) or apt install logrotate(linux). installing..."; echo $mypasswd | sudo -S port install xmlstarlet; }
     
      echo $mypasswd | sudo -S installer -pkg Arhyas_Command.pkg -target / ; 
      #echo $mypasswd | sudo -S installer -pkg Arhyas_Command_Monitor.pkg -target / ; 
      #echo $mypasswd | sudo -S installer -pkg Arhyas_Command_pdf.pkg -target / ;
      #make a clone to update code from source in real time
      #bash git_clone_init.sh
      #APP_DIR=/Applications/
      APP_RES_DIR="/Applications/Arhyas Command.app/Contents/Resources"
      #cd "$APP_RES_DIR"
      echo $mypasswd | sudo -S "$APP_RES_DIR"/dependency_check.sh
      
      
      #echo $mypasswd | sudo -S ln -s "$APP_RES_DIR"/monitor.command "$APP_DIR"/monitor.command
      #echo $mypasswd | sudo -S ln -s "$APP_RES_DIR"/update.command "$APP_DIR"/update.command

      #figure out ways to see all the log files:

      #figure out ways to see all the target files:, best practise should probably keep data files in app standard location
      

      #figure out how to attach icon image to the linked file executable

      ;;
  *)
    ;;
esac

echo "Install complete."
