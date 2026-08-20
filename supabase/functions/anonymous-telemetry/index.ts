import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "jsr:@supabase/server@^1";

const allowedEventTypes = new Set(["startup", "tool_run"]);
const allowedRevitVersions = new Set(["2022", "2023", "2024", "2025", "2026", "2027"]);
const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
const versionPattern = /^[0-9A-Za-z][0-9A-Za-z.+-]{0,31}$/;
const toolPattern = /^[A-Z0-9_]{1,64}$/;

export default {
  fetch: withSupabase({ auth: "publishable" }, async (request, ctx) => {
    if (request.method !== "POST")
      return new Response("Method not allowed", { status: 405 });

    const length = Number(request.headers.get("content-length") || "0");
    if (length > 2048)
      return new Response("Payload too large", { status: 413 });

    try {
      const body = await request.json();
      const installationId = String(body.installation_id || "");
      const eventType = String(body.event_type || "");
      const toolId = String(body.tool_id || "");
      const revitVersion = String(body.revit_version || "");
      const extensionVersion = String(body.extension_version || "");
      const successful = body.successful;

      const validShape = uuidPattern.test(installationId) &&
        allowedEventTypes.has(eventType) &&
        allowedRevitVersions.has(revitVersion) &&
        versionPattern.test(extensionVersion) &&
        typeof successful === "boolean" &&
        ((eventType === "startup" && toolId === "") ||
         (eventType === "tool_run" && toolPattern.test(toolId)));

      if (!validShape)
        return new Response("Invalid telemetry event", { status: 400 });

      const { error } = await ctx.supabaseAdmin.rpc("ingest_anonymous_telemetry", {
        p_installation_id: installationId,
        p_event_type: eventType,
        p_tool_id: toolId,
        p_revit_version: revitVersion,
        p_extension_version: extensionVersion,
        p_successful: successful,
      });

      if (error) {
        const rateLimited = error.message.includes("RATE_LIMITED");
        return new Response(rateLimited ? "Rate limited" : "Telemetry unavailable", {
          status: rateLimited ? 429 : 503,
        });
      }

      return new Response(null, { status: 204 });
    } catch {
      return new Response("Invalid JSON", { status: 400 });
    }
  }),
};
