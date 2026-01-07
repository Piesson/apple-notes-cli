#!/bin/bash
# styling.sh - HTML styling utilities for Apple Notes CLI

# Build inline CSS style string
build_style() {
    local style=""
    local color="$1"
    local size="$2"
    local highlight="$3"
    local bold="$4"
    local italic="$5"
    local underline="$6"
    local strike="$7"

    if [[ -n "$color" ]]; then
        style+="color:$color;"
    fi

    if [[ -n "$size" ]]; then
        style+="font-size:$size;"
    fi

    if [[ -n "$highlight" ]]; then
        style+="background-color:$highlight;"
    fi

    if [[ "$bold" == "true" ]]; then
        style+="font-weight:bold;"
    fi

    if [[ "$italic" == "true" ]]; then
        style+="font-style:italic;"
    fi

    if [[ "$underline" == "true" ]]; then
        style+="text-decoration:underline;"
    fi

    if [[ "$strike" == "true" ]]; then
        style+="text-decoration:line-through;"
    fi

    echo "$style"
}

# Wrap text with HTML tags based on options
wrap_with_style() {
    local text="$1"
    local bold="$2"
    local italic="$3"
    local underline="$4"
    local strike="$5"
    local color="$6"
    local size="$7"
    local highlight="$8"

    local result="$text"

    # Build style attribute
    local style=""
    if [[ -n "$color" ]]; then
        style+="color:$color;"
    fi
    if [[ -n "$size" ]]; then
        style+="font-size:$size;"
    fi
    if [[ -n "$highlight" ]]; then
        style+="background-color:$highlight;"
    fi

    # Wrap with span if we have inline styles
    if [[ -n "$style" ]]; then
        result="<span style=\"$style\">$result</span>"
    fi

    # Apply text formatting tags
    if [[ "$bold" == "true" ]]; then
        result="<b>$result</b>"
    fi

    if [[ "$italic" == "true" ]]; then
        result="<i>$result</i>"
    fi

    if [[ "$underline" == "true" ]]; then
        result="<u>$result</u>"
    fi

    if [[ "$strike" == "true" ]]; then
        result="<s>$result</s>"
    fi

    echo "$result"
}

# Convert plain text to HTML paragraph
text_to_html() {
    local text="$1"
    # Convert newlines to <br> tags
    text="${text//$'\n'/<br>}"
    echo "<div>$text</div>"
}

# Create a styled paragraph
create_styled_paragraph() {
    local text="$1"
    shift

    local bold="false"
    local italic="false"
    local underline="false"
    local strike="false"
    local color=""
    local size=""
    local highlight=""

    # Parse options
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --bold) bold="true" ;;
            --italic) italic="true" ;;
            --underline) underline="true" ;;
            --strike) strike="true" ;;
            --color=*) color="${1#*=}" ;;
            --size=*) size="${1#*=}" ;;
            --highlight=*) highlight="${1#*=}" ;;
        esac
        shift
    done

    local styled_text
    styled_text=$(wrap_with_style "$text" "$bold" "$italic" "$underline" "$strike" "$color" "$size" "$highlight")

    echo "<div>$styled_text</div>"
}

# Predefined color names to hex (for better compatibility)
normalize_color() {
    local color="$1"
    case "$color" in
        red) echo "#FF0000" ;;
        green) echo "#00FF00" ;;
        blue) echo "#0000FF" ;;
        yellow) echo "#FFFF00" ;;
        orange) echo "#FFA500" ;;
        purple) echo "#800080" ;;
        pink) echo "#FFC0CB" ;;
        black) echo "#000000" ;;
        white) echo "#FFFFFF" ;;
        gray|grey) echo "#808080" ;;
        *) echo "$color" ;;  # Return as-is if hex or other
    esac
}

# Create a checklist item
create_checklist_item() {
    local text="$1"
    local checked="${2:-false}"

    if [[ "$checked" == "true" ]]; then
        echo "<div>- [x] $text</div>"
    else
        echo "<div>- [ ] $text</div>"
    fi
}

# Create a heading
create_heading() {
    local text="$1"
    local level="${2:-1}"

    case "$level" in
        1) echo "<h1>$text</h1>" ;;
        2) echo "<h2>$text</h2>" ;;
        3) echo "<h3>$text</h3>" ;;
        *) echo "<h1>$text</h1>" ;;
    esac
}

# Create a bullet list
create_bullet_list() {
    local items=("$@")
    local html="<ul>"

    for item in "${items[@]}"; do
        html+="<li>$item</li>"
    done

    html+="</ul>"
    echo "$html"
}

# Create a numbered list
create_numbered_list() {
    local items=("$@")
    local html="<ol>"

    for item in "${items[@]}"; do
        html+="<li>$item</li>"
    done

    html+="</ol>"
    echo "$html"
}
