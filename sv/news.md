---
title: Nyheter
layout: default
permalink: /sv/news/
lang: sv
translation_key: news
---
{% for post in site.posts %}<article class="card"><h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>{{ post.excerpt }}</article>{% else %}<p>Forskningsnyheter och uppdateringar publiceras här.</p>{% endfor %}
