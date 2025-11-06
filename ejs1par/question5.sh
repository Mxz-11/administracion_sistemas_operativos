#!/bin/bash

if [ $# -ne 1 ] && [ $# -ne 2 ]; then
    echo Usage: $0 text_file "[-v]"
    exit 1 
fi

chars_line=0
chars_max_line=0
max_line_chars=1
words_line=0
words_max_line=0
words_line=1
i=0

while read line; do
    chars_line=$(echo $line | wc -m)
    words_line=$(echo $line | wc -w)
    i=$((i+1))
    if [ $chars_max_line -lt $chars_line ]; then
        chars_max_line=$chars_line
        max_line_chars=$i
    fi
    if [ $words_max_line -lt $words_line ]; then
        words_max_line=$words_line
        words_line=$i
    fi
done < $1

case $2 in
    -v)
        j=1
        while read line; do
            echo Line $j : $(echo $line | wc -m) chars, $(echo $line | wc -w) words
            j=$(($j+1))
        done < $1

        echo The longest line is $max_line_chars , which contains $chars_max_line characters
        echo The line with most words is line $words_line, which contains $words_max_line words
        ;;
    *)
        echo The longest line is $max_line_chars , which contains $chars_max_line characters
        echo The line with most words is line $words_line, which contains $words_max_line words
        ;;
esac
