#!/bin/bash

FILE="$2"
if [ "$1" == "" ]; then
    echo "FILE NOT GIVEN"
    echo "Use -h For SYNTAX"
elif [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
     echo "Give script a file with first name and last name list"
     echo "format:"
     echo "     bob dylan"
     echo "     mati caspi"
     echo "     noa kirel"
     echo ""
     echo "OUTPUT:"
     echo "     bdylan"
     echo "     bobd"
     echo "     matic"
     echo "     mcaspi"
     echo "     noak"
     echo "     nkirel"
elif [ "$FILE" != "" ]; then
    echo "Wrong syntax, use -h for help"
else
    LEN=$(cat "$1" | wc -l)
    echo "GIVEN $LEN names"
    IFS=$'\n' # treat line as one verialbe
    > "user_creator_res.lst" # Creates or wipes out existing file
    for line in $(cat $1);do
        line="${line,,}" # Makes all user's lower case
        FIRST=$(echo "$line" | awk '{print $1}' )  
        FIRSTLET=$(echo "$line" | awk '{print $1}' | awk -F "" '{print $1}' )  
        LAST=$(echo "$line" | awk '{print $2}') 
        LASTLET=$(echo "$line" | awk '{print $2}' | awk -F "" '{print $1}') 
        firstUSER="$FIRST$LASTLET"
        secondUSER="$FIRSTLET$LAST"
        echo "$firstUSER" >> user_creator_res.lst
        echo "$secondUSER" >> user_creator_res.lst
    done
    echo "Created user_creator_res.lst"
    echo "user list length is $(cat user_creator_res.lst | wc -l)"
fi