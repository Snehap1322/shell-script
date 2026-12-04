#/bin/bash


for file in simple.sh test.sh deploy.sh
do
    if [ -f "$file" ]
    then
        echo "$file exists"
    else
        echo "$file is missing"
    fi
done



