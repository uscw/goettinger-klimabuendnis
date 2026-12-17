PWD=`pwd`
echo $PWD
REELS=/tmp/reels/                           # Directory Where The Images Are 
rm -rf ${REELS}
mkdir ${REELS}

cp $* ${REELS}
for i in ${REELS}*.png; do
    convert $i $i.jpg
done

convert -delay 600 -loop 1 ${REELS}*.jpg ${REELS}mygif.mp4 # Loop gibt die Anzahl der Wiederholungen an, 0 für beliebig
mogrify -resize 50% ${REELS}*.jpg              # Hiermit ändern Sie die Größe der Bilder auf die gleiche Größe. 
convert -delay 300  -loop 0 ${REELS}*.jpg ${REELS}mygif.gif # Delay repräsentiert die Verzögerungszeit in centiseconds
cp ${REELS}mygif.* ${PWD}

