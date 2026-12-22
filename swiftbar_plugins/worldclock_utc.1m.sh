#!/bin/bash
zone="America/New_York"
echo "Eastern $(TZ=$zone date +'%H:%M')"
