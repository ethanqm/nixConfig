#!/usr/bin/env sh

home-manager switch --extra-experimental-features 'nix-command flakes' --flake .
