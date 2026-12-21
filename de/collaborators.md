---
title: Kooperationspartner
layout: default
permalink: /de/collaborators/
lang: de
translation_key: collaborators
summary: Akademische, klinische und industrielle Kooperationspartner der Computational Phage Biodiscovery Group im One-Health-Kontext.
---
Computergestützte Phagen-Biodiscovery verbindet Fachwissen aus Bioinformatik, Mikrobiologie, Strukturbiologie, mikrobieller Ökologie, klinischer Medizin und Biotechnologie.

Unsere Forschung ist in ein internationales Netzwerk aus akademischen, klinischen und industriellen Partnern eingebettet. Gemeinsam erforschen wir die grundlegende Biologie von Bakteriophagen und untersuchen Anwendungen für die menschliche Gesundheit, Tiergesundheit, Aquakultur und Umweltbiotechnologie im Rahmen von One Health.

<div class="collab-accordion">
{% for group in site.data.collaborators %}
<details class="collab-country">
  <summary class="collab-summary">
    <span class="collab-country-name">{{ group.country }}</span>
    <span class="collab-count">{{ group.entries.size }} Partner</span>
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
