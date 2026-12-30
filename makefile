all: README.md

README.md: guessinggame.sh
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "## Date and time" >> README.md
	echo "$$(date)" >> README.md
	echo "" >> README.md
	echo "## Lines of code in guessinggame.sh" >> README.md
	echo "$$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm README.md
