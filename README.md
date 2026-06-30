# Number Guessing Game

A PostgreSQL project containing information about galaxies, stars, planets, moons, and space missions.

## Features

- Bash Scripting
- Primary and foreign keys
- Sequences and SERIAL behavior
- PostgreSQL schema export with pg_dump

## Tables

### users
Stores information about user's username.

### user_stats
Stores information about user's games played and number of guesses.

## Technologies Used

- PostgreSQL
- psql
- SQL
- Bash

## Importing the Database

```bash
psql -U postgres -d number_guess -f number_guess.sql
```

---

# Author
- Shijie Dong
- June 29 2026
