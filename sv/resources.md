---
title: Verktyg och resurser
layout: default
permalink: /sv/resources/
lang: sv
translation_key: resources
summary: Programvara, webbplattformar och databaser utvecklade av Computational Phage Biodiscovery Group.
---
Programvara, databaser och analysplattformar utvecklade av vår grupp och våra samarbetspartners.

<div class="grid">{% assign resource_items = site.resources | where: "lang", "sv" %}{% for item in resource_items %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
