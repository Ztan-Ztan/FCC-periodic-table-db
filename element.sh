#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  ELEMENT=$1
  if [[ ! $ELEMENT =~ ^[0-9]+$ ]]
  
  then
    LENGTH=$(echo -n "$ELEMENT" | wc -m)

    if [[ $LENGTH -gt 2 ]]
    then
      INFO=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE name='$ELEMENT'")
    else
      INFO=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$ELEMENT'")
    fi  
    else
      INFO=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number='$ELEMENT'")
    fi

      if [[ -z $INFO ]]
      then
        echo "I could not find that element in the database."
      else
        echo "$INFO" | while IFS="|" read NUMBER SYMBOL NAME MASS MELTING_POINT BOILING_POINT TYPE
        
        do
          echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
        done
      fi
    fi

    
