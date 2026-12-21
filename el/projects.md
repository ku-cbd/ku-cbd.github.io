---
title: Έργα και χρηματοδότηση
layout: default
permalink: /el/projects/
lang: el
translation_key: projects
---
Η έρευνά μας εκτείνεται από τη θεμελιώδη βιολογία φάγων και την υπολογιστική βιοανακάλυψη έως τη μεταφραστική έρευνα. Τα εξωτερικά χρηματοδοτούμενα έργα παρουσιάζονται ξεχωριστά από τα συνεχιζόμενα ερευνητικά προγράμματα της ομάδας.

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign en_funded = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign el_funded = site.projects | where: "lang", "el" %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in en_funded %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}{% assign localized = el_funded | where: "translation_key", p.translation_key | first %}{% assign item = localized | default: p %}<li class="project-item"><div class="project-main"><h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3><p class="project-subtitle">{{ item.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ item.period }}</span><span class="project-funder">{{ item.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{% if label == "Current" %}Τρέχοντα χρηματοδοτούμενα έργα{% elsif label == "Upcoming" %}Επερχόμενα χρηματοδοτούμενα έργα{% else %}Ολοκληρωμένα χρηματοδοτούμενα έργα{% endif %}</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "en" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Συνεχιζόμενα ερευνητικά έργα</h2>
  <p class="project-section-intro">Βασικές υπολογιστικές, μοριακές και εφαρμοσμένες ερευνητικές δραστηριότητες της ομάδας.</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{% if cat == "Computational biodiscovery" %}Υπολογιστική βιοανακάλυψη{% elsif cat == "Molecular phage biology" %}Μοριακή βιολογία φάγων{% else %}Εφαρμοσμένη έρευνα φάγων{% endif %}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="Επισκόπηση {{ p.title | escape }}">Επισκόπηση →</a>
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
  <h2>Φοιτητικά έργα</h2>
  <p>Προσφέρουμε πτυχιακές και μεταπτυχιακές εργασίες ενταγμένες στη συνεχιζόμενη έρευνά μας στην υπολογιστική ανακάλυψη φάγων, τις αλληλεπιδράσεις φάγων–ξενιστών, τη μηχανική φάγων, την οικολογία και την τεχνητή νοημοσύνη.</p>
  <p><a href="{{ '/el/student-projects/' | relative_url }}">Δείτε θέματα πτυχιακών και μεταπτυχιακών εργασιών →</a></p>
</section>
