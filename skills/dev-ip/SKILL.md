---
name: dev-ip
description: Sync mobile app local dev IP. Detects Mac LAN IP (ipconfig/ifconfig) and writes it to devHost in v1-mobile-app/src/constants/constants.ts and EXPO_PUBLIC_AUCTION_API_URL in v1-mobile-app/.env. Use when user says IP changed, update dev IP, app can't reach local backend, or /dev-ip.
---

Run:

```bash
"${CLAUDE_SKILL_DIR}/sync-dev-ip.sh" <path to v1-mobile-app>
```

The path can be any v1-mobile-app checkout (e.g. a worktree). It defaults to the current directory.

After: tell user new IP, and restart Expo with `npx expo start -c` (.env read at bundle time).

Rules: never commit the devHost change in constants.ts. Never touch `Environment` in constants.ts. Reply in caveman mode (/caveman:caveman).
