---
title: People and collaborations
layout: default
permalink: /people/
lang: en
translation_key: people
---
<div class="grid grid-people">{% for item in site.people %}<article class="card card-person">{% if item.image %}<img class="card-portrait" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}" width="120" height="120" decoding="async">{% endif %}<div class="card-person-body"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></div></article>{% endfor %}</div>

Our research brings together computational, experimental, clinical and veterinary expertise.

- [Collaborators and Partners]({{ '/collaborators/' | relative_url }})
- [Official KU group and staff information](https://globe.ku.dk/research/hologenomics/sicheritz-group/)
