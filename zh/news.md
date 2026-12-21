---
title: 新闻动态
layout: default
permalink: /zh/news/
lang: zh
translation_key: news
---
{% for post in site.posts %}<article class="card"><h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>{{ post.excerpt }}</article>{% else %}<p>研究动态与团队公告将在此发布。</p>{% endfor %}
