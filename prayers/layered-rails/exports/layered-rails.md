- keep Rails code in four layers with unidirectional data flow: Presentation (controllers, views, channels, jobs as inbound entry points, forms, filters, presenters, serializers) -> Application (services, policies, mailers, deliveries) -> Domain (models, value objects, query objects) -> Infrastructure (Active Record persistence, API clients, storage);
- lower layers must not depend on higher layers; each abstraction must belong to exactly one layer; minimize inter-layer connections;
- models must not read `Current` attributes; pass actor and request-derived values as explicit parameters;
- services must not accept request objects; extract a value object or typed input at the presentation boundary;
- keep domain logic in models; treat `app/services` as a waiting room for orchestration until a clearer abstraction appears; do not leave business rules stranded in controllers or anemic service bags;
- keep controllers thin: HTTP, auth boundary, and parameter shaping only;
- keep Active Record callbacks as transformers or normalizers; extract operation-style callbacks (score 1-2/5) to application-layer services or event handlers;
- concerns must capture shared behavior, not slice one model by artifact type;
- when an object's specification describes responsibilities outside its layer, extract those responsibilities downward (specification test);
- for audits, reviews, adoption plans, and ArchSpec setup, use the `layered-rails` skill workflows under `.agents/skills`;

Related: deep pattern manuals, anti-patterns, gem notes, and workflows live in the `layered-rails` skill package, not in this fragment.
