#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_ID ]]
then 
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM user_stats WHERE user_id=$USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses_made) FROM user_stats WHERE user_id=$USER_ID")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

RANDOM_NUMBER=$(( RANDOM % 1000 + 1 ))
NUMBER_OF_GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS

  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((NUMBER_OF_GUESSES++))

  if [[ $GUESS -lt $RANDOM_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  elif [[ $GUESS -gt $RANDOM_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else 
    break
  fi
done

INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")

if [[ -z $USER_ID ]]
then
  INSERT_USER_STATS=$($PSQL "INSERT INTO user_stats(user_id, guesses_made) VALUES(1, $NUMBER_OF_GUESSES)")
else 
  INSERT_USER_STATS=$($PSQL "INSERT INTO user_stats(user_id, guesses_made) VALUES($USER_ID, $NUMBER_OF_GUESSES)")
fi

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!"