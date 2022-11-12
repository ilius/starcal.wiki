#!/bin/bash

OPTS="-filter_complex fps=60,paletteuse"

for IN_FILE in *.webm ; do
	OUT_FILE="${IN_FILE%.*}.gif"
	[ -f "$OUT_FILE" ] && continue
	# ffmpeg -y -i $IN_FILE $OPTS $OUT_FILE
	ffmpeg -y -i $IN_FILE -i "${IN_FILE%.*}.png" $OPTS "$OUT_FILE"
done

# Why the color of .gif file is bad after conversion?
# It looks fine when "peek" does it.
# Maybe it needs the png file that peek gives as the second input file!!

# With peek, sometimes the ffmpeg sleeps! ps command shows state "Sl+"
# "S" means: interruptible sleep (waiting for an event to complete)


