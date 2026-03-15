#!/bin/bash
welcome_game(){
    clear
    figlet -c Type-O
    echo Press i for instructions 
    echo Press f to play 
    echo Press e to exit
}
easy_mode(){
    clear 
    score=0
    lives=5
    rows=$(tput lines)
    cols=$(tput cols)

    mapfile -t words < <(shuf easy.txt)

    echo "Score : $score"
    echo "Lives : $lives"
    echo "-----------------"
    len=${#word}
    flag=0
    for word in "${words[@]}"
    do 
        if [ lives -le 0 ]; then
            ((flag=1))
            break
        fi

        r=((RANDOM % (rows-6) + 5))
        c=((RANDOM % (cols-len)))

        tput cup $r $c
        echo "$word"

        tput cup $(rows-2) $0
        read -t 7 -p "Enter Word: " input

        if [ "$input" == "$word" ]; then
            ((score++))
        else
            ((lives--))
        fi
    
    figlet "GAME OVER"
    if [ $flag == 1 ]; then
        echo "YOU LOST, BETTER LUCK NEXT TIME"
        echo "SCORE : $score"
    else 
        echo "YOU WIN!"
        echo "SCORE : $score"
    fi
    echo "Press enter to return to main menu"
    
}

medium_mode(){
    clear 
    score=0
    lives=3
    rows=$(tput lines)
    cols=$(tput cols)

    mapfile -t words < <(shuf medium.txt)

    echo "Score : $score"
    echo "Lives : $lives"
    echo "-----------------"
    len=${#word}
    flag=0
    for word in "${words[@]}"
    do 
        if [ lives -le 0 ]; then
            ((flag=1))
            break
        fi

        r=((RANDOM % (rows-6) + 5))
        c=((RANDOM % (cols-len)))

        tput cup $r $c
        echo "$word"

        tput cup $(rows-2) $0
        read -t 5 -p "Enter Word: " input

        if [ "$input" == "$word" ]; then
            ((score++))
        else
            ((lives--))
        fi
    
    figlet "GAME OVER"
    if [ $flag == 1 ]; then
        echo "YOU LOST, BETTER LUCK NEXT TIME"
        echo "SCORE : $score"
    else 
        echo "YOU WIN!"
        echo "SCORE : $score"
    fi
    echo "Press enter to return to main menu"
    
}

hard_mode(){
    clear 
    score=0
    lives=5
    rows=$(tput lines)
    cols=$(tput cols)

    mapfile -t words < <(shuf hard.txt)

    echo "Score : $score"
    echo "Lives : $lives"
    echo "-----------------"
    len=${#word}
    flag=0
    for word in "${words[@]}"
    do 
        if [ lives -le 0 ]; then
            ((flag=1))
            break
        fi

        r=((RANDOM % (rows-6) + 5))
        c=((RANDOM % (cols-len)))

        tput cup $r $c
        echo "$word"

        tput cup $(rows-2) $0
        read -t 3 -p "Enter Word: " input

        if [ "$input" == "$word" ]; then
            ((score++))
        else
            ((lives--))
        fi
    
    figlet "GAME OVER"
    if [ $flag == 1 ]; then
        echo "YOU LOST, BETTER LUCK NEXT TIME"
        echo "SCORE : $score"
    else 
        echo "YOU WIN!"
        echo "SCORE : $score"
    fi
    echo "Press enter to return to main menu"
    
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