---
title: News
layout: default
permalink: /news/
lang: en
translation_key: news
---
{% for post in site.posts %}<article class="card"><h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>{{ post.excerpt }}</article>{% else %}<p>Research announcements and updates will appear here.</p>{% endfor %}
