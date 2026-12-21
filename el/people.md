---
title: Ομάδα και συνεργασίες
layout: default
permalink: /el/people/
lang: el
translation_key: people
---
Η έρευνά μας συγκεντρώνει τεχνογνωσία από την υπολογιστική βιολογία, την πειραματική μικροβιολογία, την κλινική ιατρική και την κτηνιατρική.

{% assign leaders = site.people | where: "group", "leader" | sort: "order" %}
{% if leaders.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Επικεφαλής ομάδας</h2>
  <div class="grid grid-people">
    {% for item in leaders %}
      <article class="card card-person">
        {% if item.image %}<img class="card-portrait" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}" width="96" height="96" decoding="async">{% endif %}
        <div class="card-person-body">
          <h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3>
          <p>{{ item.summary }}</p>
        </div>
      </article>
    {% endfor %}
  </div>
</section>
{% endif %}

{% assign members = site.people | where: "group", "member" | sort: "order" %}
{% if members.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Μέλη ομάδας</h2>
  <ul class="project-list">
    {% for item in members %}
      <li class="project-item person-row">
        <div class="person-row-main">
          {% if item.image %}<img class="person-row-portrait" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}" width="48" height="48" decoding="async">{% endif %}
          <div class="project-main">
            <h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3>
            {% if item.summary %}<p class="project-subtitle">{{ item.summary }}</p>{% endif %}
          </div>
        </div>
        <div class="project-meta">
          <a class="project-arrow" href="{{ item.url | relative_url }}" aria-label="Προφίλ {{ item.title | escape }}">Προφίλ →</a>
        </div>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

{% assign guests = site.people | where: "group", "guest" | sort: "order" %}
{% if guests.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Επισκέπτες ερευνητές</h2>
  <ul class="project-list guest-list">
    {% for item in guests %}
      <li class="guest-item">
        <a href="{{ item.url | relative_url }}">{{ item.title }}</a>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <ul>
    <li><a href="{{ '/el/student-projects/' | relative_url }}">Φοιτητικά έργα (BSc και MSc)</a></li>
    <li><a href="{{ '/el/collaborators/' | relative_url }}">Συνεργάτες και εταίροι</a></li>
    <li><a href="https://globe.ku.dk/research/hologenomics/sicheritz-group/">Επίσημη σελίδα ομάδας στο Πανεπιστήμιο Κοπεγχάγης</a></li>
  </ul>
</section>
