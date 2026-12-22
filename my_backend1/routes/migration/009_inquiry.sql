create table if not exists inquiry (
    id uuid primary key default gen_random_uuid(),
    company_id uuid not null references company(id),
    customer_id uuid references customer(id),
    name text not null,
    email text not null,
    content text not null,
    status text not null default 'new',
    created_at timestamptz not null default now()
    );

create index if not exists idx_inquiry_company_id on inquiry(company_id);
create index if not exists idx_inquiry_customer_id on inquiry(customer_id);

