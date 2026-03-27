#!/bin/bash

echo "Answer the questions"

read -p "Tool you use: " TOOL
read -p "Freedom means: " FREEDOM
read -p "What will you build: " BUILD

FILE="manifesto.txt"

echo "I use $TOOL daily." > $FILE
echo "For me, freedom means $FREEDOM." >> $FILE
echo "I want to build $BUILD and share it." >> $FILE

echo "Saved in $FILE"
cat $FILE
