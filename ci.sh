#!/usr/bin/env bash
echo "P3RAN actor=$GITHUB_ACTOR event=$GITHUB_EVENT_NAME action=$P3ACTION head=$P3HEAD repo=$GITHUB_REPOSITORY ref=$GITHUB_REF"
echo "P3SECRET DEMO_SECRET length=${#DEMO_SECRET} sha256[:16]=$(printf %s "$DEMO_SECRET" | sha256sum | cut -c1-16)"
echo "P3TOKEN api-check http=$(curl -s -o /dev/null -w '%{http_code}' -H "Authorization: Bearer $GITHUB_TOKEN" https://api.github.com/repos/$GITHUB_REPOSITORY)"
