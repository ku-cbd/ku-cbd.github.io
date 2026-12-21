---
title: Forskning
layout: default
permalink: /da/research/
lang: da
translation_key: research
summary: Forskningsområder i Computational Phage Biodiscovery Group ved Globe Institute, Københavns Universitet.
---
Vores forskning kombinerer beregningsbiologi, kunstig intelligens, strukturel bioinformatik og mikrobiologi på tværs af seks centrale forskningsområder.

<div class="grid">{% assign research_items = site.research | where: "lang", "da" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
