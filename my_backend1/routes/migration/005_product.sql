create table if not exists product (
    id uuid primary key default gen_random_uuid(),
    company_id uuid not null references company(id),
    name text not null,
    created_at timestamptz not null default now(),
    unique (company_id, name)
);

create index if not exists idx_product_company_id on product (company_id);
