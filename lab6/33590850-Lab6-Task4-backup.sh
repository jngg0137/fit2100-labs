#!/bin/bash
folder=$1

# Create archive of folder
tar -czf $HOME/fit2100/backups/backup_$(date +%F).tar.gz $folder/

#Add SHA256 checksum generation
sha256sum $HOME/fit2100/backups/backup_*.tar.gz >> backup_log.txt
