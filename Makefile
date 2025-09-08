.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Generated: $(shell date '+%Y-%m-%d %H:%M:%S %z')" >> README.md
	@echo "" >> README.md
	@echo "Lines in guessinggame.sh: $(shell wc -l < guessinggame.sh)" >> README.md

clean:
	@rm -f README.md
