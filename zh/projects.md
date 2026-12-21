---
title: 项目与资助
layout: default
permalink: /zh/projects/
lang: zh
translation_key: projects
---
我们的研究涵盖基础噬菌体生物学、计算生物发现与转化研究。外部资助项目与课题组持续开展的研究方向分开列出。

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign en_funded = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign zh_funded = site.projects | where: "lang", "zh" %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in en_funded %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}{% assign localized = zh_funded | where: "translation_key", p.translation_key | first %}{% assign item = localized | default: p %}<li class="project-item"><div class="project-main"><h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3><p class="project-subtitle">{{ item.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ item.period }}</span><span class="project-funder">{{ item.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{% if label == "Current" %}在研资助项目{% elsif label == "Upcoming" %}即将启动资助项目{% else %}已结题资助项目{% endif %}</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "zh" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">持续研究项目</h2>
  <p class="project-section-intro">课题组在计算、分子与应用噬菌体研究方向的核心课题。</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{% if cat == "Computational biodiscovery" %}计算生物发现{% elsif cat == "Molecular phage biology" %}分子噬菌体生物学{% else %}应用噬菌体研究{% endif %}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="了解 {{ p.title | escape }}">概览 →</a>
            </div>
          </li>
        {% endfor %}
      </ul>
    {% endif %}
  {% endfor %}
</section>
{% endif %}

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>学生项目</h2>
  <p>我们为本科生和硕士研究生提供融入课题组前沿研究的毕业设计及科研项目，方向涵盖计算噬菌体发现、宿主相互作用、噬菌体工程、生态学与人工智能。</p>
  <p><a href="{{ '/zh/student-projects/' | relative_url }}">浏览本科生与硕士生课题方向 →</a></p>
</section>
