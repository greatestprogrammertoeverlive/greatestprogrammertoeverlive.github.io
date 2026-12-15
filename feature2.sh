
#!/bin/bash

#Feature 2 - Requirements Checker: Password Requirements Checklist - Shows which requirements the password meets, such as: 
#At least 8 characters
#✓Uppercase letter
#✓Lowercase letter
#✓Number
#✓Special character

show_checklist() {

    local length_check="$1"
    local upper_check="$2"
    local lower_check="$3"
    local number_check="$4"
    local special_check="$5"

    echo ""
    echo "PASSWORD REQUIREMENTS"
    echo "---------------------"

    if [ "$length_check" -eq 1 ]; then
        echo "[PASS] At least 8 characters"
    else
        echo "[MISS] At least 8 characters"
    fi

    if [ "$upper_check" -eq 1 ]; then
        echo "[PASS] Uppercase letter"
    else
        echo "[MISS] Uppercase letter"
    fi

    if [ "$lower_check" -eq 1 ]; then
        echo "[PASS] Lowercase letter"
    else
        echo "[MISS] lowercase letter"
    fi

    if [ "$number_check" -eq 1 ]; then
        echo "[PASS] Number"
    else
        echo "[MISS] Number"
    fi

    if [ "$special_check" -eq 1 ]; then
        echo "[PASS] Special character"
    else
        echo "[MISS] Special character"
    fi
}