#!/usr/bin/env bash

git status

read -r -p "Ar atnaujinti GITHUB? (taip/ne)" atsakymas

case "$atsakymas" in
	Taip|taip|t|T)
		read -r -p  "Irasyk commit zinute: " commit
		if  [[ -z "$commit" ]]; then
	   		echo "Neirasytas commit. Viso!"
	   		exit 1
		fi
			git add .
			git commit -m "$commit"
			git push
		;;
	Ne|ne|n|N)
		exit 1
		;;
	*)
		echo "neupratau atsakymo Viso gero!"
esac
