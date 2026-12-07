# Type-O: A Terminal Typing Game

A typing game written in bash. Words appear at random positions on your screen, and you have to type each one before the timer runs out. Lose all your lives and it's game over!

## Dependencies

- bash
- figlet
- openssl (pre-installed on most Linux systems)

Install figlet with:

```bash
sudo apt install figlet
```

## Setup

1. Clone the repo and enter the folder:

   ```bash
   git clone https://github.com/vs-tries-to-code/type-o.git
   cd shell-game
   ```

2. Run the setup script:

   ```bash
   bash setup.sh
   ```

3. **Chant the password three times.**

   The word lists are locked away so nobody can peek at them and spoil the fun. There is one lock for each difficulty level (Easy, Medium and Hard), so the script will ask for the password **three times**. Type the same password each time, and the key will unlock.

   Don't have the password? Contact **[vstempmail.05@gmail.com]** to get it.

4. Start the game:

   ```bash
   ./game.sh
   ```

## Difficulty Levels

| Level  | Lives | Time per word |
|--------|-------|---------------|
| Easy   | 5     | 7 seconds     |
| Medium | 3     | 5 seconds     |
| Hard   | 2     | 3 seconds     |

## Troubleshooting

**A level shows garbled text instead of words**
One of your three password attempts was typed wrong. Delete the generated word files and run setup again, typing carefully:

```bash
rm -i *.txt
bash setup.sh
```

**Setup says "Setup already done"**
The word files already exist. To start fresh, run the same commands as above.
