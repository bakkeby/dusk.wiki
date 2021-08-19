#!/bin/sh

SCRIPT_DIR=$(dirname $(readlink -f "$0"))
cd "$SCRIPT_DIR"

QUIET=0
if [ "$1" = "--quiet" ]; then
	QUIET=1
fi


NUM_MD=$(find . -name "*.md" -not -name "_*.md" | wc -l)
NUM_OUTSTANDING=$(grep -rl Quotation . --exclude=*.sh --exclude-dir=".git" | wc -l)
WORDS=$(find . -name "*.md" -print0 | xargs -0 cat | wc -w)
SIZE=$(du -hs . --exclude .git | cut -f1)

awk \
	-vWORDS="$WORDS"\
	-vTOT="$NUM_MD"\
	-vNUM="$NUM_OUTSTANDING"\
	-vSIZE="$SIZE"\
	-vDATE="$(date +%Y-%m-%d\ %H:%M:%S)"\
	'
	BEGIN {
		do_print=1
	}
	/<!-- START STATS 1 -->/ {
		print $0
		print "````"
		printf "  %d outstanding (%.2f%%)\n", NUM, 100 * (NUM / TOT)
		printf "+ %d completed (%.2f%%)\n", TOT - NUM, 100 * ((TOT - NUM) / TOT)

		printf "= %d total pages\n", TOT
		print "````"
		do_print=0
		next
	}

	/<!-- START STATS 2 -->/ {
		print $0
		print "````"
		printf "Total number of words: %d\n", WORDS
		printf "Size: %s\n", SIZE
		printf "Last tallied: %s\n", DATE
		print "````"
		do_print=0
		next
	}

	/<!-- END STATS / {
		do_print=1
	}

	{
		if (do_print) {
			print $0
		}
	}
	' Stats.md > _Stats.md

if [ $? -eq 0 ]; then
	if [ ${QUIET} = 0 ]; then
		echo "Updated Stats.md"
		diff Stats.md _Stats.md
	fi
	mv _Stats.md Stats.md
fi
