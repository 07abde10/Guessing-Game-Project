#!/bin/bash

# Function to count files in current directory
count_files() {
    local num_files
    num_files=$(ls -1 | wc -l)
    echo $num_files
}

# Function to check user's guess
check_guess() {
    local guess=$1
    local correct=$2
    if [[ $guess -lt $correct ]]; then
        echo "Your guess is too low."
        return 1
    elif [[ $guess -gt $correct ]]; then
        echo "Your guess is too high."
        return 1
    else
        echo "Congratulations! You guessed correctly!"
        return 0
    fi
}

# Main game loop
num_files=$(count_files)
echo "Welcome to the Guessing Game!"
echo "Can you guess how many files are in the current directory?"

while true; do
    read -p "Enter your guess: " user_guess
    # Validate input
    if ! [[ $user_guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi
    check_guess $user_guess $num_files
    if [[ $? -eq 0 ]]; then
        break
    fi
done
