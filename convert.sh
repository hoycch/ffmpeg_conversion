#!/usr/bin/bash



# Loop through all .mov files in the current directory
# Create output directory if it doesn't exist
mkdir -p mp3

# Loop through all .wav files in the current directory
for file in *.wav; do
    # Check if any .wav files exist
    if [ -f "$file" ]; then
        # Get the filename without the extension
        filename=$(basename "$file" .wav)
        # Convert to MP3 and save in mp3 folder
        ffmpeg -i "$file" -c:a mp3 -b:a 192k "mp3/${filename}.mp3"
        echo "Converted $file to mp3/${filename}.mp3"
    else
        echo "No .wav files found in the current directory."
        exit 0
    fi
done

echo "Conversion complete!"