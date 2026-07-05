#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.


INSERT_TEAM(){

  
 
  TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$1' ")

  if [[ -z $TEAM_ID ]]
  then 
  $PSQL "INSERT INTO teams(name) VALUES('$1')"
  echo "inserted team: $1"
  fi
  
}


tail -n +2 games.csv | while IFS=','  read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do 
  INSERT_TEAM "$WINNER"
  INSERT_TEAM "$OPPONENT"
WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

if [[ -z  $WINNER_ID  ]] 
then
echo -e "\nwinner_id not found  WINNER: $WINNER_ID"
fi
if [[ -z  $OPPONENT_ID  ]] 
then
echo -e "\nopponent_id not found Opponent:  $OPPONENT_ID"
fi

$PSQL "INSERT INTO games(
  year,
  round,
  winner_id,
  opponent_id,
  winner_goals,
  opponent_goals
) VALUES(
  $YEAR,
  '$ROUND',
  $WINNER_ID,
  $OPPONENT_ID,
  $WINNER_GOALS,
  $OPPONENT_GOALS
)"
echo -e"\nInserted year: $YEAR winner: $WINNER" 

done  