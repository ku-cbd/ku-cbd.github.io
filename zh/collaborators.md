---
title: 合作伙伴
layout: default
permalink: /zh/collaborators/
lang: zh
translation_key: collaborators
summary: 与计算噬菌体生物发现团队在同一健康领域开展合作的国际学术、临床及产业伙伴。
---
计算噬菌体生物发现融合了计算生物学、微生物学、结构生物学、微生物生态学、临床医学和生物技术等学科的专长。

我们的研究依托于由国际高校、临床机构和行业伙伴组成的合作网络，在同一健康（One Health）框架下共同探索噬菌体的基础生物学及其在人类健康、动物健康、水产养殖和环境生物技术中的应用。

<div class="collab-accordion">
{% for group in site.data.collaborators %}
<details class="collab-country">
  <summary class="collab-summary">
    <span class="collab-country-name">{{ group.country }}</span>
    <span class="collab-count">{{ group.entries.size }} 项合作</span>
  </summary>
  <ul class="project-list collab-list">
    {% for c in group.entries %}
      <li class="project-item collab-item">
        <div class="project-main">
          <h3>{{ c.name }}</h3>
          <p class="project-subtitle">{{ c.institution }}{% if c.focus %} · <span class="collab-focus">{{ c.focus }}</span>{% endif %}</p>
          {% if c.secondary_institution %}
            <p class="project-subtitle">{{ c.secondary_institution }}{% if c.secondary_focus %} · <span class="collab-focus">{{ c.secondary_focus }}</span>{% endif %}</p>
          {% endif %}
        </div>
        <div class="project-meta">
          <span class="sector-tag sector-{{ c.sector | downcase }}">{{ c.sector }}</span>
        </div>
      </li>
    {% endfor %}
  </ul>
</details>
{% endfor %}
</div>
