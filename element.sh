#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi
if [[ $1 =~ ^[0-9]+$ ]]
then
  CONDITION="elements.atomic_number = $1"
else
  ARGUMENT=${1//\'/\'\'}
  CONDITION="elements.symbol = '$ARGUMENT' OR elements.name = '$ARGUMENT'"
fi

ELEMENT_DATA=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE $CONDITION")