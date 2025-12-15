#!/bin/bash
#

# (unsupported filetype)
# /etc/apt/trusted.gpg.d/postgresql.gpg is ASCII armored but Ubuntu 24.04 expects binary GPG format.

# Manual cleanup + fix:
# bash
# 1. Remove broken key files
sudo rm -f /etc/apt/trusted.gpg.d/postgresql*
sudo rm -f /usr/share/keyrings/postgresql*
sudo rm -f /usr/share/postgresql-common/pgdg/*

# 2. Remove repo files
sudo rm -f /etc/apt/sources.list.d/postgresql*
sudo rm -f /etc/apt/sources.list.d/pgdg*

# 3. Clean cache
sudo apt clean
sudo apt update

# Proper key installation (binary format):
# bash
# Download ASC (armored)
curl -o /tmp/postgresql.asc https://www.postgresql.org/media/keys/ACCC4CF8.asc

# Convert to binary GPG
sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/postgresql.gpg /tmp/postgresql.asc

# Clean temp
rm /tmp/postgresql.asc

# Add repo:
# bash
echo "deb [signed-by=/etc/apt/trusted.gpg.d/postgresql.gpg] https://apt.postgresql.org/pub/repos/apt noble-pgdg main" | sudo tee /etc/apt/sources.list.d/pgdg.list
sudo apt update
