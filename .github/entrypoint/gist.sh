#!/usr/bin/env bash

hr='----------------------------------------------------------------------------------'

# Clean up
rm -rf ${runner_temp}/*dir
rm -rf ${runner_temp}/README.md
echo -e "\n$hr\nWiki Dir: $2\n$hr"

# Clone wiki
git clone "$1" "$runner_temp/wikidir"
mv -f "$runner_temp/wikidir/Home.md" "$runner_temp/README.md"

# Take titles from _Sidebar.md of wiki
sidebar="$runner_temp/wikidir/_Sidebar.md" && tmp="${sidebar}.tmp"
sed -e 's/0\. \[\[//g' -e 's/\]\]//g' "$sidebar" > "$tmp" && mv "$tmp" "$sidebar"
  
# Clone gist to be put later on wiki's exponentiation and identition folders
gh gist clone 0ce5848f7ad62dc46dedfaa430069857 ${runner_temp}/gistdir/identition/span1
gh gist clone b32915925d9d365e2e9351f0c4ed786e ${runner_temp}/gistdir/identition/span2
gh gist clone 88d09204b2e5986237bd66d062406fde ${runner_temp}/gistdir/identition/span3
gh gist clone 8cab5e72d52ecb338a2f2187082a1699 ${runner_temp}/gistdir/identition/span4
gh gist clone 54600a56d20163c2da8910dd804ec406 ${runner_temp}/gistdir/identition/span5
gh gist clone f1af4317b619154719546e615aaa2155 ${runner_temp}/gistdir/identition/span6
gh gist clone 6c89c3b0f109e0ead561a452720d1ebf ${runner_temp}/gistdir/identition/span7
gh gist clone f21abd90f8d471390aad23d6ecc90d6d ${runner_temp}/gistdir/identition/span8
gh gist clone 6e2fcc2138be6fb68839a3ede32f0525 ${runner_temp}/gistdir/identition/span9
gh gist clone b541275ab7deda356feef32d600e44d8 ${runner_temp}/gistdir/identition/span10
gh gist clone 80c8098f16f3e6ca06893b17a02d910e ${runner_temp}/gistdir/identition/span11
gh gist clone 4ffc4d02579d5cfd336a553c6da2f267 ${runner_temp}/gistdir/identition/span12

gh gist clone f78d4470250720fb18111165564d555f ${runner_temp}/gistdir/exponentiation/span13
gh gist clone 765ddc69e339079a5a64b56c1d46e00f ${runner_temp}/gistdir/exponentiation/span14
gh gist clone b9f901cda16e8a11dd24ee6b677ca288 ${runner_temp}/gistdir/exponentiation/span15
gh gist clone dc30497160f3389546d177da901537d9 ${runner_temp}/gistdir/exponentiation/span16
gh gist clone e84a0961dc7636c01d5953d19d65e30a ${runner_temp}/gistdir/exponentiation/span17
gh gist clone e9832026b5b78f694e4ad22c3eb6c3ef ${runner_temp}/gistdir/exponentiation/span18

# Clean up the gists collection
find ${runner_temp}/gistdir -type d -name .git -prune -exec rm -rf {} \;
find ${runner_temp}/gistdir -type f -name "README.md" -exec rm -rf {} \;

# Collect and sort all spins on gistdir
rm -rf ${runner_temp}/spin.txt && touch ${runner_temp}/spin.txt
find ${runner_temp}/gistdir -type f -name 'spin_*.txt' | sort -n -t _ -k 2  | \
  while ((i++)); IFS= read -r f; do sort.sh $f $i; done
cat ${runner_temp}/spin.txt

# Copy the gist to wiki
cp -R ${runner_temp}/gistdir/* ${runner_temp}/wikidir/
find ${runner_temp}/wikidir -iname '*.md' -print0 | sort -zn | xargs -0 -I '{}' front.sh '{}'

cp -R ${runner_temp}/wikidir/* $2/
cat ${runner_temp}/README.md > $2/README.md
