#!/bin/sh
# Writes bucket/git-canopy.json for the latest canopy release.
set -eu
repo=nanjarapalli/gitcanopy
tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p')
sums=$(curl -fsSL "https://github.com/$repo/releases/download/$tag/SHA256SUMS")
sha() { echo "$sums" | awk -v f="git-canopy-$1" '$2 == f { print $1 }'; }
url="https://github.com/$repo/releases/download/$tag/git-canopy"
cat >bucket/git-canopy.json <<JSON
{
    "version": "${tag#v}",
    "description": "Git history, branches and changes in your browser",
    "homepage": "https://nanjarapalli.github.io/gitcanopy/",
    "license": "Apache-2.0",
    "suggest": {
        "Git": "git"
    },
    "architecture": {
        "64bit": {
            "url": "$url-windows-amd64.exe#/git-canopy.exe",
            "hash": "$(sha windows-amd64.exe)"
        },
        "arm64": {
            "url": "$url-windows-arm64.exe#/git-canopy.exe",
            "hash": "$(sha windows-arm64.exe)"
        }
    },
    "bin": "git-canopy.exe",
    "shortcuts": [
        [
            "git-canopy.exe",
            "canopy"
        ]
    ]
}
JSON
echo "git-canopy ${tag#v}"
