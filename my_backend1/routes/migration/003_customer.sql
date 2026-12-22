create table if not exists customer (
    id uuid primary key default gen_random_uuid(),
    company_id uuid not null references company(id),
    name text not null,
    email text ,
    created_at timestamptz not null default now(),
    unique(company_id, email)
);

create index if not exists idx_customer_company_id on customer(company_id);