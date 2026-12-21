---
title: 工具与资源
layout: default
permalink: /zh/resources/
lang: zh
translation_key: resources
summary: 计算噬菌体生物发现团队开发的生物信息学软件、在线平台与数据库资源。
---
本团队及合作者开发的噬菌体基因组分析软件、数据库和在线平台。

<div class="grid">{% assign resource_items = site.resources | where: "lang", "zh" %}{% for item in resource_items %}<article class="card">{% if item.image %}<img class="card-image" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}">{% endif %}<h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
