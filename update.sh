#!/bin/bash

echo "-- updating apt packages"
sudo apt update
sudo apt upgrade
echo "-- updating snap packages"
sudo snap refresh
echo "-- updating cargo packages"
cargo install-update -a
