---
title: Tools and resources
layout: default
permalink: /resources/
lang: en
translation_key: resources
---
<div class="grid">{% assign resource_items = site.resources | where: "lang", "en" %}{% for item in resource_items %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
