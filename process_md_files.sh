#!/bin/bash

# Script to do mass fixes for Markdown files created from Confluence export

for filename in ./*.md; do
  if [ -f "$filename" ]; then
    echo "Processing file: $filename"
    # remove all lines that begin with ::
    # sed -i.bak '/^::/d' "$filename"
    # remove the Created by line at the start
    #sed -i.bak '/^Created by/d' "$filename" 
    # remove opening [ character at the start of images
    #sed -i.bak 's/^\[\(!.*\)/\1/' "$filename"
    # remove the {.cofluence-embedded-image ... } block from after image link across multiple lines
    #perl -0777 -i.bak -pe 's/{\.confluence-embedded-image[^}]*}//gs' "$filename"
    # Remove all blocks that begin with {. and end with }
    #perl -0777 -i.bak -pe 's/{\..*?}//gs' "$filename"
    # Remove other non-useful content blocks such as {style=...}, {height=...}, and {linked-resource-id=...}
    #perl -0777 -i.bak -pe 's/{(style|height|linked-resource-id).*?}//gs' "$filename"
    # strip the final ] character after image (when preceded by ) character ) at end of lina
    #sed -i.bak 's/)\]$/)/' "$filename"
    # Strip atlassian URL
    #sed -i.bak 's|(https://www\.atlassian\.com/)||g' "$filename"
    # covert {# ... } to anchor tags that Github actually understands
    #sed -i.bak 's/{#\([^}]*\)}/<a id='\''\1'\''><\/a>/g' "$filename"
    
    ## TODO lots of links to other wiki pages are broken, making it hard to navigate from top level pages ex: For System Administrators, to children pages
   
    ## Need to clean up things that look like (Known-Issues_770048326.html) to look like (Known-Issues)
    ## This looks for any pattern _*.html and removes everything starting at the underscore. Md page names contain only dashes, not underscores
    #sed -i.bak 's/\(.*\)_.*\.html/\1/' "$filename"
    
    ## This looks for the navigation pattern that begins with 1. [IUB Libraries - AMP (Audiovisual Metadata Platform)](index.html)and removes the that first 1. in the list and re-numbers the remaining navigation items in the list
    #perl -i.bak -ne 'if (/^\s*1\.\s+\[IUB Libraries - AMP \(Audiovisual Metadata Platform\)\]\(index\.html\)/) { $in_list = 1; $i = 1; next } if ($in_list && /^\s*\d+\.\s+\[.*?\]\(.*?\)/) { s/^\s*\d+\./($i++) . "."/e } else { $in_list = 0 } print' "$filename"

    ## Clean up the page headers to remove the unnecessary labels
    #sed -i.bak 's/^\(# \)\[ IUB Libraries - AMP (Audiovisual Metadata Platform) : \(.*\)\]/\1\2/' "$filename"
    
    ## Remove the entries about last editor at the top of the page
    #sed -i.bak -E '/[on [A-Za-z]{3} [0-9]{1,2}, [0-9]{4}$/d' "$filename"
    
    ## Clean up trailing brackets around attachments
    #sed -i.bak -E '/^!\[\]\(attachments\/.*\)\]$/s/\]$//' "$filename"
    
    ## Remove lines that contain only a backslash
    #sed -i.bak -E '/^[[:space:]]*\\[[:space:]]*$/d' "$filename"
    
    ## Remove lines that contain only [ ]
    #sed -i.bak -E '/^[[:space:]]*\[[[:space:]]*\][[:space:]]*$/d' "$filename"
    
    ## Remove line containing [Atlassian] at the bottom of every page
    #sed -i.bak -E '/^\[Atlassian\]$/d' "$filename"
    
    ## Fix hard links to wiki on UITS to relative wiki links that will point to Github
    sed -i.bak -E 's|https://uisapp2\.iu\.edu/confluence-prd/display/AMP/([^)\s]+)|\1|g; s/\+/-/g' "$filename"
    
  else
    echo "No .md files found in the current directory."
  fi
done
