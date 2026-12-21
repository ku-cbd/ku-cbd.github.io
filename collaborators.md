---
title: Collaborators and Partners
layout: default
permalink: /collaborators/
lang: en
translation_key: collaborators
summary: Academic, clinical and industrial collaborators working with the Computational Phage Biodiscovery Group across One Health.
---
Computational phage biodiscovery brings together expertise from computational biology, microbiology, structural biology, microbial ecology, clinical medicine and biotechnology.

Our research is embedded within an international network of academic, clinical and industrial collaborators. Together, we investigate the fundamental biology of bacteriophages and explore their potential applications in human health, animal health, aquaculture and environmental biotechnology.

These collaborations connect computational discovery with experimental validation and practical applications within a One Health framework.

<div class="collab-accordion">
{% for group in site.data.collaborators %}
<details class="collab-country">
  <summary class="collab-summary">
    <span class="collab-country-name">{{ group.country }}</span>
    <span class="collab-count">{{ group.entries.size }} {% if group.entries.size == 1 %}partner{% else %}partners{% endif %}</span>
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
