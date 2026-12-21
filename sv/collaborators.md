---
title: Samarbetspartners
layout: default
permalink: /sv/collaborators/
lang: sv
translation_key: collaborators
summary: Akademiska, kliniska och industriella samarbetspartners i Computational Phage Biodiscovery Groups internationella nätverk.
---
Beräkningsbaserad fag-biodiscovery samlar expertis från beräkningsbiologi, mikrobiologi, strukturbiologi, mikrobiell ekologi, klinisk medicin och bioteknik.

Vår forskning ingår i ett internationellt nätverk av akademiska, kliniska och industriella partners. Tillsammans studerar vi bakteriofagers grundläggande biologi och utforskar tillämpningar inom humanhälsa, djurhälsa, akvakultur och miljöbioteknik inom ramen för One Health.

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
