#!/bin/bash
# Runs StaxRip on Xvfb with the PowerShell scripts of a suite: staxrip.sh <inventory|options|frames|pipelines>
# staxrip.sh script <file> [<arg>...] runs another script, with the media in /tmp/media, to debug a test
SUITE=$1
. /t/common.sh
export HOME=/tmp/home DISPLAY=:99 STAXRIP_SETTINGS=/tmp/home/settings NO_AT_BRIDGE=1
mkdir -p $HOME
Xvfb :99 -screen 0 1600x1000x24 -nolisten tcp > /tmp/xvfb.log 2>&1 &
# GTK can't start before the display accepts connections
for i in $(seq 1 100); do
    xdotool getdisplaygeometry > /dev/null 2>&1 && break
    sleep 0.1
done

screenshot() {
    xwd -root -display :99 -silent > "/tmp/$1.xwd" 2> /dev/null && $FF -loglevel error -y -i "/tmp/$1.xwd" "/work/out/$1.png"
}

# a start that doesn't reach the script is tried once more
for attempt in 1 2; do
    first_start && break
    screenshot start-$attempt
    echo "StaxRip didn't start, see /work/out/start-$attempt.png" >&2
    tail -20 /tmp/staxrip.out >&2
    [ $attempt = 2 ] && exit 1
done

case $SUITE in
    script)
        cp -r $MEDIA /tmp/media
        shift
        staxrip 900 "$@"
        echo "StaxRip ended with $?" ;;
    inventory)
        staxrip 300 /t/inventory.ps1 /work/inventory.json || { tail -20 /tmp/staxrip.out >&2; exit 1; } ;;
    options)
        : > /work/results/options.tsv
        staxrip 900 /t/options.ps1 /work/results/options.tsv || result fail "options suite" "StaxRip didn't finish" ;;
    frames)
        : > /work/results/frames.tsv
        # the media with the index files StaxRip writes next to them stay, to render scripts again
        rm -rf /work/frames /work/frames-media
        mkdir -p /work/frames
        cp -r $MEDIA /work/frames-media
        # a new process for every source, a project keeps the temp folder and its index files
        for run in "AviSynth frames8.mkv" "AviSynth frames10.mkv" "VapourSynth frames8.mkv" "VapourSynth frames10.mkv"; do
            set -- $run
            staxrip 900 /t/frames.ps1 /work/frames /work/frames-media "$1" "$2" ||
                result fail "frames $1 $2" "StaxRip didn't write the scripts of the filter profiles"
        done
        bash /t/frames.sh /work/frames ;;
    pipelines)
        for spec in /work/specs/*.json; do
            name=$(basename "$spec" .json)
            seconds=$(grep -o '"timeout": *[0-9]*' "$spec" | grep -o '[0-9]*$')
            runs=$(grep -o '"runs": *[0-9]*' "$spec" | grep -o '[0-9]*$')
            # StaxRip writes the temp folder next to the source, the media mount is read-only
            rm -rf /tmp/media "$STAXRIP_SETTINGS/Log Files"
            cp -r $MEDIA /tmp/media
            echo "-- $name"

            for run in $(seq "${runs:-1}"); do
                # only the temp folder of the run before stays
                [ $run = 1 ] || rm -f "$(sed -n 's/^TARGET: //p' "/work/out/$name.result")" "/work/out/$name.result"
                staxrip $((${seconds:-600} + 60)) /t/driver.ps1 "$spec" "/work/out/$name.result"
                code=$?
                grep -q '^FINISHED: True' "/work/out/$name.result" 2> /dev/null || break
            done

            if [ $code != 0 ]; then
                screenshot "$name"
                # timeout returns 124, or 137 when it had to kill StaxRip
                if [ $code = 124 ] || [ $code = 137 ]; then
                    echo "TIMEOUT" >> "/work/out/$name.result"
                else
                    echo "EXIT: $code" >> "/work/out/$name.result"
                fi
            fi

            # StaxRip archives the log and deletes the temp folder of a finished job
            for log in /tmp/media/*_temp/*_staxrip.log "$STAXRIP_SETTINGS/Log Files"/*.log; do
                [ -f "$log" ] && cp "$log" "/work/out/$name.log"
            done
            target=$(sed -n 's/^TARGET: //p' "/work/out/$name.result" 2> /dev/null | tail -1)

            if [ -n "$target" ] && [ -f "$target" ]; then
                $FFPROBE -v error -show_format -show_streams -show_chapters -count_frames -of json "$target" \
                    > "/work/out/$name.probe.json" 2> "/work/out/$name.probe.err"
                rm -f "$target"
            # the image sequences of the ffmpeg Image profiles are named <target>_000001.png and so on
            elif [ -n "$target" ] && [ -f "${target%.*}_000001.${target##*.}" ]; then
                $FFPROBE -v error -f image2 -i "${target%.*}_%06d.${target##*.}" -show_format -show_streams \
                    -count_frames -of json > "/work/out/$name.probe.json" 2> "/work/out/$name.probe.err"
                rm -f "${target%.*}"_[0-9][0-9][0-9][0-9][0-9][0-9]."${target##*.}"
            fi
        done ;;
esac

cp /tmp/staxrip.out "/work/out/staxrip-$SUITE.out" 2> /dev/null
