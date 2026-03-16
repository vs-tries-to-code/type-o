#!/bin/bash

if [ -f easy.txt ]; then
    echo "Setup already done. Delete the .txt files to rerun."
    echo "To delete textfiles, run rm -i *.txt"
    exit 1
fi

echo "Enter the game password:"
openssl enc -d -aes-256-cbc -pbkdf2 -in easy.enc -out easy.txt
openssl enc -d -aes-256-cbc -pbkdf2 -in medium.enc -out medium.txt
openssl enc -d -aes-256-cbc -pbkdf2 -in hard.enc -out hard.txt

chmod u+x game.sh 

echo "Setup complete! Run ./game.sh to play."
