echo "Deleting old probe binaries and version info."
rm -f assets/probe/moonblokz_probe_*
rm assets/probe/version.json
echo "Copying new probe binaries and version info."
cp ../moonblokz-probe/versioninfo/probe/moonblokz_probe_* assets/probe/
cp ../moonblokz-probe/versioninfo/probe/version.json assets/probe/

# Verify version.json exists
if [ ! -f "assets/probe/version.json" ]; then
    echo "Error: version.json not found in assets/probe. Skipping deployment."
    exit 1
fi

# Count moonblokz_probe_* files
probe_count=$(ls assets/probe/moonblokz_probe_* 2>/dev/null | wc -l | tr -d ' ')

if [ "$probe_count" -ne 1 ]; then
    echo "Error: Expected exactly 1 moonblokz_probe_* file, but found $probe_count. Skipping deployment."
    exit 1
fi

echo "Deploying updated probe assets to Cloud."
spin cloud deploy