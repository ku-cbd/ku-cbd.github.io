---
title: Forskning
layout: default
permalink: /da/research/
lang: da
translation_key: research
summary: Forskningsområder i Computational Phage Biodiscovery Group ved Globe Institute, Københavns Universitet.
---
Vores forskning kombinerer beregningsbiologi, kunstig intelligens, strukturbiologi og mikrobiologi på tværs af seks centrale forskningsområder (uddybende emnesider på engelsk).

<div class="grid">{% for item in site.research %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
