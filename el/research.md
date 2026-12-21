---
title: Έρευνα
layout: default
permalink: /el/research/
lang: el
translation_key: research
summary: Οι έξι βασικοί ερευνητικοί τομείς της ομάδας Computational Phage Biodiscovery Group στο Globe Institute του Πανεπιστημίου Κοπεγχάγης.
---
Η έρευνά μας συνδυάζει την υπολογιστική βιολογία, την τεχνητή νοημοσύνη, τη δομική βιοπληροφορική και τη μικροβιολογία σε έξι κεντρικούς θεματικούς άξονες.

<div class="grid">{% assign research_items = site.research | where: "lang", "el" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
