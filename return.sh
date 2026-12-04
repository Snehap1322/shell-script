#!/bin/bash
multiply() {
    echo "$(($1*$2))"
}
read -r -p "first number is:" a
read -r -p "second number is:" b

result=$(multiply $a $b)
echo "exit status: $?"
echo "total: $result"


