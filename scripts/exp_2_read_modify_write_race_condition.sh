#!/bin/bash
rm -f counter.txt
echo 0 > counter.txt

for i in {1..100}; do
(
	val=$(cat counter.txt)
	val=$((val + 1))
	echo $val > counter.txt
) &
done

wait
cat counter.txt
