#!/usr/bin/env bash

get_file_count() {
    ls -1 | wc -l
}

congratulate() {
    echo
    echo "í¾‰ Congratulations! You guessed correctly â€” there are $1 files/items in this directory."
    echo
}

TARGET=$(get_file_count)

echo "How many files are in the current directory?"
while true; do
    read -p "Enter your guess: " GUESS

    if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
        echo "Please enter a non-negative integer (0, 1, 2, ...)."
        continue
    fi

    if (( GUESS < TARGET )); then
        echo "Too low â€” try again."
    elif (( GUESS > TARGET )); then
        echo "Too high â€” try again."
    else
        congratulate "$TARGET"
        break
    fi
done

