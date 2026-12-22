create table if not exists orders (
 id uuid primary key default gen_random_uuid(),
 company_id uuid not null references company(id),
 customer_id uuid not null references customer(id),
 product_id uuid not null references product(id),
 quantity int not null,
 status text,
 ordered_at timestamptz not null,
 created_at timestamptz not null default now()

);

create index if not exists idx_orders_company_id on orders (company_id);
create index if not exists idx_orders_customer_id on orders (customer_id);
create index if not exists idx_orders_product_id on orders(product_id);