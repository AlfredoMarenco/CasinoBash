#!/bin/bash

#Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

function ctrl_c(){
  echo -e "\n\n${redColour}[+] Finalizando Programa....${endColour}"
  exit 1
}

function helpPanel(){
  echo -e "\n ${purpleColour}Uso: $0 ${endColour}${yellowColour}-m {cantidad de dinero} ${endColour}${blueColour}-t {martingala/inverseLabrouchere}${endColour}\n"
  echo -e "\n ${turquoiseColour}-h Ver el panel de ayuda${endColour}"
  exit 1
}


function martinGala(){
  echo -e "\n[+]${greenColour}Dinero actual $money MXN${endColour}"
  echo -ne "${yellowColour}[1]${endColour}${grayColour}¿Cuanto dinero quieres apostar?${endColour} ${greenColour}->${endColour} " && read initial_bet
  echo -ne "${yellowColour}[2]${endColour}${grayColour}¿A que deseas jugar de forma continua (par/impar)?${endColour} ${greenColour}-> ${endColour}" && read par_impar 
  
#  echo -e "\n\t${grayColour}Vamos a jugar con una cantidad${endColour} ${greenColour}$initial_bet MXN${endColour} ${grayColour}apostado a${endColour} ${greenColour}$par_impar${endColour}"
  backup_bet=$initial_bet
  game_fails="[ "
  games_count=1
  tput civis

  while true; do
    random_number="$(($RANDOM % 37))"
    money=$(($money-$initial_bet))
 #   echo -e "\n================================================================================================"
 #   echo -e "${yellowColour}[*]${endColour}${grayColour}Tu apuesta es de :${endColour} ${greenColour}$initial_bet MXN${endColour}"
 #   echo -e "${turquoiseColour}[$]${endColour}${grayColour}Tu balance despues de la apuesta es de:${endColour} ${purpleColour}$money MXN${endColour}"
 #   echo -e "=================================================================================================="
 #   echo -e "\n${yellowColour}[!]Ha salido el numero:${endColour} ${greenColour}$random_number${endColour}"
    
    if [ ! "$money" -le 0 ]; then
      if [ "$par_impar" == "par" ]; then
        if [ "$(($random_number % 2))" -eq 0 ]; then
          if [ "$random_number" -eq 0 ]; then
        #    echo -e "${redColour}[X]Ha salido el numero 0 por lo tanto PERDISTE!!!${endColour}"
        #    echo -e "${turquoiseColour}[!] Has perdido un total de:${endColour}${purpleColour} -$initial_bet MXN${endColour}"
        #    echo -e "${yellowColour}[!]${endColour}${grayColour}Tu balance actualizado es de:${endColour} ${purpleColour}$money MXN${endColour}"
        #    echo -e "==================================================================================================="
            game_fails+="$random_number "
          else
        #    echo -e "${greenColour}[!]Es numero par, GANASTE!!${endColour}"
            reward=$(($initial_bet*2))
        #    echo -e "${turquoiseColour}[!] Has ganado un total de:${endColour}${purpleColour} $reward MXN${endColour}"
            money=$(($money+$reward))
        #    echo -e "${yellowColour}[!]${endColour}${grayColour}Tu balance actualizado es de:${endColour} ${purpleColour}$money MXN${endColour}"
        #    echo -e "==================================================================================================="
            initial_bet=$backup_bet
            game_fails=""
          fi
        else
        #    echo -e "${redColour}[X]Es numero impar, PERDISTE!!${endColour}"
        #    echo -e "${turquoiseColour}[!] Has perdido un total de:${endColour}${purpleColour} -$initial_bet MXN${endColour}"
        #    echo -e "${yellowColour}[!]${endColour}${grayColour}Tu balance actualizado es de:${endColour} ${purpleColour}$money MXN${endColour}"
        #    echo -e "==================================================================================================="
            initial_bet=$(($initial_bet*2))
            game_fails+="$random_number "
        fi
      else
        if [ ! "$(($random_number % 2))" -eq 0 ]; then
          if [ "$random_number" -eq 0 ]; then
            game_fails+="$random_number "
          else
            reward=$(($initial_bet*2))
            money=$(($money+$reward))
            initial_bet=$backup_bet
            game_fails=""
          fi
        else
            initial_bet=$(($initial_bet*2))
            game_fails+="$random_number "
       fi
      fi
    else
      echo -e "\n${redColour}[!]Te has quedado sin dinero! Por siempre apostar por${endColour} ${greenColour}$par_impar${endColour} ${endColour}"
      echo -e "\n${yellowColour}El total de apuestas:${endColour} ${grayColour}$games_count${endColour} ${yellowColour}de las cuales y esta es la racha que te hizo perderlo TODO${endColour}"
      echo -e "\n\n${redColour}$game_fails${endColour}"
      tput cnorm; exit 0
    fi
    let games_count+=1
  done
  sleep 1
  tput cnorm
}

#Cerrar proceso ctrl + c
trap ctrl_c INT


#Parametros para el programa 
while getopts "m:t:h" arg; do
  case $arg in
    m) money=$OPTARG;;
    t) technique=$OPTARG;;
    h) helpPanel;;
  esac
done


if [ $money ] && [ $technique ]; then
  if [ "$technique" == "martingala" ]; then
    martinGala
  else
    echo -e "\n${redColour}[!]La tecnica seleccionada no existe!!!${endColour}" 
    helpPanel
  fi
else
  helpPanel
fi

#MartinGala

#Inverlabrucher
