#!/bin/bash
if [[ -f $1 ]]; then
    echo "$1 is a file"
    filename=$(basename -- "$1")
    extension="${filename##*.}"
    if [[ $extension == *"blend"* ]]; then
      exec ~/.local/share/blender/blender "$@"
    else
      exec ~/.local/share/blender/blender --python ~/.local/bin/blender_2.8_import_3dobjects.py -- "$1"
    fi
else
    exec ~/.local/share/blender/blender "$@"
fi
