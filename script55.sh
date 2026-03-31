#!/bin/bash
# Script 5: Open Source Manifesto Generator

echo "Answer three questions to generate your manifesto."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date '+%d %B %Y')
USER=$(whoami)
OUTPUT="manifesto_${USER}.txt"

echo ""
echo "Generating your personalized manifesto..."
echo "----------------------------------------"
# --- Compose paragraph ---
echo "Open Source Manifesto - $DATE" > "$OUTPUT"
echo "----------------------------------------" >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "I am $USER, a believer in the power of open knowledge and collaboration." >> "$OUTPUT"
echo "Every day, I rely on tools like $TOOL, which represent the spirit of community-driven innovation." >> "$OUTPUT"
echo "To me, freedom means '$FREEDOM' — the ability to create, modify, and share without limitations." >> "$OUTPUT"
echo "I aspire to build and freely share $BUILD, contributing back to the global ecosystem of creators." >> "$OUTPUT"
echo "Through open source, I stand for transparency, learning, and collective progress." >> "$OUTPUT"

echo "" >> "$OUTPUT"
echo "----------------------------------------" >> "$OUTPUT"
echo "Generated on $DATE by $USER" >> "$OUTPUT"
# --- Alias concept (demonstration) ---
# You can create an alias for this script like:
# alias manifesto="bash ~/script5.sh"
# Then simply type 'manifesto' in terminal to run it!

echo ""
echo "Manifesto saved to $OUTPUT"
echo "----------------------------------------"

# Display the file
cat "$OUTPUT"
