---
title: Publications
layout: default
permalink: /publications/
lang: en
translation_key: publications
---
{% for p in site.data.publications %}<article class="card"><h3>{{ p.title }}</h3><p>{{ p.journal }} · {{ p.year }}</p><a href="https://doi.org/{{ p.doi }}">Publication DOI</a></article>{% endfor %}

[University research portal](https://researchprofiles.ku.dk/)
