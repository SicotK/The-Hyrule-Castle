#!/bin/bash

floor=1

Link="Link"
LinkHP=60
LinkSTR=15

Bokolin="Bokolin"
BokolinHP=30
BokolinSTR=5

HEALPOTION=30

function combatBokolin(){

    
    BokolinHP=30

    while [[ $BokolinHP -gt 0 && $LinkHP -gt 0 ]];
    do
	echo "                                          Link       $LinkHP/60"
	echo "                                          Bokolin    $BokolinHP/30"
	echo "It's your turn, please CHOOSE your "
	echo "           ATTACK         HEAL "
	read -p  "choosen : " action 

	if [[ $action == "a" ]]
	  then
	  echo " You land a strong hit." && BokolinHP=$(($BokolinHP-$LinkSTR))
	elif [[ $action == "h" ]]
	  then
	  echo " You used an Heal Potion." && LinkHP=$(($LinkHP+$HEALPOTION))
	fi     
	    if [[ $BokolinHP -gt 0 ]]
	      then      
               echo " The Bokolin attacks You ! " && LinkHP=$(($LinkHP-$BokolinSTR))
	    fi
	if [[ $BokolinHP -le 0  ||  $LinkHP -le 0 ]];
	then
	    floor=$(($floor +1))
	    echo " ======-_ FIGHT $floor _-====== "
	fi
    done


}

function combatGanon(){

    
    GanonHP=100

    while [[ $GanonHP -gt 0 && $LinkHP -gt 0 ]];
    do
	echo "                                          Link       $LinkHP/60"
	echo "                                          Ganon    $GanonHP/100"
	echo "It's your turn, please CHOOSE your "
	echo "           ATTACK         HEAL "
	read -p  "choosen : " action 

	if [[ $action == "a" ]]
	  then
	  echo " You land a strong hit." && GanonHP=$(($GanonHP-$LinkSTR))
	elif [[ $action == "h" ]]
	  then
	  echo " You used an Heal Potion." && LinkHP=$(($LinkHP+$HEALPOTION))
	fi     
	    if [[ $GanonHP -gt 0 ]]
	      then      
               echo " The Bokolin attacks You ! " && LinkHP=$(($LinkHP-$GanonSTR))
	    fi
	if [[ $GanonHP -le 0  ||  $LinkHP -le 0 ]];
	then
	    floor=$(($floor +1))
	    echo " ======-_ FIGHT $floor _-====== "
	fi
    done

}

while [[ $floor -lt 9 ]];
do

    combatBokolin
    
       echo "You have defeated the Bokolin, you can go to the next floor."

done	   










