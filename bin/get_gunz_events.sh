echo EVENT-DIR: https://www.goettinger-umweltzentrum.de/events/liste/

ICALDIR="/tmp/GUNZ-icals"
if [[ ! -d ${ICALDIR} ]]; then
    mkdir ${ICALDIR}
else
    rm -rf ${ICALDIR}/*
fi
IN=""
while [[ ${IN} != 'Quit' && ${IN} != 'Q' ]]; do
  echo ${IN}
  echo -n 'nächster Event-Hinweis (falls Ende? [Quit]): '
  read IN
  OUTNAME=`echo ${IN} | rev | cut -f 2 -d "/" |rev`.ical
  echo ${OUTNAME}
  wget ${IN}\?ical\=1 -O ${ICALDIR}/${OUTNAME}
done 
