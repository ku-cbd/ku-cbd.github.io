---
title: Værktøjer og ressourcer
layout: default
permalink: /da/resources/
lang: da
translation_key: resources
summary: Software, webplatforme og databaser udviklet af Computational Phage Biodiscovery Group.
---
Software, databaser og analyseplatforme udviklet af vores gruppe og samarbejdspartnere (værktøjsbeskrivelser på engelsk).

<div class="grid">{% for item in site.resources %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
