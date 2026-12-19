# CloudDrive architecture

Flutter clients (Android, iOS and Web) communicate with a trusted API.

- Supabase Auth identifies users.
- PostgreSQL stores folders, file metadata and quota records.
- Cloudflare R2 stores file bytes in a private bucket.
- Cloudflare Workers will validate Supabase access tokens, verify ownership,
  reserve quota and issue short-lived upload/download access.

## Important implementation requirements

1. Verify JWT signatures and claims on every protected API request.
2. Generate object keys on the server; never accept arbitrary client object keys.
3. Enforce the per-user 1 TiB quota atomically on the server.
4. Handle multipart uploads, aborts, retries and cleanup of abandoned uploads.
5. Keep R2 bucket private.
6. Do not expose R2 credentials or Supabase service-role keys in Flutter.
7. Implement file sharing with expiring, revocable permissions.
