echo "Deleting old node binaries and version info."
rm -f assets/node/moonblokz_node_*
rm assets/node/version.json
echo "Copying new node binaries and version info."
cp ../moonblokz/crates/moonblokz-radio-lib/examples/moonblokz-radio-embedded-test/versioninfo/node/moonblokz_node_* assets/node/
cp ../moonblokz/crates/moonblokz-radio-lib/examples/moonblokz-radio-embedded-test/versioninfo/node/version.json assets/node/
# Verify version.json exists
if [ ! -f "assets/node/version.json" ]; then
    echo "Error: version.json not found in assets/node. Skipping deployment."
    exit 1
fi

# Count moonblokz_node_* files
node_count=$(ls assets/node/moonblokz_node_* 2>/dev/null | wc -l | tr -d ' ')

if [ "$node_count" -ne 1 ]; then
    echo "Error: Expected exactly 1 moonblokz_node_* file, but found $node_count. Skipping deployment."
    exit 1
fi

echo "Deploying updated probe assets to Cloud."
spin cloud deploy