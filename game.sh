#!/bin/bash
welcome_game(){
    clear
    figlet -c Type-O
    echo Press i for instructions 
    echo Press f to play 
    echo Press e to exit
}
show_menu(){
    echo Choose difficulty level by pressing the corresponding number 
    echo 1. Easy
    echo 2. Medium
    echo 3. Hard
    echo Press any other key to go back
    read mode
    case $mode in 
        1)
            easy_mode
            ;;
        2)
            medium_mode
            ;;
        3)
            hard_mode
            ;;
        *)
            ;;
    
    esac
}

show_instructions(){
  clear
  figlet Instructions
  cat << EOF

Welcome to "Type-O"!

OBJECTIVE
---------
Type the falling letters before they reach the bottom of the screen.

GAMEPLAY
--------
1. A letter will appear at the top of the screen.
2. The letter will slowly fall downward.
3. Type the correct letter before it reaches the bottom.

LIVES
-----
Easy   → 5 lives
Medium → 3 lives
Hard   → 2 lives

GAME OVER
---------
The game ends when all your lives are lost.
EOF

read 
}

main(){
    while true
    do
   
        welcome_game
        read next
        case $next in 
            e) 
                exit
                ;;
            i) 
                show_instructions
                ;;
            f)  
                show_menu
                ;;
            *)
                welcome_game
                ;;       
        esac
    done
}
main