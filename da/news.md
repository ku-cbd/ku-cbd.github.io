---
title: Nyheder
layout: default
permalink: /da/news/
lang: da
translation_key: news
---
{% for post in site.posts %}<article class="card"><h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>{{ post.excerpt }}</article>{% else %}<p>Forskningsnyheder og opdateringer vil blive offentliggjort her.</p>{% endfor %}
