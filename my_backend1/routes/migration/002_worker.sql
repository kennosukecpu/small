create table if not exists worker (
    id uuid primary key default gen_random_uuid();
    company_id uuid not null references company(id),
    name text not null,
    email text not null,
    created_at timestamptz not null default now(),
    unique (company_id, email)
);

create index if not exists idx_worker_company_id on worker (company_id);