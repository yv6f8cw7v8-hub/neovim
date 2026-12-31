#!/usr/bin/env bash
# Author:
# Date: November 2026
# set some basic error handling
set -e
# declare some variables
RED="\e[31m"
GREEN="\e[32m"
ENDCOLOR="\e[0m"
FP="/tmp/$(whoami)_nvim_checkhealth.txt"
SN=$(basename "$0")
# declare this scripts name
echo -e "${GREEN}This scripts name: $SN ${ENDCOLOR}"
echo -e "Capture the output of nvim: checkhealth to a log file in /tmp"
nvim --headless +checkhealth +"w! $FP" +qa
echo " "
echo -e "${RED}Now do a cat or less /tmp/account_name_nvim_checkhealth.txt to review the captured outputs. ${ENDCOLOR}"
# end of file exit script
exit 0
