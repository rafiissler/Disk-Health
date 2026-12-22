#!/bin/bash
echo "Disk report"
date
df -h
df -h | awk 'NR>1 && $5+0 > 80 {print "WARNING: " $6 " is " $5 " full"}'
