---
title: 研究方向
layout: default
permalink: /zh/research/
lang: zh
translation_key: research
summary: 哥本哈根大学 Globe Institute 计算噬菌体生物发现团队的六大核心研究方向。
---
我们的研究结合计算生物学、人工智能、结构生物信息学和微生物学，涵盖六个核心研究主题。

<div class="grid">{% assign research_items = site.research | where: "lang", "zh" %}{% for item in research_items %}<article class="card"><h2><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h2><p>{{ item.summary }}</p></article>{% endfor %}</div>
