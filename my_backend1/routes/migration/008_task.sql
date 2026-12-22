create table if not exists task (
    id uuid primary key default gen_random_uuid(),
    company_id uuid not null references company(id),
    worker_id uuid not null references worker(id),
    customer_id uuid not null references customer(id),
    title text not null,
    due_date timestamptz not null,
    progress integer not null default 0 check (progress between 0 and 100),
    created_at timestamptz not null default now()
    );

create index if not exists idx_task_company_id on task(company_id);
create index if not exists idx_task_worker_id on task(worker_id); 
create index if not exists idx_task_customer_id on task(customer_id);