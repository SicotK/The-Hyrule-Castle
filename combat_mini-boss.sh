#!/bin/bash

floor=1
Link="Link"
LinkHP=60
SWORD=15
HEALPOTION=30
Bokolin="Bokolin"
BokolinHP=30
BokolinATTACK=5


function combatBokolin(){
    BokolinHP=30
    while [[ $BokolinHP -gt 0 && $LinkHP -gt 0 ]];do
	sleep 1s
	echo "Link's HP =$LinkHP"
	echo "Bokolin's HP =$BokolinHP"
	sleep 1s
	echo "It's your turn, please CHOOSE an option"
	echo " 1-sword attack  2-use heal "
	sleep 1s
	

	read -p  "choosen : " action 
	if [[ $choosen -eq 1 ]]
	   sleep 2s
	then
	    echo "You land a strong hit." && BokolinHP=$(($BokolinHP-$SWORD))
	else
	    [[ $choosen -eq 2 ]]
	     sleep 2s 
	     echo "You use an heal potion." && LinkHP=$(($LinkHP+$HEALPOTION))
	fi     
        if [[ $BokolinHP -gt 0 ]];then      
            echo "The boss attacks you." && LinkHP=$(($LinkHP-$BokolinATTACK))
	fi
	if [[ $BokolinHP -le 0 ]];then
	    floor=$(($floor +1))
	fi

    done
}
while [[ $floor -lt 9 ]];do
    combatBokolin
    echo "You have defeated the Bokolin, you can go to the next floor."
done	   
	 
	     
