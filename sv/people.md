---
title: Personer och samarbeten
layout: default
permalink: /sv/people/
lang: sv
translation_key: people
---
Vår forskning förenar beräkningsbiologisk, experimentell, klinisk och veterinärmedicinsk expertis.

{% assign leaders = site.people | where: "group", "leader" | sort: "order" %}
{% if leaders.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Gruppledare</h2>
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
  <h2 class="project-section-title">Gruppmedlemmar</h2>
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
          <a class="project-arrow" href="{{ item.url | relative_url }}" aria-label="Profil för {{ item.title | escape }}">Profil →</a>
        </div>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

{% assign guests = site.people | where: "group", "guest" | sort: "order" %}
{% if guests.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Gästmedlemmar</h2>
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
    <li><a href="{{ '/sv/student-projects/' | relative_url }}">Studentprojekt (kandidat och master)</a></li>
    <li><a href="{{ '/sv/collaborators/' | relative_url }}">Samarbetspartners</a></li>
    <li><a href="https://globe.ku.dk/research/hologenomics/sicheritz-group/">Officiell grupp- och personalöversikt vid KU</a></li>
  </ul>
</section>
