#!/usr/bin/env bash

function count_files {
    echo $(ls -1 | wc -l)
}

function check_guess {
    if [[ $1 -lt $2 ]]
    then
        echo "Too low! Try again."
    elif [[ $1 -gt $2 ]]
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly."
    fi
}

correct=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ $guess -ne $correct ]]
do
    read -p "Enter your guess: " guess
    check_guess $guess $correct
done

echo "The correct number was $correct."
echo "Well done!"
