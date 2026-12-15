#!/bin/bash

# Feature 1 - Strength Indicator : Password Strength Level - Checks the password and displays Weak, Medium, or Strong based on length, numbers, uppercase/lowercase letters, and special characters.

show_strength() {

    score=$1

    echo ""
    echo "-------------------------------"

    if [ "$score" -le 2 ]; then
        echo "Password Strength = WEAK"
    elif [ "$score" -le 4 ]; then
        echo "Password Strength = MEDIUM"
    else
        echo "Password Strength  = STRONG"
    fi

    echo " ---------------------------"
}