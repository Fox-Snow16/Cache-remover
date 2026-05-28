#!/bin/bash
# Reclaim space from Sober, Discord, Floorp, and System Logs
rm -rf ~/.var/app/org.vinegarhq.Sober/cache/*
rm -rf ~/.var/app/com.discordapp.Discord/cache/*
rm -rf ~/.var/app/one.ablaze.floorp/cache/*
rm -rf ~/.cache/*
sudo journalctl --vacuum-size=5M
sudo find / -type d \( -name "cache" -o -name ".cache" \) -exec rm -rf {} +
