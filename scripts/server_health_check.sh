#!/bin/bash

echo "Checking server status..."

uptime
echo ""

echo "Memory usage:"
free -h
echo ""

echo "Open ports:"
ss -tulnp
echo ""

echo "Network connections:"
ss -s
