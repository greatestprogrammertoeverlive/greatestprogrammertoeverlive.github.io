
#!/bin/bash

# ==========================================
# CPAN 133 - Operating Systems Project
# Password Strength Checker
# ==========================================

# Find the directory containing this script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Connect the feature files
source "$SCRIPT_DIR/feature1.sh"
source "$SCRIPT_DIR/feature2.sh"

# Display the main menu
show_menu() {

    echo ""
    echo "======================================"
    echo "       PASSWORD STRENGTH CHECKER"
    echo "======================================"
    echo "1. Check Password Strength"
    echo "2. View Password Requirements"
    echo "3. Exit"
    echo "======================================"
}

# Display password requirements
show_requirements() {

    echo ""
    echo "PASSWORD REQUIREMENTS"
    echo "---------------------"
    echo "1. Minimum 8 characters"
    echo "2. At least one uppercase letter"
    echo "3. At least one lowercase letter"
    echo "4. At least one number"
    echo "5. At least one special character"
    echo ""
}

# Check the password
check_password() {

    local password="$1"
    local score=0

    local length_check=0
    local upper_check=0
    local lower_check=0
    local number_check=0
    local special_check=0

    # Check minimum length
    if [ "${#password}" -ge 8 ]; then
        length_check=1
        score=$((score + 1))
    fi

    # Check uppercase letters
    if [[ "$password" =~ [A-Z] ]]; then
        upper_check=1
        score=$((score + 1))
    fi

    # Check lowercase letters
    if [[ "$password" =~ [a-z] ]]; then
        lower_check=1
        score=$((score + 1))
    fi

    # Check numbers
    if [[ "$password" =~ [0-9] ]]; then
        number_check=1
        score=$((score + 1))
    fi

    # Check special characters
    if [[ "$password" =~ [^a-zA-Z0-9] ]]; then
        special_check=1
        score=$((score + 1))
    fi

    # Display the strength rating
    show_strength "$score"

    # Display the requirements checklist
    show_checklist "$length_check" "$upper_check" \
        "$lower_check" "$number_check" "$special_check"

    # Display final feedback
    echo ""
    echo "Requirements met: $score out of 5"

    if [ "$score" -eq 5 ]; then
        echo "All requirements have been met!"
    else
        echo "Some requirements are still missing."
    fi

}

# Display help information
show_help() {

    echo ""
    echo "PASSWORD STRENGTH CHECKER"
    echo ""
    echo "Usage: ./Password_checker.sh [option]"
    echo ""
    echo "Options:"
    echo "  -h, --help          Display help"
    echo "  -r, --requirements  Display requirements"
    echo "  -v, --version       Display version"
    echo ""
}

# Handle command-line arguments
case "$1" in

    -h|--help)
        show_help
        exit 0
        ;;

    -r|--requirements)
        show_requirements
        exit 0
        ;;

    -v|--version)
        echo "Password Strength Checker Version 1.0"
        exit 0
        ;;

    "")
        ;;

    *)
        echo "Invalid argument. Use --help for assistance."
        exit 1
        ;;

esac

# Main program loop
while true
do

    show_menu

    read -r -p "Enter your choice: " choice

    case "$choice" in

        1)

            echo ""
            read -r -s -p "Enter a test password: " password
            echo ""

            if [ -z "$password" ]; then
                echo "Password cannot be empty."
            else
                check_password "$password"
            fi

            unset password
            ;;

        2)

            show_requirements
            ;;

        3)

            echo ""
            echo "Thank you for using Password Strength Checker!"
            echo "Program closed."
            break
            ;;

        *)

            echo ""
            echo "Invalid choice. Please select 1, 2, or 3."
            ;;

    esac

done