#!/bin/bash
rm -f counter.txt lockfile
echo 0 > counter.txt

for i in {1..100}; do
(
	flock -x 200
	val=$(cat counter.txt)
	val=$((val + 1))
	echo $val > counter.txt
) 	200>lockfile &
done

wait
cat counter.txt
