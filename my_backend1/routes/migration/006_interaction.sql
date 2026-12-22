create table if not exists interaction (
    id uuid primary key default gen_random_uuid(),
    customer_id uuid not null references customer(id),
    company_id uuid not null references company(id),
    worker_id uuid not null references worker(id),
    content text not null,
    created_at timestamptz not null default now()
);

create index if not exists idx_interaction_customer_id on interaction(customer_id);
create index if not exists idx_interaction_worker_id on interaction(worker_id);
create index if not exists idx_interaction_company_id on interaction(company_id);
