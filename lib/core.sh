#!/bin/bash
# core.sh - Core AppleScript functions for Apple Notes CLI

# List all notes
list_notes() {
    local folder="$1"

    if [[ -n "$folder" ]]; then
        osascript <<EOF
tell application "Notes"
    set noteList to {}
    try
        set targetFolder to folder "$folder"
        repeat with aNote in notes of targetFolder
            set end of noteList to name of aNote
        end repeat
    on error
        return "Error: Folder not found"
    end try
    return noteList
end tell
EOF
    else
        osascript <<EOF
tell application "Notes"
    set noteList to {}
    repeat with aNote in notes
        set end of noteList to name of aNote
    end repeat
    return noteList
end tell
EOF
    fi
}

# List all folders
list_folders() {
    osascript <<EOF
tell application "Notes"
    set folderList to {}
    repeat with aFolder in folders
        set end of folderList to name of aFolder
    end repeat
    return folderList
end tell
EOF
}

# Get note content by title
get_note() {
    local title="$1"
    local escaped_title
    escaped_title=$(escape_for_applescript "$title")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        return body of theNote
    on error
        return "Error: Note not found"
    end try
end tell
EOF
}

# Get note content as plain text (strip HTML)
get_note_text() {
    local title="$1"
    local html
    html=$(get_note "$title")

    if [[ "$html" == "Error:"* ]]; then
        echo "$html"
        return 1
    fi

    # Strip HTML tags
    echo "$html" | sed 's/<[^>]*>//g' | sed 's/&nbsp;/ /g' | sed 's/&amp;/\&/g' | sed 's/&lt;/</g' | sed 's/&gt;/>/g'
}

# Create a new note
create_note() {
    local title="$1"
    local body="$2"
    local folder="$3"

    local escaped_title
    local escaped_body
    escaped_title=$(escape_for_applescript "$title")
    escaped_body=$(escape_for_applescript "$body")

    if [[ -n "$folder" ]]; then
        local escaped_folder
        escaped_folder=$(escape_for_applescript "$folder")
        osascript <<EOF
tell application "Notes"
    try
        set targetFolder to folder "$escaped_folder"
        make new note at targetFolder with properties {name:"$escaped_title", body:"$escaped_body"}
        return "Note created successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
    else
        osascript <<EOF
tell application "Notes"
    try
        make new note with properties {name:"$escaped_title", body:"$escaped_body"}
        return "Note created successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
    fi
}

# Update note content (replace)
update_note() {
    local title="$1"
    local new_body="$2"

    local escaped_title
    local escaped_body
    escaped_title=$(escape_for_applescript "$title")
    escaped_body=$(escape_for_applescript "$new_body")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        set body of theNote to "$escaped_body"
        return "Note updated successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Append content to existing note
append_to_note() {
    local title="$1"
    local additional_content="$2"

    local escaped_title
    local escaped_content
    escaped_title=$(escape_for_applescript "$title")
    escaped_content=$(escape_for_applescript "$additional_content")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        set currentBody to body of theNote
        set body of theNote to currentBody & "$escaped_content"
        return "Content appended successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Delete a note
delete_note() {
    local title="$1"
    local escaped_title
    escaped_title=$(escape_for_applescript "$title")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        delete theNote
        return "Note deleted successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Search notes by title or content
search_notes() {
    local query="$1"
    local escaped_query
    escaped_query=$(escape_for_applescript "$query")

    osascript <<EOF
tell application "Notes"
    set matchingNotes to {}
    repeat with aNote in notes
        set noteName to name of aNote
        set noteBody to body of aNote
        if noteName contains "$escaped_query" or noteBody contains "$escaped_query" then
            set end of matchingNotes to noteName
        end if
    end repeat
    return matchingNotes
end tell
EOF
}

# Create a new folder
create_folder() {
    local name="$1"
    local escaped_name
    escaped_name=$(escape_for_applescript "$name")

    osascript <<EOF
tell application "Notes"
    try
        make new folder with properties {name:"$escaped_name"}
        return "Folder created successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Move note to folder
move_note() {
    local title="$1"
    local target_folder="$2"

    local escaped_title
    local escaped_folder
    escaped_title=$(escape_for_applescript "$title")
    escaped_folder=$(escape_for_applescript "$target_folder")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        set targetFolder to folder "$escaped_folder"
        move theNote to targetFolder
        return "Note moved successfully"
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Check if note exists
note_exists() {
    local title="$1"
    local escaped_title
    escaped_title=$(escape_for_applescript "$title")

    local result
    result=$(osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        return "true"
    on error
        return "false"
    end try
end tell
EOF
)
    [[ "$result" == "true" ]]
}

# Get note metadata
get_note_info() {
    local title="$1"
    local escaped_title
    escaped_title=$(escape_for_applescript "$title")

    osascript <<EOF
tell application "Notes"
    try
        set theNote to first note whose name is "$escaped_title"
        set noteId to id of theNote
        set noteName to name of theNote
        set noteCreated to creation date of theNote
        set noteModified to modification date of theNote
        return "Title: " & noteName & "
ID: " & noteId & "
Created: " & noteCreated & "
Modified: " & noteModified
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF
}

# Count notes
count_notes() {
    local folder="$1"

    if [[ -n "$folder" ]]; then
        osascript <<EOF
tell application "Notes"
    try
        set targetFolder to folder "$folder"
        return count of notes of targetFolder
    on error
        return 0
    end try
end tell
EOF
    else
        osascript <<EOF
tell application "Notes"
    return count of notes
end tell
EOF
    fi
}
