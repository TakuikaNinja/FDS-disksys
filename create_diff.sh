#!/usr/bin/env sh
da65 -i disksys_01.cfg -o disksys_01.s disksys_01.rom && \
da65 -i disksys.cfg -o disksys_01A.s disksys_01A.rom && \
da65 -i disksys.cfg -o disksys_02.s disksys_02.rom

if [ $? -eq 0 ]
then
	diff disksys_01.s disksys_01A.s > disksys_01A.diff
	diff disksys_01A.s disksys_02.s > disksys_02.diff
fi
