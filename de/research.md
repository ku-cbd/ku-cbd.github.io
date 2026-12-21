---
title: Forschung
layout: default
permalink: /de/research/
lang: de
translation_key: research
summary: Forschungsbereiche der Computational Phage Biodiscovery Group am Globe Institute der Universität Kopenhagen.
---
Unsere Forschung verbindet computergestützte Biologie, künstliche Intelligenz, strukturelle Bioinformatik und Mikrobiologie in sechs zentralen Themenbereichen.

<div class="grid">{% assign research_items = site.research | where: "lang", "de" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
