#!/bin/bash
for i in {1..50}; do
(
	echo -n "Start-$i " >> shared.txt
	sleep 0.01
	echo "End-$i" >> shared.txt
) &
done

wait
