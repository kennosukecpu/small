create table if not exists report (
    id uuid primary key default gen_random_uuid(),
    company_id uuid not null references company(id),
    customer_id uuid references customer(id),
    worker_id uuid not null references worker(id),
    content text not null,
    created_at timestamptz not null default now()
);

create index if not exists idx_report_company_id on report(company_id);
create index if not exists idx_report_worker_id on report(worker_id);
create index if not exists idx_report_customer_id on report(customer_id);