---
title: Werkzeuge und Ressourcen
layout: default
permalink: /de/resources/
lang: de
translation_key: resources
summary: Software, Webplattformen und Datenbanken der Computational Phage Biodiscovery Group.
---
Software, Datenbanken und Analyseplattformen unserer Arbeitsgruppe und Kooperationspartner (Detailseiten auf Englisch).

<div class="grid">{% for item in site.resources %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
