#!/bin/bash
# Shared script extraction for log viewer rendering and XSS checks.

extract_log_viewer_script() {
    local log_viewer="${BASH_SOURCE[0]%/*}/../docs/log-viewer.html"
    sed -n '/<script>/,/<\/script>/p' "$log_viewer" | sed '1d;$d'
}

# Read assertions from stdin and run them beside the page's real inline script.
run_log_viewer_classification_test() {
    {
        cat <<'JS'
// No file parameter: initialise the page without fetching a log.
globalThis.window = { location: { search: "" } };
globalThis.document = { getElementById: () => ({ innerHTML: "" }) };
JS
        extract_log_viewer_script
        cat <<'JS'
function renderedLineClass(line) {
    const html = processLogContent(line);
    const tag = /^<div\b[^>]*>/.exec(html);
    if (!tag) throw new Error("Expected a rendered log line, got: " + html);
    const classes = /\bclass="([^"]*)"/.exec(tag[0]);
    return classes ? classes[1] : "";
}
JS
        cat
    } | "$RUN_JS" -
}
