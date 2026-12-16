#!/bin/bash

kubectl create namespace team-a
which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
