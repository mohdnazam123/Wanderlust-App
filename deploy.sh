#!/bin/bash

#Simple Deployment 
echo "pulling lastest code..."
git pull origin main
echo "Installing dependencies..."
npm install
echo "Restarting server..."
pm2  restart app
echo "Done!"