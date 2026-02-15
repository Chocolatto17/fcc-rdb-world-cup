#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
# TEST ONLY
TRUNCATE_RESULT=$($PSQL "TRUNCATE games, teams")

# Insert all teams first
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ ! $YEAR == 'year' ]]
  then
    # echo $YEAR $ROUND $WINNER $OPPONENT $WINNER_GOALS $OPPONENT_GOALS
    echo "$WINNER - $OPPONENT"
    $($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
    $($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
  fi
done

# Get all teams first to avoid fetching from the database frequently
IFS=' '
ALL_TEAMS=$($PSQL "SELECT * FROM teams")

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ ! $YEAR == 'year' ]]
  then

    # Find winner id and opponent id from name
    WINNER_ID=
    OPPONENT_ID=
    echo $ALL_TEAMS | while IFS='|' read TEAM_ID NAME && [[ -z $WINNER_ID || -z $OPPONENT_ID ]]
    do
      # Assign winner id
      if [[ $NAME = $WINNER ]]
      then
        WINNER_ID=$TEAM_ID
      fi

      # Assign opponent id
      if [[ $NAME = $OPPONENT ]]
      then
        OPPONENT_ID=$TEAM_ID
      fi

      # Insert game record next
      if [[ ! -z $WINNER_ID && ! -z $OPPONENT_ID ]]
      then
        echo $($PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
      fi
    done
  fi
done
