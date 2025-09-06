#!/usr/bin/env /Users/uu211784/.local/share/mise/installs/node/20/bin/node

// Required parameters:
// @raycast.schemaVersion 1
// @raycast.title 勤務終了-end-
// @raycast.mode compact

// Optional parameters:
// @raycast.icon 🔴
// @raycast.argument1 { "type": "text", "placeholder": "追加休憩時間(min)", "optional": true }

// Documentation:
// @raycast.author KiO

import { execSync } from 'child_process';

const additionalRestTime = process.argv[2] ?? '';

execSync(`/Users/uu211784/.local/share/mise/installs/node/20/bin/node /Users/uu211784/Desktop/my-repos/slack-api/dist/endOfWork.js ${additionalRestTime}`);

