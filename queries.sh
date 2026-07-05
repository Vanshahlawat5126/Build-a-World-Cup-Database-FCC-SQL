#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Do not change code above this line. Use the PSQL variable above to query your database.


TOTAL_GOALS=$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;")

echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games")"

echo -e "\nTotal number of goals in all games from both teams combined:"
echo   "$TOTAL_GOALS"

AVG_RESULT=$($PSQL "SELECT AVG(winner_goals) FROM games")

echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$AVG_RESULT"

AVG_RESULT_ROUND=$($PSQL "SELECT ROUND(AVG(winner_goals), 2) FROM games")

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo   "$AVG_RESULT_ROUND"

RESULT=$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games")

echo -e "\nAverage number of goals in all games from both teams:"
echo "$RESULT"

RESULT=$($PSQL "SELECT MAX(GREATEST(winner_goals, opponent_goals)) FROM games")

echo -e "\nMost goals scored in a single game by one team:"
echo "$RESULT"

RESULT=$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2")

echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$RESULT"

RESULT=$($PSQL "SELECT name FROM teams WHERE team_id = (SELECT winner_id FROM games WHERE year = 2018 AND round = 'Final')")

echo -e "\nWinner of the 2018 tournament team name:"
echo "$RESULT"

RESULT=$($PSQL "SELECT DISTINCT name FROM teams t JOIN games g ON t.team_id = g.winner_id OR t.team_id = g.opponent_id WHERE g.year = 2014 AND g.round = 'Eighth-Final'ORDER BY name")

echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$RESULT"

RESULT=$($PSQL "SELECT DISTINCT name FROM teams t JOIN games g ON t.team_id = g.winner_id ORDER BY name")
echo -e "\nList of unique winning team names in the whole data set:"
echo "$RESULT"

RESULT=$($PSQL "SELECT year || '|' || name FROM games g JOIN teams t ON g.winner_id = t.team_id WHERE round = 'Final' ORDER BY year")
echo -e "\nYear and team name of all the champions:"
echo "$RESULT"

RESULT=$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%'")
echo -e "\nList of teams that start with 'Co':"
echo "$RESULT"
