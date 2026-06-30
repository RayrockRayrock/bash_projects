#!/usr/bin/env bash

declare -i input
declare -i balance=10
declare -i deposit
declare -i withdraw

while true;do

  clear
  printf "1.Check balance\n2.Deposit\n3.withdraw\n4.Exit\n"
  printf ": "

  read -r input 

  case "$input" in
    1) 
      echo "$balance"
    ;;
    2) printf ": "
      read -r deposit 
      [[ "$deposit" -gt 0 ]] && balance=$((balance + deposit))
    ;;
    3) printf ": "
      read -r withdraw
      if [[ "$withdraw" -gt 0 && "$withdraw" -le "$balance" ]]; then
        balance=$((balance - withdraw))

      fi
    ;;
    4) exit 0
    ;;
esac
    sleep 2

done

