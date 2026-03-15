#!/bin/bash

if [ -f easy.txt ]; then
    echo "Setup already done. Delete the .txt files to rerun."
    exit 1
fi

mv easy.sample.txt easy.txt
mv medium.sample.txt medium.txt
mv hard.sample.txt hard.txt

echo "Setup complete! Run ./game.sh to play."