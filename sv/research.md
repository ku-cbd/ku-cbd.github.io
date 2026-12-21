---
title: Forskning
layout: default
permalink: /sv/research/
lang: sv
translation_key: research
summary: Forskningsområden inom Computational Phage Biodiscovery Group vid Globe Institute, Köpenhamns universitet.
---
Vår forskning förenar beräkningsbiologi, artificiell intelligens, strukturell bioinformatik och mikrobiologi inom sex centrala forskningsområden.

<div class="grid">{% assign research_items = site.research | where: "lang", "sv" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
