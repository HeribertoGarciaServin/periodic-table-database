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
if [[ -z $ELEMENT_DATA ]]
then
  echo "I could not find that element in the database."
  exit 0
fi

IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING_POINT BOILING_POINT <<< "$ELEMENT_DATA"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."