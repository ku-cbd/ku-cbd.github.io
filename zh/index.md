---
home: true
lang: zh
layout: default
permalink: /zh/
title: 噬菌体研究
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">研究团队 · 哥本哈根</div>
    <h1>理解、发现并利用噬菌体</h1>
    <div class="home-intro-row">
      <p>我们结合人工智能、基因组学、结构生物信息学和微生物学，发现噬菌体，理解其生物学特性，并探索其在同一健康（One Health）领域的应用。</p>
      <a class="button" href="{{ '/zh/research/' | relative_url }}">探索我们的研究 →</a>
    </div>
  </div>
</section>

{% assign default_style = site.illustration_style | default: 'victorian' %}
<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/zh/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/projects.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/projects.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/projects.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/projects.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/zh/projects/' | relative_url }}">项目</a></h2>
      <p>资助项目、研究进展与成果。</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/zh/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/resources.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/resources.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/resources.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/resources.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/zh/resources/' | relative_url }}">工具与资源</a></h2>
      <p>软件、数据库与科研分析平台。</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/zh/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/people.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/people.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/people.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/people.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/zh/people/' | relative_url }}">团队</a></h2>
      <p>研究团队与国际合作网络。</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>研究重点</h2>
  <p class="focus-lead">噬菌体生物学与进化、计算生物发现、噬菌体与宿主相互作用、计算噬菌体工程及转化研究。</p>
  <ul class="theme-list">
    {% assign research_items = site.research | where: "lang", "zh" %}
    {% for item in research_items %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>
