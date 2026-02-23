insert into templates (id, template) values ('layout', '
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ title }}</title>
    <style>{{ styles }}</style>
</head>
<body>
    {{ header }}
    <main>{{ content }}</main>
    {{ footer }}
</body>
</html>
');

insert into templates (id, template) values ('styles', '
* { margin: 0; padding: 0; box-sizing: border-box; }
body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #1a1a1a;
    background: #fff;
}
header, main, footer {
    max-width: 700px;
    margin: 0 auto;
    padding: 0 1.5rem;
}
header {
    padding-top: 4rem;
    padding-bottom: 3rem;
    border-bottom: 1px solid #e5e5e5;
}
header h1 { font-size: 2rem; font-weight: 700; letter-spacing: -0.02em; }
header p { color: #666; margin-top: 0.5rem; }
header nav { margin-top: 1rem; }
header nav a {
    display: inline-block;
    margin-right: 1rem;
    color: #1a1a1a;
    font-size: 0.875rem;
}
main { padding-top: 2rem; padding-bottom: 4rem; }
section { margin-bottom: 3rem; }
h2 {
    font-size: 1.25rem;
    font-weight: 600;
    margin-bottom: 1rem;
    padding-top: 1.5rem;
    border-top: 1px solid #e5e5e5;
}
h3 { font-size: 1.125rem; font-weight: 600; margin-bottom: 0.5rem; margin-top: 2rem; }
h3 code { font-size: inherit; }
p { margin-bottom: 1rem; }
a { color: #0969da; text-decoration: none; }
a:hover { text-decoration: underline; }
pre {
    background: #f6f8fa;
    border: 1px solid #e5e5e5;
    border-radius: 6px;
    padding: 1rem;
    overflow-x: auto;
    font-size: 0.8125rem;
    line-height: 1.5;
    margin-bottom: 1rem;
}
figure {
    display: grid;
    grid-template-columns: 1fr auto 1fr;
    gap: 1rem;
    align-items: center;
    margin-bottom: 1rem;
}
figure pre { margin-bottom: 0; }
figure span { color: #bbb; font-size: 1.25rem; }
code {
    font-family: ui-monospace, "SF Mono", "Cascadia Code", Menlo, monospace;
    font-size: 0.875em;
}
p code, li code {
    background: #f6f8fa;
    padding: 0.15em 0.35em;
    border-radius: 3px;
    font-size: 0.8125em;
}
ul, ol { margin-bottom: 1rem; padding-left: 1.5rem; }
li { margin-bottom: 0.25rem; }
footer {
    padding: 2rem 1.5rem;
    border-top: 1px solid #e5e5e5;
    color: #666;
    font-size: 0.875rem;
}
footer a { color: #666; }
@media (max-width: 600px) {
    header { padding-top: 2rem; padding-bottom: 2rem; }
    header h1 { font-size: 1.5rem; }
    figure { grid-template-columns: 1fr; }
    figure span { display: none; }
}
');

insert into templates (id, template) values ('header', '
<header>
    <h1>pg_render</h1>
    <p>Render engine for PostgreSQL — render <strong>HTML in SQL</strong></p>
    <nav>
        <a href="#docs">Docs</a>
        <a href="https://github.com/mkaski/pg_render/releases">Releases</a>
        <a href="https://github.com/mkaski/pg_render">GitHub</a>
    </nav>
</header>
');

insert into templates (id, template) values ('content', '
<section>
    <p>
        pg_render is a PostgreSQL extension that lets you render
        <a href="https://shopify.github.io/liquid/">Liquid</a> templates
        with data from your queries. Generate HTML pages, emails, or any
        templated content directly in SQL.
    </p>
    <figure>
        <pre><code>select render(
  ''&lt;html&gt;
    &lt;head&gt;
      &lt;title&gt;{{ title }}&lt;/title&gt;
    &lt;/head&gt;
    &lt;body&gt;
      &lt;h1&gt;{{ title }}&lt;/h1&gt;
      &lt;p&gt;{{ text }}&lt;/p&gt;
      &lt;strong&gt;{{ author }}&lt;/strong&gt;
    &lt;/body&gt;
  &lt;/html&gt;'',
  (select to_json(props) from (
    select title, text, author
    from posts where id = 1
  ) props)
);</code></pre>
        <span>&rarr;</span>
        <pre><code>&lt;html&gt;
  &lt;head&gt;
    &lt;title&gt;My First Post&lt;/title&gt;
  &lt;/head&gt;
  &lt;body&gt;
    &lt;h1&gt;My First Post&lt;/h1&gt;
    &lt;p&gt;Hello world!&lt;/p&gt;
    &lt;strong&gt;Jane Doe&lt;/strong&gt;
  &lt;/body&gt;
&lt;/html&gt;</code></pre>
    </figure>
</section>

<section>
    <h2>Installation</h2>
    <p>Download a pre-built PostgreSQL extension package from
        <a href="https://github.com/mkaski/pg_render/releases">Releases</a>
        for your PostgreSQL version (13&ndash;18).
    </p>
    <pre><code># Ubuntu / Debian with PostgreSQL 18
wget https://github.com/mkaski/pg_render/releases/download/v0.1.3/pg_render-v0.1.3-pg18-amd64-linux-gnu.deb
dpkg -i pg_render-v0.1.3-pg18-amd64-linux-gnu.deb</code></pre>
    <h3>Build from source</h3>
    <pre><code>git clone https://github.com/mkaski/pg_render
cargo install --locked cargo-pgrx
cargo pgrx init
cargo pgrx run</code></pre>
</section>

<section>
    <h2>Usage</h2>
    <pre><code>-- PostgreSQL extension
create extension pg_render;

-- Serve /index using PostgREST
create function api.index() returns "text/html" as $$
select render(
  ''&lt;html&gt;
    &lt;head&gt;&lt;title&gt;{{ title }}&lt;/title&gt;&lt;/head&gt;
    &lt;body&gt;
      &lt;h1&gt;{{ title }}&lt;/h1&gt;
      &lt;p&gt;{{ text }}&lt;/p&gt;
      &lt;strong&gt;{{ author }}&lt;/strong&gt;
    &lt;/body&gt;
  &lt;/html&gt;'',
  (select to_json(props) from (select title, text, author from posts where id = 1) props)
)
$$ language sql;</code></pre>
</section>

<section id="docs">
    <h2>Docs</h2>

    <h3><code>render(template, input)</code></h3>
    <p>Render a template with query results as context. Input can be a scalar value,
        a JSON object, or an array.</p>
    <pre><code>-- scalar value
select render(''Total posts: {{ value }}'', (select count(*) from posts));

->

Total posts: 42</code></pre>
    <pre><code>-- row data
select render(
    ''{{ title }} by {{ author }}'',
    (select to_json(props) from (select title, author from posts where id = 1) props)
);

->

My First Post by Jane Doe</code></pre>
    <pre><code>-- array
select render(
    ''{% for value in values %} {{ value }} {% endfor %}'',
    (select array(select title from posts))
);</code></pre>
    <pre><code>-- saved template
select render(
    (select template from templates where id = ''post''),
    (select to_json(props) from (select title, author from posts where id = 1) props)
);</code></pre>

    <h3><code>render_agg(template, input)</code></h3>
    <p>An <a href="https://www.postgresql.org/docs/current/functions-aggregate.html">aggregate function</a>
        that renders a template per row and concatenates the results.</p>
    <pre><code>select render_agg(''&lt;li&gt;{{ value }}&lt;/li&gt;'', title) from posts;</code></pre>
    <pre><code>select render_agg(
    ''&lt;article&gt;&lt;h2&gt;{{ title }}&lt;/h2&gt;&lt;p&gt;{{ text }}&lt;/p&gt;&lt;/article&gt;'',
    props
) from (select title, text from posts) as props;</code></pre>

    <h3>Template syntax</h3>
    <p>pg_render uses the <a href="https://shopify.github.io/liquid/">Liquid</a>
        templating language. Templates support variables, control flow,
        loops, and filters.</p>
    <pre><code>{{ title }}
{{ title | upcase }}
{{ content | truncate: 100 }}</code></pre>
    <pre><code>{% if image_url != blank %}
    &lt;img src="{{ image_url }}"&gt;
{% endif %}</code></pre>
    <pre><code>{% for row in rows %}
    &lt;li&gt;{{ row.title }}&lt;/li&gt;
{% endfor %}</code></pre>
    <p>See the full <a href="https://shopify.github.io/liquid/">Liquid documentation</a>
        for all available tags and filters.</p>

    <h3>Usage with PostgREST</h3>
    <p>pg_render works well with <a href="https://postgrest.org">PostgREST</a>
        to serve HTML pages directly from PostgreSQL.</p>
    <p>Create a <a href="https://www.postgresql.org/docs/current/sql-createdomain.html">domain</a>
        so PostgREST sets the correct Content-Type header:</p>
    <pre><code>create domain "text/html" as text;</code></pre>
    <p>Create a function that renders your page:</p>
    <pre><code>create function index() returns "text/html" as $$
    select render(
        (select template from templates where id = ''layout''),
        json_build_object(
            ''title'',   ''My Site'',
            ''content'', (select render_agg(
                (select template from templates where id = ''post''),
                props
            ) from (select title, text from posts) as props)
        )
    );
$$ language sql;</code></pre>
    <pre><code># nginx.conf
location = / {
    proxy_pass http://postgrest/rpc/index;
}</code></pre>
</section>

<section>
    <h2>Examples</h2>
    <p>This is the pattern used to build this page and other pages</p>
    <ul>
        <li><a href="https://github.com/mkaski/pgrender.org">pgrender.org</a> &mdash; this page</li>
        <li><a href="https://example.pgrender.org">example.pgrender.org</a> &mdash; demo blog with user interactivity and dynamic content (HTMX)</li>
        <li><a href="https://asiakasarviot.fi">asiakasarviot.fi</a> &mdash; (Finnish) Ecommerce review platform in production use</li>
    </ul>
</section>
');

insert into templates (id, template) values ('footer', '
<footer>
    <a href="https://github.com/mkaski/pg_render?tab=MIT-1-ov-file#readme">MIT License</a> &middot;
    <a href="https://github.com/mkaski/pg_render">pg_render</a>
</footer>
');
