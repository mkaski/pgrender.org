create extension pg_render;
create domain "text/html" as text;
create role anon nologin;

grant usage on schema public to anon;

create table templates (
    id text not null primary key,
    template text not null
);

grant select on templates to anon;

-- homepage
create or replace function index()
returns "text/html" as $$
    select render(
        (select template from templates where id = 'layout'),
        json_build_object(
            'title',   'pg_render — Render engine for PostgreSQL',
            'styles',  (select template from templates where id = 'styles'),
            'header',  (select template from templates where id = 'header'),
            'content', (select template from templates where id = 'content'),
            'footer',  (select template from templates where id = 'footer')
        )
    );
$$ language sql;

grant execute on function index() to anon;
