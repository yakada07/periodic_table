#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"



if [[ !( -z $1) ]]
  then
  if [[ $1 =~ ^[0-9]+$ ]]
    then
    DATA=$($PSQL"select atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius  from elements INNER join properties USING (atomic_number) INNER JOIN types USING(type_id) WHERE atomic_number=$1;")
    else
    DATA=$($PSQL"select atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius from elements INNER join properties USING (atomic_number) INNER JOIN types USING(type_id) WHERE name='$1' OR symbol='$1';")

  fi  
  if [[ -z $DATA ]]
    then
    echo "I could not find that element in the database."
    else
    IFS="|" read -r ATOMIC_NUMBER  NAME SYMBOL TYPE ATOMIC_MASS MELTING BOILING <<< $DATA
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  fi  
else
 echo  "Please provide an element as an argument."
 
fi
#echo The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.
#select * from elements INNER join properties USING (atomic_number)



