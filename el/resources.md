---
title: Εργαλεία και πόροι
layout: default
permalink: /el/resources/
lang: el
translation_key: resources
summary: Λογισμικό, διαδικτυακές πλατφόρμες και βάσεις δεδομένων που αναπτύσσονται από την ομάδα Computational Phage Biodiscovery Group.
---
Λογισμικό, βάσεις δεδομένων και υπολογιστικές πλατφόρμες που αναπτύσσονται από την ομάδα μας και τους συνεργάτες μας.

<div class="grid">{% assign resource_items = site.resources | where: "lang", "el" %}{% for item in resource_items %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
