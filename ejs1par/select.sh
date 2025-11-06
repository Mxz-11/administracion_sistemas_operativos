#!/bin/bash

select day in Monday Tuesday Wednesday Thursday Friday Saturday Sunday
do 
    echo "Today is: $day ($REPLY)"
done