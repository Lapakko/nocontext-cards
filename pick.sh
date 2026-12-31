#!/bin/sh
# Puts this week's picture at card.jpg. A new week starts on Monday, and the pictures take turns in the order of their names.
# To add a picture, put a 1200 by 630 .jpg in the pictures folder.
set -eu
now=${1:-$(date +%s)}
week=$(( (now + 259200) / 604800 ))
set -- pictures/*.jpg
shift $(( week % $# ))
cp "$1" card.jpg
echo "This week: $1"
