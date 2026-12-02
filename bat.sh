#! /bin/bash

PATH=/usr/local/sbin:/usr/bin:/bin
BATDIR=/sys/class/power_supply/BAT0
test -d $BATDIR || exit 0
CAP=$(cat $BATDIR/capacity)
STATUS=$(cat $BATDIR/status)

echo "$(date +%Y%m%d_%H%M%S) $CAP $STATUS" | sudo tee -a /var/log/bat.log
case $CAP in
1?)
	echo $STATUS | grep -q "^Discharging$" && sudo hib
	;;
8?)
	echo $STATUS | grep -q "^Charging$" #&& chvt 5
	;;
*)
	date
	echo "${CAP}%"
	;;
esac
