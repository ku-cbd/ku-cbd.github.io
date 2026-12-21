---
title: Forschung
layout: default
permalink: /de/research/
lang: de
translation_key: research
summary: Forschungsbereiche der Computational Phage Biodiscovery Group am Globe Institute der Universität Kopenhagen.
---
Unsere Forschung verbindet computergestützte Biologie, künstliche Intelligenz, Strukturbiologie und Mikrobiologie in sechs zentralen Themenbereichen (vertiefende Themenseiten auf Englisch).

<div class="grid">{% for item in site.research %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
