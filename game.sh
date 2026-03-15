#!/bin/bash
welcome_game(){
    clear
    figlet -c Type-O
    echo "Press i for instructions"
    echo "Press f to play"
    echo "Press e to exit"
}

draw_header(){
    local score=$1
    local lives=$2

    tput cup 0 0; tput el; echo "Score : $score"
    tput cup 1 0; tput el; echo "Lives : $lives"
    tput cup 2 0; tput el; echo "-----------------"
}

play_mode(){
    local wordfile=$1
    local timeout=$2
    local lives=$3

    local score=0
    local flag=0
    local rows cols len r c word input

    rows=$(tput lines)
    cols=$(tput cols)

    mapfile -t words < <(shuf "$wordfile")

    clear
    draw_header "$score" "$lives"

    for word in "${words[@]}"
    do
        if [ "$lives" -le 0 ]; then
            flag=1
            break
        fi

        len=${#word}
        r=$((RANDOM % (rows - 6) + 5))
        c=$((RANDOM % (cols - len)))

        tput cup $r 0; tput el
        tput cup $r $c; echo "$word"

        tput cup $((rows - 2)) 0; tput el
        tput cnorm
        read -t "$timeout" -p "Enter Word: " input

        tput cup $((rows - 2)) 0; tput el

        if [ "$input" == "$word" ]; then
            ((score++))
        else
            ((lives--))
        fi

        draw_header "$score" "$lives"
    done

    tput cnorm
    game_over "$flag" "$score"
}

easy_mode()   { play_mode "easy.txt"   8 5; }
medium_mode() { play_mode "medium.txt" 6 3; }
hard_mode()   { play_mode "hard.txt"   5 2; }


game_over(){
    local flag=$1
    local score=$2

    clear
    figlet "GAME OVER"
    if [ "$flag" -eq 1 ]; then
        echo "YOU LOST, BETTER LUCK NEXT TIME"
    else
        echo "YOU WIN!"
    fi
    echo "SCORE : $score"
    echo "Press enter to return to main menu"
    read
}

show_menu(){
    echo "Choose difficulty level by pressing the corresponding number"
    echo "1. Easy"
    echo "2. Medium"
    echo "3. Hard"
    echo "Press any other key to go back"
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
Type the word that appears within the time and prevent losing lives

GAMEPLAY
--------
1. A word will appear on the screen.
2. Type the word with correct spelling before the next word appears
3. If you didn't type the word within the time limit, the next word would appear and you will lose a life

LIVES
-----
Easy   -> 5 lives
Medium -> 3 lives
Hard   -> 2 lives

TIME LIMIT
-----
Easy   -> 7 seconds
Medium -> 5 seconds
Hard   -> 3 seconds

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