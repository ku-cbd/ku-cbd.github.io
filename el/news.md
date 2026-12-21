---
title: Νέα
layout: default
permalink: /el/news/
lang: el
translation_key: news
---
{% for post in site.posts %}<article class="card"><h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>{{ post.excerpt }}</article>{% else %}<p>Ερευνητικές ανακοινώσεις και ενημερώσεις θα δημοσιεύονται εδώ.</p>{% endfor %}
