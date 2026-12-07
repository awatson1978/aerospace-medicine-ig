#!/bin/bash
publisher_jar=publisher.jar
input_cache_path=./input-cache/
echo Checking internet connection...
curl -sSf tx.fhir.org > /dev/null

if [ $? -eq 0 ]; then
	echo "Online"
	txoption=""
else
	echo "Offline"
	txoption="-tx n/a"
fi

echo "$txoption"

export JAVA_TOOL_OPTIONS="$JAVA_TOOL_OPTIONS -Dfile.encoding=UTF-8"

sync_output_to_docs() {
	if [ -d "./output" ]; then
		echo "Moving build output to ./docs..."
		tmp_pkg=""
		if [ -f "./docs/package-list.json" ] && [ ! -f "./output/package-list.json" ]; then
			tmp_pkg=$(mktemp)
			cp "./docs/package-list.json" "$tmp_pkg"
		fi
		rm -rf ./docs
		mv ./output ./docs
		if [ -n "$tmp_pkg" ]; then
			mv "$tmp_pkg" "./docs/package-list.json"
		fi
		touch ./docs/.nojekyll
		echo "Build output moved to ./docs."
	fi
}

publisher=$input_cache_path/$publisher_jar
if test -f "$publisher"; then
	java -jar $publisher -ig . $txoption $* && sync_output_to_docs

else
	publisher=../$publisher_jar
	if test -f "$publisher"; then
		java -jar $publisher -ig . $txoption $* && sync_output_to_docs
	else
		echo IG Publisher NOT FOUND in input-cache or parent folder.  Please run _updatePublisher.  Aborting...
	fi
fi
