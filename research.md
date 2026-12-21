---
title: Research
layout: default
permalink: /research/
lang: en
translation_key: research
---
<div class="grid">{% assign research_items = site.research | where: "lang", "en" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
