---
title: Συνεργάτες και εταίροι
layout: default
permalink: /el/collaborators/
lang: el
translation_key: collaborators
summary: Ακαδημαϊκοί, κλινικοί και βιομηχανικοί συνεργάτες της ομάδας Computational Phage Biodiscovery Group στο πλαίσιο της Ενιαίας Υγείας.
---
Η υπολογιστική βιοανακάλυψη φάγων συνδυάζει γνώση από την υπολογιστική βιολογία, τη μικροβιολογία, τη δομική βιολογία, τη μικροβιακή οικολογία, την κλινική ιατρική και τη βιοτεχνολογία.

Η έρευνά μας εντάσσεται σε ένα διεθνές δίκτυο ακαδημαϊκών, κλινικών και βιομηχανικών συνεργατών. Μαζί μελετούμε τη θεμελιώδη βιολογία των βακτηριοφάγων και τις εφαρμογές τους στην ανθρώπινη υγεία, την υγεία των ζώων, την υδατοκαλλιέργεια και την περιβαλλοντική βιοτεχνολογία στο πλαίσιο της Ενιαίας Υγείας (One Health).

<div class="collab-accordion">
{% for group in site.data.collaborators %}
<details class="collab-country">
  <summary class="collab-summary">
    <span class="collab-country-name">{{ group.country }}</span>
    <span class="collab-count">{{ group.entries.size }} {% if group.entries.size == 1 %}συνεργάτης{% else %}συνεργάτες{% endif %}</span>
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
