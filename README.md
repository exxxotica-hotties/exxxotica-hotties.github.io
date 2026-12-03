# Hottie Check In

On-site check-in page for Exxxotica Hotties: https://exxxotica-hotties.github.io/

- Unlocks with the team password (not case-sensitive) and can remember the device.
- Shows only the Clappia check-in form and asks for location when it opens.
- Includes the on-site safety card (scan or text SECURE to notify security).

The form link is encrypted in `payload.js`. To change the link or password:

    node tools/build-checkin.mjs "<Clappia embed link>" [password]

Use Clappia's embed link (Distribute, Embed on Website); the plain share link can't be shown inside the page.

## Staff board

https://exxxotica-hotties.github.io/staff/ is the password-locked staff board (check-in log, analytics, check in, Discord alerts setup). Its links are encrypted in `staff/payload.js`, built from `tools/config.local.json` (git-ignored, never commit it):

    node tools/build.mjs
    sh tools/stamp.sh

Then commit `staff/payload.js` and `staff/index.html`.
