#!/bin/bash
# log-scan.sh: counts warnings and errors from the last hour, grouped by systemd unit. Read-only.

# Tell the reader what the (single, multi-line) pipeline below is about to show.
echo "Top sources of warnings and errors in the last hour:"
# The pipeline below reads the journal and ranks the noisiest units. Comments have to sit
# above it: a '#' inside a backslash-continued line would swallow the rest of the command.
#   journalctl ...  : last hour of entries at warning level or worse; `-o verbose` prints each
#                     field (including _SYSTEMD_UNIT=) on its own line so it can be grepped,
#                     and --no-pager keeps output plain because it goes into a pipe, not a terminal.
#   grep            : keep only the lines naming the unit that produced the message.
#   sort | uniq -c  : group identical unit lines and prefix each with its count.
#   sort -rn|head 5 : highest count first, then show only the top five units.
journalctl --since "1 hour ago" -p warning --no-pager -o verbose \
  | grep '_SYSTEMD_UNIT=' \
  | sort | uniq -c | sort -rn | head -n 5
