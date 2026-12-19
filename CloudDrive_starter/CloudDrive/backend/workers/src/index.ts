export interface Env {
  FILES_BUCKET: R2Bucket;
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);

    if (url.pathname === "/health") {
      return Response.json({ service: "CloudDrive API", status: "starter-only" });
    }

    // File endpoints must not be enabled until Supabase JWT verification,
    // ownership checks, quota enforcement and safe object-key generation
    // have been implemented.
    return Response.json(
      { error: "Not implemented. Configure authentication and authorization first." },
      { status: 501 }
    );
  },
};
