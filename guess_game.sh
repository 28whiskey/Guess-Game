#!/bin/bash
echo ========================================
echo "NUMBER GUESSING GAME"
echo ========================================
player_name=""
rounds_won=0
best_attempts=""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'                  #NC=No colors

#Arrays; List of values inside a variable
declare -a praise
praise=("WELLDONE!" "FANTASTIC!!" "EXCELLENT!!!" "REMARKABLE !!!!")
declare -a taunts
taunts=("Is this all you got?" "My grandma guesses correctly than you do" "Ouch!, you can do better than that!!" "Put some brain power into this")

#Functions; a block of reusable code
show_banner() {
    echo -e "${GREEN}"
    echo " GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME"
    echo " NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST"
    echo " GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME"
    echo " NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST"
    echo " GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME GUESS GAME"
    echo " NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST NUMBER QUEST"
    echo -e "${NC}"
}

show_rules() {
    echo ""
    echo " HOW TO PLAY "
    echo "-----------------"
    echo "1. The computer secretly selects a number from 1-50"
    echo "2. You have 5 tries to succesfully guess the number"
    echo "3. After every guess, you hear 'too high' or 'too low' "
    echo "4. Fewer tries transalte to a better score"
    echo ""
}
play_round() {
    echo 
    local secret=$(( RANDOM % 50 + 1 ))       #Random whole number from 1-50
    local max_attempts=5
    local attempts=0
    local guess

    round_won=0
    round_attempts=0

    echo -e "${YELLOW} I AM THINKING OF A NUMBER BETWEEN 1 & 50...${NC}"

    while [[ "$attempts" -lt "$max_attempts" ]]; do       #While loops repeats as long as the condition stays true
        echo -n "Tries left: "
        local i
        for (( i = 1; i <= max_attempts - attempts; i ++ )); do
            echo -n "♥ "
        done
        echo ""

        read -rp " Your guesses: " guess    #read; ask the player for typed input
        if [[ ! $guess =~ ^[0-9]+$ ]]; then
            echo -e "${RED}'$guess' is not a number, try again! ${NC}"
            continue      #skip to the next loop round
        fi

        attempts=$(( attempts + 1 ))               #Arithmetic - $(( )) does maths

        if [ "$guess" -eq "$secret" ]; then
            echo -e "${GREEN}🎉  $guess IS CORRECT ${NC}"
            round_won=1
            round_attempts=$attempts
            return 0              #Exit code 0 means success & non-zero exit code means something went wrong
        elif [ "$guess" -lt "$secret" ]; then
            echo -e " ${YELLOW}Too Low; aim higher!${NC}"
        else
            echo -e " ${YELLOW} Too High; aim lower! ${NC}"
        fi
    done

    echo -e " ${RED} Out of guesses! The number was $secret. ${NC}"
    round_won=0
    round_attempts=$attempts
    return 1
}

read -rp "What is your name adventurer? " player_name
echo -e "${GREEN}WELCCOME, $player_name! ${NC}"

while true; do
    show_banner
    echo " 1. Play a round"
    echo " 2. How to play"
    echo " 3. Quit"
    echo ""
    read -rp "Choose 1, 2 or 3: " choice

    case "$choice" in
        1)
            play_round
            if [ "$round_won" -eq 1 ]; then
                rounds_won=$(( rounds_won + 1 ))
                praise_index=$(( RANDOM % ${#praise[@]} ))          # random praise array
                echo -e " ${GREEN}${praise[praise_index]}${NC}"
                if [ -z "$best_attempts" ] || [ "$round_attempts" -lt "$best_attempts" ]; then
                    best_attempts=$round_attempts
                fi
            else
                taunt_index=$(( RANDOM % ${#taunts[@]} ))
                echo -e " ${RED}${taunts[taunt_index]}${NC}"
            fi
            echo "Rounds won: $rounds_won | Best: ${best_attempts:-none} tries"
            ;;
        2)
            show_rules
            ;;
        3)
            echo -e "${GREEN} Thanks for playing, $player_name! ${NC}"
            exit 0
            ;;
        *)
            echo -e " ${RED}'$choice' is not on the menu; enter 1, 2 or 3. ${NC}"
            ;;
    esac

    echo ""
    read -rp " Press ENTER to continue " _
done