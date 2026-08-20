begin;

create table if not exists public.anonymous_installations (
    installation_id uuid primary key,
    first_seen_at timestamptz not null default now(),
    last_seen_at timestamptz not null default now(),
    extension_version text not null,
    revit_version text not null,
    constraint anonymous_installations_extension_version_length
        check (char_length(extension_version) between 1 and 32),
    constraint anonymous_installations_revit_version
        check (revit_version in ('2022', '2023', '2024', '2025', '2026', '2027'))
);

create table if not exists public.anonymous_tool_events (
    event_id bigint generated always as identity primary key,
    installation_id uuid not null references public.anonymous_installations(installation_id) on delete cascade,
    event_type text not null check (event_type in ('startup', 'tool_run')),
    tool_id text not null default '',
    revit_version text not null check (revit_version in ('2022', '2023', '2024', '2025', '2026', '2027')),
    extension_version text not null,
    successful boolean not null,
    created_at timestamptz not null default now(),
    constraint anonymous_tool_events_tool_id_length check (char_length(tool_id) <= 64),
    constraint anonymous_tool_events_extension_version_length
        check (char_length(extension_version) between 1 and 32),
    constraint anonymous_tool_events_shape check (
        (event_type = 'startup' and tool_id = '') or
        (event_type = 'tool_run' and tool_id <> '')
    )
);

create index if not exists anonymous_tool_events_created_at_idx
    on public.anonymous_tool_events (created_at desc);
create index if not exists anonymous_tool_events_tool_version_idx
    on public.anonymous_tool_events (tool_id, revit_version, created_at desc);

alter table public.anonymous_installations enable row level security;
alter table public.anonymous_tool_events enable row level security;

revoke all on table public.anonymous_installations from anon, authenticated;
revoke all on table public.anonymous_tool_events from anon, authenticated;
revoke all on sequence public.anonymous_tool_events_event_id_seq from anon, authenticated;

create or replace function public.ingest_anonymous_telemetry(
    p_installation_id uuid,
    p_event_type text,
    p_tool_id text,
    p_revit_version text,
    p_extension_version text,
    p_successful boolean
)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
    if p_event_type not in ('startup', 'tool_run') then
        raise exception 'INVALID_EVENT_TYPE';
    end if;
    if p_revit_version not in ('2022', '2023', '2024', '2025', '2026', '2027') then
        raise exception 'INVALID_REVIT_VERSION';
    end if;
    if char_length(coalesce(p_extension_version, '')) not between 1 and 32 then
        raise exception 'INVALID_EXTENSION_VERSION';
    end if;
    if char_length(coalesce(p_tool_id, '')) > 64 or
       (p_event_type = 'startup' and coalesce(p_tool_id, '') <> '') or
       (p_event_type = 'tool_run' and coalesce(p_tool_id, '') = '') then
        raise exception 'INVALID_TOOL_ID';
    end if;

    if (
        select count(*)
        from public.anonymous_tool_events
        where installation_id = p_installation_id
          and created_at > now() - interval '1 minute'
    ) >= 120 then
        raise exception 'RATE_LIMITED';
    end if;

    insert into public.anonymous_installations (
        installation_id, extension_version, revit_version
    ) values (
        p_installation_id, p_extension_version, p_revit_version
    )
    on conflict (installation_id) do update set
        last_seen_at = now(),
        extension_version = excluded.extension_version,
        revit_version = excluded.revit_version;

    insert into public.anonymous_tool_events (
        installation_id, event_type, tool_id, revit_version,
        extension_version, successful
    ) values (
        p_installation_id, p_event_type, coalesce(p_tool_id, ''),
        p_revit_version, p_extension_version, p_successful
    );
end;
$$;

revoke all on function public.ingest_anonymous_telemetry(uuid, text, text, text, text, boolean)
    from public, anon, authenticated;
grant execute on function public.ingest_anonymous_telemetry(uuid, text, text, text, text, boolean)
    to service_role;

commit;
