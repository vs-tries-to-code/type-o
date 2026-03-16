# Type-O — A Terminal Typing Game

A typing game built in bash where words appear at random positions 
on screen and you have to type them before time runs out.

## Dependencies
- bash
- figlet

Install figlet with:
sudo apt install figlet

## Setup
1. Clone the repo
   git clone https://github.com/vs-tries-to-code/shell-game.git
   cd shell-game

2. Make the setup script executable and run it
   chmod u+x setup.sh
   ./setup.sh
   
   You will be prompted for a password.
   [Hint : Ali Baba]
   Contact me at vstempmail.05@gmail.com to get it.

3. Run the game
   ./game.sh

## Difficulty Levels
- Easy   — 5 lives, 7 seconds per word
- Medium — 3 lives, 5 seconds per word
- Hard   — 2 lives, 3 seconds per word

## Resetting Word Files
To remove the generated word files and rerun setup:
   rm -i *.txt
Then run ./setup.sh again.