// Issue #221: published health logs older than seven days must never be shown.
// Twin of GRQ_LOG_RETENTION_SECS in helpers/log-retention.sh; keep the two in step.
//
// Classic script (no ES module syntax) so the log viewer can load it with a
// plain <script> tag. Also loadable from Node/Deno through `module.exports`.
(function (root) {
    const LOG_RETENTION_SECONDS = 7 * 24 * 60 * 60;

    // Per-host logs written by run.sh start with exactly one header line:
    // [grq-log source_ts=<epoch> source_utc=<YYYY-MM-DDTHH:MM:SSZ> source=<name>]
    const HEADER_RE = /^\[grq-log source_ts=(\d{1,12})[\] ]/;

    // Task failure logs are named by their UTC write time: YYYYMMDD-HHMMSS[-N].log
    const FILENAME_RE = /(?:^|\/)(\d{4})(\d{2})(\d{2})-(\d{2})(\d{2})(\d{2})(?:-\d+)?\.log$/;

    // Epoch seconds from the header line, or null. Only the first line counts.
    function headerTimestamp(text) {
        const firstLine = String(text).split('\n', 1)[0];
        const match = HEADER_RE.exec(firstLine);
        return match ? Number(match[1]) : null;
    }

    // Epoch seconds from the UTC write time in the filename, or null.
    // Components must round-trip through Date.UTC, so 20230229 and 20261301 are rejected.
    function failureLogTimestamp(path) {
        const match = FILENAME_RE.exec(String(path));
        if (!match) {
            return null;
        }
        const year = Number(match[1]);
        const month = Number(match[2]);
        const day = Number(match[3]);
        const hour = Number(match[4]);
        const minute = Number(match[5]);
        const second = Number(match[6]);
        if (hour > 23 || minute > 59 || second > 59) {
            return null;
        }
        const ms = Date.UTC(year, month - 1, day, hour, minute, second);
        const date = new Date(ms);
        if (date.getUTCFullYear() !== year ||
            date.getUTCMonth() !== month - 1 ||
            date.getUTCDate() !== day) {
            return null;
        }
        return ms / 1000;
    }

    // Expired when strictly older than the retention window; an age of exactly
    // LOG_RETENTION_SECONDS is still kept.
    function isExpired(ts, nowSecs) {
        return nowSecs - ts > LOG_RETENTION_SECONDS;
    }

    // Header wins over filename. A log with no known write time is never expired.
    // The body has the header line removed when there was one.
    function assessLog(path, text, nowSecs) {
        const str = String(text);
        const fromHeader = headerTimestamp(str);
        const fromFilename = fromHeader === null ? failureLogTimestamp(path) : null;

        let ts = null;
        let source = null;
        if (fromHeader !== null) {
            ts = fromHeader;
            source = 'header';
        } else if (fromFilename !== null) {
            ts = fromFilename;
            source = 'filename';
        }

        const expired = ts !== null && isExpired(ts, nowSecs);

        let body = text;
        if (fromHeader !== null) {
            const newline = str.indexOf('\n');
            body = newline === -1 ? '' : str.slice(newline + 1);
        }

        return { ts, source, expired, body };
    }

    const api = {
        LOG_RETENTION_SECONDS,
        headerTimestamp,
        failureLogTimestamp,
        isExpired,
        assessLog,
    };

    root.GrqLogRetention = api;
    if (typeof module !== 'undefined' && module) {
        module.exports = api;
    }
})(typeof globalThis !== 'undefined' ? globalThis : this);
