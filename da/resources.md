---
title: Værktøjer og ressourcer
layout: default
permalink: /da/resources/
lang: da
translation_key: resources
summary: Software, webplatforme og databaser udviklet af Computational Phage Biodiscovery Group.
---
Software, databaser og analyseplatforme udviklet af vores gruppe og samarbejdspartnere.

<div class="grid">{% assign resource_items = site.resources | where: "lang", "da" %}{% for item in resource_items %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
