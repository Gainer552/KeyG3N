#!/usr/bin/env bash

# Password Generator Script

# Character sets
lower="abcdefghijklmnopqrstuvwxyz"
upper="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
nums="0123456789"
symbols="!@#$%^&*()-_=+[]{};:,.<>/?"

# User input
echo
read -p "Enter password length: " length
echo
read -p "Include lowercase letters? (y/n): " use_lower
echo
read -p "Include uppercase letters? (y/n): " use_upper
echo
read -p "Include numbers? (y/n): " use_nums
echo
read -p "Include symbols? (y/n): " use_symbols
echo

# Build character pool
pool=""

[[ $use_lower == "y" ]] && pool+=$lower
[[ $use_upper == "y" ]] && pool+=$upper
[[ $use_nums == "y" ]] && pool+=$nums
[[ $use_symbols == "y" ]] && pool+=$symbols

# Fail if no options selected
if [[ -z $pool ]]; then
    echo "Error: No character sets selected. Exiting."
    echo
    exit 1
fi

# Generate password
password=""
for (( i=0; i<$length; i++ )); do
    rand_index=$(( RANDOM % ${#pool} ))
    password+=${pool:$rand_index:1}
done

echo "Generated password: $password"
echo