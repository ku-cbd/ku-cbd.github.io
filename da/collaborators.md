---
title: Samarbejdspartnere
layout: default
permalink: /da/collaborators/
lang: da
translation_key: collaborators
summary: Akademiske, kliniske og industrielle samarbejdspartnere i Computational Phage Biodiscovery Groups internationale netværk.
---
Beregningsbaseret fag-biodiscovery samler ekspertise fra beregningsbiologi, mikrobiologi, strukturbiologi, mikrobiel økologi, klinisk medicin og bioteknologi.

Vores forskning indgår i et internationalt netværk af akademiske, kliniske og industrielle samarbejdspartnere. Sammen undersøger vi bakteriofagers grundlæggende biologi og deres mulige anvendelser inden for human sundhed, dyresundhed, akvakultur og miljøbioteknologi i et One Health-perspektiv.

<div class="collab-accordion">
{% for group in site.data.collaborators %}
<details class="collab-country">
  <summary class="collab-summary">
    <span class="collab-country-name">{{ group.country }}</span>
    <span class="collab-count">{{ group.entries.size }} {% if group.entries.size == 1 %}partner{% else %}partnere{% endif %}</span>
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
