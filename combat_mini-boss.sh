#!/bin/bash

floor=1

Link="Link"
LinkHP=60
LinkSTR=15

Bokolin="Bokolin"
BokolinHP=30
BokolinSTR=5

HEALPOTION=30

####################################################################################@


function combatBokolin(){

    
    BokolinHP=30

    while [[ $BokolinHP -gt 0 && $LinkHP -gt 0 ]];

    do


	echo "Link's HP =$LinkHP/60"
	echo "Bokolin's HP =$BokolinHP/30"
	echo "It's your turn, please CHOOSE your "
	echo "  ATTACK         HEAL "
	
	read -p  "choosen : " action 

	if [[ $action == "attack" ]]


        then
	    echo " You land a strong hit." && BokolinHP=$(($BokolinHP-$LinkSTR))

	else
            echo " You used an Heal Potion." && LinkHP=$(($LinkHP+$HEALPOTION))

	fi     

	if [[ $BokolinHP -gt 0 ]];then      
            echo " The Bokolin attacks You ! " && LinkHP=$(($LinkHP-$BokolinSTR))
	fi


	if [[ $BokolinHP -le 0  ||  $LinkHP -le 0 ]];then
	    floor=$(($floor +1))
	fi


    done

    
}


while [[ $floor -lt 9 ]];

do

    combatBokolin
    
    echo "You have defeated the Bokolin, you can go to the next floor."

done	   
	 
	     
