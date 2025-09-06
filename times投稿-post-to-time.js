#!/usr/bin/env /Users/uu211784/.volta/bin/node

// Required parameters:
// @raycast.schemaVersion 1
// @raycast.title time投稿 post to times
// @raycast.mode compact

// Optional parameters:
// @raycast.icon 🤖
// @raycast.argument1 { "type": "text", "placeholder": "text" }
// @raycast.argument2 { "type": "text", "placeholder": "isEphemeral", "optional": true }

// Documentation:
// @raycast.author KiO

import { execSync } from "child_process";

const text = process.argv[2];
const isEphemeral = process.argv[3] ?? '';

execSync(`node /Users/uu211784/Desktop/my-repos/slack-api/dist/postToTimes.js ${text} ${isEphemeral}`);
